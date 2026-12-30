// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class LRu extends L {
  LRu([String locale = 'ru']) : super(locale);

  @override
  String get appName => 'Pokou';

  @override
  String get actionCancel => 'Отмена';

  @override
  String get actionConfirm => 'Подтвердить';

  @override
  String get actionSave => 'Сохранить';

  @override
  String get actionDelete => 'Удалить';

  @override
  String get actionRetry => 'Повторить';

  @override
  String get actionContinue => 'Продолжить';

  @override
  String get actionClose => 'Закрыть';

  @override
  String get actionShare => 'Поделиться';

  @override
  String get actionSearch => 'Поиск';

  @override
  String get actionAdd => 'Добавить';

  @override
  String get actionRemove => 'Убрать';

  @override
  String get actionSend => 'Отправить';

  @override
  String get actionJoin => 'Присоединиться';

  @override
  String get actionCreate => 'Создать';

  @override
  String get navChats => 'Чаты';

  @override
  String get navStatus => 'Статусы';

  @override
  String get navCalls => 'Звонки';

  @override
  String get navMarket => 'Рынок';

  @override
  String get chatsEmptyTitle => 'Чатов пока нет';

  @override
  String get chatsEmptyBody => 'Здесь появятся ваши переписки.';

  @override
  String get chatsSearchHint => 'Поиск';

  @override
  String get chatsTyping => 'печатает…';

  @override
  String chatsTypingNamed(String name) {
    return '$name печатает…';
  }

  @override
  String get chatsUnknownContact => 'нет в ваших контактах';

  @override
  String get chatsNoMessageYet => 'Сообщений пока нет';

  @override
  String chatsYouPrefix(String message) {
    return 'Вы: $message';
  }

  @override
  String chatsGroupCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count группы',
      many: '$count групп',
      few: '$count группы',
      one: '$count группа',
      zero: 'Нет групп',
    );
    return '$_temp0';
  }

  @override
  String get newChatTitle => 'Новый чат';

  @override
  String get newChatSearchHint => 'Найти контакт';

  @override
  String get newChatNewGroup => 'Новая группа';

  @override
  String get newChatNewCommunity => 'Новое сообщество';

  @override
  String get newChatJoinByLink => 'Войти по ссылке';

  @override
  String get newChatOnPokou => 'В Pokou Messenger';

  @override
  String get newChatInvite => 'Пригласить в Pokou Messenger';

  @override
  String get newChatNoMatch => 'Совпадений нет.';

  @override
  String get newChatNoRegisteredContact =>
      'Никто из ваших контактов ещё не в Pokou.';

  @override
  String conversationSayHello(String name) {
    return 'Поздоровайтесь с $name.';
  }

  @override
  String get conversationMessageHint => 'Сообщение';

  @override
  String get conversationEdit => 'Изменить';

  @override
  String get conversationForward => 'Переслать';

  @override
  String get conversationReply => 'Ответить';

  @override
  String get conversationEditWindowOver =>
      'Это сообщение больше нельзя изменить.';

  @override
  String get mediaPhoto => 'Фото';

  @override
  String get mediaVideo => 'Видео';

  @override
  String get mediaVoice => 'Голосовое сообщение';

  @override
  String get mediaDocument => 'Документ';

  @override
  String get mediaLocation => 'Местоположение';

  @override
  String get offlineTitle => 'Нет сети';

  @override
  String get offlineBody =>
      'Вы увидите то, что уже есть на этом устройстве. Остальное придёт, когда вернётся сеть.';

  @override
  String get offlineNothingCached =>
      'На этом устройстве пока ничего не сохранено.';

  @override
  String get offlineSending => 'Ожидает отправки';

  @override
  String get errorNetwork => 'Не удаётся подключиться. Проверьте сеть.';

  @override
  String get twoStepTitle => 'Двухэтапная проверка';

  @override
  String get twoStepBody =>
      'Этот аккаунт защищён кодом. Введите его, чтобы завершить вход.';

  @override
  String get twoStepHint => 'Код аккаунта';

  @override
  String get errorGeneric => 'Что-то пошло не так.';

  @override
  String get profileTitle => 'Профиль';

  @override
  String get profileLanguage => 'Язык';

  @override
  String get profileLanguageSystem => 'Язык телефона';

  @override
  String get profileLanguageSubtitle => 'Выберите язык приложения';

  @override
  String get languageFrench => 'Французский';

  @override
  String get languageEnglish => 'Английский';

  @override
  String get languageSpanish => 'Испанский';

  @override
  String get languageRussian => 'Русский';

  @override
  String get languageArabic => 'Арабский';

  @override
  String get languageItalian => 'Итальянский';

  @override
  String get sparkTitle => 'Spark';

  @override
  String get sparkSubtitle => 'Свидание на сегодня';

  @override
  String get sparkTabDiscover => 'Открыть';

  @override
  String get sparkTabMatches => 'Совпадения';

  @override
  String get sparkTabDates => 'Встречи';

  @override
  String get sparkTabMe => 'Я';

  @override
  String get sparkAddPhoto => 'Добавить фото';

  @override
  String get sparkNoPhotoWarning =>
      'Добавьте фото — без него почти никто не лайкает';

  @override
  String sparkPhotoCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count фото',
      many: '$count фото',
      few: '$count фото',
      one: '$count фото',
    );
    return '$_temp0';
  }

  @override
  String get sparkLike => 'Лайк';

  @override
  String get sparkPass => 'Пропустить';

  @override
  String get sparkAgeRestricted => 'Spark — только для совершеннолетних.';

  @override
  String get navProfile => 'Профиль';

  @override
  String get authWelcome => 'Добро пожаловать в Pokou';

  @override
  String get authSubtitle =>
      'Введите номер — мы отправим код. Впервые в Pokou? Аккаунт создаётся на этом шаге.';

  @override
  String get authPhoneHint => 'Ваш номер';

  @override
  String get authPrivacyNote =>
      'Безопасный вход. Номер нужен только для подтверждения личности.';

  @override
  String get authVerifyTitle => 'Подтверждение';

  @override
  String authCodeSentTo(String phone) {
    return 'Введите код из 6 цифр, отправленный на $phone';
  }

  @override
  String get authChangeNumber => 'Изменить номер';

  @override
  String authResendIn(String time) {
    return 'Отправить код повторно через $time';
  }

  @override
  String get authResendSms => 'Отправить по SMS';

  @override
  String get authResendWhatsapp => 'Отправить через WhatsApp';

  @override
  String get authCodeSentSms => 'Новый код отправлен по SMS.';

  @override
  String get authCodeSentWhatsapp => 'Новый код отправлен в WhatsApp.';

  @override
  String get otpCallByPhone => 'Получить код по звонку';

  @override
  String otpCallByPhoneIn(String time) {
    return 'Получить код по звонку (через $time)';
  }

  @override
  String get otpCallSent => 'Вам позвонят и продиктуют код.';

  @override
  String get chatsPin => 'Закрепить';

  @override
  String get chatsUnpin => 'Открепить';

  @override
  String get chatsArchive => 'В архив';

  @override
  String get chatsUnarchive => 'Из архива';

  @override
  String get chatsMute => 'Отключить звук';

  @override
  String get chatsUnmute => 'Включить звук';

  @override
  String get chatsTag => 'Метка';

  @override
  String chatsTagNamed(String name) {
    return 'Метка для $name';
  }

  @override
  String get chatsBlock => 'Заблокировать';

  @override
  String chatsBlockTitle(String name) {
    return 'Заблокировать $name?';
  }

  @override
  String get chatsBlockBody =>
      'Этот человек больше не сможет писать и звонить вам. Его не уведомят.';

  @override
  String get chatsPinLimit => 'Уже закреплено три чата — это максимум.';

  @override
  String get chatsMute8h => '8 часов';

  @override
  String get chatsMute1w => '1 неделя';

  @override
  String get chatsMuteAlways => 'Навсегда';

  @override
  String get chatsAddContact => 'Добавить в контакты';

  @override
  String get chatsActionFailed => 'Сейчас это не получилось.';

  @override
  String get chatsNoResult => 'Ничего не найдено.';

  @override
  String get chatsConnectFailed => 'Не удаётся подключиться.';

  @override
  String get navModules => 'Модули';

  @override
  String get navBroadcasts => 'Рассылки';

  @override
  String get navYou => 'Вы';

  @override
  String get convProductFallback => 'Товар';

  @override
  String get convOrderUpdated => 'Заказ обновлён';

  @override
  String get convReactionFailed => 'Не удалось поставить реакцию.';

  @override
  String get convPermissionDenied => 'Доступ запрещён.';

  @override
  String get convAttachDocument => 'Документ';

  @override
  String get convAttachGallery => 'Фото (галерея)';

  @override
  String get convAttachVideo => 'Видео (галерея)';

  @override
  String get convAttachCamera => 'Камера';

  @override
  String get convEditTitle => 'Изменить сообщение';

  @override
  String get convEditHint => 'Ваше сообщение';

  @override
  String convForwarded(String name) {
    return 'Сообщение переслано: $name.';
  }

  @override
  String get convForwardFailed => 'Не удалось переслать.';

  @override
  String get convRecordVoice => 'Записать голосовое';

  @override
  String get mediaVoiceNote => 'Голосовое';

  @override
  String get mediaMessage => 'Сообщение';

  @override
  String get newChatInviteAction => 'Пригласить';

  @override
  String get profileGallery => 'Галерея';

  @override
  String get profileCamera => 'Камера';

  @override
  String get profileEdit => 'Изменить профиль';

  @override
  String get profileFullName => 'Полное имя';

  @override
  String get profileAbout => 'О себе';

  @override
  String get profileUpdateFailed => 'Не удалось обновить.';

  @override
  String get profileVerifiedPhone => 'Личность подтверждена по телефону';

  @override
  String get profilePrivacySecurity => 'Конфиденциальность и безопасность';

  @override
  String get profileShieldMode => 'Режим «Щит»';

  @override
  String get profileShieldOn => 'Режим «Щит» включён';

  @override
  String get profileShieldOff => 'Режим «Щит» выключен';

  @override
  String get profileConnection => 'Соединение';

  @override
  String get profileEncryptedTls => 'Шифруется (TLS)';

  @override
  String get profileStatusVisibility => 'Видимость статусов';

  @override
  String get commonEnabled => 'Включено';

  @override
  String get commonDisabled => 'Выключено';

  @override
  String get commonLoading => 'Загрузка…';

  @override
  String get profileDevices => 'Подключённые устройства';

  @override
  String get profileNotifications => 'Уведомления';

  @override
  String get profileStorage => 'Хранилище и данные';

  @override
  String get profileDataSaver => 'Экономия трафика';

  @override
  String get profileSystemPrefs => 'Системные настройки';

  @override
  String get profileSignOut => 'Выйти';

  @override
  String modulesActivated(String name) {
    return '$name включён.';
  }

  @override
  String get modulesUnavailable => 'Модули недоступны';

  @override
  String get modulesCheckNetwork => 'Проверьте соединение и повторите.';

  @override
  String get modulesEmptyTitle => 'Пока нечего добавить';

  @override
  String get modulesEmptyBody =>
      'Новые модули появятся здесь. Пока ничего делать не нужно.';

  @override
  String get modulesMine => 'Мои приложения';

  @override
  String get modulesRecommended => 'Рекомендуемые';

  @override
  String get modulesRecommendedBy => 'Выбор нашей команды';

  @override
  String get modulesPopular => 'Популярные';

  @override
  String get modulesPopularSub => 'Чаще всего включают сейчас';

  @override
  String get modulesEnable => 'Включить';

  @override
  String get modulesDisable => 'Выключить';

  @override
  String get modulesEnableFailed => 'Не удалось включить.';

  @override
  String modulesComingSoon(String name) {
    return '$name скоро появится. Обновите приложение, чтобы получить его сразу.';
  }

  @override
  String modulesUserCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count человека им пользуются',
      many: '$count человек им пользуются',
      few: '$count человека им пользуются',
      one: '$count человек им пользуется',
    );
    return '$_temp0';
  }

  @override
  String get sparkEnableLocation => 'Включите геолокацию на телефоне.';

  @override
  String get sparkLocationNeeded => 'Без геолокации Spark не знает, кто рядом.';

  @override
  String get sparkLocationFailed => 'Не удалось определить местоположение.';

  @override
  String get sparkFeedUnavailable => 'Лента недоступна';

  @override
  String get sparkPickIntentTitle => 'Выберите карту дня';

  @override
  String get sparkPickIntentBody =>
      'Скажите, что вы ищете сегодня, и увидите тех, кто ищет то же.';

  @override
  String get sparkLocationStale => 'Ваше местоположение устарело';

  @override
  String get sparkLocationStaleBody =>
      'Spark показывает только людей в радиусе 5 км. Без свежей геопозиции показывать нечего.';

  @override
  String get sparkShareLocation => 'Поделиться геопозицией';

  @override
  String get sparkQuotaTitle => 'Вы посмотрели профили на сегодня';

  @override
  String get sparkQuotaBody =>
      'Возвращайтесь завтра или возьмите Spark+ без ограничений.';

  @override
  String get sparkNobodyTitle => 'Пока никого';

  @override
  String get sparkNobodyBody =>
      'Сейчас здесь мало кто ищет то же самое. Попробуйте позже или смените карту.';

  @override
  String get sparkPickCard => 'Выберите карту';

  @override
  String get sparkTodayLooking => 'Что вы ищете сегодня';

  @override
  String get sparkCardExpired => 'Ваша карта истекла';

  @override
  String sparkHoursLeft(int hours) {
    return 'Осталось $hours ч';
  }

  @override
  String sparkMinutesLeft(int minutes) {
    return 'Осталось $minutes мин';
  }

  @override
  String get sparkIntentSheetTitle => 'Сегодня я ищу';

  @override
  String get sparkIntentSheetBody =>
      'Карта истекает через 24 ч. Вы увидите только тех, кто выбрал то же.';

  @override
  String get sparkLikesExhausted =>
      'Лайки на сегодня закончились. Возьмите пакет во вкладке «Я».';

  @override
  String get sparkMatchesUnavailable => 'Совпадения недоступны';

  @override
  String get sparkNoMatchTitle => 'Пока нет совпадений';

  @override
  String get sparkNoMatchBody =>
      'Когда вы понравитесь друг другу, откроется десятиминутная комната. Именно там всё и решается.';

  @override
  String get sparkOpenRooms => 'Открытые комнаты';

  @override
  String get sparkRoomsClose => 'Закрываются сами';

  @override
  String get sparkMyMatches => 'Мои совпадения';

  @override
  String get sparkNext => 'Далее';

  @override
  String get sparkPhotoFailed => 'Не удалось добавить фото.';

  @override
  String get sparkGoFaster => 'Быстрее';

  @override
  String get sparkNoExpiry => 'Без срока';

  @override
  String get sparkPlusActive => 'Активно — продлевает подписку';

  @override
  String get sparkPlusPitch => 'Безлимитные профили, месяц';

  @override
  String get sparkBoost => 'Топ-профиль';

  @override
  String get sparkBoostPitch => 'В начале ленты на час';

  @override
  String get sparkAroundMe => 'Вокруг меня';

  @override
  String get sparkSafety => 'Безопасность';

  @override
  String get sparkSafetyPitch => 'Тихая тревога и круг доверия';

  @override
  String get sparkWingman => 'Мнение друзей';

  @override
  String get sparkWingmanPitch => 'Профили, о которых вас спрашивают';

  @override
  String get sparkUploading => 'Отправка…';

  @override
  String get sparkKarma => 'Street Cred';

  @override
  String get sparkCanInvite => 'Вы можете приглашать';

  @override
  String get sparkCannotInvite =>
      'Слишком низко, чтобы приглашать. Соблюдайте встречи.';

  @override
  String sparkLikersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count человека поставили вам лайк',
      many: '$count человек поставили вам лайк',
      few: '$count человека поставили вам лайк',
      one: '$count человек поставил вам лайк',
    );
    return '$_temp0';
  }

  @override
  String get sparkSeeWho => 'Посмотреть кто';

  @override
  String get sparkFindInDiscover => 'Найдите их в «Люди».';

  @override
  String get sparkPaymentPendingLikers =>
      'Список откроется сразу после подтверждения оплаты.';

  @override
  String get sparkPaymentPendingLikes =>
      'Лайки придут сразу после подтверждения оплаты.';

  @override
  String get sparkPaymentPendingPlus =>
      'Spark+ включится сразу после подтверждения оплаты.';

  @override
  String get sparkPaymentPendingBoost =>
      'Профиль поднимется сразу после подтверждения оплаты.';

  @override
  String get sparkBirthDateLabel => 'Ваша дата рождения';

  @override
  String get sparkNameAndBirthNeeded => 'Как минимум имя и дата рождения.';

  @override
  String get sparkProfileFailed => 'Не удалось создать анкету.';

  @override
  String get sparkCreateProfile => 'Создайте анкету';

  @override
  String get sparkStep1Title => 'Вы говорите, что ищете, сегодня';

  @override
  String get sparkStep1Body =>
      'Карта истекает через 24 ч. Вы видите только тех, кто ищет то же, в радиусе 5 км.';

  @override
  String get sparkStep2Title => 'Десять минут голосом до текста';

  @override
  String get sparkStep2Body =>
      'После пары открывается комната: только голос и стикеры. Фальшивые анкеты её не проходят.';

  @override
  String get sparkStep3Title => 'Близкие знают, где вы';

  @override
  String get sparkStep3Body =>
      'Незаметный жест оповещает ваш круг с геопозицией. Во время встречи мы также спрашиваем, всё ли хорошо.';

  @override
  String get sparkSeparateTitle => 'Ваша анкета отделена от Pokou';

  @override
  String get sparkSeparateBody =>
      'Ваше имя и номер в Pokou здесь не показываются. Выберите, что отображать.';

  @override
  String get sparkDisplayName => 'Отображаемое имя';

  @override
  String get sparkNameExample => 'Напр. Ама';

  @override
  String get sparkBirthDate => 'Дата рождения';

  @override
  String get sparkBirthDateLocked => 'Изменить её потом нельзя.';

  @override
  String get sparkChoose => 'Выбрать';

  @override
  String get sparkYouAre => 'Вы';

  @override
  String get sparkWoman => 'Женщина';

  @override
  String get sparkMan => 'Мужчина';

  @override
  String get sparkOther => 'Другое';

  @override
  String get sparkBioLabel => 'Пара слов о себе (необязательно)';

  @override
  String get sparkBioHint => 'Что стоит знать до встречи с вами';

  @override
  String get sparkCreateAction => 'Создать анкету';

  @override
  String get truthSubtitle => 'Платный вопрос, свободный ответ';

  @override
  String get truthAsk => 'Задать вопрос';

  @override
  String get truthForMe => 'Мне';

  @override
  String get truthMine => 'Мои вопросы';

  @override
  String get truthUnavailable => 'Вопросы недоступны';

  @override
  String get truthEmptyTitle => 'Пока нет вопросов';

  @override
  String get truthEmptyBody =>
      'Когда кто-то заплатит за вопрос вам, он появится здесь. Вы вправе отказать.';

  @override
  String get truthYourAnswer => 'Ваш ответ';

  @override
  String get truthAnswerPrivacy =>
      'Он уходит только тому, кто заплатил. Pokou нигде его не публикует.';

  @override
  String get truthWhatToSay => 'Что вы хотите сказать';

  @override
  String get truthSendAnswer => 'Отправить ответ';

  @override
  String get truthAskedAnon => 'Спрошено анонимно';

  @override
  String get truthDecline => 'Отказать';

  @override
  String get truthAnswer => 'Ответить';

  @override
  String get truthDeclineFree =>
      'Отказ ничего не стоит. Платят только за ответ.';

  @override
  String get truthHistoryUnavailable => 'История недоступна';

  @override
  String get truthNothingAsked => 'Вы ещё ничего не спрашивали';

  @override
  String get truthNothingAskedBody =>
      'Задайте вопрос: человек увидит сумму и вопрос, но не ваше имя.';

  @override
  String get truthAnswered => 'Отвечено';

  @override
  String get truthDeclined => 'Отклонено';

  @override
  String get truthPending => 'Ожидает';

  @override
  String truthToSomeone(String name) {
    return 'Кому: $name';
  }

  @override
  String get truthSomeone => 'кому-то';

  @override
  String get truthPreferredNot => 'Человек предпочёл не отвечать.';

  @override
  String get truthAwaitingAnswer => 'Ожидание ответа.';

  @override
  String get truthToWhom => 'Кому?';

  @override
  String truthQuestionTo(String name) {
    return 'Вопрос для $name';
  }

  @override
  String get truthAnonTitle => 'Ваше имя не показывается';

  @override
  String get truthAnonBody =>
      'Человек видит сумму и вопрос, но не отправителя.';

  @override
  String get truthFreeTitle => 'Человек вправе отказать';

  @override
  String get truthFreeBody => 'Отказ ничего не даёт: платят только за ответ.';

  @override
  String get truthPrivateTitle => 'Ответ придёт только вам';

  @override
  String get truthPrivateBody =>
      'Pokou нигде его не публикует, и он истекает через семь дней без ответа.';

  @override
  String get truthYourQuestion => 'Ваш вопрос';

  @override
  String get truthQuestionHint => 'Что вам действительно хочется узнать';

  @override
  String get truthHowMuch => 'Сколько вы предлагаете';

  @override
  String truthAskForAmount(int amount) {
    return 'Задать вопрос — $amount FCFA';
  }

  @override
  String get truthWriteFirst => 'Сначала напишите вопрос.';

  @override
  String get truthPaymentPending =>
      'Вопрос уйдёт сразу после подтверждения оплаты.';

  @override
  String get hypeFinished => 'Завершено';

  @override
  String get hypeSubtitle => 'Одна цель, весь зал';

  @override
  String get hypeLaunch => 'Запустить цель';

  @override
  String get hypeOngoing => 'Идут';

  @override
  String get hypeMine => 'Мои';

  @override
  String get hypeNoneTitle => 'Нет активных целей';

  @override
  String get hypeNoneBody =>
      'Когда автор запускает цель, она здесь — пока планка не взята.';

  @override
  String get hypeMineEmpty => 'Пока ничего';

  @override
  String get hypeMineEmptyBody =>
      'Ваши цели и те, что вы поддержали, появятся здесь.';

  @override
  String get hypeUnavailable => 'Цели недоступны';

  @override
  String get hypeCreator => 'Автор';

  @override
  String get hypeTierReached => 'Планка взята';

  @override
  String get hypeGoal => 'Цель';

  @override
  String get hypeNotFound => 'Цель не найдена';

  @override
  String get hypeMaybeRemoved => 'Возможно, её удалили.';

  @override
  String get hypeUnlocked => 'Планка взята. Обещание разблокировано.';

  @override
  String get hypeContribute => 'Продвинуть шкалу';

  @override
  String get hypePushers => 'Кто толкает';

  @override
  String get hypeBeFirst => 'Пока никого. Будьте первым.';

  @override
  String get hypeContributor => 'Участник';

  @override
  String commonDueToYou(int amount) {
    return 'Вам причитается: $amount FCFA';
  }

  @override
  String get commonManualPayout => 'Выплату делает команда Pokou по запросу.';

  @override
  String get hypeStepTogetherTitle => 'Все толкают вместе';

  @override
  String get hypeStepTogetherBody =>
      'Каждый вклад двигает шкалу, и все видят взятие планки одновременно.';

  @override
  String get hypeStepPromiseTitle => 'Что вы обещаете';

  @override
  String get hypeStepPromiseBody =>
      'Видно до того, как кто-то заплатит. Это ваше обязательство при достижении цели.';

  @override
  String get hypeStepOneTitle => 'Только одна цель за раз';

  @override
  String get hypeStepOneBody =>
      'Две цели сразу заставят ваших сторонников конкурировать с самими собой.';

  @override
  String get commonTitle => 'Название';

  @override
  String get hypeTitleExample => 'Напр.: 100 000 и я пою';

  @override
  String get hypePromiseLabel => 'Что вы открываете при достижении цели';

  @override
  String get hypePromiseHint =>
      'Будьте конкретны: это то, что покупают ваши сторонники.';

  @override
  String get hypeGoalAmount => 'Цель в FCFA';

  @override
  String get commonDuration => 'Длительность';

  @override
  String get hypeLaunchAction => 'Запустить';

  @override
  String get hypeFieldsNeeded => 'Нужны название, обещание и цель.';

  @override
  String get hypeAlreadyRunning => 'У вас уже есть активная цель.';

  @override
  String get hypeContributeNote =>
      'Ваш вклад двигает шкалу и открывает контент. Он не возвращается.';

  @override
  String get commonAmount => 'Сумма';

  @override
  String hypeJoinForAmount(int amount) {
    return 'Участвовать — $amount FCFA';
  }

  @override
  String get hypePaymentPending =>
      'Шкала сдвинется сразу после подтверждения оплаты.';

  @override
  String get ceremonyWedding => 'Свадьба';

  @override
  String get ceremonyBaptism => 'Крестины';

  @override
  String get ceremonyFuneral => 'Похороны';

  @override
  String get ceremonyOther => 'Другое';

  @override
  String get ceremonyTitle => 'Сборы';

  @override
  String get ceremonySubtitle => 'Взносы без напоминаний';

  @override
  String get ceremonyNew => 'Новый сбор';

  @override
  String get ceremonyUnavailable => 'Сборы недоступны';

  @override
  String get ceremonyNone => 'Нет сборов';

  @override
  String get ceremonyNoneBody =>
      'Свадьба, крестины, похороны: создайте сбор, пригласите — каждый даст сколько может.';

  @override
  String ceremonyGoalHint(int amount) {
    return 'Ориентир: $amount FCFA';
  }

  @override
  String get ceremonyOne => 'Сбор';

  @override
  String get ceremonyNotFound => 'Сбор не найден';

  @override
  String get ceremonyMaybeClosed => 'Возможно, он закрыт.';

  @override
  String get ceremonyJoin => 'Внести';

  @override
  String get ceremonyClose => 'Закрыть сбор';

  @override
  String get ceremonyContributions => 'Взносы';

  @override
  String get ceremonyNobodyYet => 'Пока никто не внёс.';

  @override
  String get ceremonyAnonGift => 'Анонимный взнос';

  @override
  String get ceremonyContributor => 'Участник';

  @override
  String get ceremonyCollected => 'собрано';

  @override
  String get ceremonyYouOrganize => 'вы организуете';

  @override
  String get ceremonyNewSubtitle =>
      'Вы видите взносы. Pokou не напоминает тем, кто не дал.';

  @override
  String get ceremonyOccasion => 'Повод';

  @override
  String get ceremonyTitleExample => 'Напр.: Свадьба Косси и Амы';

  @override
  String get ceremonyFewWords => 'Несколько слов (необязательно)';

  @override
  String get ceremonyFewWordsHint => 'Дата, место, на что пойдут деньги.';

  @override
  String get ceremonyGoalOptional => 'Цель в FCFA (необязательно)';

  @override
  String get ceremonyGoalNote => 'Ориентир: сбор принимает и сверх него.';

  @override
  String get ceremonyCreate => 'Создать сбор';

  @override
  String get ceremonyNeedTitle => 'Дайте сбору название.';

  @override
  String ceremonyJoinTo(String title) {
    return 'Внести — $title';
  }

  @override
  String get ceremonyOtherAmount => 'Или другая сумма';

  @override
  String get ceremonyWordOptional => 'Пара слов (необязательно)';

  @override
  String get ceremonyWordHint => 'Что вы хотите им сказать';

  @override
  String get ceremonyAnonToggle => 'Внести анонимно';

  @override
  String get ceremonyAnonNote => 'Имя скрыто. Сумма остаётся в общем итоге.';

  @override
  String ceremonyJoinAmount(int amount) {
    return 'Внести — $amount FCFA';
  }

  @override
  String get ceremonyMinimum => 'Минимум — 100 FCFA.';

  @override
  String get ceremonyPaymentPending =>
      'Ваш взнос появится сразу после подтверждения оплаты.';

  @override
  String get vipSubtitle => 'Ваши подписчики, ваше пространство';

  @override
  String get vipDiscover => 'Обзор';

  @override
  String get vipMySubs => 'Мои подписки';

  @override
  String get vipMyRoom => 'Моя комната';

  @override
  String get vipNoRoomOpen => 'Нет открытых комнат';

  @override
  String get vipNoRoomOpenBody =>
      'Комнаты, которые открывают авторы, появятся здесь.';

  @override
  String get vipNoSub => 'Нет подписок';

  @override
  String get vipNoSubBody =>
      'Подпишитесь на комнату, чтобы видеть здесь всё, что публикует автор.';

  @override
  String get vipUnavailable => 'Комнаты недоступны';

  @override
  String get vipCreator => 'Автор';

  @override
  String vipUntil(String date) {
    return 'До $date';
  }

  @override
  String get vipPaymentPending =>
      'Комната откроется сразу после подтверждения оплаты.';

  @override
  String get vipRoom => 'Комната';

  @override
  String get vipNotFound => 'Комната не найдена';

  @override
  String get vipMaybeClosed => 'Возможно, она закрыта.';

  @override
  String get vipStepAllTitle => 'Всё, что публикуется здесь';

  @override
  String get vipStepAllBody =>
      'Вы сразу видите уже опубликованное и всё последующее.';

  @override
  String get vipStepDaysTitle => 'Тридцать дней';

  @override
  String get vipStepDaysBody =>
      'Доступ прекращается сам по истечении. Ничего не продлевается без вашего решения.';

  @override
  String get vipStepNoRenewTitle => 'Без автопродления';

  @override
  String get vipStepNoRenewBody =>
      'Pokou не хранит ваш способ оплаты. Чтобы продолжить, вы платите снова, один раз.';

  @override
  String vipSubscribeFor(int amount) {
    return 'Подписаться — $amount FCFA';
  }

  @override
  String get vipLockedTitle => 'Только для подписчиков';

  @override
  String get vipLockedBody =>
      'Остальная часть комнаты откроется после подтверждения оплаты.';

  @override
  String get vipNothingYet => 'Пока пусто';

  @override
  String get vipNothingYetBody => 'В этой комнате пока нет публикаций.';

  @override
  String get vipPosts => 'Публикации';

  @override
  String get vipRoomUnavailable => 'Комната недоступна';

  @override
  String get vipOpenYourRoom => 'Откройте свою комнату';

  @override
  String get vipOpenYourRoomBody =>
      'Подписчики платят один раз за тридцать дней и видят всё, что вы публикуете. Цену ставите вы.';

  @override
  String get vipOpenAction => 'Открыть мою комнату';

  @override
  String get vipPublish => 'Опубликовать';

  @override
  String get vipSeeMyRoom => 'Посмотреть мою комнату';

  @override
  String get vipOpen => 'Открыта';

  @override
  String get vipClosed => 'Закрыта';

  @override
  String get vipEarnings => 'Ваш доход';

  @override
  String vipCollected(int amount) {
    return 'Собрано $amount FCFA';
  }

  @override
  String get vipDueNote =>
      'Сумма, причитающаяся вам. Выплату делает команда Pokou по запросу.';

  @override
  String get vipEditRoom => 'Изменить комнату';

  @override
  String get vipPriceNote =>
      'Новая цена действует только для будущих подписок: каждый заплатил свою заранее.';

  @override
  String get vipRoomName => 'Название комнаты';

  @override
  String get vipRoomNameHint => 'Напр.: За кулисами';

  @override
  String get vipPitchLabel => 'Что там найдут подписчики';

  @override
  String get vipPitchNote =>
      'Видно до оплаты — именно это и убеждает подписаться.';

  @override
  String get vipPitchHint => 'Фото, анонсы, голосовые…';

  @override
  String get vipMonthlyPrice => 'Цена в месяц, FCFA';

  @override
  String get vipAcceptNew => 'Принимать новых подписчиков';

  @override
  String get vipAcceptNewNote =>
      'Текущие подписчики сохраняют доступ до конца срока.';

  @override
  String get vipFieldsNeeded => 'Нужны название, описание и цена.';

  @override
  String get vipPublishTitle => 'Опубликовать в моей комнате';

  @override
  String get vipPublishNote => 'Видно только вашим текущим подписчикам.';

  @override
  String get vipYourMessage => 'Ваше сообщение';

  @override
  String get vipShareHint => 'Чем вы хотите поделиться';

  @override
  String vipEarningsSummary(int count, int amount) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count подписки',
      many: '$count подписок',
      few: '$count подписки',
      one: '$count подписка',
    );
    return '$_temp0 • собрано $amount FCFA';
  }

  @override
  String get datesUnavailable => 'Встречи недоступны';

  @override
  String get datesNone => 'Встреч не запланировано';

  @override
  String get datesNoneBody =>
      'После комнаты предложите место. Вы платите заранее, а деньги уходят только когда подтвердите оба.';

  @override
  String get datesNotNow => 'Сейчас это невозможно.';

  @override
  String get datesCancelTitle => 'Отменить встречу?';

  @override
  String get datesCancelFree => 'До встречи больше 24 ч: вам вернут всю сумму.';

  @override
  String get datesCancelLate =>
      'Осталось меньше 24 ч. Заведение уже забронировало — оплата остаётся ему.';

  @override
  String get datesKeep => 'Оставить';

  @override
  String get datesCancelAction => 'Отменить встречу';

  @override
  String get datesAwaitingPayment => 'Ожидает оплаты';

  @override
  String get datesPaidToConfirm => 'Оплачено — подтвердить';

  @override
  String get datesDone => 'Завершено';

  @override
  String get datesRefunded => 'Возвращено';

  @override
  String get datesNoShow => 'Неявка отмечена';

  @override
  String get datesCancelled => 'Отменено';

  @override
  String get datesOne => 'Встреча';

  @override
  String datesWithPeer(String venue, String name) {
    return '$venue • с $name';
  }

  @override
  String get datesYourMatch => 'вашей парой';

  @override
  String get datesWentWell => 'Всё прошло хорошо';

  @override
  String get datesYouConfirmed =>
      'Вы подтвердили. Ждём подтверждения второй стороны.';

  @override
  String get datesNoShowAction => 'Не пришёл';

  @override
  String get datesVoucher => 'Ваш ваучер — предъявите на месте';

  @override
  String get datesPickBoth => 'Выберите формулу и время.';

  @override
  String get datesVoucherPending =>
      'Ваучер выдадут сразу после подтверждения оплаты.';

  @override
  String get datesBookingFailed => 'Бронирование не прошло.';

  @override
  String get datesWhereTo => 'Куда идёте?';

  @override
  String get datesStepPayTitle => 'Вы платите заранее, ничего не выплачивается';

  @override
  String get datesStepPayBody =>
      'Деньги заморожены. Они уйдут заведению, только если подтвердите оба.';

  @override
  String get datesStepCancelTitle => 'Свободная отмена более чем за 24 ч';

  @override
  String get datesStepCancelBody =>
      'Полный возврат. Меньше — заведение уже забронировало и оставляет оплату себе.';

  @override
  String get datesStepNoShowTitle => 'Если второй не придёт';

  @override
  String get datesStepNoShowBody =>
      'Половина возвращается вам. Приложение ничего не берёт за сорванную встречу.';

  @override
  String get datesThePackage => 'Формула';

  @override
  String get datesPacksUnavailable => 'Формулы сейчас недоступны.';

  @override
  String get datesNoPackNearby => 'Рядом с вами пока нет формул.';

  @override
  String get datesWhen => 'Когда?';

  @override
  String get datesPickWhen => 'Выбрать дату и время';

  @override
  String get datesBook => 'Забронировать';

  @override
  String datesBookAmount(int amount) {
    return 'Забронировать — $amount FCFA';
  }

  @override
  String get roomNeedMic =>
      'Без микрофона остаются только стикеры — комната голосовая.';

  @override
  String get roomVoiceFailed => 'Голосовое не отправилось.';

  @override
  String get roomBothYes => 'Поехали. Теперь можно предложить встречу.';

  @override
  String get roomWaitingOther =>
      'Записано. Ждём ответа до конца обратного отсчёта.';

  @override
  String get roomExtendPending =>
      'Ещё десять минут сразу после подтверждения оплаты.';

  @override
  String get roomTitle => 'Прихожая';

  @override
  String get roomNotFound => 'Комната не найдена';

  @override
  String get roomMaybeClosed => 'Возможно, она закрылась.';

  @override
  String get roomVoiceOnly => 'Только голос и стикеры';

  @override
  String get roomTimeUp => 'Время вышло.';

  @override
  String roomTimeLeft(String clock) {
    return 'Осталось $clock, чтобы решить вместе';
  }

  @override
  String get roomSaySomething => 'Скажите что-нибудь';

  @override
  String get roomNoTextBody =>
      'Здесь нет текста: голосовое или стикер. Именно это отличает живого человека от скопированного сообщения.';

  @override
  String get roomVoice => 'Голос';

  @override
  String get roomWaitingReply => 'Ждём ответа';

  @override
  String roomExtendFor(int amount) {
    return 'Ещё десять минут — $amount FCFA';
  }

  @override
  String get roomBothSaidYes => 'Вы оба сказали да.';

  @override
  String get roomSaved => 'Пара сохранена. Можно предложить встречу.';

  @override
  String get roomClosedNoAnswer => 'Комната закрылась без ответа.';

  @override
  String get roomSuggestDate => 'Предложить встречу';

  @override
  String get safetyCheckin => 'Всё хорошо?';

  @override
  String get safetyCheckinBody =>
      'Если не ответите за пять минут, ваш круг безопасности получит оповещение с вашей геопозицией.';

  @override
  String get safetyAllGood => 'Да, всё хорошо';

  @override
  String get safetyCircleAlerted => 'Ваш круг оповещён.';

  @override
  String get safetyNoCircle =>
      'Тревога записана. Добавьте близких, чтобы в следующий раз их оповестили.';

  @override
  String get safetyWhoToAlert => 'Кого оповещать?';

  @override
  String get safetyWhoToAlertBody =>
      'Эти люди получат вашу геопозицию в реальном времени при тревоге.';

  @override
  String get safetyTitle => 'Безопасность';

  @override
  String get safetySubtitle => 'Кого оповестят, если что-то пойдёт не так';

  @override
  String get safetyQuietAlert => 'Тихая тревога';

  @override
  String get safetyQuietAlertBody =>
      'Оповещает ваш круг с геопозицией. На экране телефона ничего не появляется.';

  @override
  String get safetyTrigger => 'Поднять тревогу';

  @override
  String get safetyMyCircle => 'Мой круг';

  @override
  String get safetyThreeEnough => 'Трёх человек достаточно';

  @override
  String get safetyNobodyYet =>
      'Пока никого. Без круга тревога записывается, но никого не оповещает.';

  @override
  String get safetyAddSomeone => 'Добавить человека';

  @override
  String get wingmanTitle => 'Мнение друзей';

  @override
  String get wingmanAnon => 'Ваше мнение анонимно';

  @override
  String get wingmanUnavailable => 'Запросы недоступны';

  @override
  String get wingmanNothing => 'Нечего оценивать';

  @override
  String get wingmanNothingBody =>
      'Когда друг спросит ваше мнение о профиле, он появится здесь.';

  @override
  String wingmanAsksYou(String name) {
    return '$name спрашивает ваше мнение';
  }

  @override
  String get wingmanMeh => 'Так себе';

  @override
  String get wingmanWorthIt => 'Стоит того';

  @override
  String get wingmanPrivacy =>
      'Ваш друг увидит лишь одобрение группы, но не кто что сказал.';

  @override
  String get marketLocationOff => 'Службы геолокации отключены.';

  @override
  String get marketGpsDenied => 'Доступ к GPS запрещён.';

  @override
  String get marketGpsApplied => 'GPS-позиция применена.';

  @override
  String get marketGpsFailed => 'Не удалось получить местоположение.';

  @override
  String get marketYourArea => 'Ваш район';

  @override
  String get marketCityOrArea => 'Город или район';

  @override
  String get marketLocationCleared => 'Геолокация отключена.';

  @override
  String get marketUseGps => 'Использовать мою GPS-позицию';

  @override
  String get marketApply => 'Применить';

  @override
  String marketRemoveProduct(String name) {
    return 'Убрать «$name»?';
  }

  @override
  String get marketProductUnavailable => 'Товар недоступен.';

  @override
  String get marketPaymentUnavailable => 'Оплата Mobile Money недоступна.';

  @override
  String get marketCheckoutUnreachable => 'Оплата Mobile Money недоступна.';

  @override
  String get marketBoostDone => 'Оплачено: объявление продвигается.';

  @override
  String get marketBoostPending => 'Оплата продвижения ожидается.';

  @override
  String get marketBoostFailed => 'Сейчас продвинуть нельзя.';

  @override
  String get marketTitle => 'Assimé';

  @override
  String get marketBecomeSeller => 'Стать проверенным продавцом';

  @override
  String get marketAddProduct => 'Добавить товар';

  @override
  String get marketAroundYou => 'Рядом с вами';

  @override
  String get marketMyGps => 'Моя GPS-позиция';

  @override
  String get marketPickArea => 'Выбрать район';

  @override
  String get marketNearYou => 'Товары рядом';

  @override
  String get marketUnavailable => 'Маркет недоступен.';

  @override
  String get marketNoProduct => 'Товаров пока нет.';

  @override
  String get marketNoMatch => 'Ничего не найдено по этому запросу.';

  @override
  String get marketAllShown => 'Показаны все товары';

  @override
  String get marketMyCatalogue => 'Мой каталог';

  @override
  String get marketSwipeCatalogue => 'Проведите, чтобы увидеть все товары';

  @override
  String get marketCatalogueEmpty => 'Ваш каталог пуст';

  @override
  String get marketCatalogueEmptyBody =>
      'Добавьте первый товар, чтобы начать продавать!';

  @override
  String get marketBoosted => 'Спонсорское';

  @override
  String get vitrineSeeProduct => 'Открыть товар';

  @override
  String get vitrineHint => 'Коснитесь товара, чтобы открыть его';

  @override
  String get vitrineTitle => 'Витрина Маркета';

  @override
  String get versesMorning => 'Утренний стих';

  @override
  String get versesEvening => 'Вечерний стих';

  @override
  String get versesChannel => 'Стихи дня';

  @override
  String get versesChannelDesc => 'Стихи в 6:00 и 18:00';

  @override
  String get versesSchedule => 'Каждый день в 6:00 и 18:00';

  @override
  String get versesThisMorning => 'Сегодня утром';

  @override
  String get versesThisEvening => 'Сегодня вечером';

  @override
  String get versesBibleTitle => 'Библейские стихи';

  @override
  String get versesQuranTitle => 'Аяты Корана';

  @override
  String get versesShare => 'Поделиться';

  @override
  String get versesOfflineHint =>
      'Стихи приходят даже без интернета: они уже на вашем телефоне.';

  @override
  String get marketBoosted48h => 'Спонсорское';

  @override
  String get marketBoost => 'Продвинуть';

  @override
  String get marketRemove => 'Убрать';

  @override
  String get marketGpsSaved => 'GPS-позиция сохранена.';

  @override
  String get marketNameAndPrice => 'Нужны название и цена.';

  @override
  String get marketEditProduct => 'Изменить товар';

  @override
  String get marketMainPhoto => 'Главное фото';

  @override
  String get marketOtherPhotos => 'Другие фото';

  @override
  String get marketDescription => 'Описание';

  @override
  String get marketCurrency => 'Валюта';

  @override
  String get marketCategory => 'Категория';

  @override
  String get marketPickCategory => 'Выберите категорию';

  @override
  String get marketSpecifyCategory => 'Уточните категорию';

  @override
  String marketGpsCoords(String lat, String lon) {
    return 'Координаты GPS: $lat, $lon';
  }

  @override
  String get marketUploadingPhoto => 'Загрузка фото…';

  @override
  String get marketAddPhoto => 'Добавить фото';

  @override
  String get groupEditName => 'Изменить название';

  @override
  String get groupAddPhoto => 'Добавить фото';

  @override
  String get groupChangePhoto => 'Изменить фото';

  @override
  String get groupRemovePhoto => 'Убрать фото';

  @override
  String get groupNoLink => 'Нет активной ссылки';

  @override
  String get groupLinkActive => 'Ссылка активна';

  @override
  String get groupCreator => 'Создатель';

  @override
  String get groupAdmin => 'Администратор';

  @override
  String get groupAddMembers => 'Добавить участников';

  @override
  String get groupLeave => 'Покинуть группу';

  @override
  String get groupName => 'Название группы';

  @override
  String get groupCopyLink => 'Скопировать ссылку';

  @override
  String get groupRegenLink => 'Пересоздать ссылку';

  @override
  String get groupDisableLink => 'Отключить ссылку';

  @override
  String get groupLinkCopied => 'Ссылка скопирована.';

  @override
  String get groupLinkDisabled => 'Ссылка отключена.';

  @override
  String get groupAllContactsIn => 'Все ваши контакты Pokou уже в этой группе.';

  @override
  String get groupAddToGroup => 'Добавить в группу';

  @override
  String groupMembersAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Добавлено $count участника.',
      many: 'Добавлено $count участников.',
      few: 'Добавлено $count участника.',
      one: 'Добавлен $count участник.',
    );
    return '$_temp0';
  }

  @override
  String get groupLeaveTitle => 'Покинуть группу?';

  @override
  String groupLeaveBody(String name) {
    return 'Вы перестанете получать сообщения из «$name».';
  }

  @override
  String get groupLeaveAction => 'Выйти';

  @override
  String get groupNoMessage => 'Сообщений нет. Начните разговор.';

  @override
  String get groupNotEncryptedNotice =>
      'Сквозное шифрование: читать могут только участники.';

  @override
  String get botLabel => 'Бот';

  @override
  String get botConversationNotice =>
      'Вы пишете боту компании. Эти сообщения не защищены сквозным шифрованием: компания читает то, что вы отправляете.';

  @override
  String get groupAdminsOnly => 'Только администраторы';

  @override
  String get groupCallOngoing => 'Идёт звонок';

  @override
  String get communityEdit => 'Изменить сообщество';

  @override
  String get commonName => 'Название';

  @override
  String get communityEditFailed => 'Не удалось изменить.';

  @override
  String get communityAddGroup => 'Добавить группу';

  @override
  String get communityNewGroup => 'Создать новую группу';

  @override
  String get communityAttachGroup => 'Прикрепить существующую группу';

  @override
  String communityDetachTitle(String name) {
    return 'Открепить «$name»?';
  }

  @override
  String get communityDetachBody =>
      'Группа покидает сообщество, но продолжает существовать: её чат и участники не меняются.';

  @override
  String get communityDetach => 'Открепить';

  @override
  String get communityDetachFailed => 'Не удалось открепить группу.';

  @override
  String get communityLinkNote =>
      'Обладатель ссылки вступает в сообщество и его группу «Объявления» — остальные группы добавляются по одной.';

  @override
  String get communityActionFailed => 'Не получилось.';

  @override
  String get communityLeaveTitle => 'Покинуть сообщество?';

  @override
  String get communityLeaveBody =>
      'Вы перестанете получать её объявления. Группы, куда вы вступили, останутся вашими.';

  @override
  String get communityLeave => 'Покинуть сообщество';

  @override
  String get communityLeaveFailed => 'Не удалось покинуть сообщество.';

  @override
  String get communityOne => 'Сообщество';

  @override
  String get communityUnavailable =>
      'Сообщество недоступно — проверьте соединение.';

  @override
  String get communityGroups => 'ГРУППЫ';

  @override
  String get communityAnnouncements =>
      'Объявления · только для администраторов';

  @override
  String get communityOnlyAdminGroups =>
      'В сообщество могут войти только группы, которыми вы управляете.';

  @override
  String get channelPostsUnavailable => 'Публикации недоступны.';

  @override
  String get channelReactionFailed => 'Реакция не сохранена.';

  @override
  String get channelPostFailed => 'Не удалось опубликовать.';

  @override
  String get channelEditPost => 'Изменить публикацию';

  @override
  String get channelEditTooOld =>
      'Изменить нельзя — публикация слишком старая.';

  @override
  String get channelDeletePost => 'Удалить публикацию?';

  @override
  String get channelDeleteBody => 'Она исчезнет у всех подписчиков.';

  @override
  String get channelDeleteFailed => 'Не удалось удалить.';

  @override
  String get channelLinkCopied => 'Ссылка на канал скопирована.';

  @override
  String get channelLinkUnavailable => 'Ссылка недоступна.';

  @override
  String get channelEdit => 'Изменить канал';

  @override
  String get channelPublish => 'Опубликовать';

  @override
  String channelFollowers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count подписчика',
      many: '$count подписчиков',
      few: '$count подписчика',
      one: '$count подписчик',
    );
    return '$_temp0';
  }

  @override
  String get channelFollowing => 'Подписан';

  @override
  String get channelEdited => '· изменено';

  @override
  String get channelImageFailed => 'Изображение не отправлено.';

  @override
  String get channelNewPost => 'Новая публикация';

  @override
  String get channelPostHint => 'Ваше объявление…';

  @override
  String pollAnswerN(int index) {
    return 'Ответ $index';
  }

  @override
  String get pollAddAnswer => 'Добавить ответ';

  @override
  String get pollMultiple => 'Можно несколько ответов';

  @override
  String get pollAddImage => 'Добавить изображение';

  @override
  String get pollRemove => 'Убрать опрос';

  @override
  String get pollOne => 'Опрос';

  @override
  String get pollQuestion => 'Ваш вопрос';

  @override
  String get commonSending => 'Отправка…';

  @override
  String channelPosts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count публикации',
      many: '$count публикаций',
      few: '$count публикации',
      one: '$count публикация',
    );
    return '$_temp0';
  }

  @override
  String get lockChooseCode => 'Выберите код';

  @override
  String get lockCodeRule =>
      'От 4 до 8 цифр. Код никогда не покидает это устройство и не может быть восстановлен — если вы его забудете, блокировка снимается подтверждением номера телефона.';

  @override
  String get lockCode => 'Код';

  @override
  String get lockConfirmCode => 'Подтвердите код';

  @override
  String get lockTooShort => 'Код должен содержать не менее 4 цифр.';

  @override
  String get lockMismatch => 'Коды не совпадают.';

  @override
  String get lockCurrentCode => 'Текущий код';

  @override
  String get lockValidate => 'Подтвердить';

  @override
  String get lockEnabledToast => 'Блокировка включена.';

  @override
  String get lockSaveFailed => 'Не удалось сохранить код.';

  @override
  String get lockEnterCurrent => 'Введите текущий код';

  @override
  String get lockWrongCode => 'Неверный код.';

  @override
  String get lockCodeChanged => 'Код изменён.';

  @override
  String get lockEnterToDisable => 'Введите код, чтобы отключить';

  @override
  String get lockDisabledToast => 'Блокировка отключена.';

  @override
  String get lockTitle => 'Блокировка приложения';

  @override
  String get lockByCode => 'Блокировать кодом';

  @override
  String get lockOn => 'Включено';

  @override
  String get lockOff => 'Выключено';

  @override
  String get lockChangeCode => 'Изменить код';

  @override
  String get lockFootnoteKeystore =>
      'Pokou запрашивает код при каждом возврате на передний план. Код хранится в защищённом хранилище системы (Keystore) и не отправляется на сервер: он защищает экран, а не данные на самом устройстве.';

  @override
  String get lockFootnoteBiometrics =>
      'Разблокировка по отпечатку пока недоступна — она требует изменения конфигурации Android (FlutterFragmentActivity и разрешение USE_BIOMETRIC).';

  @override
  String get lockScreenTitle => 'Pokou заблокирован';

  @override
  String get lockEnterToContinue => 'Введите код, чтобы продолжить.';

  @override
  String get lockUnlock => 'Разблокировать';

  @override
  String get lockForgotQuestion => 'Забыли код?';

  @override
  String get lockSendFailed => 'Не удалось отправить — проверьте соединение.';

  @override
  String get lockRemovedToast =>
      'Блокировка снята. Новый код можно задать в профиле.';

  @override
  String get lockVerifyFailed => 'Не удалось проверить — проверьте соединение.';

  @override
  String get lockLogoutQuestion => 'Выйти из аккаунта?';

  @override
  String get lockLogoutBody =>
      'Используйте это, если у вас больше нет доступа к этому номеру. Переписки останутся на сервере, но для повторного входа понадобится доступный номер.';

  @override
  String get lockLogout => 'Выйти';

  @override
  String get lockForgotTitle => 'Забытый код';

  @override
  String get lockNoPhoneOnDevice =>
      'Не удалось найти ваш номер на этом устройстве.';

  @override
  String lockEnterSentCode(String phone) {
    return 'Введите код, отправленный на $phone по SMS и в WhatsApp.';
  }

  @override
  String lockForgotExplain(String phone) {
    return 'Код блокировки хранится только на этом устройстве и не может быть восстановлен. Чтобы снять блокировку, подтвердите свой номер $phone.';
  }

  @override
  String get lockLift => 'Снять блокировку';

  @override
  String get lockSendCode => 'Отправить код';

  @override
  String get lockResendCode => 'Отправить код ещё раз';

  @override
  String get lockNoAccessToNumber => 'У меня больше нет доступа к этому номеру';

  @override
  String get notifInApp => 'В приложении';

  @override
  String get notifMessages => 'Сообщения';

  @override
  String get notifMessagesSub => 'Личные переписки';

  @override
  String get notifMessagesSemantic => 'Уведомления о сообщениях';

  @override
  String get notifGroups => 'Группы';

  @override
  String get notifGroupsSub => 'Групповые переписки';

  @override
  String get notifGroupsSemantic => 'Уведомления о группах';

  @override
  String get notifCallsSub => 'Входящие аудио- и видеозвонки';

  @override
  String get notifCallsSemantic => 'Уведомления о звонках';

  @override
  String get notifSound => 'Звук и вибрация';

  @override
  String get notifSoundSemantic => 'Звук уведомлений';

  @override
  String get notifCallsFootnote =>
      'Отключение звонков здесь убирает только баннер, который показывается при открытом Pokou: входящий звонок по-прежнему звонит на весь экран, иначе вы пропускали бы звонки, не зная об этом.';

  @override
  String get notifSystem => 'Система';

  @override
  String get notifWebEnable => 'Включить уведомления браузера';

  @override
  String get notifWebEnableSub =>
      'Разрешить этому браузеру получать уведомления Pokou.';

  @override
  String get notifWebEnabled => 'Уведомления браузера включены.';

  @override
  String get notifWebEnableFailed =>
      'Не удалось включить уведомления. Проверьте настройки сайта в браузере.';

  @override
  String get notifAndroidSettings => 'Настройки Android';

  @override
  String get notifAndroidSettingsSub => 'Разрешение, каналы, звук по каналам';

  @override
  String get notifSystemFootnote =>
      'Когда Pokou закрыт, полученные уведомления показывает сам Android, не обращаясь к приложению: изменить их можно только в системных настройках выше.';

  @override
  String get devicesRemoveTitle => 'Убрать это устройство?';

  @override
  String get devicesRemoveCurrentBody =>
      'Это устройство перестанет получать уведомления, пока вы снова не откроете Pokou.';

  @override
  String get devicesRemoveOtherBody =>
      'Это устройство перестанет получать уведомления. Оно останется в аккаунте до следующего выхода.';

  @override
  String get devicesRemove => 'Убрать';

  @override
  String get devicesRemoveFailed => 'Не удалось убрать это устройство.';

  @override
  String get devicesTitle => 'Подключённые устройства';

  @override
  String get devicesUnavailable =>
      'Список недоступен — проверьте соединение и потяните, чтобы обновить.';

  @override
  String get devicesEmpty =>
      'Нет устройств, зарегистрированных для уведомлений. Они включаются при первом открытии Pokou на устройстве.';

  @override
  String get devicesThisDevice => ' · это устройство';

  @override
  String devicesLastSeen(String date, String hint) {
    return 'Активно $date · …$hint';
  }

  @override
  String get devicesFootnote =>
      'Устройство появляется здесь, как только регистрируется для push-уведомлений. Его удаление отключает уведомления; сессию это не закрывает — она истекает сама.';

  @override
  String get devicesBrowser => 'Браузер';

  @override
  String devicesTodayAt(String time) {
    return 'сегодня в $time';
  }

  @override
  String get storageNoCachedMedia => 'Нет медиа в кэше.';

  @override
  String storageFilesCleared(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count файла удалено из кэша.',
      many: '$count файлов удалено из кэша.',
      few: '$count файла удалены из кэша.',
      one: '$count файл удалён из кэша.',
    );
    return '$_temp0';
  }

  @override
  String get storageTitle => 'Хранилище и данные';

  @override
  String get storageCachedMedia => 'Медиа в кэше';

  @override
  String get storageMediaLabel => 'Фото, видео и голосовые сообщения';

  @override
  String get storageComputing => 'Подсчёт…';

  @override
  String get storageNoFile => 'Нет файлов';

  @override
  String storageFileCount(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count файла',
      many: '$count файлов',
      few: '$count файла',
      one: '$count файл',
    );
    return '$_temp0 · $size';
  }

  @override
  String get storageClearCache => 'Очистить кэш';

  @override
  String get storageClearFootnote =>
      'Очищенные файлы скачиваются заново по требованию, когда вы снова открываете переписку: ничего не теряется, только освобождается место.';

  @override
  String get storageMobileData => 'Мобильные данные';

  @override
  String get storageDataSaver => 'Экономия трафика';

  @override
  String get storageDataSaverSub => 'Не загружать медиа автоматически';

  @override
  String get storageDataSaverFootnote =>
      'Когда включено, полученные фото и видео скачиваются только после нажатия, а отправляемые фото сжимаются сильнее.';

  @override
  String get profileAvatarFailed => 'Не удалось обновить фото профиля.';

  @override
  String get profileChooseMonitor => 'Выберите монитор';

  @override
  String get profileBabaMessaging => 'Чат Baba';

  @override
  String profileMonitorAlerts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Оповещения от $count монитора',
      many: 'Оповещения от $count мониторов',
      few: 'Оповещения от $count мониторов',
      one: 'Оповещения от $count монитора',
    );
    return '$_temp0';
  }

  @override
  String get profileBabaAssistant => 'Ассистент Baba';

  @override
  String get profileShieldModeBody =>
      'Удерживает звонки и приглушает неприоритетные переписки, пока вы сосредоточены. Контакты с метками «Business», «Клиент», «Поставщик» или «Босс» проходят всегда.';

  @override
  String get contactConnectFailed => 'Не удалось подключиться.';

  @override
  String get contactCallFailed => 'Сейчас нельзя позвонить.';

  @override
  String contactBlockTitle(String name) {
    return 'Заблокировать $name?';
  }

  @override
  String get contactBlockBody =>
      'Этот человек больше не сможет писать вам и звонить. Он об этом не узнает.';

  @override
  String get contactActionFailed => 'Сейчас действие недоступно.';

  @override
  String get contactSavedToast => 'Контакт сохранён';

  @override
  String get contactCall => 'Звонок';

  @override
  String get contactSharedTitle => 'Общие материалы';

  @override
  String get contactSharedMedia => 'Медиа';

  @override
  String get contactSharedDocuments => 'Документы';

  @override
  String get contactSharedLinks => 'Ссылки';

  @override
  String get contactNoMedia => 'Фото и видео не пересылались.';

  @override
  String get contactNoDocuments => 'Документы не пересылались.';

  @override
  String get contactNoLinks => 'Ссылки не пересылались.';

  @override
  String contactCommonGroups(int count) {
    return 'Общие группы ($count)';
  }

  @override
  String contactCatalog(int count) {
    return 'Каталог ($count)';
  }

  @override
  String contactUnblockName(String name) {
    return 'Разблокировать $name';
  }

  @override
  String contactBlockName(String name) {
    return 'Заблокировать $name';
  }

  @override
  String get contactUnblockHint =>
      'Этот человек снова сможет писать вам и звонить.';

  @override
  String get contactBlockHint =>
      'Он больше не сможет писать вам и звонить и не узнает об этом.';

  @override
  String get adNeedTitleBody => 'Укажите заголовок и текст объявления.';

  @override
  String get adSendFailed => 'Не удалось отправить запрос.';

  @override
  String get adCreateTitle => 'Создать рекламу';

  @override
  String get adWhoSeesTitle => 'Кто её увидит';

  @override
  String get adWhoSeesBody =>
      'Все пользователи Pokou Messenger во вкладке «Рынок» или между двумя статусами — на ваш выбор.';

  @override
  String get adReviewTitle => 'Проверка перед показом';

  @override
  String get adReviewBody =>
      'Наша команда читает каждую кампанию перед запуском. Рассчитывайте на несколько часов.';

  @override
  String get adCountdownTitle => 'Отсчёт начинается с одобрения';

  @override
  String get adCountdownBody =>
      'Дни показа начинаются после принятия кампании, а не в момент оплаты.';

  @override
  String get adRefundTitle => 'Отклонена? Деньги вернутся';

  @override
  String get adRefundBody =>
      'Если кампанию нельзя показать, свяжитесь с нами: сумма будет возвращена.';

  @override
  String get adTitleHint => 'Напр.: цемент CIMTOGO со скидкой';

  @override
  String get adBodyHint => 'Что вы предлагаете и как с вами связаться.';

  @override
  String get adMediaLabel => 'Фото или видео (необязательно)';

  @override
  String get adMediaHint =>
      'Видео не длиннее 30 секунд. Без изображения показывается только текст.';

  @override
  String get adVideo30s => 'Видео 30 с';

  @override
  String get adPlacement => 'Размещение';

  @override
  String get adPlacementMarket => 'Вкладка «Рынок»';

  @override
  String get adPlacementStatus => 'Между статусами';

  @override
  String get adDuration => 'Длительность';

  @override
  String get adOneWeek => '1 неделя';

  @override
  String get adTwoWeeks => '2 недели';

  @override
  String get adOneMonth => '1 месяц';

  @override
  String get adPayCaption => 'Оплата через Mobile Money';

  @override
  String get adPayAction => 'Оплатить и отправить';

  @override
  String productInterestedMessage(String name, String price, String currency) {
    return 'Здравствуйте, меня интересует ваш товар $name за $price $currency. Он в наличии?';
  }

  @override
  String get productWriteFailed => 'Сейчас нельзя написать продавцу.';

  @override
  String get productCallFirstWrite => 'Позвонить нельзя — сначала напишите.';

  @override
  String get productRateSeller => 'Оценить продавца';

  @override
  String get productEditReview => 'Изменить мой отзыв';

  @override
  String get productReviewScope =>
      'Отзыв касается ПРОДАВЦА, а не товара: важно доверие к человеку, и оно сохраняется, даже если товар исчезнет из каталога.';

  @override
  String get productReviewHint => 'Ваш комментарий (необязательно)';

  @override
  String get productDeleteReview => 'Удалить мой отзыв';

  @override
  String get productReviewFailed => 'Отзыв не сохранён.';

  @override
  String get productTitle => 'Товар';

  @override
  String get productOpening => 'Открывается…';

  @override
  String get productDiscuss => 'Написать';

  @override
  String get productCallAction => 'Позвонить';

  @override
  String get productReviews => 'Отзывы';

  @override
  String get productNoReviewYet => 'Пока нет отзывов';

  @override
  String productRatingSummary(String rating, int reviews) {
    String _temp0 = intl.Intl.pluralLogic(
      reviews,
      locale: localeName,
      other: '$reviews отзыва',
      many: '$reviews отзывов',
      few: '$reviews отзыва',
      one: '$reviews отзыв',
    );
    return '$rating ★ · $_temp0';
  }

  @override
  String productCountSuffix(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count товара',
      many: '$count товаров',
      few: '$count товара',
      one: '$count товар',
    );
    return ' · $_temp0';
  }

  @override
  String get productCertified => 'Аккаунт проверен командой Pokou.';

  @override
  String get productReviewMine => 'Вы';

  @override
  String get verifNeedDocument => 'Добавьте фотографию удостоверения личности.';

  @override
  String get verifTitle => 'Стать проверенным продавцом';

  @override
  String get verifBadgeTitle => 'Синий значок на ваших объявлениях';

  @override
  String get verifBadgeBody =>
      'Покупатели видят, что вашу личность проверила наша команда.';

  @override
  String get verifWhyTitle => 'Почему это решает всё';

  @override
  String get verifWhyBody =>
      'Покупатель охотнее отправит деньги через Mobile Money человеку с подтверждённой личностью, чем незнакомцу.';

  @override
  String get verifNeedTitle => 'Что нужно предоставить';

  @override
  String get verifNeedBody =>
      'Чёткое фото удостоверения, паспорта или прав. Имя должно быть читаемым.';

  @override
  String get verifUseTitle => 'Что мы с этим делаем';

  @override
  String get verifUseBody =>
      'Её читает только наша команда для проверки; она никогда не появляется в вашем профиле и не показывается покупателям.';

  @override
  String get verifOneYearTitle => 'Действует один год';

  @override
  String get verifOneYearBody =>
      'Значок действует двенадцать месяцев. На рассмотрение уйдёт несколько дней.';

  @override
  String get verifDocumentLabel => 'Ваше удостоверение личности';

  @override
  String get verifPayCaption => 'Оплата через Mobile Money · 1 год';

  @override
  String get verifChoosePhoto => 'Выбрать фото';

  @override
  String get verifChange => 'Изменить';

  @override
  String get marketRemoveBody =>
      'Объявление исчезает с рынка. Переписки о нём остаются читаемыми, а покупатели, уже получившие его, сохраняют свою историю.';

  @override
  String get marketRemoveFailed => 'Не удалось снять объявление.';

  @override
  String get marketImageFailed =>
      'Изображение не отправлено — попробуйте ещё раз.';

  @override
  String get marketMainPhotoHint => 'Именно она представляет товар в списке.';

  @override
  String get marketName => 'Название';

  @override
  String get marketPrice => 'Цена';

  @override
  String get marketNoReviewYet => 'пока нет отзывов';

  @override
  String get marketSearchHint => 'Найти товар…';

  @override
  String get callLogEmpty => 'Пока нет звонков.';

  @override
  String get callLogUnknownUser => 'Пользователь';

  @override
  String get callStatusMissed => 'Пропущен';

  @override
  String get callStatusNoAnswer => 'Без ответа';

  @override
  String get callStatusDeclined => 'Отклонён';

  @override
  String get callStatusReceived => 'Принят';

  @override
  String get callStatusEnded => 'Завершён';

  @override
  String get callStatusOngoing => 'Идёт';

  @override
  String get callStatusOutgoing => 'Исходящий';

  @override
  String get callVideoTitle => 'Видеозвонок';

  @override
  String get callAudioTitle => 'Аудиозвонок';

  @override
  String callRedialQuestion(String name) {
    return 'Перезвонить $name?';
  }

  @override
  String get callJoinFailed => 'Не удалось подключиться к звонку.';

  @override
  String get callNobodyToAdd => 'Больше некого добавить.';

  @override
  String get callAddToCall => 'Добавить к звонку';

  @override
  String get callAdd => 'Добавить';

  @override
  String get callAddFailed => 'Не удалось добавить участника.';

  @override
  String get callReactionFailed => 'Не удалось отправить реакцию.';

  @override
  String get callLeaveConfirmTitle => 'Выйти из звонка?';

  @override
  String get callLeaveConfirmBody =>
      'Остальные участники могут продолжать разговор. Можно закрыть этот экран, не завершая звонок, и вернуться через панель звонка.';

  @override
  String get callYou => 'Вы';

  @override
  String get callContact => 'Контакт';

  @override
  String get callConnecting => 'Подключение к звонку…';

  @override
  String get callPreparing => 'Звонок подготавливается';

  @override
  String get callWaiting => 'Ожидание…';

  @override
  String get callJoinImpossible => 'Не удалось присоединиться к звонку.';

  @override
  String get callEncryptedJoinFailed =>
      'Не удалось открыть этот зашифрованный звонок на этом телефоне. Звонящий уведомлён.';

  @override
  String get callIncoming => 'Входящий звонок';

  @override
  String callIncomingFrom(String name) {
    return '$name звонит вам';
  }

  @override
  String get callIncomingGroup => 'Входящий групповой звонок';

  @override
  String get streakSubtitle =>
      'Пропущенный день — несколько минут, чтобы его наверстать';

  @override
  String get streakUnavailable => 'Серии недоступны';

  @override
  String get streakCheckConnection =>
      'Проверьте соединение и попробуйте снова.';

  @override
  String get streakEmptyTitle => 'Пока нет серий';

  @override
  String get streakEmptyBody =>
      'Обменивайтесь сообщением каждый день с одним и тем же человеком: серия начинается с первого обмена.';

  @override
  String get streakToRescue => 'Спасти сейчас';

  @override
  String get streakToRescueSub =>
      'После истечения срока серия начинается с нуля';

  @override
  String get streakMine => 'Мои серии';

  @override
  String get streakRunning => 'Идут';

  @override
  String streakRecord(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days дня',
      many: '$days дней',
      few: '$days дня',
      one: '$days день',
    );
    return 'Рекорд: $_temp0';
  }

  @override
  String get streakLongest => 'Ваша самая длинная серия';

  @override
  String get streakRestorePending =>
      'Ваша серия возобновится, как только подтвердится оплата.';

  @override
  String get streakDeadlinePassed => 'Возможно, срок уже прошёл.';

  @override
  String streakBroken(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Серия из $days дней прервана',
      many: 'Серия из $days дней прервана',
      few: 'Серия из $days дней прервана',
      one: 'Серия из $days дня прервана',
    );
    return '$_temp0';
  }

  @override
  String get streakExpired => 'Срок истёк. Серия начинается с нуля.';

  @override
  String streakCountdown(String time) {
    return 'Осталось $time, чтобы её спасти';
  }

  @override
  String streakRescueAction(int amount) {
    return 'Спасти серию — $amount FCFA';
  }

  @override
  String get leagueSubtitle =>
      'Ваша лига растёт вместе с тем, что вы получаете';

  @override
  String get leagueUnavailable => 'Рейтинг недоступен';

  @override
  String get leagueRanking => 'Рейтинг';

  @override
  String get leagueProtectPending =>
      'Защита включится сразу после подтверждения оплаты.';

  @override
  String get leaguePaymentFailed => 'Не удалось начать оплату.';

  @override
  String get leagueAtTop => 'Вы на вершине рейтинга.';

  @override
  String leaguePointsNeeded(int points, String label) {
    return 'Ещё $points очков до $label.';
  }

  @override
  String get leagueProtected =>
      'Ваши очки защищены. На этой неделе ничего не уменьшится.';

  @override
  String get leagueDecayNow => 'Ваши очки уменьшатся при следующем пересчёте.';

  @override
  String leagueDecayIn(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Ваши очки уменьшатся через $days дня без активности.',
      many: 'Ваши очки уменьшатся через $days дней без активности.',
      few: 'Ваши очки уменьшатся через $days дня без активности.',
      one: 'Ваши очки уменьшатся через $days день без активности.',
    );
    return '$_temp0';
  }

  @override
  String get leagueProtectAction => 'Защитить очки — 500 FCFA';

  @override
  String get leagueNobodyRanked => 'Пока никого нет в рейтинге. Будьте первым.';

  @override
  String leagueMyRank(int rank, int points) {
    return 'Вы на $rank-м месте с $points очками.';
  }

  @override
  String get reactWith => 'Отреагировать…';

  @override
  String get reactPickEmoji => 'Выберите эмодзи на клавиатуре';

  @override
  String get reactAction => 'Отреагировать';

  @override
  String get mediaPoll => 'Опрос';

  @override
  String get mediaContact => 'Контакт';

  @override
  String get mediaSharedContact => 'Пересланный контакт';

  @override
  String get convEdited => '· изменено';

  @override
  String get convFallbackName => 'Переписка';

  @override
  String get convSomeone => 'Кто-то';

  @override
  String get contactsTagFailed => 'Не удалось обновить метку.';

  @override
  String get contactsTag => 'Пометить';

  @override
  String get contactsTitle => 'Контакты';

  @override
  String get contactsTyping => 'печатает…';

  @override
  String contactsTypingNamed(String name) {
    return '$name печатает…';
  }

  @override
  String contactsPreviewMine(String preview) {
    return 'Вы: $preview';
  }

  @override
  String contactsPreviewSender(String name, String preview) {
    return '$name: $preview';
  }

  @override
  String contactsNotInContacts(String preview) {
    return '$preview · нет в ваших контактах';
  }

  @override
  String get contactsAssistantSub => 'Ваш ИИ-ассистент';

  @override
  String get addContactTitle => 'Добавить контакт';

  @override
  String get addContactName => 'Имя';

  @override
  String get addContactAction => 'Добавить';

  @override
  String get addContactFirstName => 'Имя';

  @override
  String get addContactLastName => 'Фамилия';

  @override
  String get addContactPhone => 'Номер телефона';

  @override
  String get addContactPhoneLocked =>
      'Номер из этого чата. Его нельзя изменить.';

  @override
  String get addContactSaveToPhone => 'Сохранить и на этом телефоне';

  @override
  String get addContactSaveToPhoneHint =>
      'Контакт появится в приложении «Контакты» на твоём телефоне.';

  @override
  String get addContactNameRequired => 'Укажи хотя бы имя или фамилию.';

  @override
  String get addContactInvalidPhone => 'Похоже, этот номер неверный.';

  @override
  String get addContactPhoneDenied =>
      'Контакт сохранён в Pokou, но не на телефоне: у Pokou нет доступа к твоим контактам. Разреши его в настройках.';

  @override
  String get addContactPhoneFailed =>
      'Контакт сохранён в Pokou, но телефону не удалось добавить его в контакты.';

  @override
  String get addContactOpenSettings => 'Настройки';

  @override
  String get addContactPhoneHidden =>
      'Этот человек скрыл свой номер, поэтому его нельзя сохранить в контакты. Ответить ему всё равно можно.';

  @override
  String get joinLinkTitle => 'Присоединиться по ссылке';

  @override
  String get joinLinkBody =>
      'Вставьте присланную ссылку. Группа или сообщество — мы распознаем сами.';

  @override
  String get joinLinkContinue => 'Продолжить';

  @override
  String get joinLinkUnreadable => 'Не удалось прочитать ссылку-приглашение.';

  @override
  String joinAlreadyMember(String name) {
    return 'Вы уже в «$name».';
  }

  @override
  String joinGroupQuestion(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count участника',
      many: '$count участников',
      few: '$count участника',
      one: '$count участник',
    );
    return '$_temp0. Присоединиться к этой группе?';
  }

  @override
  String get joinAction => 'Присоединиться';

  @override
  String get joinGroupFailed => 'Не удалось присоединиться к группе.';

  @override
  String joinCommunityCounts(int members, int groups) {
    String _temp0 = intl.Intl.pluralLogic(
      members,
      locale: localeName,
      other: '$members участника',
      many: '$members участников',
      few: '$members участника',
      one: '$members участник',
    );
    String _temp1 = intl.Intl.pluralLogic(
      groups,
      locale: localeName,
      other: '$groups группы',
      many: '$groups групп',
      few: '$groups группы',
      one: '$groups группа',
    );
    return '$_temp0 · $_temp1.';
  }

  @override
  String get joinCommunityBody =>
      'Вы будете получать её объявления. К остальным группам придётся присоединяться по одной.';

  @override
  String get joinCommunityFailed => 'Не удалось присоединиться к сообществу.';

  @override
  String get newChatOwnNumber => 'Это ваш собственный номер.';

  @override
  String get phoneLookupFailed =>
      'Неверный номер или его не удалось проверить.';

  @override
  String get phoneNotOnPokou => 'Этот номер пока не пользуется Pokou.';

  @override
  String get phoneInviteWhatsApp => 'Пригласить через WhatsApp';

  @override
  String get phoneInviteText =>
      'Привет! Приглашаю тебя попробовать Pokou — приватный мессенджер. Скачай приложение и добавь меня.';

  @override
  String get contactCardTitle => 'Визитка';

  @override
  String get viewOnceSeen => 'Просмотрено';

  @override
  String get viewOnceTapToSee =>
      'Одноразовый просмотр — нажмите, чтобы увидеть';

  @override
  String get audioPlayFailed => 'Не удалось воспроизвести';

  @override
  String mediaPhotoSize(Object size) {
    return 'Фото · $size';
  }

  @override
  String get mediaTapToDownload => 'Нажмите, чтобы скачать';

  @override
  String get mediaVideoUnavailable => 'Видео недоступно';

  @override
  String get mediaOpenDocFailed => 'Не удалось открыть документ.';

  @override
  String get mediaOpenRetry => 'Не удалось открыть — нажмите, чтобы повторить';

  @override
  String get dayToday => 'Сегодня';

  @override
  String get dayYesterday => 'Вчера';

  @override
  String get weekdayMonday => 'понедельник';

  @override
  String get weekdayTuesday => 'вторник';

  @override
  String get weekdayWednesday => 'среда';

  @override
  String get weekdayThursday => 'четверг';

  @override
  String get weekdayFriday => 'пятница';

  @override
  String get weekdaySaturday => 'суббота';

  @override
  String get weekdaySunday => 'воскресенье';

  @override
  String liveHoursLeft(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: 'осталось $hours ч',
      many: 'осталось $hours ч',
      few: 'осталось $hours ч',
      one: 'осталось $hours ч',
    );
    return '$_temp0';
  }

  @override
  String liveMinutesLeft(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'осталось $minutes мин',
      many: 'осталось $minutes мин',
      few: 'осталось $minutes мин',
      one: 'осталась $minutes мин',
    );
    return '$_temp0';
  }

  @override
  String get liveAlmostOver => 'скоро закончится';

  @override
  String liveLocation(String remaining) {
    return 'В реальном времени · $remaining';
  }

  @override
  String get openInMaps => 'Открыть в Картах';

  @override
  String get composerEditPhoto => 'Изменить фото';

  @override
  String get composerEditorFailed => 'Не удалось открыть редактор.';

  @override
  String get composerCropRotate => 'Обрезать или повернуть';

  @override
  String get composerCaptionHint => 'Добавить подпись…';

  @override
  String composerTo(String name) {
    return 'для $name';
  }

  @override
  String get composerSend => 'Отправить';

  @override
  String get convOfflineNotCached =>
      'Нет сети — эта переписка ещё не сохранена локально.';

  @override
  String get convLoadFailed => 'Не удалось загрузить переписку.';

  @override
  String get convEmptyEdit => 'Пустое сообщение не может заменить текст.';

  @override
  String get convEditFailed => 'Не удалось изменить — проверьте соединение.';

  @override
  String get convOrderUpdateFailed => 'Не удалось обновить заказ.';

  @override
  String get convDeleteFailed => 'Не удалось удалить сообщение.';

  @override
  String get convForwardFailedMsg => 'Не удалось переслать сообщение.';

  @override
  String get convOfflineAttachment =>
      'Нет сети — для вложений нужно подключение.';

  @override
  String get convAttachmentFailed =>
      'Вложение не отправлено — попробуйте ещё раз.';

  @override
  String get groupOfflineNotCached =>
      'Нет сети — эта группа ещё не сохранена локально.';

  @override
  String get groupLoadFailed => 'Не удалось загрузить группу.';

  @override
  String get groupRenameFailed => 'Не удалось переименовать группу.';

  @override
  String get groupPhotoFailed => 'Фото группы не сохранено.';

  @override
  String get groupClearPhotoFailed => 'Не удалось убрать фото.';

  @override
  String get groupRoleFailed => 'Не удалось изменить роль.';

  @override
  String get groupInviteCreateFailed =>
      'Не удалось создать ссылку-приглашение.';

  @override
  String get groupInviteRevokeFailed => 'Не удалось отключить ссылку.';

  @override
  String get groupLeaveFailed => 'Не удалось покинуть группу.';

  @override
  String get groupRemoveMemberFailed => 'Не удалось удалить участника.';

  @override
  String get apiNetworkSilent => 'Сеть не отвечает';

  @override
  String apiError(int code) {
    return 'Ошибка ($code)';
  }

  @override
  String get orderProductDiscussed => 'Обсуждаемый товар';

  @override
  String get orderValidate => 'Подтвердить заказ';

  @override
  String get orderMarkShipped => 'Отметить как отправленный';

  @override
  String get orderMarkDelivered => 'Отметить как доставленный';

  @override
  String get orderBuyerWaiting => 'Этот покупатель ждёт вашего ответа.';

  @override
  String get orderNextStep => 'Следующий шаг заказа.';

  @override
  String get msgNotSentRetry => 'Не отправлено — нажмите, чтобы повторить';

  @override
  String get msgPendingSend => 'Ожидает отправки';

  @override
  String convSearchHint(String name) {
    return 'Поиск в $name…';
  }

  @override
  String get convSearchPrompt =>
      'Введите слово, чтобы найти сообщение в этой переписке.';

  @override
  String get convSearchEmpty => 'Сообщений не найдено.';

  @override
  String get commonUnknownName => 'Неизвестный';

  @override
  String get groupInviteLink => 'Ссылка-приглашение';

  @override
  String get groupDemoteAdmin => 'Снять права администратора';

  @override
  String get groupPromoteAdmin => 'Назначить администратором';

  @override
  String get groupInviteLinkBody =>
      'Любой, кто откроет эту ссылку, сразу войдёт в группу, без дополнительных шагов. Создайте новую, чтобы старая перестала работать.';

  @override
  String get groupNewLinkCreated =>
      'Создана новая ссылка — старая больше не работает.';

  @override
  String get groupAddFailed => 'Не удалось добавить.';

  @override
  String get groupCreateFailed => 'Не удалось создать группу.';

  @override
  String get groupNewTitle => 'Новая группа';

  @override
  String get groupCreateAction => 'Создать';

  @override
  String get groupNameHint => 'Название группы';

  @override
  String get groupPickParticipants => 'Выберите участников';

  @override
  String groupSelectedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'выбрано $count участника',
      many: 'выбрано $count участников',
      few: 'выбрано $count участника',
      one: 'выбран $count участник',
    );
    return '$_temp0';
  }

  @override
  String get pushIncomingVideoCall => 'Входящий видеозвонок';

  @override
  String get pushIncomingAudioCall => 'Входящий аудиозвонок';

  @override
  String get pushAnswer => 'Ответить';

  @override
  String get pushDecline => 'Отклонить';

  @override
  String get pushMessagesChannel => 'Сообщения';

  @override
  String get pushMessagesChannelDesc => 'Уведомления о новых сообщениях Pokou';

  @override
  String get pushCallsChannel => 'Звонки';

  @override
  String get pushCallsChannelDesc => 'Уведомления о входящих звонках Pokou';

  @override
  String get pushGroupFallback => 'Группа';

  @override
  String get notifNewMessage => 'Новое сообщение';

  @override
  String get notifPhoto => '📷 Фото';

  @override
  String get notifVideo => '🎥 Видео';

  @override
  String get notifVoice => '🎤 Голосовое сообщение';

  @override
  String get notifDocument => '📄 Документ';

  @override
  String get notifSticker => 'Стикер';

  @override
  String get notifLocation => '📍 Местоположение';

  @override
  String get notifContact => '👤 Контакт';

  @override
  String get notifPoll => '📊 Опрос';

  @override
  String get notifMe => 'Я';

  @override
  String get notifReply => 'Ответить';

  @override
  String get notifReplyHint => 'Ваше сообщение';

  @override
  String get notifMarkRead => 'Отметить как прочитанное';

  @override
  String get notifReplyQueued => 'отправится при открытии Pokou';

  @override
  String get notifReplyFailed =>
      'Ответ не отправлен — откройте Pokou, чтобы повторить';

  @override
  String notifSummary(int count, int conversations) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count сообщения',
      many: '$count сообщений',
      few: '$count сообщения',
      one: '1 сообщение',
    );
    String _temp1 = intl.Intl.pluralLogic(
      conversations,
      locale: localeName,
      other: '$conversations беседы',
      many: '$conversations бесед',
      few: '$conversations беседы',
      one: '1 беседа',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String get audienceContacts => 'Мои контакты';

  @override
  String get audienceNobody => 'Никто';

  @override
  String get audienceExcept => 'Мои контакты, кроме…';

  @override
  String get audienceOnly => 'Только…';

  @override
  String get audienceContactsDesc =>
      'Все, кто есть в вашей адресной книге Pokou';

  @override
  String get audienceNobodyDesc => 'Ваши статусы будете видеть только вы';

  @override
  String get audienceExceptDesc => 'Ваши контакты, кроме выбранных вами';

  @override
  String get audienceOnlyDesc => 'Только выбранные вами люди';

  @override
  String get statusViewerFallback => 'Пользователь';

  @override
  String get statusPrivacySaved => 'Настройка видимости сохранена.';

  @override
  String get statusPrivacySaveFailed =>
      'Не удалось сохранить — проверьте соединение.';

  @override
  String get statusPrivacyTitle => 'Видимость статусов';

  @override
  String get statusExcludePeople => 'Кого исключить';

  @override
  String get statusAllowedPeople => 'Кому разрешено';

  @override
  String get statusNoContactToOffer => 'Пока нет контактов Pokou для выбора.';

  @override
  String get statusExceptFootnote =>
      'Эти люди не увидят ваши статусы, даже если они есть в ваших контактах.';

  @override
  String get statusOnlyFootnote =>
      'Ваши статусы увидят только эти люди. Им необязательно иметь вас в контактах.';

  @override
  String get status24hFootnote =>
      'Статус в любом случае исчезает через 24 часа — для всех.';

  @override
  String get statusGallery => 'Галерея';

  @override
  String get statusCamera => 'Камера';

  @override
  String get statusNewTitle => 'Новый статус';

  @override
  String get statusText => 'Текст';

  @override
  String get statusTypeHint => 'Введите свой статус…';

  @override
  String get statusPublish => 'Опубликовать';

  @override
  String get statusFeedTitle => 'Статусы';

  @override
  String get statusFeedUnavailable => 'Статусы недоступны — повторить';

  @override
  String get statusSection => 'Статусы';

  @override
  String get statusMine => 'Я';

  @override
  String get channelsSection => 'Каналы';

  @override
  String get bcastNeedName => 'Дайте этому списку название.';

  @override
  String get bcastNeedRecipient => 'Выберите хотя бы одного получателя.';

  @override
  String get bcastSaveFailed => 'Не удалось сохранить.';

  @override
  String get bcastNewTitle => 'Новая рассылка';

  @override
  String get bcastEditTitle => 'Изменить список';

  @override
  String get bcastNameHint => 'Название списка (видно только вам)';

  @override
  String get bcastNoRecipient => 'Нет получателей';

  @override
  String bcastRecipientCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count получателя',
      many: '$count получателей',
      few: '$count получателя',
      one: '$count получатель',
    );
    return '$_temp0';
  }

  @override
  String get bcastContactsUnavailable => 'Контакты недоступны.';

  @override
  String get bcastNobodyOnPokou =>
      'Никого из ваших контактов пока нет в Pokou Messenger.';

  @override
  String get bcastNewList => 'Новый список';

  @override
  String get bcastListsTitle => 'Списки рассылки';

  @override
  String get bcastListsUnavailable => 'Списки недоступны.';

  @override
  String bcastDeleteTitle(String name) {
    return 'Удалить «$name»?';
  }

  @override
  String get bcastDeleteBody =>
      'Уже отправленные сообщения останутся у получателей. Исчезнет только список.';

  @override
  String get bcastEmptyTitle => 'Объявите один раз — многим';

  @override
  String get bcastEmptyBody =>
      'Каждый получатель получает сообщение в своей личной переписке. Он не видит остальных и отвечает только вам — в отличие от группы, где все видят всех.';

  @override
  String bcastSentTo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Отправлено $count получателям.',
      many: 'Отправлено $count получателям.',
      few: 'Отправлено $count получателям.',
      one: 'Отправлено $count получателю.',
    );
    return '$_temp0';
  }

  @override
  String bcastSentPartly(int sent, int total, int skipped) {
    return 'Отправлено $sent из $total — $skipped больше не получают ваши сообщения.';
  }

  @override
  String get bcastSendFailed => 'Отправка не удалась.';

  @override
  String get bcastEditRecipients => 'Изменить получателей';

  @override
  String get bcastHistoryUnavailable => 'История недоступна.';

  @override
  String get bcastNothingSent => 'Пока ничего не рассылалось.';

  @override
  String get bcastMessageHint => 'Сообщение для рассылки';

  @override
  String get bcastPrivacyNotice =>
      'Каждый получатель получает это сообщение лично. Он не видит остальных, а его ответ придёт вам в переписке с ним.';

  @override
  String get channelNameRequired => 'Название канала обязательно.';

  @override
  String get channelSaveFailed => 'Не удалось сохранить канал.';

  @override
  String get channelEditTitle => 'Изменить канал';

  @override
  String get channelNewTitle => 'Новый канал';

  @override
  String get channelAddImage => 'Добавить изображение';

  @override
  String get channelChangeImage => 'Изменить изображение';

  @override
  String get channelRemoveImage => 'Убрать изображение';

  @override
  String get channelNameLabel => 'Название канала';

  @override
  String get channelNameHint => 'Напр.: новости моей компании';

  @override
  String get channelDescriptionLabel => 'Описание';

  @override
  String get channelDescriptionHint => 'Представьте свой канал';

  @override
  String get channelSaveChanges => 'Сохранить изменения';

  @override
  String get channelCreateAction => 'Создать канал';

  @override
  String get channelLinkCopiedClipboard => 'Ссылка скопирована в буфер обмена.';

  @override
  String get channelLinkUnavailableShort => 'Ссылка недоступна.';

  @override
  String get channelSearchTooltip => 'Найти канал';

  @override
  String get channelCreateTooltip => 'Создать канал';

  @override
  String get channelEmptyHint => 'Создайте канал, чтобы делиться новостями.';

  @override
  String get channelGenerateLink => 'Создать ссылку';

  @override
  String get channelEditTooltip => 'Изменить';

  @override
  String get channelSearchHint => 'Найти канал…';

  @override
  String get channelSearchPrompt =>
      'Ищите по названию или описанию. Проверенные каналы показываются первыми.';

  @override
  String get channelSearchEmpty => 'Каналы не найдены.';

  @override
  String get channelNothingPublishedAdmin =>
      'Пока ничего не опубликовано — нажмите +, чтобы создать первую публикацию.';

  @override
  String get channelNothingPublished =>
      'Этот канал пока ничего не опубликовал.';

  @override
  String get channelFollow => 'Подписаться';

  @override
  String get channelFallbackName => 'Канал';

  @override
  String get communityNewTitle => 'Новое сообщество';

  @override
  String get communityNewBody =>
      'Сообщество объединяет несколько групп вокруг одних и тех же людей. Вместе с ним создаётся группа «Объявления»: писать в ней можете только вы, читают все участники.';

  @override
  String get communityNameHint => 'Название сообщества';

  @override
  String get communityDescriptionHint => 'Описание (необязательно)';

  @override
  String get communityCreateAction => 'Создать';

  @override
  String get communityCreateFailed => 'Не удалось создать.';

  @override
  String get communityNoGroupToAttach =>
      'У вас нет других групп для присоединения. К сообществу могут присоединиться только группы, которыми вы управляете.';

  @override
  String get communityAddGroupFailed => 'Не удалось добавить группу.';

  @override
  String get communityLinkFailed => 'Не удалось создать ссылку.';

  @override
  String get communityCreateLink => 'Создать ссылку';

  @override
  String get sparkOpenRoomsSub => 'Они закрываются сами';

  @override
  String get sparkMore => 'Далее';

  @override
  String sparkRoomOpen(String time) {
    return 'Комната открыта — $time';
  }

  @override
  String get sparkBothYes => 'Вы оба сказали «да»';

  @override
  String get sparkMatchSaved => 'Совпадение сохранено';

  @override
  String get sparkRoomClosed => 'Комната закрыта';

  @override
  String get sparkMatch => 'Совпадение';

  @override
  String get sparkUnavailable => 'Spark недоступен';

  @override
  String get sparkTodaysDate => 'Сегодняшнее свидание';

  @override
  String get sparkTabOutings => 'Свидания';

  @override
  String sparkPersonAge(String name, int age) {
    return '$name, $age';
  }

  @override
  String get aiSuggestSummary => 'Сводка';

  @override
  String get aiSuggestSummarySub => 'Быстрый обзор';

  @override
  String get aiSuggestSummaryPrompt => 'Сделай сводку текущей ситуации.';

  @override
  String get aiSuggestTrend => 'Тренд';

  @override
  String get aiSuggestTrendSub => 'Проанализировать динамику';

  @override
  String get aiSuggestTrendPrompt => 'Какая динамика за последние 7 дней?';

  @override
  String get aiSuggestAlerts => 'Оповещения';

  @override
  String get aiSuggestAlertsSub => 'Последние сигналы';

  @override
  String get aiSuggestAlertsPrompt =>
      'Есть ли недавние оповещения, о которых стоит знать?';

  @override
  String get aiSuggestAdvice => 'Совет';

  @override
  String get aiSuggestAdviceSub => 'Попросить идею';

  @override
  String get aiSuggestAdvicePrompt => 'Посоветуй, как организовать мой день.';

  @override
  String get aiSuggestWrite => 'Написать';

  @override
  String get aiSuggestWriteSub => 'Составить текст';

  @override
  String get aiSuggestWritePrompt => 'Помоги написать сообщение.';

  @override
  String get aiSuggestQuestion => 'Вопрос';

  @override
  String get aiSuggestQuestionSub => 'Что угодно';

  @override
  String get aiSuggestQuestionPrompt => 'У меня есть к тебе вопрос.';

  @override
  String get aiMessageHint => 'Сообщение…';

  @override
  String get aiHowCanIHelp => 'Чем я могу помочь?';

  @override
  String get aiAskAnything => 'Спросите меня о чём угодно.';

  @override
  String get aiAskAboutData => 'Задайте вопрос о подключённых данных.';

  @override
  String get aiThinking => 'Baba думает';

  @override
  String aiHelloIm(String name) {
    return 'Привет, я $name';
  }

  @override
  String get aiPartner => 'Ваш цифровой партнёр';

  @override
  String get aiGreetMorning => 'Доброе утро';

  @override
  String get aiGreetAfternoon => 'Добрый день';

  @override
  String get aiGreetEvening => 'Добрый вечер';

  @override
  String get aiNewChat => 'Новый чат';

  @override
  String get aiCopy => 'Копировать';

  @override
  String get aiCopied => 'Скопировано';

  @override
  String get aiGenerated => 'Создано ИИ';

  @override
  String get aiVoiceListening => 'Слушаю вас…';

  @override
  String get aiVoiceTranscribing => 'Расшифровка…';

  @override
  String get aiVoiceFailed => 'Не удалось вас расслышать. Попробуйте ещё раз.';

  @override
  String get aiVoiceSpeak => 'Говорить с ассистентом';

  @override
  String get aiVoiceRestart => 'Начать заново';

  @override
  String get aiVoiceSend => 'Отправить';

  @override
  String get aiVoiceStop => 'Готово';

  @override
  String get aiSendFailed => 'Сообщение не отправлено — попробуйте ещё раз.';

  @override
  String get digestTitle => 'Итоги дня';

  @override
  String get digestUnread => 'Непрочитанные сообщения:';

  @override
  String get digestMissedCalls => 'Пропущенные звонки:';

  @override
  String get digestVideoSuffix => ' (видео)';

  @override
  String digestShieldDeferred(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count сообщения задержано режимом «Щит».',
      many: '$count сообщений задержано режимом «Щит».',
      few: '$count сообщения задержаны режимом «Щит».',
      one: '$count сообщение задержано режимом «Щит».',
    );
    return '$_temp0';
  }

  @override
  String digestMonitorSignals(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count сигнала от ваших мониторов для просмотра.',
      many: '$count сигналов от ваших мониторов для просмотра.',
      few: '$count сигнала от ваших мониторов для просмотра.',
      one: '$count сигнал от ваших мониторов для просмотра.',
    );
    return '$_temp0';
  }

  @override
  String get digestNothing => 'Сегодня нечего отметить — хорошего вечера!';

  @override
  String get shieldUnknownNumber => 'Неизвестный номер';

  @override
  String shieldFlushSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count сообщения задержано во время встречи.',
      many: '$count сообщений задержано во время встречи.',
      few: '$count сообщения задержаны во время встречи.',
      one: '$count сообщение задержано во время встречи.',
    );
    return '$_temp0';
  }

  @override
  String get shieldPendingMessages => 'Задержанные сообщения';

  @override
  String shieldHandleSemantic(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count сообщения задержано режимом «Щит» — потяните вниз, чтобы показать',
      many:
          '$count сообщений задержано режимом «Щит» — потяните вниз, чтобы показать',
      few:
          '$count сообщения задержаны режимом «Щит» — потяните вниз, чтобы показать',
      one:
          '$count сообщение задержано режимом «Щит» — потяните вниз, чтобы показать',
    );
    return '$_temp0';
  }

  @override
  String shieldCallFrom(Object name) {
    return 'Звонок от $name';
  }

  @override
  String get shieldCallHeld => 'Удержан — режим «Щит»';

  @override
  String get statusViewersUnavailable => 'Список просмотров недоступен.';

  @override
  String statusRewrapPending(String name) {
    return 'Этот статус был опубликован до того, как вы сменили телефон. Он появится, как только $name откроет Pokou.';
  }

  @override
  String get statusRewrapUnavailable =>
      'Этот статус больше недоступен на этом телефоне.';

  @override
  String statusSeenBy(int count) {
    return 'Просмотрели: $count';
  }

  @override
  String get statusNobodySeen => 'Пока никто не посмотрел.';

  @override
  String get statusDeleteTitle => 'Удалить этот статус?';

  @override
  String get statusDeleteBody => 'Он исчезнет для всех, кто может его видеть.';

  @override
  String get statusDeleteFailed =>
      'Не удалось удалить — проверьте подключение.';

  @override
  String get statusPublishFailed =>
      'Не удалось опубликовать — проверьте подключение и повторите.';

  @override
  String get modulesSubtitle =>
      'Добавьте то, что вам полезно, остальное оставьте';

  @override
  String get modulePaymentFailed => 'Не удалось начать оплату.';

  @override
  String deeplinkFollowedChannel(String name) {
    return 'Вы подписались на канал «$name»';
  }

  @override
  String get deeplinkOpenFailed =>
      'Сейчас не удалось открыть эту ссылку-приглашение.';

  @override
  String get cropTitle => 'Обрезать';

  @override
  String get cropHint =>
      'Сведите пальцы для масштаба, перетащите для кадрирования';

  @override
  String get cropConfirm => 'Подтвердить';

  @override
  String get inviteJoinMe => 'Присоединяйся ко мне в Pokou Messenger';

  @override
  String inviteJoinMeNamed(String name) {
    return '$name, присоединяйся ко мне в Pokou Messenger';
  }

  @override
  String get otpNoCodeReceived => 'Не получили код?';

  @override
  String get countryDialCode => 'Код страны';

  @override
  String get countrySearchHint => 'Страна или код (напр. Бенин, 229)';

  @override
  String get countryNoneFound => 'Страны не найдены.';

  @override
  String get presenceSomeone => 'Кто-то';

  @override
  String atTime(String time) {
    return 'в $time';
  }

  @override
  String dateAtTime(String date, String time) {
    return '$date в $time';
  }

  @override
  String truthAskedTo(String name) {
    return 'Для $name';
  }

  @override
  String get devicesNoPushHere => 'Это устройство не получает уведомления.';

  @override
  String get devicesNoPushHereBody =>
      'Оно не смогло зарегистрироваться в службе уведомлений. Нажмите, чтобы повторить.';

  @override
  String get devicesRetryDone => 'Теперь это устройство получает уведомления.';

  @override
  String get devicesRetryFailed =>
      'Зарегистрироваться по-прежнему не удалось — попробуйте позже.';

  @override
  String get chatsProfileMissing =>
      'Профиль недоступен — проверьте соединение и попробуйте снова.';

  @override
  String get recSlideToCancel => 'Проведите, чтобы отменить';

  @override
  String get recReleaseToCancel => 'Отпустите, чтобы отменить';

  @override
  String get recLocked => 'Закреплено';

  @override
  String get recSlideUpToLock => 'Проведите вверх, чтобы закрепить';

  @override
  String get recDelete => 'Удалить запись';

  @override
  String get recHoldToRecord => 'Удерживайте, чтобы записать';

  @override
  String get composerViewOnce => 'Одноразовый просмотр';

  @override
  String get composerViewOnceOn =>
      'Одноразовый просмотр включён — фото исчезнет после открытия.';

  @override
  String get composerViewOnceOff => 'Одноразовый просмотр выключен.';

  @override
  String get channelSuggestedTitle => 'Каналы, на которые стоит подписаться';

  @override
  String get channelSuggestedBody =>
      'Вы пока ни на один не подписаны. Вот несколько.';

  @override
  String get channelSuggestedNone => 'Пока нечего предложить.';

  @override
  String channelFollowed(String name) {
    return 'Вы подписались на «$name»';
  }

  @override
  String get channelFollowFailed =>
      'Не удалось подписаться — проверьте соединение.';

  @override
  String get certifyTitle => 'Подтверждённый канал';

  @override
  String get certifyWhyTitle => 'Значок и первое место в рекомендациях';

  @override
  String get certifyWhyBody =>
      'Подтверждённые каналы показываются первыми тем, кто ищет, на что подписаться, и значок виден на каждой публикации.';

  @override
  String get certifyReviewTitle => 'Проверка, а не покупка';

  @override
  String get certifyReviewBody =>
      'Наша команда читает ваш канал, прежде чем выдать значок. Значок, который просто покупается, не стоил бы ничего — именно в этом его ценность.';

  @override
  String get certifyRefundTitle => 'Отклонена? Деньги вернутся';

  @override
  String get certifyRefundBody =>
      'Если значок не может быть выдан, свяжитесь с нами: сумма будет возвращена.';

  @override
  String get certifyRenewTitle => 'Подписка, а не навсегда';

  @override
  String get certifyRenewBody =>
      'Значок действует столько, сколько выбранный тариф. Продление до истечения срока добавляет время, ничего не теряя.';

  @override
  String get certifyPlanMonthly => 'Ежемесячно — 3 000 FCFA';

  @override
  String get certifyPlanAnnual =>
      'Ежегодно — 30 000 FCFA (два месяца в подарок)';

  @override
  String get certifyAction => 'Оплатить и отправить заявку';

  @override
  String get certifyPending =>
      'Ваша заявка поступит команде сразу после подтверждения оплаты.';

  @override
  String get certifyFailed =>
      'Не удалось отправить заявку — попробуйте ещё раз.';

  @override
  String get certifyAlready => 'Этот канал подтверждён';

  @override
  String get certifyTooltip => 'Подтвердить этот канал';

  @override
  String get chatsStartTitle => 'Начните переписку';

  @override
  String get chatsStartBody =>
      'Ваши контакты уже в Pokou. Нажмите на имя, чтобы написать.';

  @override
  String get chatsSeeAllContacts => 'Показать все контакты';

  @override
  String get chatsNoNetworkTitle => 'Вашего круга пока нет в Pokou';

  @override
  String get chatsNoNetworkBody =>
      'Пригласите кого-нибудь или подпишитесь на канал, пока ждёте ответа.';

  @override
  String get chatsInviteContacts => 'Пригласить контакты';

  @override
  String get chatsDiscoverChannels => 'Открыть каналы';

  @override
  String get e2eeEncrypted => 'Сквозное шифрование';

  @override
  String get e2eeNotEncrypted => 'Без шифрования';

  @override
  String get e2eeNotEncryptedBody =>
      'Этому человеку нужно обновить Pokou для шифрования.';

  @override
  String get e2eeIdentityChangedTitle =>
      'Сведения о безопасности этого контакта изменились';

  @override
  String e2eeIdentityChangedBody(String name) {
    return 'Ключ безопасности $name изменился (новый телефон или переустановка). Если сомневаешься, уточни у $name.';
  }

  @override
  String get e2eeIdentityAccept => 'Я проверил, продолжить';

  @override
  String get e2eeBlockedTitle => 'Сообщение не отправлено';

  @override
  String get e2eeBlockedLookup =>
      'Не удалось получить ключ шифрования. Сообщение не отправлено — Pokou никогда не отправит его открыто без вашего ведома.';

  @override
  String get e2eeBlockedInvalid =>
      'Полученный ключ непригоден. Сообщение не отправлено из предосторожности.';

  @override
  String get e2eeBlockedIdentity =>
      'Ключ этого контакта изменился. Проверьте его личность перед отправкой.';

  @override
  String get e2eeBlockedCrypto =>
      'Шифрование не удалось. Сообщение не отправлено.';

  @override
  String get e2eeRetry => 'Повторить';

  @override
  String get profileTheme => 'Оформление';

  @override
  String get themeSystem => 'Как на телефоне';

  @override
  String get themeLight => 'Светлое';

  @override
  String get themeDark => 'Тёмное';

  @override
  String get themeHint =>
      'Тёмная тема меньше утомляет глаза вечером и экономит заряд на OLED-экранах.';

  @override
  String get a11yBack => 'Назад';

  @override
  String get a11yRefresh => 'Обновить';

  @override
  String get a11yMoreOptions => 'Ещё';

  @override
  String get a11yVoiceCall => 'Голосовой вызов';

  @override
  String get a11yVideoCall => 'Видеозвонок';

  @override
  String get a11yAttach => 'Прикрепить файл';

  @override
  String get a11yRate => 'Оценить';

  @override
  String get a11yAudioLevel => 'Уровень звука';

  @override
  String get marketCreateAd => 'Создать объявление';

  @override
  String get adSponsored => 'Реклама';

  @override
  String get adYours => 'Ваша реклама';

  @override
  String get adContact => 'Связаться';

  @override
  String get adContactFailed => 'Не удалось связаться с рекламодателем.';

  @override
  String get mediaSaveToPhone => 'Сохранить в телефон';

  @override
  String get mediaUndecryptable =>
      'Зашифрованное вложение нельзя открыть на этом телефоне.';

  @override
  String get mediaSaved => 'Сохранено в галерее';

  @override
  String get mediaExported => 'Выберите, куда сохранить';

  @override
  String get mediaSavePermission =>
      'Pokou нужен доступ к фото, чтобы сохранить этот файл.';

  @override
  String get mediaSaveNoSpace => 'На телефоне недостаточно места.';

  @override
  String get mediaSaveFailed => 'Не удалось сохранить.';

  @override
  String get composerEmoji => 'Эмодзи';

  @override
  String get convAttachGif => 'GIF';

  @override
  String get stickerTabEmoji => 'Эмодзи';

  @override
  String get stickerTabStickers => 'Стикеры';

  @override
  String get stickerSearchHint => 'Найти стикер';

  @override
  String get stickerRecents => 'Недавние';

  @override
  String get stickerFavorites => 'Избранное';

  @override
  String get stickerNoResult => 'Стикеры не найдены';

  @override
  String get stickerEmptyPanel => 'Пока нет стикеров';

  @override
  String get stickerBrowsePacks => 'Посмотреть наборы';

  @override
  String get stickerManagePacks => 'Управление наборами';

  @override
  String get stickerPacksTitle => 'Наборы стикеров';

  @override
  String get stickerPackAdd => 'Добавить';

  @override
  String get stickerPackAdded => 'Добавлен';

  @override
  String get stickerPackRemove => 'Убрать';

  @override
  String get stickerPackDelete => 'Удалить набор';

  @override
  String get stickerPackDeleteConfirm =>
      'Удалить этот набор и все его стикеры?';

  @override
  String get stickerMyPackName => 'Мои стикеры';

  @override
  String get stickerCreateFromPhoto => 'Создать из фото';

  @override
  String get stickerCreated => 'Стикер добавлен в ваши стикеры';

  @override
  String get stickerLimitReached => 'Ваш личный набор заполнен';

  @override
  String get stickerSendFailed => 'Стикер не отправлен — попробуйте ещё раз';

  @override
  String get stickerLabel => 'Стикер';

  @override
  String get stickerFavoriteAdded => 'Добавлено в избранное';

  @override
  String get stickerFavoriteRemoved => 'Убрано из избранного';

  @override
  String get stickerStoreEmpty => 'Пока нет доступных наборов';

  @override
  String get stickerSaveToMine => 'Добавить в мои стикеры';

  @override
  String get stickerSaved => 'Стикер добавлен в ваши стикеры';

  @override
  String get navBaba => 'Баба';

  @override
  String get appBarOnline => 'В сети';

  @override
  String get appBarOffline => 'Не в сети';

  @override
  String get marketNegotiate => 'Обсудить';

  @override
  String get callsCallBack => 'Перезвонить';

  @override
  String get callsFilterMissed => 'Пропущенные';

  @override
  String get callsFilterAll => 'Все';

  @override
  String get chatsFilterAll => 'Все';

  @override
  String get chatsFilterUnread => 'Непрочитанные';

  @override
  String get chatsFilterGroups => 'Группы';

  @override
  String get chatsSearchOrAsk => 'Найти или спросить Баба…';

  @override
  String get convEncryptedHint => 'Зашифрованное сообщение…';

  @override
  String get chatsArchivedSection => 'Архив';

  @override
  String get statusMineTitle => 'Мой статус';

  @override
  String get statusMineBody => 'Нажмите, чтобы опубликовать (24 ч)';

  @override
  String get statusMineVisibility => 'Видно моим контактам';

  @override
  String get callLeaveConference => 'Покинуть конференцию';

  @override
  String get callQualityExcellent => 'Отличное';

  @override
  String get callQualityGood => 'Хорошее';

  @override
  String get callQualityPoor => 'Слабое';

  @override
  String get callYouShort => 'Вы';

  @override
  String get callMutedShort => 'Без звука';

  @override
  String get callMuteLabel => 'Микрофон';

  @override
  String get callCameraLabel => 'Камера';

  @override
  String get callSpeakerLabel => 'Динамик';

  @override
  String get callFlipCamera => 'Сменить камеру';

  @override
  String get callFlipCameraFailed => 'Не удалось сменить камеру.';

  @override
  String get callNoAnswer => 'Нет ответа.';

  @override
  String callOngoingBanner(String duration) {
    return 'Идёт звонок · $duration — нажмите, чтобы вернуться';
  }

  @override
  String get callOngoingBannerRinging =>
      'Идёт звонок — нажмите, чтобы вернуться';

  @override
  String get callHangUp => 'Завершить';

  @override
  String get callInviteLabel => 'Пригласить';

  @override
  String get e2eeReassurance =>
      'Сквозное шифрование: никто, даже Pokou, не может читать эти сообщения.';

  @override
  String get chatsEncryptionFooter =>
      'Твои чаты защищены сквозным шифрованием.';

  @override
  String get callsRecentSection => 'НЕДАВНИЕ';

  @override
  String get callsGroupChip => 'Группа';

  @override
  String get callGroupNotEncrypted =>
      'Обычный групповой звонок — без сквозного шифрования';

  @override
  String get marketCatalogueSeeAll => 'Показать все';

  @override
  String get marketCatalogueOpen => 'Открыть мой каталог';

  @override
  String get marketCatalogueTotal => 'Объявления';

  @override
  String get marketCatalogueOnline => 'Опубликовано';

  @override
  String get marketCatalogueBoostedLabel => 'С продвижением';

  @override
  String get marketCatalogueWithdrawn => 'Снятые';

  @override
  String get marketFilterAll => 'Все';

  @override
  String get marketCertifiedSellers => 'Сертифицированные продавцы';

  @override
  String get marketCatalogueNoneInFilter => 'Нет объявлений по этому фильтру.';

  @override
  String get marketStatusModerated => 'Снято с площадки';

  @override
  String get marketStatusModeratedBody =>
      'Покупатели больше его не видят. Напишите в поддержку, если считаете это ошибкой.';

  @override
  String get callsFilterDirect => 'Один на один';

  @override
  String get profileMyAccount => 'Мой аккаунт';

  @override
  String get profileVerifyAccount => 'Подтвердить аккаунт';

  @override
  String get profileVerifyAccountBody =>
      'Получите значок проверенного продавца на Рынке';

  @override
  String get profileCertificationPending => 'Проверка выполняется';

  @override
  String get profileCertificationPendingBody =>
      'Ваша заявка находится на рассмотрении.';

  @override
  String get profileCertificationActive => 'Аккаунт подтверждён';

  @override
  String get profileCertificationActiveBody =>
      'Значок подтверждения отображается рядом с вашим именем.';

  @override
  String get profileSellerCertified => 'Проверенный продавец';

  @override
  String profileSellerCertifiedUntil(String date) {
    return 'Значок продавца действует до $date.';
  }

  @override
  String get verifPlanLabel => 'Выберите тариф';

  @override
  String get callEventAudio => 'Аудиозвонок';

  @override
  String get callEventVideo => 'Видеозвонок';

  @override
  String get callEventGroup => 'Групповой звонок';

  @override
  String get callEventMissed => 'Пропущенный звонок';

  @override
  String get callEventNoAnswer => 'Без ответа';

  @override
  String get callEventDeclined => 'Отклонён';

  @override
  String get callEventYouDeclined => 'Вы отклонили';

  @override
  String get callEventEnded => 'Завершён';

  @override
  String callEventSeconds(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count с',
      one: '$count с',
    );
    return '$_temp0';
  }

  @override
  String callEventMinutes(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count мин',
      one: '$count мин',
    );
    return '$_temp0';
  }

  @override
  String callEventHours(Object hours, Object minutes) {
    return '$hours ч $minutes';
  }

  @override
  String callEventParticipants(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count участников',
      few: '$count участника',
      one: '$count участник',
    );
    return '$_temp0';
  }

  @override
  String get mediaCall => 'Звонок';

  @override
  String get mediaSticker => 'Стикер';

  @override
  String get identityVerifiedAccount => 'Подтверждённый аккаунт';

  @override
  String get privacyTitle => 'Конфиденциальность';

  @override
  String get privacyIntro =>
      'Эти настройки применяет сервер: скрытое вами не отправляется другим, а не просто прячется в приложении.';

  @override
  String get privacySectionWhoSees => 'Кто видит мои данные';

  @override
  String get privacySectionMessages => 'Сообщения';

  @override
  String get privacySectionGroups => 'Группы';

  @override
  String get privacyLastSeen => 'Был(а) в сети';

  @override
  String get privacyLastSeenBody => 'Когда вы были подключены в последний раз.';

  @override
  String get privacyOnline => 'Присутствие в сети';

  @override
  String get privacyOnlineBody =>
      'Зелёная точка: вы доступны сейчас. Не связано с «был(а) в сети».';

  @override
  String get privacyProfilePhoto => 'Фото профиля';

  @override
  String get privacyProfilePhotoBody => 'Ваше фото везде, где оно появляется.';

  @override
  String get privacyProfileInfo => 'Сведения профиля';

  @override
  String get privacyProfileInfoBody =>
      'Ваше описание и то, что вы о себе указали.';

  @override
  String get privacyReadReceipts => 'Отчёты о прочтении';

  @override
  String get privacyReadReceiptsBody =>
      'Отключив их, вы не увидите и чужие. Отметки о доставке останутся.';

  @override
  String get privacyGroupInvites => 'Кто может пригласить меня в группу';

  @override
  String get privacyGroupInvitesBody =>
      'Разрешить — не значит принять: последнее слово остаётся за вами.';

  @override
  String get privacyGroupMembership => 'Видимость моего участия в группах';

  @override
  String get privacyGroupMembershipBody =>
      'Кто видит, в каких вы группах. Участники группы по-прежнему знают друг друга.';

  @override
  String get privacyEveryone => 'Все';

  @override
  String get privacyMyContacts => 'Мои контакты';

  @override
  String get privacyNobody => 'Никто';

  @override
  String get privacySaveFailed =>
      'Настройка не сохранена — попробуйте ещё раз.';

  @override
  String get privacyUnavailable => 'Настройки конфиденциальности недоступны.';

  @override
  String get privacyStatusesNote =>
      'Конфиденциальность статусов настраивается во вкладке «Новости», там же можно исключить отдельных людей.';

  @override
  String groupInvitesSent(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Отправлено приглашений: $count',
      one: 'Приглашение отправлено',
      zero: 'Приглашения не отправлены',
    );
    return '$_temp0';
  }

  @override
  String get groupInvitationTitle => 'Приглашение в группу';

  @override
  String groupInvitationFrom(Object name) {
    return '$name приглашает вас';
  }

  @override
  String groupInvitationMembers(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count участников',
      few: '$count участника',
      one: '$count участник',
    );
    return '$_temp0';
  }

  @override
  String get groupInvitationAccept => 'Вступить';

  @override
  String get groupInvitationReject => 'Отклонить';

  @override
  String groupInvitationExpires(Object hours) {
    return 'Истекает через $hours ч';
  }

  @override
  String get groupInvitationExpiresSoon => 'Скоро истекает';

  @override
  String groupInvitationsHeader(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count приглашений',
      few: '$count приглашения',
      one: '$count приглашение',
    );
    return '$_temp0';
  }

  @override
  String get groupInvitationFailed =>
      'Не удалось — приглашение могло стать недействительным.';

  @override
  String get mediaStatePreparing => 'Подготовка…';

  @override
  String get mediaStateSending => 'Отправка…';

  @override
  String mediaStateSendingPercent(Object percent) {
    return 'Отправка · $percent %';
  }

  @override
  String get mediaStateWaitingNetwork => 'Ожидание соединения';

  @override
  String get mediaStateFailed => 'Не удалось отправить';

  @override
  String get mediaStateFileGone => 'Файла больше нет на устройстве';

  @override
  String get channelPrivateLabel => 'Закрытый канал';

  @override
  String get channelPrivateBody =>
      'Не находится через поиск. Присоединиться и читать публикации могут только те, кому вы дали ссылку. Это нельзя изменить позже.';

  @override
  String get channelPrivateBadge => 'Закрытый';

  @override
  String get mahizuConnectTitle => 'Подключите аккаунт Mahizu';

  @override
  String mahizuConnectBody(String phone) {
    return 'Ассистент — это сервис Mahizu, отдельный от Pokou. Чтобы им пользоваться, привяжите аккаунт Mahizu: код будет отправлен на номер $phone.';
  }

  @override
  String get mahizuSendCode => 'Получить код';

  @override
  String get mahizuCodeLabel => 'Полученный код';

  @override
  String get mahizuPinLabel => 'PIN-код аккаунта Mahizu';

  @override
  String get mahizuConfirm => 'Подключить';

  @override
  String get mahizuRestart => 'Начать заново';

  @override
  String get navHome => 'Главная';

  @override
  String get navKory => 'Kory';

  @override
  String get navMore => 'Ещё';

  @override
  String homeGreeting(String name) {
    return 'Здравствуйте, $name';
  }

  @override
  String get homeSeeAll => 'Все';

  @override
  String get homeNoChats => 'Пока нет чатов';

  @override
  String get homeKoryEmpty => 'Нет активных сборов';

  @override
  String get homeSearchHint => 'Найти чат';

  @override
  String get moreCertifiedTitle => 'Pokou certifié';

  @override
  String get moreCertifiedSub =>
      'Подтверждённое имя и режим доказательств · пробный месяц';

  @override
  String get accountEmailTitle => 'Адрес электронной почты';

  @override
  String get accountEmailSub =>
      'Необязательно · чтобы связаться с вами при необходимости';

  @override
  String get accountEmailAdd => 'Добавить';

  @override
  String get accountEmailHint => 'your.address@example.com';

  @override
  String get accountEmailSave => 'Сохранить';

  @override
  String get accountEmailRemove => 'Удалить адрес';

  @override
  String get accountEmailSaved => 'Адрес сохранён.';

  @override
  String get accountEmailRemoved => 'Адрес удалён.';

  @override
  String get moreCertifiedBody =>
      'Подтверждённая личность и режим доказательства: скоро.';

  @override
  String get moreSectionServices => 'Сервисы';

  @override
  String get moreSectionSettings => 'Настройки';

  @override
  String get moreAccount => 'Аккаунт и безопасность';

  @override
  String get moreEdit => 'Изменить';

  @override
  String get koryTitle => 'Kory';

  @override
  String get korySubtitle => 'Сборы и тонтины';

  @override
  String get koryMyPots => 'Мои сборы';

  @override
  String get koryMonthTotal => 'Мои подтверждённые взносы за месяц';

  @override
  String get koryNoMoney =>
      'Pokou не касается денег: они идут напрямую с вашего счёта Mobile Money на счёт Mobile Money сборщика.';

  @override
  String get koryCreate => 'Создать сбор';

  @override
  String get koryJoin => 'Присоединиться';

  @override
  String get koryJournalTab => 'Журнал';

  @override
  String get koryJoinTitle => 'Присоединиться по коду';

  @override
  String get koryJoinHint => 'Код сбора';

  @override
  String get koryJoinUnknown => 'Неизвестный код или сбор закрыт.';

  @override
  String get koryNone => 'Нет активных сборов';

  @override
  String get koryNoneBody =>
      'Создайте сбор на свадьбу, крестины или регулярный взнос либо присоединитесь к сбору по коду.';

  @override
  String get koryUnavailable => 'Kory недоступен';

  @override
  String get koryKindCagnotte => 'Сбор';

  @override
  String get koryKindCotisation => 'Взнос';

  @override
  String get koryTotalConfirmed => 'Подтверждено всего';

  @override
  String koryGoal(String amount) {
    return 'Цель: $amount';
  }

  @override
  String koryDue(String date) {
    return 'Срок: $date';
  }

  @override
  String koryMyShare(String amount) {
    return 'Моя подтверждённая доля: $amount';
  }

  @override
  String koryToReview(String count) {
    return 'Ждут подтверждения: $count';
  }

  @override
  String get koryClosed => 'Закрыт';

  @override
  String get koryOpen => 'Открыт';

  @override
  String koryCollector(String name) {
    return 'Сборщик: $name';
  }

  @override
  String koryPayTo(String phone) {
    return 'Отправьте взнос со своего счёта Mobile Money на номер $phone, затем отметьте его здесь.';
  }

  @override
  String koryPerMember(String amount, String period) {
    return '$amount с участника, $period';
  }

  @override
  String get koryDeclare => 'Я внёс';

  @override
  String get koryDeclareTitle => 'Отметить взнос';

  @override
  String get koryAmount => 'Сумма (FCFA)';

  @override
  String get koryWalletRef => 'Номер транзакции (необязательно)';

  @override
  String get koryWalletRefHelp =>
      'Он указан в SMS оператора. Его видите только вы и сборщик.';

  @override
  String get koryNote => 'Сообщение (необязательно)';

  @override
  String get koryPeriodLabel => 'Период (напр. 2026-11)';

  @override
  String get koryJournal => 'Журнал взносов';

  @override
  String get koryJournalEmpty => 'Пока нет отмеченных взносов.';

  @override
  String get koryStatusDeclared => 'Ждёт сборщика';

  @override
  String get koryStatusConfirmed => 'Подтверждён';

  @override
  String get koryStatusRejected => 'Оспорен';

  @override
  String get koryConfirm => 'Получено';

  @override
  String get koryReject => 'Не получено';

  @override
  String get koryCloseAction => 'Закрыть';

  @override
  String get koryCloseConfirm =>
      'Закрыть сбор? Больше никто не сможет отметить взнос.';

  @override
  String koryShareCode(String code) {
    return 'Код: $code';
  }

  @override
  String koryShareText(String title, String code) {
    return 'Присоединяйтесь к сбору «$title» в Pokou по коду $code.';
  }

  @override
  String get koryCreateTitle => 'Новый сбор';

  @override
  String get koryFieldTitle => 'Название';

  @override
  String get koryFieldDescription => 'Описание (необязательно)';

  @override
  String get koryFieldGoal => 'Цель в FCFA (необязательно)';

  @override
  String get koryFieldPerMember => 'Сумма с участника (FCFA)';

  @override
  String get koryPeriodMonthly => 'каждый месяц';

  @override
  String get koryPeriodWeekly => 'каждую неделю';

  @override
  String get koryFieldDue => 'Срок (необязательно)';

  @override
  String get koryNeedTitle => 'Укажите название (не менее 3 символов).';

  @override
  String get koryNeedAmount => 'Укажите сумму не менее 100 FCFA.';

  @override
  String get koryCollectorIsYou =>
      'Вы сборщик: взносы приходят на ваш счёт Mobile Money, и вы их подтверждаете.';

  @override
  String get koryYou => 'Вы';

  @override
  String get koryTontinePlus => 'Тонтина по очереди: скоро в Kory Plus';

  @override
  String get koryDeclared => 'Взнос отмечен. Сборщик его подтвердит.';

  @override
  String get koryCopyPhone => 'Скопировать номер';

  @override
  String get koryCopied => 'Скопировано';

  @override
  String get koryActionFailed => 'Не удалось. Попробуйте ещё раз.';

  @override
  String get welcomePromise => 'Больше, чем мессенджер, — сообщество.';

  @override
  String get welcomeSignature => 'Вместе мы сильнее.';

  @override
  String get welcomeServiceChats => 'Чаты, группы и звонки';

  @override
  String get welcomeServiceKory => 'Сборы и тонтины';

  @override
  String get legalPrivacy => 'Конфиденциальность';

  @override
  String get legalTerms => 'Условия использования';

  @override
  String get legalSales => 'Общие условия продажи';

  @override
  String get legalUnavailable => 'Документ пока недоступен.';

  @override
  String onbStep(String step) {
    return 'Шаг $step из 3';
  }

  @override
  String get onbProfileTitle => 'Ваш профиль';

  @override
  String get onbProfileBody =>
      'Ваше имя или псевдоним, не более 25 символов. Фото необязательно.';

  @override
  String get onbDisplayName => 'Отображаемое имя';

  @override
  String get onbNameRequired => 'Укажите имя (не менее 2 символов).';

  @override
  String get onbPhotoLater => 'Фото можно добавить позже в профиле.';

  @override
  String get onbContinue => 'Продолжить';

  @override
  String get onbTermsTitle => 'Перед началом';

  @override
  String get onbAcceptTerms =>
      'Я прочитал(а) и принимаю условия использования и политику конфиденциальности.';

  @override
  String get onbAge => 'Я достиг(ла) возраста, необходимого для Pokou.';

  @override
  String get onbOptional => 'Необязательно, можно изменить в настройках';

  @override
  String get onbAnalytics =>
      'Делиться статистикой использования, чтобы улучшать Pokou';

  @override
  String get onbMarketing => 'Получать новости и предложения Pokou';

  @override
  String get onbFinish => 'Готово';

  @override
  String get onbFailed => 'Не удалось сохранить. Попробуйте ещё раз.';

  @override
  String get moreConsents => 'Статистика и рассылки';

  @override
  String get navHonam => 'Honam';

  @override
  String get honamSubtitle => 'Аптеки и доставка';

  @override
  String get honamIntro =>
      'Ближайшая аптека пришлёт вам смету. Оплатите её из счёта Mobile Money, и курьер доставит заказ.';

  @override
  String get honamSend => 'Отправить рецепт';

  @override
  String get honamPhotograph => 'Сфотографировать рецепт';

  @override
  String get honamFromGallery => 'Выбрать фото';

  @override
  String get honamUrgent => 'Экстренный вызов';

  @override
  String get honamNotEmergency => 'Pokou не является экстренной службой.';

  @override
  String get honamNearby => 'Аптеки рядом';

  @override
  String get honamOnDuty => 'Дежурная';

  @override
  String get honamNoPharmacy => 'Пока нет аптек-партнёров.';

  @override
  String get honamCurrentOrder => 'Текущий заказ';

  @override
  String get honamMyOrders => 'Мои заказы';

  @override
  String get honamChoosePharmacy => 'Выберите аптеку';

  @override
  String get honamAddress => 'Адрес доставки';

  @override
  String get honamNote => 'Комментарий для фармацевта (необязательно)';

  @override
  String get honamSubmit => 'Отправить в аптеку';

  @override
  String get honamNeedPhoto => 'Добавьте фото рецепта.';

  @override
  String get honamNeedAddress => 'Укажите адрес доставки.';

  @override
  String get honamFailed => 'Не удалось. Попробуйте ещё раз.';

  @override
  String honamOrderTitle(String id) {
    return 'Заказ № $id';
  }

  @override
  String get honamStSubmitted => 'Отправлен, ждёт фармацевта';

  @override
  String get honamStQuoted => 'Получена смета';

  @override
  String get honamStAccepted => 'Смета принята, к оплате';

  @override
  String get honamStPaid => 'Оплачен, готовится';

  @override
  String get honamStReady => 'Готов, ждёт курьера';

  @override
  String get honamStInDelivery => 'В пути';

  @override
  String get honamStDelivered => 'Доставлен';

  @override
  String get honamStRejected => 'Рецепт отклонён';

  @override
  String get honamStExpired => 'Смета истекла';

  @override
  String get honamStCancelled => 'Отменён';

  @override
  String get honamQuote => 'Смета';

  @override
  String get honamUnavailableItem => 'Нет в наличии';

  @override
  String get honamMedicines => 'Лекарства';

  @override
  String get honamDelivery => 'Доставка';

  @override
  String get honamTotal => 'Итого к оплате';

  @override
  String get honamAcceptQuote => 'Принять смету';

  @override
  String honamPayTo(String amount, String phone) {
    return 'Отправьте $amount со своего счёта Mobile Money на $phone (аптека), затем подтвердите.';
  }

  @override
  String get honamDeclarePaid => 'Я оплатил(а) аптеке';

  @override
  String get honamPaidDeclared => 'Оплата отмечена: аптека подтвердит её.';

  @override
  String get honamPaymentNotReceived =>
      'Аптека не получила оплату. Проверьте номер и сумму.';

  @override
  String get honamCode => 'Код получения';

  @override
  String get honamCodeHelp =>
      'Назовите код курьеру только когда посылка у вас в руках.';

  @override
  String get honamOriginal => 'Курьер заберёт оригинал рецепта.';

  @override
  String honamRefundDue(String amount, String reason) {
    return 'Аптека должна вам $amount: $reason';
  }

  @override
  String get honamRefundReceived => 'Я получил(а) возврат';

  @override
  String get honamCancel => 'Отменить заказ';

  @override
  String get honamResend => 'Отправить в другую аптеку';

  @override
  String honamReason(String reason) {
    return 'Причина: $reason';
  }

  @override
  String get honamTimeline => 'Отслеживание';

  @override
  String get honamOrderMessages => 'Сообщения о заказе';

  @override
  String get honamWriteMessage => 'Написать сообщение';

  @override
  String get honamCourierMode => 'Режим курьера';

  @override
  String get honamCourierJoin => 'Присоединиться к Win Pokou';

  @override
  String get honamCourierJoinBody =>
      '5 пробных доставок без комиссии на месяц. Затем — членство Win Pokou и предоплаченный пакет.';

  @override
  String honamRidesLeft(String count) {
    return 'Осталось доставок: $count';
  }

  @override
  String get honamUnlimited => 'Безлимитные доставки';

  @override
  String honamMembership(String amount) {
    return 'Членство Win Pokou: $amount без НДС / мес';
  }

  @override
  String get honamPayMembership => 'Оплатить членство';

  @override
  String get honamPacks => 'Пакеты доставок';

  @override
  String honamPackPrice(String amount) {
    return '$amount без НДС';
  }

  @override
  String get honamAvailableRides => 'Доступные доставки';

  @override
  String get honamMyRides => 'Мои доставки';

  @override
  String get honamNoRides => 'Пока нет доставок.';

  @override
  String get honamAcceptRide => 'Принять доставку';

  @override
  String get honamPickup => 'Посылка получена';

  @override
  String get honamDeliver => 'Подтвердить вручение';

  @override
  String get honamEnterCode => 'Код от пациента';

  @override
  String get honamCoursePaid => 'Я получил(а) оплату доставки';

  @override
  String get honamPaymentLinkOpened =>
      'Завершите оплату на открывшейся странице.';

  @override
  String get honamCourierSuspended =>
      'Аккаунт курьера приостановлен после 3 срывов доставки. Обратитесь в поддержку.';

  @override
  String get honamPriceNote => 'Цены без НДС; НДС страны добавляется.';

  @override
  String get certTitle => 'Pokou certifié';

  @override
  String get certPitch => 'Подтверждённое имя и след того, что вам пишут.';

  @override
  String get certHowItWorks =>
      'Личность подтверждается именем владельца счёта Mobile Money, с которого идёт оплата.';

  @override
  String certStartTrial(String days) {
    String _temp0 = intl.Intl.selectLogic(days, {
      '30': 'Начать пробный месяц',
      'other': 'Начать пробный период: $days дн.',
    });
    return '$_temp0';
  }

  @override
  String get certTrialNote =>
      'Во время пробного периода режим доказательства доступен. Значок появится после первой оплаты, которая подтвердит имя.';

  @override
  String certPlanPrice(String ht, String ttc) {
    return '$ht без НДС · $ttc с НДС';
  }

  @override
  String get certSubscribe => 'Выбрать';

  @override
  String get certActive => 'Значок активен';

  @override
  String certTrialUntil(String date) {
    return 'Пробный период до $date';
  }

  @override
  String certActiveUntil(String date) {
    return 'Активен до $date';
  }

  @override
  String get certExpired => 'Подписка истекла';

  @override
  String get certMismatchTitle => 'Имена не совпадают';

  @override
  String get certMismatchBody =>
      'Введённое имя не совпадает с именем владельца счёта Mobile Money, с которого оплачено. Исправьте его как в документе.';

  @override
  String get proofModeTitle => 'Режим доказательства';

  @override
  String get proofModeOnBanner =>
      'Режим доказательства включён. Удалённые сообщения остаются видны всем, зачёркнутыми.';

  @override
  String get proofModeEnable => 'Включить режим доказательства';

  @override
  String get proofModeDisable => 'Выключить режим доказательства';

  @override
  String get proofModeNeedsCert =>
      'Режиму доказательства нужен Pokou certifié (есть бесплатный пробный период).';

  @override
  String get deleteForAll => 'Удалить у всех';

  @override
  String get deleteProofWarning =>
      'Включён режим доказательства: сообщение останется видимым, зачёркнутым, для всех участников.';

  @override
  String get deletedKept =>
      'Удалённое сообщение, сохранено режимом доказательства';

  @override
  String get certCorrectName => 'Полное имя владельца';

  @override
  String get certRetryName => 'Проверить имя';

  @override
  String get certStillMismatch => 'Имя по-прежнему не совпадает.';

  @override
  String get proofExport => 'Экспортировать чат (PDF)';

  @override
  String proofModeOn(String name) {
    return '$name включил(а) режим доказательства';
  }

  @override
  String proofModeOff(String name) {
    return '$name выключил(а) режим доказательства';
  }

  @override
  String proofOriginal(String text) {
    return 'Исходная версия: $text';
  }

  @override
  String get proofDisableReserved =>
      'Выключить может только тот, кто включил, или администратор с оплаченным значком.';

  @override
  String get marketBoost3 => '3 дня · 600 FCFA';

  @override
  String get marketBoost7 => '7 дней · 1 300 FCFA';

  @override
  String get marketUseHonam =>
      'Лекарства не продаются в Assimé: используйте Honam.';

  @override
  String get honamMissingTitle => 'Не хватает товара';

  @override
  String honamMissingBody(String amount, String reason) {
    return 'Не хватает на $amount: $reason. Что выберете?';
  }

  @override
  String get honamKeepRest => 'Получить остальное';

  @override
  String get honamCancelAll => 'Отменить всё';

  @override
  String get honamRefundDelay =>
      'Аптека вернёт деньги в течение 2 часов на номер, с которого платили.';

  @override
  String get honamZones => 'Районы и время (напр. Бе, Токоин — вечер)';

  @override
  String get honamWallet => 'Номер счёта Mobile Money для оплаты доставок';

  @override
  String get honamRules =>
      'Принимаю золотые правила: отдаю посылку только по коду, не смотрю рецепты, вежлив(а).';

  @override
  String get honamApply => 'Отправить заявку';

  @override
  String get honamPending => 'Заявка отправлена: команда Pokou её проверяет.';

  @override
  String get honamLaunch =>
      'Открытие города: 2 месяца членства в подарок и 5 бесплатных поездок, затем ваш пакет.';

  @override
  String get honamQueenLocked =>
      'Queen Pokou открывается после месяца без срывов доставки.';

  @override
  String koryDeclaredTotal(String amount) {
    return 'Заявлено всего: $amount';
  }

  @override
  String koryRemaining(String amount) {
    return 'Осталось собрать: $amount';
  }

  @override
  String get onbBabaWelcome => 'Я Baba, ассистент Pokou. Как к вам обращаться?';

  @override
  String get onbContactsTitle => 'Найти близких';

  @override
  String get onbContactsBody =>
      'Baba может найти ваших контактов, которые уже в Pokou. Можно отказаться — спросим позже.';

  @override
  String get onbContactsAllow => 'Разрешить';

  @override
  String get onbLater => 'Позже';

  @override
  String get proofModeDirectHint =>
      'Всё написанное остаётся доказуемым: удалённое сообщение остаётся зачёркнутым, правка сохраняет оригинал. Отключить сможете только вы.';

  @override
  String get proofDisableReservedDirect =>
      'Отключить режим доказательства может только тот, кто его включил.';

  @override
  String get proofExportMe => 'Я';

  @override
  String get proofExportTitle => 'Pokou — экспорт режима доказательства';

  @override
  String proofExportBetween(String me, String contact) {
    return 'Переписка между $me и $contact';
  }

  @override
  String proofExportPeriod(String since, String now) {
    return 'Режим доказательства включён с $since · экспортировано $now с этого телефона';
  }

  @override
  String proofExportFooter(String page, String pages) {
    return 'Страница $page из $pages — создано на устройстве: сервер Pokou не имеет доступа к зашифрованным сообщениям.';
  }

  @override
  String get proofExportAttachment => '[вложение]';

  @override
  String proofExportEdited(String at) {
    return 'Изменено $at';
  }

  @override
  String proofExportDeleted(String at) {
    return 'Удалено $at, сохранено режимом доказательства';
  }

  @override
  String get proTitle => 'Pokou certified Pro';

  @override
  String get proTeaser => 'Для бизнеса: торговое название и «Управляет»';

  @override
  String get proPitch =>
      'Ваше торговое название показывается первым, с пометкой «Управляет» и вашим подтверждённым именем. В профиле Pro будут ваши объявления Assimé.';

  @override
  String proSteps(String hours) {
    return '1. Вы отправляете документ. 2. Поддержка проверяет его в течение $hours ч. 3. Оплата только после одобрения.';
  }

  @override
  String proPending(String due) {
    return 'Идёт проверка. Ответ не позднее $due.';
  }

  @override
  String get proApproved =>
      'Документ одобрен: можно подключить Pokou certified Pro.';

  @override
  String get proPay => 'Оплатить Pokou certified Pro';

  @override
  String get proCorrection => 'Документ нужно исправить';

  @override
  String get proRejected => 'Заявка отклонена';

  @override
  String get proActivity => 'Ваша деятельность';

  @override
  String get proBusinessName => 'Торговое название';

  @override
  String get proActivityField =>
      'Вид деятельности (пошив, магазин, перевозки…)';

  @override
  String get proDocument => 'Добавить документ';

  @override
  String get proDocumentChosen => 'Документ добавлен — нажмите, чтобы заменить';

  @override
  String get proDocumentNote =>
      'Выписка из реестра, профессиональная карта или патент. Видит только поддержка, нигде не показывается.';

  @override
  String get proSend => 'Отправить на проверку';

  @override
  String proManagedBy(String name) {
    return 'Управляет: $name';
  }

  @override
  String get proProfileNote => 'Так другие видят ваш профиль Pro.';

  @override
  String get actionDone => 'Готово';

  @override
  String get badgeProLabel => 'Pokou Pro';

  @override
  String get certAdvantageNameTitle => 'Подтверждённое имя';

  @override
  String get certAdvantageNameBody =>
      'Значок показывает, что это действительно вы, благодаря счёту Mobile Money, с которого идёт оплата.';

  @override
  String get certAdvantageProofTitle => 'Режим доказательства';

  @override
  String get certAdvantageProofBody =>
      'В переписке удалённые сообщения остаются видны всем, зачёркнутыми.';

  @override
  String get certAdvantageExportTitle => 'Экспорт с датами';

  @override
  String get certAdvantageExportBody =>
      'Сохраните переписку в PDF с датами и временем.';

  @override
  String get certFormulaLabel => 'Тариф';

  @override
  String get certMonthlyLabel => 'Помесячно';

  @override
  String get certYearlyLabel => 'На год';

  @override
  String certMonthsOffered(int months) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: '$months месяцев в подарок',
      few: '$months месяца в подарок',
      one: '$months месяц в подарок',
    );
    return '$_temp0';
  }

  @override
  String certTtcPerMonth(String amount) {
    return '$amount с НДС в месяц';
  }

  @override
  String certTtcPerYear(String amount) {
    return '$amount с НДС в год';
  }

  @override
  String get certSeeProOffer => 'Вы профессионал? Посмотреть Pokou Pro';

  @override
  String get certPayNowShowBadge => 'Оплатить сейчас и показать значок';

  @override
  String get certPayTitle => 'Проверить и оплатить';

  @override
  String get certNameFieldLabel =>
      'Имя и фамилия, как в удостоверении личности';

  @override
  String get certNameFieldHelp =>
      'Pokou сравнивает его с именем владельца счёта Mobile Money, уже проверенным оператором. Это имя будет показано рядом со значком.';

  @override
  String get certPayWith => 'Оплатить с';

  @override
  String get certOwnWallet => 'Счёт Mobile Money этого номера';

  @override
  String get certOtherWallet => 'Другой счёт Mobile Money';

  @override
  String get certOtherWalletHint => 'Номер счёта Mobile Money';

  @override
  String certVatLabel(String rate) {
    return 'НДС $rate %';
  }

  @override
  String get certTotalLabel => 'Итого';

  @override
  String get certPaymentNote =>
      'Безопасная оплата на pokou.app. Счёт доступен в вашем аккаунте.';

  @override
  String certVerifyAndPay(String amount) {
    return 'Проверить и оплатить $amount';
  }

  @override
  String get certMismatchAlertBody =>
      'Имя владельца этого счёта Mobile Money не совпадает с вашим. Исправьте имя или оплатите со своего счёта Mobile Money.';

  @override
  String get certNameNeverShown =>
      'Имя владельца никогда не показывается. Пробный период и режим доказательства пока продолжаются.';

  @override
  String get certBadgeActiveTitle => 'Ваш значок активен';

  @override
  String get certBadgeActiveBody =>
      'Ваши контакты теперь видят подтверждённое имя.';

  @override
  String certNameVerifiedBy(String operator) {
    return 'Имя подтверждено: $operator';
  }

  @override
  String get certNextPaymentLabel => 'Следующий платёж';

  @override
  String get certDownloadInvoice => 'Скачать счёт';

  @override
  String get proofModeActivatesAnywhere =>
      'Режим доказательства включается в любом чате — личном или групповом.';

  @override
  String certTrialEndingTitle(String days, String date) {
    return 'Пробный период закончится через $days дн., $date.';
  }

  @override
  String get certIfYouPay => 'Если оплатите';

  @override
  String get certIfYouPayBadge =>
      'Значок появится, имя подтвердит ваш счёт Mobile Money';

  @override
  String get certIfYouPayProof =>
      'Режим доказательства и экспорт с датами продолжают работать';

  @override
  String get certWithoutPayment => 'Без оплаты';

  @override
  String get certWithoutPaymentActivate =>
      'Нельзя будет включить режим доказательства в новом чате';

  @override
  String get certWithoutPaymentTraces => 'Уже записанное остаётся видно всем';

  @override
  String get certPayAndShowBadge => 'Оплатить и показать значок';

  @override
  String get certLater => 'Позже';

  @override
  String get certPausedScreenTitle => 'Значок приостановлен';

  @override
  String get proofLearnMore => 'Подробнее';

  @override
  String get proofLearnMoreBody =>
      'Режим доказательства никогда не скрыт: о нём сообщает системное сообщение, а вверху остаётся плашка. Сообщение, удалённое автором, остаётся видно всем, зачёркнутым, со временем удаления; изменённое сохраняет исходную версию. След остаётся у других участников, даже если кто-то удалит чат, выйдет из группы или сменит телефон. Чат можно экспортировать в PDF с датами.';

  @override
  String get proofDirectHeaderSubtitle =>
      'Личный чат · режим доказательства включён';

  @override
  String proofGroupHeaderSubtitle(String count) {
    return 'Участников: $count · режим доказательства включён';
  }

  @override
  String get proofActivateTitle => 'Включить режим доказательства?';

  @override
  String proofActivateGroupBody(String name, String count) {
    return 'В «$name» сообщение, удалённое автором, останется видно всем $count участникам, зачёркнутым, со временем удаления.';
  }

  @override
  String proofActivateGroupBodyAll(String name) {
    return 'В «$name» сообщение, удалённое автором, останется видно всем участникам, зачёркнутым, со временем удаления.';
  }

  @override
  String proofActivateDirectBody(String name) {
    return 'В вашем чате с $name сообщение, удалённое автором, останется видно вам обоим, зачёркнутым, со временем удаления.';
  }

  @override
  String get proofActivateBulletGroupNotice =>
      'Все участники предупреждены: сообщение в группе и постоянная плашка.';

  @override
  String proofActivateBulletDirectNotice(String name) {
    return '$name предупреждён: сообщение в чате и постоянная плашка.';
  }

  @override
  String get proofActivateBulletFromNow =>
      'Касается только сообщений, отправленных с этого момента.';

  @override
  String get proofActivateBulletCanDisable =>
      'Вы сможете его выключить; отправленные за это время сообщения сохранят правило.';

  @override
  String get proofDeactivateTitle => 'Выключить режим доказательства?';

  @override
  String get proofDeactivateBulletNotice =>
      'Участники будут предупреждены сообщением в чате.';

  @override
  String get proofDeactivateBulletKeepsRule =>
      'Сообщения, отправленные в этом режиме, сохраняют правило: исходная версия остаётся видна.';

  @override
  String get proofDeactivateBulletReenable =>
      'Его можно снова включить в любой момент.';

  @override
  String get proofKeepMode => 'Оставить режим доказательства';

  @override
  String get proofReservedTitle => 'Выключение режима доказательства';

  @override
  String get proofReservedBody =>
      'В группе его выключает тот, кто включил, или администратор с платным значком — Pokou или Pro. Пробного периода недостаточно.';

  @override
  String get proofReservedYourBadge => 'Ваш значок';

  @override
  String get proofReservedLevelRequired => 'Требуемый уровень';

  @override
  String get proofReservedPaidBadge => 'Платный значок';

  @override
  String get proofReservedTrial => 'Пробный период';

  @override
  String get proofReservedNote =>
      'Оплата подтверждает имя и показывает значок; после этого режим можно выключить. Торговцы и ассоциации могут выбрать Pokou Pro.';

  @override
  String get proofDeleteTitle => 'Удалить это сообщение?';

  @override
  String get proofDeleteWarningTitle => 'Режим доказательства включён.';

  @override
  String get proofDeleteForMeOnly => 'Удалить только у меня';

  @override
  String proofBannerBy(String name) {
    return 'Режим доказательства включил(а) $name.';
  }

  @override
  String get proofBannerRule =>
      'Удалённые сообщения остаются видны всем, зачёркнутыми.';

  @override
  String get proofChooseDiscussion => 'Выберите чат';

  @override
  String get proofChooseDiscussionNote =>
      'Со значком режим доказательства включается в любом чате — личном или групповом, даже если вы не администратор. Участники всегда предупреждены.';

  @override
  String get proofSearchDiscussion => 'Найти чат';

  @override
  String get proofDirectSubtitle => 'Личный чат';

  @override
  String get proofGroupSubtitle => 'Группа';

  @override
  String proofActivatedFor(String name) {
    return 'Режим доказательства включён в «$name»';
  }

  @override
  String get proofExportOptionsTitle => 'Экспорт чата';

  @override
  String get proofExportPeriodLabel => 'Период';

  @override
  String get proofExportSinceActivation => 'С включения режима доказательства';

  @override
  String get proofExportAllDiscussion => 'Весь чат';

  @override
  String get proofExportCustomDates => 'Выбрать даты';

  @override
  String get proofIncludeMedia => 'Включить фото и документы';

  @override
  String get proofIncludeMediaNote => 'PDF будет тяжелее';

  @override
  String get proofExportContains => 'PDF содержит';

  @override
  String get proofExportContainsDates => 'Дату и время каждого сообщения';

  @override
  String get proofExportContainsDeleted =>
      'Удалённые и изменённые сообщения с исходной версией';

  @override
  String get proofExportContainsHash => 'Отпечаток целостности файла (SHA-256)';

  @override
  String get proofExportLegalNote =>
      'PDF создаётся на вашем телефоне; Pokou не хранит копий. Его юридическую силу оценивает суд.';

  @override
  String get proofCreatePdf => 'Создать PDF';

  @override
  String get proofReadyTitle => 'PDF готов';

  @override
  String proofReadySubtitle(String name, String size) {
    return '$name · $size КБ';
  }

  @override
  String get proofReadyPreviewNote =>
      'В PDF — каждое сообщение с датой и временем, удалённые зачёркнуты, исходные версии сохранены.';

  @override
  String get proofIntegrityHash => 'Отпечаток целостности (SHA-256)';

  @override
  String get proofIntegrityNote =>
      'Храните файл как есть: малейшее изменение меняет отпечаток.';

  @override
  String get proOfferTitle => 'Для торговцев и организаций';

  @override
  String get proOfferAudience => 'Торговцы, продавцы, компании, ассоциации';

  @override
  String get proOfferPointName =>
      'Подтверждённое торговое название со значком Pro';

  @override
  String get proOfferPointProfile =>
      'Профиль Pro: адрес, часы работы, деятельность';

  @override
  String get proOfferPointBadge =>
      'Значок Pro в статусах, затем в объявлениях Assimé';

  @override
  String get proOfferPointBadgeLot1 => 'Значок Pro в профиле и статусах';

  @override
  String get proOfferPointProof =>
      'Режим доказательства и экспорт с датами, как в Pokou';

  @override
  String get proPerMonth => 'в месяц';

  @override
  String proPriceTtcCancel(String amount) {
    return '$amount с НДС · можно отменить в любой момент';
  }

  @override
  String get proHowItWorks => 'Как это работает';

  @override
  String get proStepSendTitle => 'Отправьте документ';

  @override
  String get proStepSendBody => 'RCCM, NIF или квитанция ассоциации';

  @override
  String proStepCheckTitle(String hours) {
    return 'Pokou проверит за $hours ч';
  }

  @override
  String get proStepCheckBody => 'Вы узнаете о решении сразу';

  @override
  String get proStepPayTitle => 'Вы платите, и значок появляется';

  @override
  String get proStepPayBody => 'Никакой оплаты до одобрения';

  @override
  String get proStart => 'Начать';

  @override
  String proStepOf(String step) {
    return 'Pokou Pro · шаг $step из 3';
  }

  @override
  String get proActivityLabel => 'Деятельность';

  @override
  String get proAddressLabel => 'Адрес или ориентир';

  @override
  String get proDocumentLabel => 'Документ';

  @override
  String get proDocRccm => 'RCCM';

  @override
  String get proDocNif => 'NIF';

  @override
  String get proDocRecepisse => 'Квитанция';

  @override
  String proDocumentSize(String size) {
    return 'Фото · $size МБ';
  }

  @override
  String get proChange => 'Заменить';

  @override
  String get proDocumentNameNote =>
      'Торговое название должно быть в документе. Подтверждённое имя остаётся видно под ним: «Управляет…».';

  @override
  String get proPendingTitle => 'Идёт проверка';

  @override
  String proPendingBody(String hours) {
    return 'Поддержка Pokou проверит документ за $hours ч. Вы получите уведомление о решении.';
  }

  @override
  String get proStepSent => 'Документ отправлен';

  @override
  String get proStepSupport => 'Проверка поддержкой';

  @override
  String proAtTheLatest(String date) {
    return 'Не позднее $date';
  }

  @override
  String get proStepPayBadge => 'Оплата и значок Pro';

  @override
  String get proAfterValidation => 'После одобрения';

  @override
  String get proPendingKeep =>
      'Пока что у вас остаются значок Pokou, чаты и режим доказательства.';

  @override
  String get proNameMismatchTitle => 'Название не совпадает';

  @override
  String get proWhatToDo => 'Что вы хотите сделать?';

  @override
  String proUseDocumentName(String name) {
    return 'Использовать «$name»';
  }

  @override
  String proNameOnDocument(String type) {
    String _temp0 = intl.Intl.selectLogic(type, {
      'NIF': 'Название в вашем NIF',
      'RECEPISSE': 'Название в вашей квитанции',
      'other': 'Название в вашем RCCM',
    });
    return '$_temp0';
  }

  @override
  String get proSendOtherDocument => 'Отправить другой документ';

  @override
  String get proNoPaymentTaken =>
      'Оплата не списана. Можно отправлять повторно сколько угодно.';

  @override
  String get proCorrectAndResend => 'Исправить и отправить';

  @override
  String get proContactSupport => 'Связаться с поддержкой';

  @override
  String get proSupportHint =>
      'Ответьте на уведомление о решении — оно попадёт в поддержку.';

  @override
  String proGoodNews(String name) {
    return 'Хорошая новость: $name подтверждено.';
  }

  @override
  String proDocumentVerifiedBySupport(String type) {
    String _temp0 = intl.Intl.selectLogic(type, {
      'NIF': 'NIF проверен поддержкой',
      'RECEPISSE': 'Квитанция проверена поддержкой',
      'other': 'RCCM проверен поддержкой',
    });
    return '$_temp0';
  }

  @override
  String get proNameShownAfterPayment =>
      'Торговое название появится сразу после оплаты';

  @override
  String get proReplacesCertified =>
      'Значок Pokou прекращает действовать: его заменяет значок Pro, без двойной оплаты.';

  @override
  String proPayTtc(String amount) {
    return 'Оплатить $amount с НДС';
  }

  @override
  String get proProfileTitle => 'Профиль';

  @override
  String proManagedByVerified(String name) {
    return 'Управляет $name · имя подтверждено';
  }

  @override
  String get proDeclaredAddress => 'Заявленный адрес';

  @override
  String proHoursLine(String days, String open, String close) {
    return '$days, с $open до $close';
  }

  @override
  String get proOpenNow => 'Открыто';

  @override
  String get proClosedNow => 'Закрыто';

  @override
  String proSinceDate(String date) {
    return 'Pokou Pro с $date';
  }

  @override
  String contactReport(String name) {
    return 'Пожаловаться на $name';
  }

  @override
  String get contactReportReasonHint => 'Что не так';

  @override
  String get contactReportSend => 'Пожаловаться';

  @override
  String get contactReportSent => 'Жалоба отправлена команде Pokou.';

  @override
  String get honamCity => 'Город';

  @override
  String get honamOtherCity => 'Другой город';

  @override
  String get honamYourCity => 'Ваш город';

  @override
  String get honamNotServed =>
      'Honam пока не доставляет в этот город. Запишитесь — мы сообщим об открытии.';

  @override
  String get honamJoinWaitlist => 'Записаться в лист ожидания';

  @override
  String honamWaitlistDone(String city) {
    return 'Вы в списке: $city';
  }

  @override
  String get honamWaitlistBody =>
      'Мы сообщим, как только Honam начнёт доставку в вашем городе. И всё.';

  @override
  String get honamReferralCodeField => 'Код приглашения (необязательно)';

  @override
  String get honamReferralTitle => 'Пригласите курьера';

  @override
  String honamReferralBody(String rides) {
    return '$rides бесплатных поездки после первой доставки приглашённого.';
  }

  @override
  String get honamReferralShare => 'Поделиться кодом';

  @override
  String honamReferralMessage(String code) {
    return 'Доставляйте для Honam с Pokou: введите мой код $code в режиме курьера.';
  }

  @override
  String honamReferralCount(String count) {
    return 'Приглашено: $count';
  }

  @override
  String get honamTrialEnded => 'Пробный период закончился';

  @override
  String honamRecommendedPack(String pack) {
    return 'По вашим поездкам за месяц вам хватит пакета $pack.';
  }

  @override
  String get honamNavigate => 'Маршрут в моём приложении карт';

  @override
  String get honamLocationShared =>
      'Ваше местоположение передаётся каждые 15 с во время поездки и никогда после.';

  @override
  String get honamLocationDenied =>
      'Разрешите геолокацию, чтобы пациент видел доставку.';

  @override
  String get honamCourier => 'курьер';

  @override
  String honamTrackingTitle(String name) {
    return '$name в пути';
  }

  @override
  String get honamTrackingWaiting => 'Местоположение ещё не получено.';

  @override
  String honamTrackingDistance(String km) {
    return 'В $km км от вас';
  }

  @override
  String honamTrackingUpdated(String minutes) {
    return 'Обновлено $minutes мин назад';
  }

  @override
  String get honamTrackingStale => 'Местоположение устарело';

  @override
  String get honamTrackingShowMap => 'Показать на карте';

  @override
  String get honamTrackingMapDataSaver =>
      'Показать на карте (расходует трафик)';

  @override
  String get assimeFavoritesAlerts => 'Избранное и оповещения';

  @override
  String get assimeFavorites => 'Избранное';

  @override
  String get assimeAlerts => 'Оповещения';

  @override
  String get assimeNoFavorites => 'Нет избранного';

  @override
  String get assimeFavoritesHint =>
      'Нажмите на сердечко объявления, чтобы сохранить его здесь.';

  @override
  String get assimeAddFavorite => 'В избранное';

  @override
  String get assimeRemoveFavorite => 'Убрать из избранного';

  @override
  String get assimeNewAlert => 'Новое оповещение';

  @override
  String get assimeAlertQuery => 'Что вы ищете';

  @override
  String get assimeAlertMaxPrice => 'Максимальная цена (необязательно)';

  @override
  String get assimeAlertNote =>
      'Мы сообщим, когда появится подходящее объявление. Оповещение читает только объявления, не ваши сообщения.';

  @override
  String get assimeNoAlerts => 'Оповещений пока нет.';

  @override
  String assimeAlertUpTo(String price) {
    return 'до $price FCFA';
  }

  @override
  String assimeAlertMatches(String count) {
    return 'Найдено объявлений: $count';
  }

  @override
  String get assimeSponsored => 'Реклама';

  @override
  String get assimeWhyTitle => 'Почему я это вижу';

  @override
  String get assimeWhyNotSponsored => 'Это объявление больше не продвигается.';

  @override
  String get assimeReportTitle => 'Итоги продвижения';

  @override
  String get assimeReportEmpty => 'Это объявление ещё не продвигалось.';

  @override
  String assimeReportPeriod(String days, String start, String end) {
    return '$days дн. · с $start по $end';
  }

  @override
  String assimeReportImpressions(String count) {
    return 'Показано вверху результатов: $count раз';
  }

  @override
  String assimeReportStatusViews(String count) {
    return 'Просмотрено в статусах: $count раз';
  }

  @override
  String assimeReportContacts(String count) {
    return 'Связались с вами: $count';
  }

  @override
  String get assimeStatusPending => 'Место в статусах: на проверке модерацией';

  @override
  String get assimeStatusRejected => 'Место в статусах отклонено модерацией';

  @override
  String get koryKindTontine => 'Тонтина';

  @override
  String get koryFieldStake => 'Взнос каждого за круг (FCFA)';

  @override
  String get koryRotation => 'Порядок кругов';

  @override
  String get koryRotationHint =>
      'Перетащите для упорядочивания. Порядок фиксируется при открытии и больше не меняется.';

  @override
  String get koryRemoveFromRotation => 'Убрать из тонтины';

  @override
  String get koryNeedRotation => 'Для тонтины нужно минимум два участника.';

  @override
  String get koryTontineNote =>
      'Каждый круг все отправляют взнос на счёт Mobile Money получателя, который подтверждает полученное. Pokou никогда не касается денег.';

  @override
  String get koryRounds => 'Круги';

  @override
  String koryRoundNumber(String number) {
    return 'Круг $number';
  }

  @override
  String koryRoundConfirmed(String confirmed, String expected) {
    return 'Подтверждено $confirmed из $expected';
  }

  @override
  String get koryNextRound => 'Следующий круг';

  @override
  String get koryNextRoundBody =>
      'Текущий круг завершается. Уже заявленные взносы подтвердит его получатель.';

  @override
  String get koryLastRoundBody =>
      'Это был последний круг: тонтина будет закрыта. Журнал останется доступен.';

  @override
  String get welcomeStart => 'Начать';

  @override
  String get authAcceptAndContinue => 'Принять и продолжить';

  @override
  String get authAcceptNotice =>
      'Нажимая «Принять и продолжить», вы принимаете условия использования и политику конфиденциальности и подтверждаете, что достигли нужного возраста.';

  @override
  String get deleteAccountTitle => 'Удалить мой аккаунт';

  @override
  String get deleteAccountWarning => 'Это действие необратимо.';

  @override
  String get deleteAccountRemovedTitle => 'Что будет удалено';

  @override
  String get deleteAccountRemovedProfile =>
      'Твой профиль, фото и резервная копия';

  @override
  String get deleteAccountRemovedChats => 'Твои чаты на этом телефоне';

  @override
  String get deleteAccountRemovedBadge =>
      'Твой значок, без возврата за текущий месяц';

  @override
  String get deleteAccountKeptTitle => 'Что останется';

  @override
  String get deleteAccountKeptMessages =>
      'Сообщения, уже полученные твоими контактами';

  @override
  String get deleteAccountKeptProof =>
      'Записи режима доказательства у других участников';

  @override
  String get deleteAccountKeptKory =>
      'Журнал копилок Kory, который не удаляется';

  @override
  String get deleteAccountConfirmLabel => 'Подтверди свой номер';

  @override
  String get deleteAccountMismatch =>
      'Этот номер не совпадает с твоим аккаунтом.';

  @override
  String get deleteAccountFailed => 'Не удалось удалить. Попробуй ещё раз.';

  @override
  String get helpTitle => 'Помощь и поддержка';

  @override
  String get helpSearchHint => 'Поиск в справке';

  @override
  String get helpAskBaba => 'Спросить Бабу';

  @override
  String get helpAskBabaSub => 'ИИ-помощник отвечает сразу';

  @override
  String get helpFaqTitle => 'Частые вопросы';

  @override
  String get helpQMoney => 'Касается ли Pokou моих денег?';

  @override
  String get helpAMoney =>
      'Нет. Копилки, аптеки и курьеры оплачиваются со счёта Mobile Money на счёт Mobile Money. Pokou никогда не хранит твои деньги.';

  @override
  String get helpQProof => 'Как работает режим доказательства?';

  @override
  String get helpAProof =>
      'Включается владельцем Pokou certifié: удалённые или изменённые сообщения остаются видны, зачёркнутыми. Это всегда указано вверху чата.';

  @override
  String get helpQSms => 'Я не получаю SMS-код';

  @override
  String get helpASms =>
      'Проверь номер и сеть, затем дождись окончания отсчёта, чтобы запросить новый код. Pokou никогда не попросит этот код ни в сообщении, ни по звонку.';

  @override
  String get helpQCourier => 'Как присоединиться к Win Pokou?';

  @override
  String get helpACourier =>
      'В разделе «Ещё» открой карточку Win Pokou: личность, зоны, счёт Mobile Money и золотые правила. Win Pokou открывается город за городом.';

  @override
  String get helpQScam => 'Как распознать мошенничество?';

  @override
  String get helpAScam =>
      'Остерегайся тех, кто просит SMS-код, PIN или срочный платёж. Pokou так никогда не делает. Заблокируй контакт и пожалуйся.';

  @override
  String get helpSupport => 'Написать в поддержку';

  @override
  String get helpSupportSub => 'Ответ в приложении';

  @override
  String get helpReport => 'Сообщить о проблеме';

  @override
  String get supportContactIntro =>
      'Задай вопрос: команда Pokou ответит здесь, в приложении.';

  @override
  String get supportMessageHint => 'Твоё сообщение';

  @override
  String get supportSend => 'Отправить';

  @override
  String get supportSent => 'Сообщение отправлено в поддержку.';

  @override
  String get supportMyRequests => 'Мои обращения';

  @override
  String get supportNoRequests => 'Обращений пока нет.';

  @override
  String get supportStatusOpen => 'Ожидает ответа';

  @override
  String get supportStatusAnswered => 'Есть ответ';

  @override
  String get supportStatusClosed => 'Закрыто';

  @override
  String get supportKindQuestion => 'Вопрос в поддержку';

  @override
  String get supportKindProblem => 'Сообщение о проблеме';

  @override
  String get supportReplyLabel => 'Ответ команды';

  @override
  String supportSentOn(String date) {
    return 'Отправлено $date';
  }

  @override
  String get supportTooShort => 'Напиши хотя бы 10 символов.';

  @override
  String get supportTooMany =>
      'Ты уже отправил несколько обращений. Команда их разбирает: попробуй позже.';

  @override
  String get supportFailed =>
      'Не удалось отправить. Проверь соединение и попробуй ещё раз.';

  @override
  String get supportLoadFailed => 'Не удалось загрузить обращения.';

  @override
  String get supportProblemIntro =>
      'Расскажи, что не работает: команда Pokou разберётся.';

  @override
  String get supportCategoryLabel => 'Категория';

  @override
  String get supportCategoryAccount => 'Аккаунт и вход';

  @override
  String get supportCategoryMessages => 'Сообщения';

  @override
  String get supportCategoryCalls => 'Звонки';

  @override
  String get supportCategoryNotifications => 'Уведомления';

  @override
  String get supportCategoryCrash => 'Приложение закрывается или зависает';

  @override
  String get supportCategoryOther => 'Другое';

  @override
  String get supportDescriptionLabel => 'Описание';

  @override
  String get supportDescriptionHint => 'Что произошло? Чего ты ожидал?';

  @override
  String get supportScreenshotAdd => 'Добавить снимок экрана';

  @override
  String get supportScreenshotOptional => 'Необязательно';

  @override
  String get supportScreenshotRemove => 'Убрать';

  @override
  String get supportDiagnosticsNote =>
      'Прикладываются только версия приложения и система телефона. Твои сообщения остаются зашифрованными: команда их не видит.';

  @override
  String get supportProblemSentTitle => 'Спасибо, отправлено';

  @override
  String get supportProblemSentBody =>
      'Команда Pokou рассмотрит твоё сообщение. Следить за ним можно в разделе «Написать в поддержку».';

  @override
  String get supportDone => 'Готово';

  @override
  String get helpNoResult => 'Нет подходящих вопросов. Спроси Бабу.';

  @override
  String get aboutTitle => 'О Pokou';

  @override
  String aboutVersion(String version) {
    return 'Версия $version';
  }

  @override
  String get aboutTagline => 'Панафриканское суперприложение';

  @override
  String get aboutIntro =>
      'Pokou объединяет твои переписки, сообщество и повседневные услуги в одном приложении. Можно общаться, собирать деньги вместе, заказывать доставку лекарств, покупать и продавать рядом с домом.\n\nPokou родилось из наших африканских культур и создано для всех народов мира. Оно для всех.';

  @override
  String get aboutNamesTitle => 'Смысл наших названий';

  @override
  String get aboutPokou => 'имя на языке бауле';

  @override
  String get aboutKory => 'раковина каури';

  @override
  String get aboutHonam => '«помоги мне» на эве';

  @override
  String get aboutAssime => '«на рынке» на эве';

  @override
  String get aboutKimia => '«мир» на лингала';

  @override
  String get aboutKomi => 'на языке эве — так называют родившихся в субботу.';

  @override
  String get aboutNanaOhene =>
      'произносится «Нана Охини» на языке акан (Гана), означает «дедушка, мудрец»';

  @override
  String get aboutNanaOhemaa =>
      'означает «королева-мать, бабушка, прародительница»';

  @override
  String get aboutNana => '— королевский титул, означающий «ваше высочество».';

  @override
  String get aboutWetri => '«месяц» на эве';

  @override
  String get aboutEpe => '«год» на эве';

  @override
  String get aboutNextNames =>
      'Наши следующие сервисы тоже получат названия из африканских языков.';

  @override
  String get aboutCommitmentTitle => 'Наши обязательства';

  @override
  String get aboutCommitmentBody =>
      'Pokou — экосистема цифровых услуг, которой управляет P & ASSOCIÉS.\n\nPokou не выпускает электронные деньги, не ведёт платёжные счета и не хранит средства. Твои платежи идут напрямую с твоего счёта Mobile Money через лицензированных платёжных провайдеров.\n\nHONAM не продаёт лекарства. Сервис помогает отправить рецепты и организовать доставку под ответственность твоего фармацевта.';

  @override
  String get aboutContactTitle => 'Связаться с нами';

  @override
  String get aboutContactSupport => 'Служба поддержки';

  @override
  String get aboutContactGeneral => 'Контакты';

  @override
  String get aboutContactPrivacy => 'Защита данных';

  @override
  String get aboutContactPhone => 'Телефон и Pokou';

  @override
  String get aboutLicenses => 'Лицензии свободного ПО';

  @override
  String get legalEssentials => 'Главное';

  @override
  String get legalFullText => 'Полный текст';

  @override
  String get termsE1 =>
      'Pokou никогда не касается денег: копилки, аптеки и курьеры оплачиваются со счёта Mobile Money на счёт Mobile Money.';

  @override
  String get termsE2 =>
      'Режим доказательства сохраняет след удалённых сообщений, и это всегда видно.';

  @override
  String get termsE3 => 'Honam — не служба экстренной помощи.';

  @override
  String get termsE4 => 'Платные значки можно отменить в любой момент.';

  @override
  String get privacyE1 =>
      'Твой номер никогда не показывается продавцу или курьеру.';

  @override
  String get privacyE2 =>
      'Pokou не читает твои сообщения. Жалоба отправляет в поддержку только 5 последних.';

  @override
  String get privacyE3 => 'Местоположение курьера не хранится после доставки.';

  @override
  String get privacyE4 =>
      'Спонсорские объявления таргетируются по городу, никогда по твоим сообщениям.';

  @override
  String get languageNote =>
      'Язык приложения не меняет язык твоих сообщений. Названия Pokou, Kory, Honam и Assimé одинаковы на всех языках.';

  @override
  String get securityPinWarning =>
      'Pokou никогда не попросит твой PIN или SMS-код — ни в сообщении, ни по звонку.';

  @override
  String get statusReplyPrivate =>
      'Твой ответ придёт лично, в ваш чат на двоих.';

  @override
  String get statusViewersNote =>
      'Этот список видишь только ты. Ответы приходят лично, в ваши чаты.';

  @override
  String get statusWhoSees => 'Кто видит мои статусы';

  @override
  String get attachCompressNote =>
      'Фото и видео сжимаются перед отправкой, чтобы экономить трафик.';

  @override
  String get otpTitle => 'Введи код';

  @override
  String get pinForgot => 'Забыл PIN?';

  @override
  String get pinTitle => 'Твой PIN';

  @override
  String statusReplyHint(String name) {
    return 'Ответить $name…';
  }

  @override
  String get statusReplyQuote => '↩ Ответ на твой статус';

  @override
  String get statusReplySent => 'Ответ отправлен лично.';

  @override
  String get changeNumberTitle => 'Сменить номер';

  @override
  String get changeNumberOld => 'Старый номер';

  @override
  String get changeNumberNew => 'Новый номер';

  @override
  String get changeNumberNotify => 'Предупредить контакты';

  @override
  String get changeNumberNotifyAll => 'Все мои контакты';

  @override
  String get changeNumberNotifyChatted => 'Те, с кем я переписывался';

  @override
  String get changeNumberNotifyNone => 'Никого';

  @override
  String get changeNumberNotifyNoneSub => 'Твои группы всегда предупреждаются';

  @override
  String get changeNumberInfo =>
      'Аккаунт, чаты, значок Pokou certifié и копилки Kory переходят с тобой. Код отправляется на новый номер.';

  @override
  String get changeNumberKoryWarning =>
      'Если ты сборщик копилки, номер для сбора не меняется сам: измени его в Kory, участники будут уведомлены.';

  @override
  String get changeNumberSendCode => 'Отправить код';

  @override
  String get changeNumberCodeLabel => 'Код из SMS';

  @override
  String get changeNumberConfirm => 'Подтвердить смену';

  @override
  String get changeNumberDone => 'Твой номер изменён.';

  @override
  String get pinForgotIntro => 'Без PIN-кода аккаунт можно вернуть так:';

  @override
  String get pinForgotWait => 'Подождать 7 дней';

  @override
  String get pinForgotWaitSub =>
      'Затем входишь без PIN по SMS-коду, если сохранишь номер';

  @override
  String get pinForgotWarning =>
      '7-дневная задержка не даёт укравшему SIM-карту сразу захватить аккаунт.';

  @override
  String get pinForgotMeanwhile =>
      'Пока ждёшь, контакты видят тебя, а сообщения ждут.';

  @override
  String get pinForgotContinue => 'Продолжить';

  @override
  String pinForgotScheduled(String date) {
    return 'Принято. С $date для входа хватит SMS-кода.';
  }

  @override
  String get groupDelete => 'Удалить группу';

  @override
  String groupDeleteTitle(String name) {
    return 'Удалить «$name»?';
  }

  @override
  String get groupDeleteBody =>
      'Группа исчезнет у всех участников вместе с сообщениями. Это необратимо.';

  @override
  String get groupDeleteFailed => 'Не удалось удалить — попробуй ещё раз.';

  @override
  String get groupManageTitle => 'Управление группой';

  @override
  String get groupManageSubtitle =>
      'Права, новые участники, исчезающие сообщения';

  @override
  String get groupPermissions => 'Права';

  @override
  String get groupEditInfoSetting => 'Изменять название и фото';

  @override
  String get groupSendSetting => 'Отправлять сообщения';

  @override
  String get groupApproveSetting => 'Одобрять новых участников';

  @override
  String get groupApproveSettingSub =>
      'Администратор одобряет каждый вход по ссылке';

  @override
  String get groupAllMembers => 'Все участники';

  @override
  String get groupDisappearing => 'Исчезающие сообщения';

  @override
  String get groupDisappearingOff => 'Выключены';

  @override
  String get groupDisappearing24h => '24 часа';

  @override
  String get groupDisappearing7d => '7 дней';

  @override
  String get groupDisappearing90d => '90 дней';

  @override
  String get groupJoinRequests => 'Заявки на вступление';

  @override
  String get groupNoJoinRequest => 'Нет ожидающих заявок.';

  @override
  String get groupApprove => 'Принять';

  @override
  String get groupReject => 'Отклонить';

  @override
  String get groupJoinPending =>
      'Заявка отправлена: администратор должен одобрить вход.';

  @override
  String get groupSettingsSaveFailed =>
      'Настройка не сохранена — попробуй снова.';

  @override
  String get groupLeaveKoryNote =>
      'Выход из группы не удаляет текущую копилку: твои взносы остаются в журнале Kory.';

  @override
  String get messageWaiting => 'Ожидание сообщения…';

  @override
  String get messageUnavailable => 'Это сообщение больше недоступно';

  @override
  String get messageWaitingTitle => 'Ожидание этого сообщения';

  @override
  String get messageWaitingHelp =>
      'Это сообщение защищено сквозным шифрованием, и твой телефон не смог его открыть — например, после переустановки. Pokou попросил отправителя прислать его снова: оно появится, как только его телефон будет в сети.';

  @override
  String get messageUnavailableHelp =>
      'Отправитель больше не может переслать это сообщение: его уже нет на его телефоне, или тебя ещё не было в группе, когда оно было написано. Можно попросить написать его снова.';

  @override
  String get messageWaitingRetry => 'Запросить снова';

  @override
  String get callWaitingNotice =>
      'Ты уже в звонке. Отклони, чтобы продолжить; прими, чтобы завершить его.';

  @override
  String get callEndAndAccept => 'Завершить и принять';

  @override
  String get koryOverline => 'Солидарные сбережения';

  @override
  String koryActiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count активных',
      many: '$count активных',
      few: '$count активные',
      one: '1 активная',
    );
    return '$_temp0';
  }

  @override
  String get searchIntro => 'Ищи в сообщениях, каналах и объявлениях Assimé.';

  @override
  String get searchRecent => 'Недавние запросы';

  @override
  String get homeTagline => 'Всё важное — в одном месте.';

  @override
  String get homeWhatToDo => 'Что ты хочешь сделать?';

  @override
  String get homeInProgress => 'В процессе';

  @override
  String get homeKoryPitch =>
      'Собирайте деньги вместе на проект, событие или тонтину.';

  @override
  String get homeHonamPitch =>
      'Отправь рецепт и получи предложения ближайших аптек.';

  @override
  String get homeAssimeTitle => 'Assimé';

  @override
  String get homeAssimeSubtitle => 'Объявления';

  @override
  String get homeAssimePitch =>
      'Покупай и продавай рядом с домом — с доверием.';

  @override
  String get homeAssimeCta => 'Смотреть объявления';

  @override
  String get koryPledgeTitle => 'Я обязуюсь';

  @override
  String koryPledgeSubtitleDue(Object date, Object title) {
    return '$title · закрытие $date';
  }

  @override
  String get koryPledgeStart => 'Начальная сумма';

  @override
  String get koryPledgeDailyToggle => 'Добавлять сумму каждый день';

  @override
  String get koryPledgeDailyToggleSub =>
      'Добавляется к обязательству каждый день до закрытия';

  @override
  String get koryPledgePerDay => 'Сумма в день';

  @override
  String get koryPledgeStartRow => 'Начало';

  @override
  String koryPledgeDailyRow(Object amount, Object days) {
    return '$amount × $days дн.';
  }

  @override
  String koryPledgeTotalAt(Object date) {
    return 'Всего обещано к $date';
  }

  @override
  String get koryPledgeEditableNotice =>
      'Обязательство можно изменить в течение 8 часов. Затем оно становится твёрдым: попадает в журнал и его видит сборщик.';

  @override
  String get koryPledgeConfirm => 'Подтвердить обязательство';

  @override
  String get koryPledgeNeedDue => 'Для ежедневной суммы нужна дата окончания.';

  @override
  String get koryMyPledgeTitle => 'Моё обязательство';

  @override
  String koryEditableFor(Object duration) {
    return 'Можно изменить ещё $duration';
  }

  @override
  String koryFirmToday(Object time) {
    return 'Станет твёрдым сегодня в $time';
  }

  @override
  String koryFirmOn(Object date, Object time) {
    return 'Станет твёрдым $date в $time';
  }

  @override
  String get koryDailyRow => 'Ежедневная сумма';

  @override
  String koryPerDay(Object amount) {
    return '$amount в день';
  }

  @override
  String get koryPledgeEdit => 'Изменить обязательство';

  @override
  String get koryTimelineSaved => 'Обязательство сохранено';

  @override
  String get koryTimelineEditable => 'Можно изменить в течение 8 часов';

  @override
  String koryTimelineUntil(Object time) {
    return 'До $time · сборщик его пока не видит';
  }

  @override
  String get koryTimelineFirm => 'Твёрдое обязательство';

  @override
  String get koryTimelineFirmSub => 'В журнале, виден сборщику';

  @override
  String get koryPayNowOrLater =>
      'Можно внести сейчас или дождаться закрытия: Pokou напомнит, сколько осталось.';

  @override
  String get koryPayNow => 'Внести сейчас';

  @override
  String koryFirmSince(Object date) {
    return 'Твёрдое с $date';
  }

  @override
  String get koryPaidConfirmed => 'Внесено и подтверждено';

  @override
  String get koryRemainingToPay => 'Осталось внести';

  @override
  String koryNextDailyAdd(Object amount) {
    return 'Следующее ежедневное добавление: завтра, +$amount';
  }

  @override
  String get koryFirmNotice =>
      'Твёрдое обязательство больше не меняется. Если что-то случилось, напиши сборщику: только он может его отменить, и это записывается в журнал.';

  @override
  String koryPayAmount(Object amount) {
    return 'Внести $amount';
  }

  @override
  String koryWriteTo(Object name) {
    return 'Написать $name';
  }

  @override
  String koryMyPledgeTotal(Object amount) {
    return 'Обещано: $amount';
  }

  @override
  String get koryContestedTitle => 'Оспоренный взнос';

  @override
  String koryContestedHead(Object name) {
    return '$name не обнаружил твой перевод';
  }

  @override
  String koryContestedDeclared(Object amount, Object time) {
    return '$amount заявлено в $time';
  }

  @override
  String koryContestedReason(Object reason) {
    return 'Причина: «$reason»';
  }

  @override
  String get koryCheckReference => 'Проверить номер операции';

  @override
  String get koryAddSmsCapture => 'Добавить снимок SMS';

  @override
  String get koryContestedOperatorNotice =>
      'Если ты отправил на другой номер, вернуть деньги может только оператор: они никогда не проходят через Pokou.';

  @override
  String get koryResubmitted => 'Отправлено сборщику на повторную проверку.';

  @override
  String get koryRejectReasonTitle => 'Почему ты не получил перевод?';

  @override
  String get koryRejectReasonHint =>
      'Напр. Ничего не пришло на счёт Mobile Money в это время.';

  @override
  String get koryFinishTitle => 'Конец сбора';

  @override
  String koryFinishSubtitle(Object title) {
    return '$title · вид сборщика';
  }

  @override
  String get koryFinishDueNotice =>
      'Дата окончания наступила: тебе решать — закрыть или продлить.';

  @override
  String get koryEngaged => 'Обещано';

  @override
  String koryParticipantsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count участников',
      few: '$count участника',
      one: '1 участник',
    );
    return '$_temp0';
  }

  @override
  String get koryConfirmedLabel => 'Подтверждено';

  @override
  String koryOnGoal(Object amount) {
    return 'из $amount';
  }

  @override
  String get koryToConfirmLabel => 'К подтверждению';

  @override
  String koryDeclarationsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count заявлений',
      few: '$count заявления',
      one: '1 заявление',
    );
    return '$_temp0';
  }

  @override
  String get koryWhatDoYouDo => 'Что ты сделаешь?';

  @override
  String get koryCloseCollect => 'Закрыть сбор';

  @override
  String get koryCloseCollectSub =>
      'Каждый получит, сколько ему осталось внести, и ссылку на свой счёт Mobile Money';

  @override
  String get koryExtend => 'Продлить';

  @override
  String koryExtendSub(Object date) {
    return 'Новая дата окончания: $date · обязательства остаются твёрдыми';
  }

  @override
  String get koryFinishJournalNote =>
      'Участники получат уведомление. Журнал сохранит дату и твой выбор.';

  @override
  String koryCloseAndNotify(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Закрыть и уведомить участников ($count)',
      one: 'Закрыть и уведомить участника',
    );
    return '$_temp0';
  }

  @override
  String koryExtendTo(Object date) {
    return 'Продлить до $date';
  }

  @override
  String get koryFinishCta => 'Закрыть или продлить';

  @override
  String get koryClosedTitle => 'Сбор закрыт';

  @override
  String koryClosedSubtitle(Object title) {
    return '$title · вид участника';
  }

  @override
  String koryClosedBody(Object date, Object name) {
    return '$name закрыл сбор $date. Тебе осталось внести остаток обязательства.';
  }

  @override
  String get koryAlreadyConfirmed => 'Уже подтверждено';

  @override
  String get koryToPay => 'К оплате';

  @override
  String get korySendTo => 'Отправь';

  @override
  String koryReferenceToGive(Object reference) {
    return 'Укажи номер $reference';
  }

  @override
  String get koryCopyReference => 'Скопировать номер';

  @override
  String koryPayFromWallet(Object amount) {
    return 'Внести $amount со своего счёта Mobile Money';
  }

  @override
  String get koryAlreadySent => 'Я уже отправил';

  @override
  String get notifCenterTitle => 'Уведомления';

  @override
  String get notifReadAll => 'Прочитать все';

  @override
  String get notifToday => 'Сегодня';

  @override
  String get notifYesterday => 'Вчера';

  @override
  String get notifEarlier => 'Ранее';

  @override
  String get notifMessagesElsewhere =>
      'Сообщения здесь не появляются: они остаются в разделе «Чаты».';

  @override
  String get notifEmpty => 'Пока нет уведомлений.';

  @override
  String get notifServiceCertified => 'Pokou certifié';

  @override
  String get notifSettings => 'Настройки уведомлений';

  @override
  String get certPausedTitle => 'Значок приостановлен';

  @override
  String certPausedBody(Object days, Object due, Object since) {
    return 'Платёж от $due не прошёл. Значок скрыт с $since, после $days дней отсрочки.';
  }

  @override
  String get certWhatRemains => 'Что остаётся';

  @override
  String get certRemainsChats => 'Твои чаты и контакты';

  @override
  String get certRemainsTraces =>
      'Записи, уже сохранённые режимом доказательств';

  @override
  String get certWhatPaused => 'Что приостановлено';

  @override
  String get certPausedBadge => 'Значок и проверенное имя';

  @override
  String get certPausedProof =>
      'Режим доказательств для новых сообщений и экспорт с датой';

  @override
  String get certPausedWallet =>
      'Оплата идёт с твоего счёта Mobile Money. Если не хватило средств, пополни его и попробуй снова.';

  @override
  String certPausedPay(Object amount) {
    return 'Оплатить $amount и вернуть значок';
  }

  @override
  String get certChangePlan => 'Сменить тариф';

  @override
  String get annSoldTitle => 'Отметить как проданное';

  @override
  String get annSoldWho =>
      'Кому ты продал? Этот человек сможет оценить сделку.';

  @override
  String annSoldDiscussionOf(Object date) {
    return 'Переписка от $date';
  }

  @override
  String get annSoldOutside => 'Кто-то вне Pokou';

  @override
  String get annSoldOutsideSub => 'Эту продажу нельзя будет оценить';

  @override
  String get annSoldFinalPrice => 'Итоговая цена';

  @override
  String get annSoldPriceHelp => 'Видно только тебе и покупателю';

  @override
  String get annSoldConfirm => 'Подтвердить продажу';

  @override
  String get annSoldBadge => 'Продано';

  @override
  String get annSoldDone => 'Продажа сохранена.';

  @override
  String get annRateTitle => 'Оценить сделку';

  @override
  String get annRateHow => 'Как прошла сделка?';

  @override
  String get annRate1 => 'Разочарован';

  @override
  String get annRate2 => 'Так себе';

  @override
  String get annRate3 => 'Нормально';

  @override
  String get annRate4 => 'Очень хорошо';

  @override
  String get annRate5 => 'Отлично';

  @override
  String annRateStars(Object count) {
    return '$count из 5 звёзд';
  }

  @override
  String get annRateWentWell => 'Что понравилось';

  @override
  String get annTagAsDescribed => 'Соответствует объявлению';

  @override
  String get annTagPunctual => 'Пунктуальность';

  @override
  String get annTagFairPrice => 'Цена соблюдена';

  @override
  String get annTagFriendly => 'Вежливость';

  @override
  String get annTagCommunication => 'Хорошая связь';

  @override
  String get annRateComment => 'Твой отзыв (необязательно)';

  @override
  String get annRateNotice =>
      'Отзыв показывается с твоим именем и первой буквой фамилии. Оценить можно только продажу, подтверждённую продавцом, и только один раз.';

  @override
  String get annRatePublish => 'Опубликовать отзыв';

  @override
  String get annRatePublished => 'Спасибо, отзыв опубликован.';

  @override
  String get annRateAlready => 'Ты уже оценил эту продажу.';

  @override
  String annRateSubtitle(Object product, Object seller) {
    return '$seller · $product';
  }

  @override
  String get backupTitle => 'Резервная копия';

  @override
  String get backupWhere => 'Pokou, зашифровано на твоём телефоне';

  @override
  String get backupLast => 'Последняя копия';

  @override
  String get backupContent => 'Содержимое';

  @override
  String backupContentValue(num count, Object size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count чатов',
      few: '$count чата',
      one: '1 чат',
    );
    return '$_temp0 · $size';
  }

  @override
  String get backupNever => 'Никогда';

  @override
  String get backupExplain =>
      'Чаты шифруются на этом телефоне твоим паролем перед отправкой. Без него их никто не прочитает, даже Pokou: храни его надёжно.';

  @override
  String get backupSetPassword => 'Выбрать пароль';

  @override
  String get backupChangePassword => 'Сменить пароль';

  @override
  String get backupPasswordLabel => 'Пароль резервной копии';

  @override
  String get backupPasswordConfirm => 'Подтверди пароль';

  @override
  String get backupPasswordTooShort => 'Не менее 8 символов.';

  @override
  String get backupPasswordMismatch => 'Пароли не совпадают.';

  @override
  String get backupNow => 'Сохранить сейчас';

  @override
  String get backupDone => 'Копирование завершено.';

  @override
  String get backupDaily => 'Копия создаётся каждый день при запуске Pokou.';

  @override
  String get backupDelete => 'Удалить копию';

  @override
  String get backupFailed => 'Не удалось сохранить. Попробуй снова.';

  @override
  String welcomeBackBaba(Object name) {
    return 'С возвращением, $name! Я нашёл твой аккаунт и резервную копию. Группы, сборы Kory и значок остаются с тобой.';
  }

  @override
  String get welcomeBackOrder =>
      'Сначала чаты и режим доказательств; фото и видео — потом, по Wi-Fi.';

  @override
  String get welcomeBackOldPhone => 'Старый телефон будет отключён.';

  @override
  String get welcomeBackRestore => 'Восстановить';

  @override
  String get welcomeBackSkip => 'Продолжить без восстановления';

  @override
  String get restoreWrongPassword => 'Этот пароль не подходит к копии.';

  @override
  String get restoreCardTitle => 'Восстановление чатов';

  @override
  String restoreCardBody(Object done, Object total) {
    return '$done из $total чатов. Фото и видео — потом, по Wi‑Fi.';
  }

  @override
  String get restoreDone => 'Твои чаты вернулись.';

  @override
  String get koryParticipantsTitle => 'Участники';

  @override
  String koryStepOf(Object step, Object title, Object total) {
    return '$title · шаг $step из $total';
  }

  @override
  String get koryLastName => 'Фамилия';

  @override
  String get koryFirstName => 'Имя';

  @override
  String get koryPhoneField => 'Номер';

  @override
  String get koryAddParticipant => 'Добавить';

  @override
  String koryAddedCount(Object count) {
    return 'Добавлено · $count';
  }

  @override
  String get koryFromContacts => 'Из контактов';

  @override
  String get koryOnPokou => 'В Pokou';

  @override
  String get koryInvitedChip => 'Приглашён';

  @override
  String get koryCollectorChip => 'Сборщик';

  @override
  String koryRemoveParticipant(Object name) {
    return 'Убрать $name';
  }

  @override
  String get koryInviteNote =>
      'Без Pokou человек получит SMS-приглашение. Он остаётся «Приглашённым» до регистрации, а затем вносит обязательство, как все.';

  @override
  String koryContinueWith(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Продолжить с участниками: $count',
      one: 'Продолжить с 1 участником',
      zero: 'Продолжить без участников',
    );
    return '$_temp0';
  }

  @override
  String get koryInvalidPhone => 'Неверный номер.';

  @override
  String get storageManage => 'Управление хранилищем';

  @override
  String get storageBigFiles => 'Файлы больше 5 МБ';

  @override
  String get storageAutoDownload => 'Автозагрузка';

  @override
  String get storageOnWifi => 'По Wi-Fi';

  @override
  String get autoDownloadNone => 'Ничего';

  @override
  String get autoDownloadPhotos => 'Фото';

  @override
  String get autoDownloadPhotosVideos => 'Фото и видео';

  @override
  String get autoDownloadAll => 'Всё';

  @override
  String get storageCallSaver => 'Экономить трафик во время звонков';

  @override
  String get storageCallSaverSub => 'Ниже качество, стабильнее связь';

  @override
  String storagePokouUses(Object size) {
    return 'Pokou · $size';
  }

  @override
  String get storageOtherDiscussion => 'Другие файлы';

  @override
  String get callReconnecting => 'Переподключение…';

  @override
  String get homeSearchEverything => 'Найти контакт, услугу, объявление';

  @override
  String get homeBabaTitle => 'Нужна помощь?';

  @override
  String get homeBabaSub => 'Спроси Baba — он позаботится об остальном.';

  @override
  String homeAlertsActive(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count активных',
      few: '$count активных',
      one: '1 активное',
    );
    return '$_temp0';
  }

  @override
  String homeSeeAllUnread(Object count) {
    return 'Все ($count непрочит.)';
  }

  @override
  String get homeServicesSub => 'Простые сервисы для твоей повседневной жизни.';

  @override
  String get homeKoryOverline => 'СБОРЫ И ТОНТИНЫ';

  @override
  String get homeHonamOverline => '«ПОМОГИ МНЕ»';

  @override
  String get homeAssimeOverline => '«НА РЫНКЕ»';

  @override
  String get homeKoryInProgress => 'KORY • СБОР';

  @override
  String get homeHonamInProgress => 'HONAM • ЗДОРОВЬЕ';

  @override
  String get homeKoryNoMoney => 'Pokou не касается денег';

  @override
  String get discussionsStatusesNews => 'СТАТУСЫ И НОВОСТИ';

  @override
  String get statusMyStatus => 'Мой статус';

  @override
  String get babaAlwaysThere =>
      'Всегда рядом: переведу, перескажу, отвечу на вопросы.';

  @override
  String get koryHeadline => 'Kory · Каури';

  @override
  String get koryWalletChip => 'СО СЧЁТА MOBILE MONEY НА СЧЁТ MOBILE MONEY';

  @override
  String get koryNeverTouches =>
      'Pokou никогда не касается твоих денег. Взносы идут напрямую со счёта Mobile Money на счёт Mobile Money, без посредников.';

  @override
  String get koryMonthActivity => 'АКТИВНОСТЬ ЗА МЕСЯЦ';

  @override
  String get backupDestTitle => 'Куда сохранять';

  @override
  String get backupDestDrive => 'Google Диск';

  @override
  String get backupDestDriveSub =>
      'В твоём аккаунте Google, в скрытой папке, доступной только Pokou';

  @override
  String get backupDestPokou => 'Pokou';

  @override
  String get backupGoogleAccount => 'Аккаунт Google';

  @override
  String get backupChangeAccount => 'Сменить аккаунт';

  @override
  String get backupNoAccount => 'Аккаунт не выбран';

  @override
  String backupWhereDrive(Object email) {
    return 'Google Диск · $email';
  }

  @override
  String get restoreFindDrive => 'Найти копию на Google Диске';

  @override
  String get restoreNoDrive => 'В этом аккаунте Google нет копии Pokou.';

  @override
  String get restoreWelcomeNoBackup =>
      'С возвращением! Если ты сохранял чаты на Google Диске, найди их здесь.';

  @override
  String get marketPriceInvalid =>
      'Цена указана неверно. Введите только сумму, например 5000.';

  @override
  String get marketPublishFailed =>
      'Не удалось опубликовать объявление. Ничего не потеряно: проверьте соединение и попробуйте снова.';

  @override
  String get statusChangeFont => 'Сменить шрифт';

  @override
  String get statusChangeBackground => 'Сменить фон';

  @override
  String statusBackgroundNumber(String number) {
    return 'Фон $number';
  }

  @override
  String get statusVisible24h => 'Виден 24 часа выбранным вами контактам.';

  @override
  String homeUnreadSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count непрочитанных сообщений',
      few: '$count непрочитанных сообщения',
      one: '1 непрочитанное сообщение',
    );
    return '$_temp0';
  }

  @override
  String get homeServicesTitle => 'Сервисы';

  @override
  String get homeKoryShort => 'Общие сборы и тонтины';

  @override
  String get homeHonamShort => 'Доставка ваших лекарств';

  @override
  String get homeAssimeShort => 'Покупайте и продавайте рядом';

  @override
  String homeDaysLeft(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days дней',
      few: '$days дня',
      one: '1 день',
      zero: 'Срок сегодня',
    );
    return '$_temp0';
  }

  @override
  String get emojiNoRecents => 'Здесь появятся недавние эмодзи.';

  @override
  String get emojiSearchHint => 'Поиск эмодзи';

  @override
  String get composerBackspace => 'Стереть';

  @override
  String get messageCopy => 'Копировать';

  @override
  String get messageCopied => 'Сообщение скопировано';

  @override
  String get messageSelectText => 'Выбрать текст';

  @override
  String get messageSelectHint =>
      'Нажмите и удерживайте слово, чтобы выделить его, затем расширьте выделение.';

  @override
  String get messageCopyAll => 'Копировать всё';

  @override
  String get honamUiFilterToReceive => 'Ожидаются';

  @override
  String get honamUiFilterCompleted => 'Завершённые';

  @override
  String get honamUiFilterCancelled => 'Отменённые';

  @override
  String honamUiInProgressCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count заказов в работе',
      few: '$count заказа в работе',
      one: '$count заказ в работе',
    );
    return '$_temp0';
  }

  @override
  String honamUiOrderNo(String id) {
    return '№ $id';
  }

  @override
  String get honamUiPrescription => 'Рецепт';

  @override
  String get honamUiQuotePending => 'Смета ожидается';

  @override
  String get honamUiQuotePendingBody => 'Фармацевт ещё не прислал смету.';

  @override
  String honamUiItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count товаров',
      few: '$count товара',
      one: '$count товар',
    );
    return '$_temp0';
  }

  @override
  String get honamUiSeeMore => 'Показать ещё';

  @override
  String get honamUiSeeLess => 'Свернуть';

  @override
  String get honamUiSeeOrder => 'Открыть заказ';

  @override
  String honamUiDateAt(String date, String time) {
    return '$date в $time';
  }

  @override
  String honamUiSubmittedOn(String date) {
    return 'Отправлен $date';
  }

  @override
  String honamUiQuotedOn(String date) {
    return 'Смета получена $date';
  }

  @override
  String honamUiDeliveredOn(String date) {
    return 'Доставлен $date';
  }

  @override
  String honamUiRejectedOn(String date) {
    return 'Отклонён $date';
  }

  @override
  String honamUiExpiredOn(String date) {
    return 'Смета истекла $date';
  }

  @override
  String honamUiCancelledOn(String date) {
    return 'Отменён $date';
  }

  @override
  String honamUiStepOf(int step, int total) {
    return 'Шаг $step из $total';
  }

  @override
  String get honamUiEmptyTitle => 'Нет заказов в работе';

  @override
  String get honamUiEmptyBody =>
      'Сфотографируйте рецепт: ближайшая аптека пришлёт вам смету.';

  @override
  String get honamUiEmptyCompleted => 'Завершённых заказов пока нет.';

  @override
  String get honamUiEmptyCancelled => 'Отменённых заказов нет.';

  @override
  String get honamUiOrdersError => 'Не удалось загрузить заказы';

  @override
  String get honamUiPharmaciesError => 'Не удалось загрузить аптеки';

  @override
  String honamUiKm(String km) {
    return '$km км';
  }

  @override
  String honamUiCall(String name) {
    return 'Позвонить: $name';
  }

  @override
  String get honamUiSamu => 'Скорая';

  @override
  String get honamUiFire => 'Пожарные';

  @override
  String get honamUiPolice => 'Полиция';

  @override
  String get honamUiHeadSubmitted => 'Рецепт отправлен';

  @override
  String get honamUiHelpSubmitted =>
      'Фармацевт готовит смету. Мы сообщим, как только она придёт.';

  @override
  String get honamUiHeadQuoted => 'Смета получена';

  @override
  String get honamUiHelpQuoted =>
      'Проверьте товары и сумму, затем примите смету.';

  @override
  String get honamUiHeadAccepted => 'Оплатите аптеке';

  @override
  String get honamUiHelpAccepted =>
      'Отправьте сумму из счёта Mobile Money и подтвердите оплату.';

  @override
  String get honamUiHeadPaid => 'Заказ собирают';

  @override
  String get honamUiHelpPaid =>
      'Аптека собирает посылку. Держите код выдачи под рукой.';

  @override
  String get honamUiHeadReady => 'Посылка готова';

  @override
  String get honamUiHelpReady => 'Курьер едет за ней в аптеку.';

  @override
  String get honamUiHeadInDelivery => 'Заказ в пути';

  @override
  String get honamUiHelpInDelivery =>
      'Назовите код курьеру только когда посылка у вас в руках.';

  @override
  String get honamUiHeadDelivered => 'Заказ доставлен!';

  @override
  String get honamUiHelpDelivered => 'Спасибо за заказ в Honam. Берегите себя.';

  @override
  String get honamUiHeadRejected => 'Рецепт отклонён';

  @override
  String get honamUiHelpRejected => 'Вы можете отправить его в другую аптеку.';

  @override
  String get honamUiHeadExpired => 'Смета истекла';

  @override
  String get honamUiHelpExpired =>
      'Смета не была принята вовремя. Вы можете отправить рецепт снова.';

  @override
  String get honamUiHeadCancelled => 'Заказ отменён';

  @override
  String get honamUiHelpCancelled => 'Этот заказ дальше не пойдёт.';

  @override
  String get honamUiDeliveryInfo => 'Отслеживание доставки';

  @override
  String get honamUiNoSteps => 'Этапов пока нет.';

  @override
  String get honamUiItemsTitle => 'Товары в заказе';

  @override
  String get honamUiOrderId => 'Номер заказа';

  @override
  String get honamUiCopy => 'Копировать';

  @override
  String get honamUiOrderIdCopied => 'Номер заказа скопирован';

  @override
  String get honamUiOrderTime => 'Заказ оформлен';

  @override
  String get honamUiQuoteTime => 'Смета получена';

  @override
  String get honamUiPaymentTime => 'Оплата подтверждена';

  @override
  String get honamUiShipTime => 'Курьер выехал';

  @override
  String get honamUiDeliveredTime => 'Посылка вручена';

  @override
  String get honamUiClosedTime => 'Заказ закрыт';

  @override
  String get honamUiPharmacy => 'Аптека';

  @override
  String get honamUiCourier => 'Курьер';

  @override
  String get honamUiNoMessages => 'Сообщений пока нет.';

  @override
  String get honamUiTrack => 'Отследить заказ';

  @override
  String get honamUiRefundTitle => 'Возврат';

  @override
  String honamUiUnitPrice(String price) {
    return '$price за шт.';
  }

  @override
  String get koryHomeNewPot => 'Новый сбор';

  @override
  String koryHomeActivePots(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count активных сборов',
      few: '$count активных сбора',
      one: '$count активный сбор',
      zero: 'Нет активных сборов',
    );
    return '$_temp0';
  }

  @override
  String koryHomeCollected(String amount) {
    return 'Собрано $amount';
  }

  @override
  String get koryHomeSearchHint => 'Найти сбор';

  @override
  String get koryHomeSearchClear => 'Очистить поиск';

  @override
  String get koryHomeFilterAll => 'Все';

  @override
  String get koryHomeFilterCagnottes => 'Сборы';

  @override
  String get koryHomeFilterCotisations => 'Взносы';

  @override
  String get koryHomeFilterTontines => 'Тонтины';

  @override
  String get koryHomeFilterOpen => 'Идут';

  @override
  String get koryHomeFilterClosed => 'Закрытые';

  @override
  String get koryHomeFeatured => 'В центре внимания';

  @override
  String koryHomeDaysLeft(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Осталось $days дней',
      few: 'Осталось $days дня',
      one: 'Остался $days день',
      zero: 'Сегодня последний день',
    );
    return '$_temp0';
  }

  @override
  String get koryHomeOverdue => 'Срок прошёл';

  @override
  String get koryHomeContribute => 'Внести';

  @override
  String get koryHomeView => 'Открыть';

  @override
  String koryHomeRoundOf(String current, String total) {
    return 'Круг $current из $total';
  }

  @override
  String koryHomeBeneficiary(String name) {
    return 'Получатель: $name';
  }

  @override
  String get koryHomeNoMatch => 'Ничего не найдено';

  @override
  String get koryHomeNoMatchBody =>
      'Попробуй другое название или сними фильтр.';

  @override
  String get koryHomeShowAll => 'Показать все';

  @override
  String koryHomePercent(String percent) {
    return '$percent %';
  }

  @override
  String get groupClosedDeleted => 'Эта группа была удалена.';

  @override
  String get groupClosedRemoved => 'Вы больше не состоите в этой группе.';

  @override
  String get statusVideoTooLong =>
      'Видео слишком длинное: для статуса не более 60 секунд.';

  @override
  String get statusVideoLimitHint => 'Видео до 60 секунд';

  @override
  String get homeAdLabel => 'Реклама';

  @override
  String get homeAdCta => 'Подробнее';

  @override
  String get homeBabaHello => 'Привет, я Баба.';

  @override
  String get homeBabaCta => 'Написать Бабе';

  @override
  String get koryXAcceptInvite => 'Принять приглашение';

  @override
  String get koryXAcceptSwap => 'Принять обмен';

  @override
  String get koryXAccepted => 'Принято';

  @override
  String koryXAcceptedOf(String accepted, String total) {
    return 'Приняли: $accepted из $total';
  }

  @override
  String get koryXAcceptedToast => 'Готово: вы участвуете в тонтине.';

  @override
  String get koryXAddMemberHint =>
      'Добавить участника: он платит со следующего срока';

  @override
  String koryXAdminOnly(String title) {
    return '$title · только для администратора';
  }

  @override
  String koryXAdminWithDeputy(String admin, String deputy) {
    return '$admin · заместитель $deputy';
  }

  @override
  String get koryXAdministrator => 'Администратор';

  @override
  String koryXAllAccepted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Все участники ($count) приняли приглашение. Тонтина открыта.',
      one: 'Участник принял приглашение. Тонтина открыта.',
    );
    return '$_temp0';
  }

  @override
  String get koryXAllGroupMembers => 'Все участники чата';

  @override
  String get koryXAllPaid => 'Всё оплачено: сейчас платить нечего.';

  @override
  String get koryXAmount => 'Сумма';

  @override
  String get koryXAmountHidden => 'скрытую сумму';

  @override
  String get koryXAmountLabel => 'Сумма';

  @override
  String koryXAmountPer(String amount, String period) {
    return '$amount, $period';
  }

  @override
  String koryXAmountTo(String amount, String name) {
    return '$amount для $name';
  }

  @override
  String get koryXAmountsLabel => 'Индивидуальные суммы';

  @override
  String get koryXApproveSwap => 'Утвердить обмен';

  @override
  String get koryXBeneficiary => 'Получатель';

  @override
  String get koryXBeneficiaryField => 'Получатель (необязательно)';

  @override
  String get koryXCalendar => 'Календарь кругов';

  @override
  String koryXCalendarDay(String day) {
    return 'Календарь кругов · выплата $day-го числа';
  }

  @override
  String get koryXCalendarUpdated => 'Обмен утверждён: календарь обновлён.';

  @override
  String get koryXCancelled => 'Отменён';

  @override
  String get koryXCancelledRounds => 'Отменённые круги';

  @override
  String get koryXCaptureAdded => 'Снимок SMS добавлен';

  @override
  String get koryXChangeAmount => 'Изменить сумму';

  @override
  String get koryXChangeCollector => 'Сменить сборщика';

  @override
  String get koryXChangeCollectorSub =>
      'Участник взноса; все получат уведомление';

  @override
  String get koryXCheckAndCreate => 'Проверить и создать';

  @override
  String get koryXCheckWallet =>
      'Проверьте в приложении Mobile Money или в SMS оператора. Каждый ответ фиксируется в журнале с датой и временем.';

  @override
  String get koryXCheckWalletShort => 'Проверьте счёт Mobile Money и ответьте';

  @override
  String get koryXChoose => 'Выбрать';

  @override
  String get koryXChooseMembers => 'Выбрать участников';

  @override
  String get koryXChooseMembersSub =>
      'Например, только взрослые участники группы';

  @override
  String koryXClosesOn(String date) {
    return 'закрытие $date';
  }

  @override
  String get koryXClosing => 'Закрытие';

  @override
  String get koryXCoOrganizer => 'Соорганизатор · подтверждает';

  @override
  String get koryXCollectType => 'Тип сбора';

  @override
  String get koryXCollectorLabel => 'Сборщик';

  @override
  String koryXCollectorWallet(String wallet) {
    return 'Сборщик · $wallet';
  }

  @override
  String koryXConcernedMembers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Участники · $count',
      one: 'Участник · 1',
    );
    return '$_temp0';
  }

  @override
  String get koryXConfirmReceipts => 'Подтверждают получение';

  @override
  String koryXConfirmedOf(String done, String total) {
    return 'Подтверждено: $done из $total';
  }

  @override
  String koryXConfirmedOnExpected(String expected) {
    return 'подтверждено из $expected ожидаемых';
  }

  @override
  String koryXConfirmedOnPlanned(String planned) {
    return 'подтверждено из $planned запланированных';
  }

  @override
  String koryXContestedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count оспорено',
      one: '1 оспорено',
    );
    return '$_temp0';
  }

  @override
  String get koryXContestedThenConfirmed => 'оспорено, затем подтверждено';

  @override
  String get koryXContinue => 'Продолжить';

  @override
  String koryXContinueWithMembers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Продолжить: участников $count',
      one: 'Продолжить с 1 участником',
    );
    return '$_temp0';
  }

  @override
  String koryXContributeAmount(String amount) {
    return 'Внести $amount';
  }

  @override
  String koryXContributionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count взносов',
      few: '$count взноса',
      one: '$count взнос',
      zero: 'Нет взносов',
    );
    return '$_temp0';
  }

  @override
  String get koryXCotisationJournal => 'Журнал взноса';

  @override
  String get koryXCotisationStopped =>
      'Этот взнос остановлен. Журнал остаётся доступным.';

  @override
  String get koryXCreateCagnotte => 'Создать сбор';

  @override
  String get koryXCreateCotisation => 'Создать взнос';

  @override
  String get koryXCsvAmount => 'Сумма (FCFA)';

  @override
  String get koryXCsvDate => 'Дата';

  @override
  String get koryXCsvEvent => 'Событие';

  @override
  String get koryXCsvPerson => 'Участник';

  @override
  String get koryXCsvReference => 'Ссылка';

  @override
  String get koryXCsvStatus => 'Статус';

  @override
  String get koryXDeclared => 'Заявлено';

  @override
  String get koryXDeclaredLabel => 'Всего заявлено';

  @override
  String koryXDeclaredUntil(String name) {
    return 'Ваш взнос остаётся «Заявленным», пока $name не подтвердит получение. Вы получите уведомление, как только он подтвердит или оспорит.';
  }

  @override
  String get koryXDeclineConfirm =>
      'Вы не будете участвовать в тонтине. Администратор получит уведомление.';

  @override
  String get koryXDeclineInvite => 'Отклонить приглашение';

  @override
  String get koryXDeclinedInvite => 'Отказался';

  @override
  String get koryXDeputy => 'Заместитель';

  @override
  String koryXDeputyIs(String name) {
    return 'Заместитель администратора: $name';
  }

  @override
  String koryXDeputyNotice(String name) {
    return 'У $name те же права, что и у вас: напоминать, утверждать обмен месяцами, переходить к следующему кругу, распускать тонтину.';
  }

  @override
  String koryXDialUssd(String operator) {
    return 'Набрать USSD-код $operator';
  }

  @override
  String get koryXDissolve => 'Распустить тонтину';

  @override
  String get koryXDissolveFinal =>
      'Роспуск останавливает тонтину для всех. Это окончательно.';

  @override
  String get koryXDissolveNoMoreRounds => 'Новые круги больше не начинаются.';

  @override
  String koryXDissolveNotified(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Все участники ($count) получат уведомление с причиной.',
      one: 'Участник получит уведомление с причиной.',
    );
    return '$_temp0';
  }

  @override
  String get koryXDissolveSettle =>
      'То, что было переведено между участниками, вы решаете между собой: Pokou никогда не касался денег.';

  @override
  String get koryXDissolved => 'Распущена';

  @override
  String koryXDissolvedReason(String reason) {
    return 'Причина: «$reason». Журнал и отчёт остаются доступными.';
  }

  @override
  String get koryXDissolvedTitle => 'Тонтина распущена';

  @override
  String koryXDrawAt(String date, String time) {
    return 'Жеребьёвка · $date, $time';
  }

  @override
  String get koryXDrawAtStart => 'Жеребьёвка при запуске';

  @override
  String get koryXDrawAtStartSub =>
      'Проводит Pokou, фиксируется, не повторяется';

  @override
  String get koryXDrawLogged => 'Зафиксированная жеребьёвка';

  @override
  String koryXDrawnOn(String date) {
    return 'Порядок определён жеребьёвкой $date и зафиксирован.';
  }

  @override
  String get koryXDue => 'Ожидается';

  @override
  String koryXDueOn(String month, String day) {
    return '$month · срок $day';
  }

  @override
  String koryXEach(String amount) {
    return 'по $amount';
  }

  @override
  String get koryXEditCotisation => 'Изменить или остановить взнос';

  @override
  String get koryXEditCotisationTitle => 'Изменить взнос';

  @override
  String koryXEditNotice(int count, String month) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Долг за $month сохраняется, прошлые месяцы остаются в журнале. Все участники ($count) получат уведомление.',
      one:
          'Долг за $month сохраняется, прошлые месяцы остаются в журнале. Участник получит уведомление.',
    );
    return '$_temp0';
  }

  @override
  String koryXEditableRemaining(String amount) {
    return 'Можно изменить · осталось внести $amount';
  }

  @override
  String get koryXEnd => 'Окончание';

  @override
  String get koryXEveryFortnight => 'Раз в две недели';

  @override
  String get koryXEveryMonth => 'Каждый месяц';

  @override
  String get koryXEveryQuarter => 'Каждый квартал';

  @override
  String get koryXEveryWeek => 'Каждую неделю';

  @override
  String get koryXEvtClosed => 'Сбор закрыт.';

  @override
  String koryXEvtConfirmed(String reviewer, String amount, String who) {
    return '$reviewer подтверждает $amount от $who';
  }

  @override
  String koryXEvtContested(String reviewer, String amount, String who) {
    return '$reviewer оспаривает $amount от $who';
  }

  @override
  String koryXEvtContestedReason(
    String reviewer,
    String amount,
    String who,
    String reason,
  ) {
    return '$reviewer оспаривает $amount от $who: «$reason»';
  }

  @override
  String koryXEvtCreated(String name, String kind) {
    return '$name создаёт сбор ($kind)';
  }

  @override
  String koryXEvtDeclared(String who, String amount) {
    return '$who заявляет $amount';
  }

  @override
  String koryXEvtDeclaredRef(String who, String amount, String ref) {
    return '$who заявляет $amount · ссылка $ref';
  }

  @override
  String koryXEvtDissolved(String reason) {
    return 'Тонтина распущена: «$reason»';
  }

  @override
  String koryXEvtDrawn(String seal) {
    return 'Pokou провёл жеребьёвку порядка кругов · отпечаток $seal';
  }

  @override
  String koryXEvtExtended(String date) {
    return 'Сбор продлён до $date';
  }

  @override
  String get koryXEvtOrderFixed =>
      'Порядок кругов закреплён; тонтина начинается';

  @override
  String koryXEvtSwap(String a, String b) {
    return '$a и $b поменялись месяцами';
  }

  @override
  String get koryXExportCsv => 'Экспорт в CSV';

  @override
  String get koryXExportPdf => 'Экспорт в PDF';

  @override
  String get koryXFilterAll => 'Все';

  @override
  String get koryXFilterConfirmed => 'Подтверждённые';

  @override
  String get koryXFilterContested => 'Оспоренные';

  @override
  String koryXFirmRemaining(String amount) {
    return 'Окончательно · осталось внести $amount';
  }

  @override
  String get koryXFirstDue => 'Первый срок';

  @override
  String get koryXFirstRound => 'Первый круг';

  @override
  String get koryXFixOrder => 'Я сам задаю порядок';

  @override
  String get koryXFixOrderSub => 'Каждый видит свой месяц с самого начала';

  @override
  String koryXFixedAt(String date) {
    return 'Порядок задан администратором · $date';
  }

  @override
  String koryXFixedOn(String date) {
    return 'Порядок задан администратором $date и зафиксирован.';
  }

  @override
  String get koryXFixedOrder => 'Порядок задан администратором';

  @override
  String get koryXFreeNotice =>
      'Без комиссии. Pokou не касается денег: каждый платит сборщику со своего счёта Mobile Money.';

  @override
  String koryXFromDueOf(String date) {
    return 'Начиная со срока $date';
  }

  @override
  String get koryXGoalLabel => 'Цель';

  @override
  String koryXGroupPeople(int count, String name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$name · $count человек',
      few: '$name · $count человека',
      one: '$name · 1 человек',
    );
    return '$_temp0';
  }

  @override
  String koryXHaveContributed(String done, String total) {
    return 'Заплатили: $done из $total';
  }

  @override
  String koryXHoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ч назад',
      one: '1 ч назад',
    );
    return '$_temp0';
  }

  @override
  String get koryXISent => 'Я отправил(а)';

  @override
  String get koryXInProgress => 'идёт';

  @override
  String koryXIncludingYou(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count, включая вас',
      one: 'Только вы',
    );
    return '$_temp0';
  }

  @override
  String get koryXIndividualAmounts => 'Индивидуальные суммы';

  @override
  String get koryXInvitation => 'Приглашение';

  @override
  String get koryXJoinAndPledge => 'Присоединиться и пообещать';

  @override
  String get koryXJoinNotice =>
      'Pokou не касается денег. Вы обещаете сумму, затем переводите её сборщику со своего счёта Mobile Money и заявляете платёж.';

  @override
  String get koryXJournalLocked =>
      'Каждое действие фиксируется с датой и временем, и его нельзя удалить, даже организатору.';

  @override
  String get koryXKoryPlus => 'Kory Plus';

  @override
  String get koryXLastDue => 'Последний срок';

  @override
  String koryXLastDueOn(String date) {
    return 'Последний срок: $date';
  }

  @override
  String get koryXLate => 'Просрочено';

  @override
  String koryXLateCount(String count) {
    return 'Просрочено · $count';
  }

  @override
  String koryXLeveeCaption(int count, String amount) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Участников: $count × $amount',
      one: '1 участник × $amount',
    );
    return '$_temp0';
  }

  @override
  String get koryXLeveePerRound => 'Выплата за круг';

  @override
  String koryXLinkFrom(String name) {
    return 'Организатор: $name';
  }

  @override
  String get koryXLinkedChat => 'Связанный чат';

  @override
  String get koryXMakeCoOrganizer => 'Назначить соорганизатором';

  @override
  String get koryXMakeDeputy => 'Назначить заместителем';

  @override
  String get koryXMembersAndOrder => 'Участники и порядок';

  @override
  String get koryXMembersAndRounds => 'Участники и круги';

  @override
  String koryXMembersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Участники · $count',
      one: 'Участники · 1',
    );
    return '$_temp0';
  }

  @override
  String get koryXMembersLabel => 'Участники';

  @override
  String get koryXMembersNoticeAlone =>
      'Получение подтверждаете вы. Тот, кто вступит в группу позже, не платит автоматически: вы добавляете его во взнос, и он платит со следующего срока.';

  @override
  String koryXMembersNoticeWith(String name) {
    return 'Получение подтверждаете вы и $name. Тот, кто вступит в группу позже, не платит автоматически: вы добавляете его во взнос, и он платит со следующего срока.';
  }

  @override
  String koryXMembersTimes(int count, String amount, String period) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Участников: $count × $amount, $period',
      one: '1 участник × $amount, $period',
    );
    return '$_temp0';
  }

  @override
  String get koryXMembersTitle => 'Участники';

  @override
  String get koryXMessageOptional => 'Сообщение (необязательно)';

  @override
  String koryXMinutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count мин назад',
      one: '1 мин назад',
    );
    return '$_temp0';
  }

  @override
  String get koryXMoreActions => 'Другие действия';

  @override
  String get koryXMyDues => 'Мои сроки';

  @override
  String get koryXMyLevee => 'Моя выплата';

  @override
  String koryXMyLeveeOf(String month) {
    return 'Ваша выплата за $month';
  }

  @override
  String koryXMyPledgeAmount(String amount) {
    return 'Моё обещание · $amount';
  }

  @override
  String get koryXName => 'Название';

  @override
  String get koryXNeedFirstDue => 'Выберите дату первого срока.';

  @override
  String get koryXNeedGroup =>
      'Тонтина создаётся из группового чата: выберите его.';

  @override
  String get koryXNewAmountPerMember => 'Новая сумма на участника';

  @override
  String get koryXNewCotisation => 'Новый взнос';

  @override
  String get koryXNewTontine => 'Новая тонтина';

  @override
  String koryXNextDueIn(int days, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Следующий срок · $date, через $days дней',
      few: 'Следующий срок · $date, через $days дня',
      one: 'Следующий срок · $date, завтра',
      zero: 'Следующий срок · $date, сегодня',
    );
    return '$_temp0';
  }

  @override
  String get koryXNextDues => 'Ближайшие сроки';

  @override
  String get koryXNextRounds => 'Следующие круги';

  @override
  String get koryXNoDeputyNotice =>
      'Без заместителя тонтиной управляете только вы: напоминания, обмен месяцами, следующий круг, роспуск.';

  @override
  String get koryXNoDueYet =>
      'Сроков пока нет: график начинается с первой выбранной даты.';

  @override
  String get koryXNoEnd => 'Без даты окончания';

  @override
  String get koryXNoGroups => 'Групповых чатов пока нет.';

  @override
  String get koryXNoLinkedChat => 'Без чата';

  @override
  String get koryXNoSwapPossible => 'Ни один будущий месяц нельзя обменять.';

  @override
  String get koryXNoTransferNotice =>
      'Pokou не переводит деньги. Перед подтверждением проверьте имя получателя, которое показывает ваш оператор. Действуют комиссии вашего оператора.';

  @override
  String get koryXNotNow => 'Не сейчас';

  @override
  String get koryXNothingToConfirm => 'Пока подтверждать нечего.';

  @override
  String koryXOfWhichToConfirm(String amount) {
    return 'из них $amount ждут подтверждения';
  }

  @override
  String koryXOnDay(String date) {
    return 'дата: $date';
  }

  @override
  String koryXOnGoalOf(String amount) {
    return 'из цели $amount';
  }

  @override
  String get koryXOnlyYouConfirm =>
      'Проверьте в приложении Mobile Money или в SMS оператора. Только вы подтверждаете полученное; каждый ответ фиксируется в журнале.';

  @override
  String get koryXOnlyYouConfirmShort =>
      'Это ваша выплата: подтверждаете только вы';

  @override
  String koryXOpenAndInvite(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Открыть и пригласить участников: $count',
      one: 'Открыть и пригласить 1 участника',
    );
    return '$_temp0';
  }

  @override
  String get koryXOpenPot => 'Открыть сбор';

  @override
  String get koryXOrganizerCollector => 'Организатор · сборщик';

  @override
  String get koryXOrganizerSide => 'вид организатора';

  @override
  String koryXOrganizerView(String title) {
    return '$title · вид организатора';
  }

  @override
  String koryXOutOf(String done, String total) {
    return '$done из $total';
  }

  @override
  String koryXOverdueSince(String date) {
    return 'Срок $date пропущен';
  }

  @override
  String koryXPaidOf(String paid, String total) {
    return 'Оплатили: $paid из $total';
  }

  @override
  String get koryXParticipants => 'Участники';

  @override
  String get koryXPastRounds => 'Прошедшие круги';

  @override
  String get koryXPause => 'Приостановить';

  @override
  String koryXPauseSub(String date) {
    return 'Срока $date не будет; со следующего всё продолжится';
  }

  @override
  String koryXPendingSubtitle(String group) {
    return 'Kory Plus · $group · ждём участников';
  }

  @override
  String koryXPeople(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count человек',
      few: '$count человека',
      one: '1 человек',
    );
    return '$_temp0';
  }

  @override
  String get koryXPeriodBiweekly => 'раз в две недели';

  @override
  String koryXPeriodCounts(String up, String pending, String late) {
    return 'Оплатили: $up · ждут подтверждения: $pending · просрочили: $late';
  }

  @override
  String get koryXPeriodQuarterly => 'каждый квартал';

  @override
  String get koryXPeriodicity => 'Периодичность';

  @override
  String get koryXPickCollector => 'Выберите нового сборщика.';

  @override
  String get koryXPlannedPerDue => 'Итого на каждый срок';

  @override
  String koryXPlannedTo(String name) {
    return 'Запланировано · перевести $name';
  }

  @override
  String get koryXPreviousDues => 'Прошлые сроки';

  @override
  String get koryXReasonRequired => 'Причина (обязательно)';

  @override
  String koryXRecapNotice(int count, String group) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Все участники ($count) получат уведомление из «$group».',
      one: 'Участник получит уведомление из «$group».',
    );
    return '$_temp0';
  }

  @override
  String get koryXRecapNoticeAlone =>
      'Затем добавьте участников по номеру или поделитесь ссылкой на взнос.';

  @override
  String koryXRefShort(String ref) {
    return 'ссылка $ref';
  }

  @override
  String get koryXReferenceLabel => 'Укажите ссылку';

  @override
  String get koryXRefuse => 'Отказать';

  @override
  String get koryXRejectNeedsReason =>
      '«Не получено» требует причины; взнос становится «Оспоренным», а человек получает уведомление.';

  @override
  String get koryXRemainingLabel => 'Осталось собрать';

  @override
  String get koryXRemindHint => 'Напомните им: каждый получит уведомление.';

  @override
  String get koryXRemindLate => 'Напомнить должникам';

  @override
  String koryXRemindMembers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Напомнить участникам: $count',
      one: 'Напомнить 1 участнику',
      zero: 'Все ответили',
    );
    return '$_temp0';
  }

  @override
  String get koryXRemindTooSoon =>
      'Напоминание уже отправлено менее 12 ч назад.';

  @override
  String koryXReminded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Напоминание отправлено, получателей: $count.',
      one: 'Напоминание отправлено 1 человеку.',
      zero: 'Напоминать некому.',
    );
    return '$_temp0';
  }

  @override
  String koryXRemindedAt(String date, String time) {
    return 'Напоминание отправлено $date в $time; каждый может отключить уведомления.';
  }

  @override
  String get koryXRemoveCapture => 'Убрать снимок';

  @override
  String get koryXReport => 'Отчёт';

  @override
  String get koryXReportKept =>
      'Отчёт и журнал остаются доступными и экспортируемыми для всех, даже если тонтина распущена.';

  @override
  String get koryXReportMeaning =>
      '«Заплатил» означает «подтверждено получателем круга»: Pokou никогда не видит денег.';

  @override
  String get koryXReportTitle => 'Отчёт тонтины';

  @override
  String get koryXRequestSent => 'Запрос отправлен.';

  @override
  String koryXRoundCounts(String confirmed, String declared, String late) {
    return 'Подтверждено: $confirmed · заявлено: $declared · просрочено: $late';
  }

  @override
  String koryXRoundOfMonth(String number, String total, String month) {
    return 'Круг $number из $total · $month';
  }

  @override
  String koryXRoundsSpan(int count, String from, String to) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count · с $from по $to',
      one: '1 · в $from',
    );
    return '$_temp0';
  }

  @override
  String koryXSaveAndNotify(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Сохранить и уведомить участников: $count',
      one: 'Сохранить и уведомить участника',
    );
    return '$_temp0';
  }

  @override
  String get koryXSavedAndNotified => 'Сохранено. Участники уведомлены.';

  @override
  String koryXSeal(String seal) {
    return 'Проводит Pokou, фиксируется, не повторяется · отпечаток $seal';
  }

  @override
  String get koryXSeeJournal => 'Весь журнал';

  @override
  String get koryXSeeReport => 'Открыть отчёт тонтины';

  @override
  String get koryXSendRequest => 'Отправить запрос';

  @override
  String koryXSendRequestTo(String name) {
    return 'Отправить запрос: $name';
  }

  @override
  String get koryXSentAt => 'Отправлено';

  @override
  String get koryXShareLink => 'Поделиться ссылкой';

  @override
  String get koryXSmsCaptureAttached => 'Снимок SMS приложен';

  @override
  String get koryXSomeoneDeclined =>
      'Кто-то отказался: когда все остальные примут приглашение, можно начать без него или распустить тонтину.';

  @override
  String koryXStakeDue(String amount, String date) {
    return '$amount с участника · срок $date';
  }

  @override
  String get koryXStakeLabel => 'Взнос с участника';

  @override
  String get koryXStakePerMember => 'Взнос с участника';

  @override
  String koryXStartWithout(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Начать без отказавшихся ($count)',
      one: 'Начать без отказавшегося',
    );
    return '$_temp0';
  }

  @override
  String get koryXStartsWhenAllAccept =>
      'Тонтина начинается, когда все участники примут приглашение. Все получат уведомление, и тогда порядок кругов будет закреплён.';

  @override
  String get koryXStatusAfter => 'Статус после заявления';

  @override
  String get koryXStepParams => 'Шаг 1 из 3 · параметры';

  @override
  String get koryXStopConfirm =>
      'После текущего срока новых не будет. Долги сохраняются, журнал остаётся доступным.';

  @override
  String get koryXStopCotisation => 'Остановить взнос';

  @override
  String get koryXSwapCalendarNotice =>
      'Календарь меняется для всех; это фиксируется в журнале.';

  @override
  String get koryXSwapMyMonth => 'Обменять мой месяц';

  @override
  String get koryXSwapNotice =>
      'Этот календарь видят все. Обмен месяцами проходит между двумя участниками с согласия администратора.';

  @override
  String koryXSwapRequest(String a, String b) {
    return 'Обмен месяцами: $a и $b';
  }

  @override
  String koryXSwapRounds(String a, String b) {
    return 'Круг $a на круг $b';
  }

  @override
  String get koryXSwapStep1 => 'Вы отправляете запрос';

  @override
  String koryXSwapStep2(String name) {
    return '$name соглашается';
  }

  @override
  String koryXSwapStep3(String name) {
    return '$name, администратор, утверждает';
  }

  @override
  String get koryXSwapWaitingAdmin => 'Принято · ждём администратора';

  @override
  String koryXSwapWaitingMember(String name) {
    return 'Ждём ответа: $name';
  }

  @override
  String get koryXThisRound => 'Этот круг';

  @override
  String koryXToConfirmCount(String count) {
    return 'Ждут подтверждения · $count';
  }

  @override
  String koryXTodayAt(String time) {
    return 'Сегодня, $time';
  }

  @override
  String get koryXTontineDone => 'Тонтина завершена: все круги прошли.';

  @override
  String koryXTontineInviteFrom(String name) {
    return 'Тонтина Kory Plus · приглашение от $name';
  }

  @override
  String get koryXTontinePlus => 'Тонтина Plus';

  @override
  String get koryXTontineStarts => 'Тонтина начинается';

  @override
  String koryXTontineStep(String step) {
    return 'Kory Plus · шаг $step из 3';
  }

  @override
  String koryXTontineStepOf(String title, String step) {
    return '$title · шаг $step из 3';
  }

  @override
  String get koryXTransactionRef => 'Номер транзакции';

  @override
  String get koryXTransactionRefHelp =>
      'Он указан в SMS-подтверждении от оператора.';

  @override
  String get koryXUpcoming => 'Впереди';

  @override
  String get koryXVisibleToAll => 'Видны всем';

  @override
  String koryXVisibleToAllMembers(String title) {
    return '$title · виден всем участникам';
  }

  @override
  String get koryXVisibleToCollector => 'Видны только сборщику';

  @override
  String get koryXWaiting => 'Ожидание';

  @override
  String get koryXWhatHappensNext => 'Что будет дальше';

  @override
  String get koryXWhatToChange => 'Что вы хотите изменить?';

  @override
  String get koryXWhichJournal => 'Какой журнал открыть?';

  @override
  String get koryXWithAnotherMember => 'с другим участником';

  @override
  String get koryXWithWhom => 'С кем?';

  @override
  String get koryXWithdrawRequest => 'Отозвать запрос';

  @override
  String get koryXYouAccepted =>
      'Вы приняли приглашение. Тонтина начнётся, когда ответят все.';

  @override
  String koryXYouAnd(String name) {
    return 'Вы и $name';
  }

  @override
  String get koryXYouDeclined => 'Вы отклонили это приглашение.';

  @override
  String get koryXYouReceive => 'Вы получаете выплату этого круга';

  @override
  String get koryXYourContributions => 'Ваши взносы';

  @override
  String get koryXYourMonth => 'Ваш месяц';

  @override
  String get koryXUpToDate => 'Оплачено';

  @override
  String get koryXPlusFeeTitle => 'Плата за открытие Kory Plus';

  @override
  String koryXPlusFeeBody(String ht, String ttc) {
    return '$ht без НДС ($ttc с НДС) с участника, один раз, мобильными деньгами или картой.';
  }

  @override
  String koryXPlusFeePaidOf(String paid, String total) {
    return 'Оплатили $paid из $total участников';
  }

  @override
  String koryXPayAndJoin(String amount) {
    return 'Оплатить $amount и вступить';
  }

  @override
  String koryXPayMyFee(String amount) {
    return 'Оплатить взнос · $amount';
  }

  @override
  String get koryXFeePaymentPending =>
      'Платёж подтверждается. Страница обновится, как только он поступит.';

  @override
  String get koryXFeePaid => 'Оплачено';

  @override
  String get koryXFeeYouPaid => 'Взнос оплачен: ты участник тонтины.';

  @override
  String get koryXStartsWhenAllPaid =>
      'Тонтина начнётся, как только все участники оплатят взнос за открытие.';

  @override
  String get linkCall => 'Позвонить';

  @override
  String get linkWriteOnPokou => 'Написать в Pokou';

  @override
  String get linkCopy => 'Копировать';

  @override
  String get linkCopied => 'Скопировано';

  @override
  String get linkDial => 'Набрать этот код';

  @override
  String get linkOpen => 'Открыть ссылку';

  @override
  String get linkSendEmail => 'Написать письмо';

  @override
  String get linkOpenFailed =>
      'Не удалось открыть эту ссылку на этом телефоне.';

  @override
  String get koryFrozenTitle => 'Сбор приостановлен командой Pokou';

  @override
  String koryFrozenBody(String reason) {
    return 'Пока идёт проверка, сбор можно просматривать, но ничего изменить нельзя. Причина: $reason';
  }

  @override
  String get courierStatusRejected => 'Заявка отклонена';

  @override
  String get courierRejectedBody =>
      'Команда Pokou не приняла твою заявку курьера. Напиши в поддержку, чтобы узнать подробности.';

  @override
  String get welcomeServiceStatus => 'Делитесь статусами, они видны 24 ч';

  @override
  String get welcomeServiceProof => 'Сохраняйте доказательства своих переписок';

  @override
  String get authPhoneGenericHint => 'Номер телефона';

  @override
  String get authContactsNotice =>
      'Люди, у которых ваш номер уже есть в контактах, смогут найти вас в Pokou.';

  @override
  String get authAcceptIntro =>
      'Продолжая, вы подтверждаете, что вам не меньше 13 лет, и принимаете ';

  @override
  String get authAcceptAnd => ' и ';

  @override
  String get authAcceptEnd => '.';

  @override
  String get authVerifyButton => 'Проверить';

  @override
  String get otpDigitsLabel => 'Код из 6 цифр';

  @override
  String get otpAutoFilled => 'Код заполнен автоматически';

  @override
  String get otpAutoVerifyNote =>
      'Как только введены 6 цифр, проверка запускается сама.';

  @override
  String get otpErrorHint =>
      'Проверьте последнее полученное SMS. После 5-й неудачной попытки ввод блокируется на 15 минут.';

  @override
  String otpWrongAttempts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Неверный код. У вас осталось $count попытки.',
      many: 'Неверный код. У вас осталось $count попыток.',
      few: 'Неверный код. У вас осталось $count попытки.',
      one: 'Неверный код. У вас осталась $count попытка.',
    );
    return '$_temp0';
  }

  @override
  String get twoStepPinLabel => 'PIN-код из 6 цифр';

  @override
  String get twoStepRecoveryNote =>
      'Без PIN-кода снова войти можно будет через 7 дней. Эта задержка останавливает того, кто мог завладеть вашим номером.';

  @override
  String get homeKoryCardSubtitle => 'Сборы';

  @override
  String get homeHonamCardSubtitle => 'Аптеки';

  @override
  String get marketSubtitle => 'Объявления';

  @override
  String get onbAnalyticsSub => 'Анонимно, чтобы улучшать приложение';

  @override
  String get onbMarketingSub => 'Уведомлением или по SMS';

  @override
  String get onbStart => 'Поехали';

  @override
  String get onbAiTag => 'ИИ';

  @override
  String get onbBabaRole => 'Помощник Pokou';

  @override
  String get onbBabaAiNotice =>
      'Баба — искусственный интеллект: только сообщения, которые вы ей пишете, отправляются в её ИИ-сервис, с вашего согласия. Она не читает другие ваши чаты и никогда не попросит код из SMS.';

  @override
  String onbBabaReady(String name) {
    return 'Ваш аккаунт готов, $name! Я здесь, чтобы помочь вам освоиться в Pokou.';
  }

  @override
  String onbFoundCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Готово! $count ваших контакта уже в Pokou:',
      many: 'Готово! $count ваших контактов уже в Pokou:',
      few: 'Готово! $count ваших контакта уже в Pokou:',
      one: 'Готово! $count ваш контакт уже в Pokou:',
    );
    return '$_temp0';
  }

  @override
  String onbSeeAllFound(int count) {
    return 'Посмотреть контакты ($count)';
  }

  @override
  String get onbWrite => 'Написать';

  @override
  String get onbInviteOthers =>
      'Для остальных я подготовлю приглашение, которое можно отправить по SMS или в WhatsApp, если хотите.';

  @override
  String get onbInviteMine => 'Пригласить близких';

  @override
  String get onbGoToChats => 'Перейти к моим чатам';

  @override
  String get emptyChatsTitle => 'Здесь появятся ваши чаты';

  @override
  String get emptyChatsBody =>
      'Найдите близких, у которых уже есть Pokou, или пригласите остальных по SMS.';

  @override
  String get emptyChatsFind => 'Найти близких';

  @override
  String get emptyChatsInviteSms => 'Пригласить по SMS';

  @override
  String get emptyKoryTitle => 'Пока нет ни одного сбора';

  @override
  String get emptyKoryBody =>
      'День рождения, свадьба, тонтина с коллегами: каждый берёт обязательство, а затем переводит деньги со своего счёта Mobile Money.';

  @override
  String get emptyKoryJoinLink => 'Присоединиться по ссылке';

  @override
  String get emptyKoryNoMoney =>
      'Pokou никогда не касается денег и не берёт никакой комиссии со сборов.';

  @override
  String get emptyHonamNotEmergency =>
      'Honam — не служба экстренной помощи. В экстренном случае звоните в службы спасения.';

  @override
  String get emptyAssimeTitle => 'Нет объявлений';

  @override
  String emptyAssimeTitleIn(String city) {
    return 'Нет объявлений в городе $city';
  }

  @override
  String emptyAssimeBody(String query) {
    return 'Пока никто рядом с вами не продаёт «$query».';
  }

  @override
  String get emptyAssimeAlert => 'Создать оповещение';

  @override
  String get emptyAssimeAlertDone =>
      'Оповещение создано: вы получите уведомление, как только появится подходящее объявление.';

  @override
  String emptyAssimeWholeCountry(String country) {
    return 'Искать по всей стране: $country';
  }

  @override
  String get emptyAssimeEverywhere => 'Искать везде';

  @override
  String get emptyAssimeAlertNote =>
      'Оповещение присылает не более одного уведомления в день.';

  @override
  String get lot1SoonTitle => 'Скоро: Kory, Honam, Assimé';

  @override
  String get lot1SoonBody =>
      'Сборы, аптеки и объявления появляются город за городом.';

  @override
  String get lot1SoonNotify => 'Сообщить мне';

  @override
  String get lot1SoonNoted =>
      'Записано: вы получите уведомление, как только сервис откроется в вашем городе.';

  @override
  String welcomeBackBabaLot1(String name) {
    return 'С возвращением, $name! Я нашёл ваш аккаунт и резервную копию. Ваши группы, чаты и значок остаются с вами.';
  }

  @override
  String get notifDirect => 'Личные чаты';

  @override
  String get notifPreview => 'Предпросмотр сообщения';

  @override
  String get notifPreviewSub =>
      'Текст не показывается на заблокированном экране';

  @override
  String get notifReactions => 'Реакции';

  @override
  String get notifRingtone => 'Мелодия звонка';

  @override
  String get notifVibrate => 'Вибрация';

  @override
  String get notifModules => 'Модули';

  @override
  String get notifModuleKorySub =>
      'Обязательства, напоминания о взносах, закрытия';

  @override
  String get notifModuleHonamSub => 'Сметы, доставка, код выдачи';

  @override
  String get notifModuleAssimeSub =>
      'Оповещения по поиску, не чаще одного в день';

  @override
  String get notifRingtoneNote => 'Пока доступна только мелодия Pokou.';

  @override
  String get accountSecurityTitle => 'Аккаунт и безопасность';

  @override
  String get accountSecurityWarning =>
      'Pokou никогда не попросит у вас PIN-код или код из SMS — ни в сообщении, ни по телефону.';

  @override
  String get accountPinTitle => 'PIN-код';

  @override
  String get accountPinRowSub => 'Запрашивается на новом телефоне';

  @override
  String get accountPinOn => 'Включён';

  @override
  String get accountPinOff => 'Выключен';

  @override
  String get accountPinUnknown => 'Недоступно';

  @override
  String get accountPinIntro =>
      'Выберите код из 6 цифр. Он запрашивается, когда ваш номер входит в систему на новом телефоне.';

  @override
  String get accountPinCurrent => 'Ваш текущий код';

  @override
  String get accountPinChoose => 'Выберите код';

  @override
  String get accountPinConfirm => 'Подтвердите код';

  @override
  String get accountPinMismatch => 'Коды не совпадают. Выберите код ещё раз.';

  @override
  String get accountPinReminder => 'Иногда спрашивать его снова';

  @override
  String get accountPinReminderSub => 'Чтобы не забыть';

  @override
  String get accountPinNote =>
      'PIN-код защищает ваш аккаунт, если кто-то завладеет вашей SIM-картой. Не записывайте его в телефоне.';

  @override
  String get accountPinEnable => 'Включить PIN-код';

  @override
  String get accountPinSave => 'Сохранить PIN-код';

  @override
  String get accountPinEnabled => 'PIN-код включён.';

  @override
  String get accountPinChanged => 'PIN-код изменён.';

  @override
  String get accountPinChange => 'Изменить PIN-код';

  @override
  String get accountPinDisable => 'Отключить PIN-код';

  @override
  String get accountPinDisableConfirm => 'Отключить';

  @override
  String get accountPinDisabled => 'PIN-код отключён.';

  @override
  String get accountPinReminderTitle => 'Ваш PIN-код';

  @override
  String get accountPinReminderBody =>
      'Введите PIN-код, чтобы проверить, что вы его помните.';

  @override
  String get accountPinReminderLater => 'Позже';

  @override
  String get accountPinReminderOk => 'Да, это ваш код.';

  @override
  String get accountExport => 'Скачать мои данные';

  @override
  String get accountExportSub => 'Профиль, контакты и настройки в одном файле';

  @override
  String get accountExportFailed =>
      'Экспорт невозможен — проверьте подключение.';

  @override
  String get privacyWhoCanSee => 'Кто может видеть';

  @override
  String get privacySeenAt => 'Был(а) в сети';

  @override
  String get privacyStatuses => 'Статусы';

  @override
  String get privacyReadReceiptsTitle => 'Отчёты о прочтении';

  @override
  String get privacyReadReceiptsSub =>
      'Если отключить, вы не будете видеть отчёты других';

  @override
  String get privacyGroupsAndStrangers => 'Группы и незнакомцы';

  @override
  String get privacyGroupAdd => 'Кто может добавлять меня в группы';

  @override
  String get privacyGroupAddSub => 'Остальные присылают вам приглашение';

  @override
  String get privacySilenceUnknown => 'Без звука для звонков от незнакомцев';

  @override
  String get privacySilenceUnknownSub => 'Они остаются в списке звонков';

  @override
  String get privacyBlocked => 'Заблокированные';

  @override
  String get privacyBlockedEmpty => 'Никто не заблокирован.';

  @override
  String get privacyBlockedNote =>
      'Заблокированный человек больше не может вам писать и звонить. Он об этом не узнает.';

  @override
  String get privacyUnblock => 'Разблокировать';

  @override
  String storagePhone(Object size) {
    return 'Телефон · $size';
  }

  @override
  String storagePokouOnly(Object size) {
    return 'Pokou · $size';
  }

  @override
  String storageFreeSpace(Object size) {
    return 'Свободно: $size';
  }

  @override
  String get storageOthers => 'Другое';

  @override
  String get storageFreeLabel => 'Свободно';

  @override
  String storageFree(Object size) {
    return 'Освободить $size';
  }

  @override
  String storageFreed(Object size) {
    return 'Освобождено: $size.';
  }

  @override
  String get storageFreeBody =>
      'Фото, видео и документы этого чата удаляются с телефона. Они загрузятся снова, если вы их откроете; сообщения остаются.';

  @override
  String get languageNoteLot1 =>
      'Язык приложения не меняет язык ваших сообщений. Название Pokou одинаково на всех языках.';

  @override
  String get helpQCertified => 'Как оплатить Pokou certifié?';

  @override
  String get helpACertified =>
      'В Настройках нажмите «Pokou certifié» и выберите тариф. Оплата идёт с вашего счёта Mobile Money: ваша личность подтверждается именем его владельца. Значок можно отключить в любой момент.';

  @override
  String get helpQBlock => 'Как заблокировать незнакомца?';

  @override
  String get helpABlock =>
      'Откройте чат, нажмите на его имя вверху, затем «Заблокировать». Он больше не сможет вам писать и звонить и не узнает об этом. В Настройках › Конфиденциальность можно также отключить звук звонков от незнакомцев.';

  @override
  String get aboutNameTitle => 'Смысл нашего названия';

  @override
  String get legalPrivacyPolicy => 'Политика конфиденциальности';

  @override
  String legalUpdatedOn(Object date) {
    return 'Обновлено: $date';
  }

  @override
  String get legalDownloadPdf => 'Скачать в PDF';

  @override
  String get legalPdfFailed => 'Пока не удаётся создать PDF.';

  @override
  String get termsLot1Messaging =>
      'Pokou — это мессенджер: каждый сам отвечает за то, что отправляет.';

  @override
  String get privacyLot1Numbers =>
      'В групповых чатах номера телефонов не показываются.';

  @override
  String get privacyLot1Codes =>
      'Запрос секретного кода распознаётся на вашем телефоне, и Pokou при этом не читает сообщение.';

  @override
  String get actionEdit => 'Изменить';

  @override
  String statusVisibleBy(Object audience) {
    return 'Кто видит: $audience';
  }

  @override
  String get statusFeedSubtitle => 'Видны 24 ч, затем исчезают';

  @override
  String get statusRecent => 'Недавние';

  @override
  String get statusSeen => 'Просмотренные';

  @override
  String get statusNoneYet => 'Пока нет статусов.';

  @override
  String get statusJustNow => 'Только что';

  @override
  String statusMinutesAgo(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count минуты назад',
      many: '$count минут назад',
      few: '$count минуты назад',
      one: '$count минуту назад',
    );
    return '$_temp0';
  }

  @override
  String statusHoursAgo(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count часа назад',
      many: '$count часов назад',
      few: '$count часа назад',
      one: '$count час назад',
    );
    return '$_temp0';
  }

  @override
  String statusYesterdayAt(Object time) {
    return 'Вчера, $time';
  }

  @override
  String get statusLikeAction => 'Нравится';

  @override
  String statusReportBody(Object name) {
    return 'Пожаловаться команде Pokou на статус пользователя $name?';
  }

  @override
  String get statusReportSent => 'Жалоба на статус отправлена.';

  @override
  String get changeNumberHint => 'Номер';

  @override
  String get changeNumberInfoLot1 =>
      'Ваш аккаунт, чаты и значок Pokou certifié остаются с вами. На новый номер будет отправлен код.';

  @override
  String statusExcludedCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count контакта исключены',
      many: '$count контактов исключены',
      few: '$count контакта исключены',
      one: '$count контакт исключён',
      zero: 'Нет исключённых контактов',
    );
    return '$_temp0';
  }

  @override
  String statusAllowedCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count контакта',
      many: '$count контактов',
      few: '$count контакта',
      one: '$count контакт',
      zero: 'Пока никого',
    );
    return '$_temp0';
  }

  @override
  String get statusRule24h => 'Статус исчезает через 24 ч';

  @override
  String get statusRuleViewers => 'Только вы видите, кто смотрел ваши статусы';

  @override
  String get statusRuleViewersSub => 'Никто другой не видит это число';

  @override
  String get statusRuleReply => 'Ответ приходит лично';

  @override
  String get statusRuleReplySub => 'В ваш личный чат';

  @override
  String get statusRuleReport => 'На любой статус можно пожаловаться';

  @override
  String get statusProofNote =>
      'Статусы — это не сообщения чата: режим доказательства на них не распространяется.';

  @override
  String get koryMqVerified => 'подтверждён';

  @override
  String koryMqCollectorLine(String name, String wallet) {
    return 'Сборщик: $name · $wallet · подтверждён кодом';
  }

  @override
  String koryMqBeneficiaryLine(String name) {
    return 'Получатель: $name';
  }

  @override
  String koryMqOpenOperatorApp(String operator) {
    return 'Открыть приложение $operator';
  }

  @override
  String get koryMqDialUssd => 'Набрать USSD-код';

  @override
  String get koryMqPrefilled => 'заполнено заранее';

  @override
  String koryMqCheckWalletOf(String operator) {
    return 'Проверьте в приложении $operator или в SMS от оператора. Каждый ответ записывается в журнал с отметкой времени.';
  }

  @override
  String koryMqRoundSubtitle(String title, String current, String total) {
    return '$title · круг $current из $total';
  }

  @override
  String koryMqAmountConfirmed(String amount) {
    return '$amount подтверждено';
  }

  @override
  String koryMqOnExpected(String amount) {
    return 'из ожидаемых $amount';
  }

  @override
  String koryMqTimesStake(String count, String amount) {
    return '$count × $amount';
  }

  @override
  String koryMqLeveeCounts(String confirmed, String toConfirm, String late) {
    return '$confirmed подтверждено · $toConfirm ждут подтверждения · $late с опозданием';
  }

  @override
  String koryMqReminded(String when) {
    return 'напоминание $when';
  }

  @override
  String get koryMqThisMorning => 'сегодня утром';

  @override
  String koryMqTodayAt(String time) {
    return 'сегодня в $time';
  }

  @override
  String get koryMqYesterday => 'вчера';

  @override
  String koryMqOnDay(String day) {
    return '$day';
  }

  @override
  String get koryMqLeveeDay => 'День выплаты';

  @override
  String get koryMqDueDay => 'День срока';

  @override
  String get koryMqDue => 'Срок';

  @override
  String koryMqEveryWeekday(String weekday) {
    return 'каждый $weekday';
  }

  @override
  String koryMqDayOfMonth(String day) {
    return '$day-го числа каждого месяца';
  }

  @override
  String get koryMqBeneficiary => 'Получатель';

  @override
  String get koryMqGoalOptional => 'Цель (необязательно)';

  @override
  String get koryMqAmountPerMember => 'Сумма с участника';

  @override
  String get koryMqMembers => 'Участники';

  @override
  String get koryMqRounds => 'Круги';

  @override
  String koryMqPlusFeeNotice(String ht, String ttc) {
    return 'Kory Plus · $ht без НДС ($ttc с НДС) с участника, один раз, при открытии. Взносы идут напрямую получателю каждого круга.';
  }

  @override
  String get koryMqFreeNoticeDue =>
      'Без комиссии. Pokou не касается денег: в каждый срок каждый переводит деньги сборщику со своего счёта Mobile Money.';

  @override
  String koryMqRoundCounts(String confirmed, String declared, String late) {
    return '$confirmed подтверждено · $declared заявлено · $late с опозданием';
  }

  @override
  String get koryMqStake => 'Взнос';

  @override
  String koryMqTtc(String amount) {
    return '$amount с НДС';
  }

  @override
  String koryMqFeeHtOnce(String amount) {
    return '$amount без НДС, один раз, мобильными деньгами или картой';
  }

  @override
  String koryMqPayForRemaining(int count, String amount) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Оплатить за оставшихся ($count) · $amount с НДС',
      one: 'Оплатить за последнего · $amount с НДС',
    );
    return '$_temp0';
  }

  @override
  String koryMqPayTtcByCashPay(String amount) {
    return 'Оплатить $amount с НДС';
  }

  @override
  String get koryMqStartsWhenAllPaid =>
      'Тонтина начинается, когда все оплатили сбор и согласились. После открытия тонтины сбор не возвращается.';

  @override
  String get koryMqAdd => 'Добавить';

  @override
  String get koryMqAddMember => 'Добавить участника';

  @override
  String get koryMqEveryoneIn => 'Все участники чата уже в тонтине.';

  @override
  String get koryMqOnPokou => 'В Pokou';

  @override
  String get koryMqRemoveDeputy => 'Снять роль заместителя';

  @override
  String get koryMqRemoveMember => 'Удалить из тонтины';

  @override
  String koryMqAndOthers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'и ещё $count',
      one: 'и ещё 1',
    );
    return '$_temp0';
  }

  @override
  String get koryMqRemindersTitle => 'Напоминания об этом взносе';

  @override
  String get koryMqRemindersSub =>
      'За 2 дня, в день срока и повторно на следующий день';

  @override
  String koryMqConfirmedOf(String done, String total) {
    return '$done из $total подтверждено';
  }

  @override
  String get koryMqUpToDate => 'Всё внесено';

  @override
  String koryMqConfirmedDeclared(String confirmed, String declared) {
    return '$confirmed подтверждено · $declared заявлено';
  }

  @override
  String koryMqLateCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count с опозданием',
      one: '1 с опозданием',
    );
    return '$_temp0';
  }

  @override
  String koryMqHaveContributed(String done, String total) {
    return 'Внесли взнос: $done из $total';
  }

  @override
  String get koryMqPlusFeeNotRefunded => 'Сбор Kory Plus не возвращается.';

  @override
  String get koryMqSeeTontine => 'Открыть тонтину';

  @override
  String koryMqAllPaid(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Все $count участника оплатили сбор. Тонтина открыта.',
      many: 'Все $count участников оплатили сбор. Тонтина открыта.',
      few: 'Все $count участника оплатили сбор. Тонтина открыта.',
      one: '$count участник оплатил сбор. Тонтина открыта.',
    );
    return '$_temp0';
  }

  @override
  String get koryMqAmounts => 'Суммы';

  @override
  String get koryMqVerifiedByCode => 'подтверждён кодом';

  @override
  String koryMqOnPlanned(String amount) {
    return 'из запланированных $amount';
  }

  @override
  String koryMqPeriodCounts(String up, String pending, String late) {
    return '$up всё внесли · $pending ждут подтверждения · $late с опозданием';
  }

  @override
  String get koryMqPreviousMonths => 'Прошлые месяцы';

  @override
  String koryMqAmountMonthlyOn(String amount, String day) {
    return '$amount, $day-го числа каждого месяца';
  }

  @override
  String get koryMqOutsidersAfter => 'Не из группы: после создания';

  @override
  String get koryMqAddOutside => 'Добавить не из группы';

  @override
  String get koryMqConfirms => 'Подтверждает';

  @override
  String koryMqAndOtherMembers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'и ещё $count участника',
      many: 'и ещё $count участников',
      few: 'и ещё $count участника',
      one: 'и ещё $count участник',
    );
    return '$_temp0';
  }

  @override
  String koryMqDueFrom(String day, String date) {
    return '$day, начиная с $date';
  }

  @override
  String get koryMqRemindersNotice =>
      'Напоминания за 2 дня и в день срока, повторное — на следующий день, если ничего не заявлено; каждый может отключить их для себя.';

  @override
  String get koryMqChangeCollectorSub =>
      'Новый номер подтверждается кодом; все получат уведомление';

  @override
  String get offiEntryTitle => 'Кабинет аптеки';

  @override
  String offiEntryToDo(String pharmacy, int count) {
    return '$pharmacy · к обработке: $count';
  }

  @override
  String get offiNotStaffTitle => 'К этому аккаунту не привязана аптека';

  @override
  String get offiNotStaffBody =>
      'Этот номер не входит в команду ни одной аптеки Honam.';

  @override
  String get offiTabOrders => 'Заказы';

  @override
  String get offiTabHistory => 'История';

  @override
  String get offiTabSubscription => 'Подписка';

  @override
  String get offiTabAccount => 'Аккаунт';

  @override
  String get offiLeave => 'Выйти из кабинета аптеки';

  @override
  String get offiOpen => 'Открыта';

  @override
  String get offiHidden => 'Не видна';

  @override
  String offiSuspended(String reason) {
    return 'Аптека приостановлена: $reason';
  }

  @override
  String get offiWalletNotVerified =>
      'Пациенты вас пока не видят: команда Pokou должна подтвердить ваш счёт Mobile Money.';

  @override
  String get offiRenewToShow =>
      'Пациенты вас больше не видят: нужно продлить подписку или купить кредит заказов.';

  @override
  String get offiPatient => 'Пациентка';

  @override
  String get offiAgoNow => 'только что';

  @override
  String offiAgoMinutes(int minutes) {
    return '$minutes мин назад';
  }

  @override
  String offiAgoHours(int hours) {
    return '$hours ч назад';
  }

  @override
  String get offiStepReceived => 'Получен';

  @override
  String get offiStepQuote => 'Смета';

  @override
  String get offiStepPaid => 'Оплачен';

  @override
  String get offiStepReady => 'Готов';

  @override
  String get offiStepDelivered => 'Доставлен';

  @override
  String offiStepSemantics(String step) {
    return 'Текущий этап: $step';
  }

  @override
  String get offiTimelineQuoted => 'Смета отправлена';

  @override
  String get offiTimelineAccepted => 'Смета принята';

  @override
  String get offiOrdersTitle => 'Заказы';

  @override
  String offiSegToDo(int count) {
    return 'К обработке · $count';
  }

  @override
  String offiSegOngoing(int count) {
    return 'В работе · $count';
  }

  @override
  String offiSegDelivered(int count) {
    return 'Доставлены · $count';
  }

  @override
  String get offiEmptyToDo => 'Нечего обрабатывать';

  @override
  String get offiEmptyOngoing => 'Нет заказов в работе';

  @override
  String get offiEmptyDelivered => 'Нет доставленных заказов';

  @override
  String get offiEmptyBody =>
      'Новые рецепты появятся здесь, как только пациентка их вам отправит.';

  @override
  String get offiTagNew => 'Новый рецепт';

  @override
  String get offiTagQuoteSent => 'Смета отправлена';

  @override
  String get offiTagPaymentToConfirm => 'Оплату нужно подтвердить';

  @override
  String get offiTagPaymentAwaited => 'Ожидается оплата';

  @override
  String get offiTagMissingChoice => 'Ожидается выбор пациентки';

  @override
  String get offiTagReadyToGo => 'Готов к отправке';

  @override
  String get offiTagSearching => 'Поиск курьера';

  @override
  String get offiTagCourierComing => 'Курьер в пути';

  @override
  String get offiTagInDelivery => 'Доставляется';

  @override
  String get offiTagCourseToPay => 'Доставку нужно оплатить';

  @override
  String get offiTagDelivered => 'Доставлен';

  @override
  String get offiTagCancelled => 'Отменён';

  @override
  String get offiTagRejected => 'Отклонён';

  @override
  String get offiTagExpired => 'Истёк';

  @override
  String get offiTagRefunded => 'Возвращён';

  @override
  String offiAwaitedOnWallet(String amount) {
    return 'Ожидается $amount на ваш счёт Mobile Money';
  }

  @override
  String offiPaidAt(String amount, String time) {
    return 'Оплачен: $amount в $time';
  }

  @override
  String get offiNoCourierYet => 'Курьера пока нет';

  @override
  String offiDeliveredBy(String time, String courier) {
    return 'Доставлен в $time · $courier';
  }

  @override
  String get offiMakeQuote => 'Составить смету';

  @override
  String get offiCheckPayment => 'Проверить оплату';

  @override
  String get offiAskCourier => 'Вызвать курьера';

  @override
  String offiQuoteTitle(String patient) {
    return 'Смета для $patient';
  }

  @override
  String offiReceivedAt(String time) {
    return 'получен в $time';
  }

  @override
  String offiPrescriptionOf(String patient) {
    return 'Рецепт: $patient';
  }

  @override
  String get offiZoom => 'Увеличить';

  @override
  String get offiOriginalToCollect => 'Нужно забрать оригинал рецепта';

  @override
  String offiOriginalNotice(String patient) {
    return '$patient получит уведомление: «Подготовьте оригинал рецепта для курьера». Курьер привезёт его в аптеку.';
  }

  @override
  String get offiProducts => 'Товары';

  @override
  String get offiAddProduct => 'Добавить товар';

  @override
  String get offiAddProductTitle => 'Добавить товар';

  @override
  String get offiEditProduct => 'Изменить товар';

  @override
  String get offiRemoveProduct => 'Убрать товар';

  @override
  String get offiProductName => 'Товар';

  @override
  String get offiProductNameHint => 'Напр. Амоксициллин 500 мг, 12 капсул';

  @override
  String get offiProductQuantity => 'Количество';

  @override
  String get offiProductUnitPrice => 'Цена за единицу';

  @override
  String get offiAvailable => 'В наличии';

  @override
  String get offiUnavailable => 'Нет в наличии';

  @override
  String get offiAvailableHint =>
      'Отсутствующий товар остаётся в смете, но не учитывается в сумме.';

  @override
  String offiQuantity(int count) {
    return '× $count';
  }

  @override
  String get offiSave => 'Сохранить';

  @override
  String get offiMedicines => 'Лекарства';

  @override
  String get offiCourseAddedByHonam => 'Доставка, добавлена Honam';

  @override
  String get offiOriginalReturn => 'Возврат оригинала';

  @override
  String get offiTotalToPay => 'Итого к оплате';

  @override
  String get offiCourseNote =>
      'Стоимость доставки устанавливает Honam в зависимости от страны; вы передаёте её курьеру после доставки.';

  @override
  String offiQuoteSend(String patient) {
    return 'Отправить смету: $patient';
  }

  @override
  String get offiQuoteUpdate => 'Изменить смету';

  @override
  String offiQuoteSent(String patient) {
    return 'Смета отправлена: $patient';
  }

  @override
  String get offiQuoteNothingAvailable =>
      'Нет товаров в наличии: лучше отклоните рецепт.';

  @override
  String offiQuoteWaiting(String patient, String date) {
    return 'Смета отправлена: $patient может принять её до $date.';
  }

  @override
  String get offiRejectPrescription => 'Отклонить рецепт';

  @override
  String get offiRejectTitle => 'Отклонить рецепт';

  @override
  String offiPatientReceivedAt(String patient, String time) {
    return '$patient · получен в $time';
  }

  @override
  String get offiReason => 'Причина';

  @override
  String get offiReasonUnavailable => 'Товаров нет в наличии';

  @override
  String offiReasonUnavailableHint(String patient) {
    return '$patient увидит другие аптеки поблизости';
  }

  @override
  String get offiReasonIllegible => 'Рецепт неразборчив или неполон';

  @override
  String get offiReasonIllegibleHint => 'Часто достаточно нового фото';

  @override
  String get offiReasonInPerson => 'Обязательна выдача лично';

  @override
  String offiReasonInPersonHint(String patient) {
    return '$patient сможет забрать заказ в аптеке';
  }

  @override
  String get offiReasonExpired => 'Рецепт просрочен или вызывает сомнения';

  @override
  String get offiReasonExpiredHint => 'Нужно лично показать фармацевту';

  @override
  String get offiReasonOutOfZone => 'Вне вашей зоны доставки';

  @override
  String offiReasonOutOfZoneHint(String patient) {
    return '$patient увидит аптеки поближе';
  }

  @override
  String get offiReasonOther => 'Другая причина';

  @override
  String get offiReasonOtherHint => 'Объясните её в сообщении';

  @override
  String offiMessageFor(String patient) {
    return 'Сообщение для $patient';
  }

  @override
  String offiRejectMsgUnavailable(String patient) {
    return 'Здравствуйте, $patient! Сегодня у нас есть не все товары из вашего рецепта. Honam предложит вам аптеки поблизости, которые смогут вас обслужить.';
  }

  @override
  String offiRejectMsgIllegible(String patient) {
    return 'Здравствуйте, $patient! На фото ваш рецепт неразборчив или неполон. Не могли бы вы прислать его снова, ровно и чётко?';
  }

  @override
  String offiRejectMsgInPerson(String patient) {
    return 'Здравствуйте, $patient! Это лечение выдаётся только лично. Вы можете забрать его в аптеке.';
  }

  @override
  String offiRejectMsgExpired(String patient) {
    return 'Здравствуйте, $patient! Этот рецепт просрочен, или мы не можем подтвердить его удалённо. Покажите его лично фармацевту.';
  }

  @override
  String offiRejectMsgOutOfZone(String patient) {
    return 'Здравствуйте, $patient! Ваш адрес находится вне нашей зоны доставки. Honam предложит вам аптеки поближе.';
  }

  @override
  String offiRejectMsgOther(String patient) {
    return 'Здравствуйте, $patient! Мы не можем выполнить этот рецепт: ';
  }

  @override
  String get offiAskNewPhoto => 'Лучше попросить новое фото';

  @override
  String offiAskPhotoMessage(String patient) {
    return 'Здравствуйте, $patient! Фото вашего рецепта неразборчиво. Не могли бы вы прислать новое, ровное и чёткое?';
  }

  @override
  String offiMessageSentTo(String patient) {
    return 'Сообщение отправлено: $patient';
  }

  @override
  String offiRejectAndNotify(String patient) {
    return 'Отклонить и уведомить: $patient';
  }

  @override
  String get offiRejectedTitle => 'Рецепт отклонён';

  @override
  String get offiExpiredTitle => 'Срок сметы истёк';

  @override
  String get offiExpiredBody =>
      'Смета не была принята вовремя: заказ закрыт, возвращать ничего не нужно.';

  @override
  String offiPatientNotifiedAt(String patient, String time) {
    return '$patient · уведомлена в $time';
  }

  @override
  String offiRejectedNothingPaid(String patient) {
    return '$patient ничего не платила: возвращать нечего.';
  }

  @override
  String offiMessageSentToTitle(String patient) {
    return 'Сообщение отправлено: $patient';
  }

  @override
  String get offiWhatNext => 'Что будет дальше';

  @override
  String offiNext1(String patient) {
    return '$patient получает ваше сообщение и причину.';
  }

  @override
  String get offiNext2 =>
      'Honam предлагает ей ближайшие открытые аптеки: она отправляет туда рецепт одним касанием.';

  @override
  String get offiNext3 => 'Заказ попадает в вашу историю вместе с причиной.';

  @override
  String offiPaymentTitle(String patient) {
    return 'Оплата: $patient';
  }

  @override
  String get offiPaymentPendingTitle => 'Оплата ожидается';

  @override
  String offiQuoteSentAt(String time) {
    return 'Смета отправлена в $time';
  }

  @override
  String offiPatientRemindedAt(String patient, String time) {
    return '$patient · напоминание в $time';
  }

  @override
  String get offiAmountAwaited => 'Ожидаемая сумма';

  @override
  String offiOnYourWallet(String wallet) {
    return 'На ваш счёт Mobile Money · $wallet';
  }

  @override
  String get offiPending => 'Ожидается';

  @override
  String offiPatientDeclaredPaid(String patient, String time) {
    return '$patient сообщила об оплате в $time';
  }

  @override
  String get offiCheckBeforeValidating =>
      'Перед подтверждением проверьте поступление в приложении Mobile Money или в SMS от оператора. Деньги не проходят через Pokou.';

  @override
  String get offiFollowUp => 'Ход заказа';

  @override
  String get offiOrder => 'Заказ';

  @override
  String get offiCourse => 'Доставка';

  @override
  String offiOtherNumberNote(String patient) {
    return 'Если $patient заплатила на другой номер, вернуть деньги может только её оператор: они никогда не проходят через Pokou.';
  }

  @override
  String get offiPaymentReceived => 'Оплата получена, собираю заказ';

  @override
  String get offiPaymentFinallyReceived => 'Оплата всё-таки получена';

  @override
  String get offiNotYetReceived => 'Ещё не получена';

  @override
  String get offiConfirmPaymentTitle => 'Оплата получена?';

  @override
  String offiConfirmPaymentBody(String amount) {
    return 'Вы подтверждаете, что получили $amount на свой счёт Mobile Money? Заказ переходит в подготовку, и с вашего кредита списывается 100 FCFA.';
  }

  @override
  String get offiConfirmPaymentYes => 'Да, получена';

  @override
  String get offiCancelOrder => 'Отменить заказ';

  @override
  String get offiCancelOrderTitle => 'Отменить заказ?';

  @override
  String get offiCancelOrderYes => 'Отменить заказ';

  @override
  String get offiCancelUnpaidBody =>
      'Ничего не получено: заказ закрывается без возврата, пациентка получит уведомление.';

  @override
  String get offiCancelUnpaidReason => 'Аптека не получила оплату';

  @override
  String get offiPaymentMissingTitle => 'Оплата не получена';

  @override
  String offiPatientAwaits(String patient, String amount) {
    return '$patient · ожидается $amount';
  }

  @override
  String offiWhatPatientSaid(String patient) {
    return 'Что сообщила $patient';
  }

  @override
  String get offiTime => 'Время';

  @override
  String get offiAmount => 'Сумма';

  @override
  String get offiWhatYouSee => 'Что вы видите';

  @override
  String get offiNothingReceived => 'Ничего не получено';

  @override
  String offiNothingReceivedHint(String patient) {
    return '$patient должна проверить номер и сумму';
  }

  @override
  String get offiDifferentAmount => 'Получена другая сумма';

  @override
  String offiDifferentAmountHint(String patient) {
    return 'Укажите её: $patient должна будет доплатить остаток';
  }

  @override
  String get offiAmountReceived => 'Полученная сумма';

  @override
  String get offiDontPrepareYet =>
      'Ничего не собирайте, пока деньги не появятся на вашем счёте. Снимок экрана или пересланное SMS не доказывают оплату.';

  @override
  String offiNotifyPatient(String patient) {
    return 'Уведомить: $patient';
  }

  @override
  String get offiWaitMore => 'Подождать ещё';

  @override
  String offiNotReceivedMessage(String patient, String amount, String wallet) {
    return 'Здравствуйте, $patient! Аптека не получила ваши $amount на $wallet. Проверьте номер и сумму, затем пришлите номер платежа ещё раз.';
  }

  @override
  String offiDifferentAmountMessage(
    String patient,
    String received,
    String expected,
    String rest,
  ) {
    return 'Здравствуйте, $patient! Аптека получила $received вместо $expected. Осталось оплатить $rest, чтобы мы собрали ваш заказ.';
  }

  @override
  String offiPreparationTitle(String patient) {
    return 'Сборка заказа: $patient';
  }

  @override
  String get offiProductsToPrepare => 'Товары к сборке';

  @override
  String get offiMissing => 'Нет в наличии';

  @override
  String get offiMissingProduct => 'Товара нет в наличии';

  @override
  String offiMissingReason(String names) {
    return 'Нет в наличии: $names';
  }

  @override
  String offiHonamProposes(String patient) {
    return 'Honam предлагает $patient';
  }

  @override
  String get offiReceiveRest => 'Получить остальное';

  @override
  String get offiReceiveRestHint => 'Остальные товары будут доставлены';

  @override
  String get offiCancelAll => 'Отменить всё';

  @override
  String get offiCancelAllHint => 'И заказать в другом месте';

  @override
  String get offiRefunded => 'возвращено';

  @override
  String offiWaitingChoice(String patient) {
    return 'Ожидается выбор: $patient';
  }

  @override
  String get offiWaitingChoiceShort => 'Ожидается выбор';

  @override
  String get offiPatientKeeps => 'Получает остальное';

  @override
  String offiRefundToDo(String amount, String patient) {
    return 'Вернуть $amount: $patient';
  }

  @override
  String offiRefundConfirmedShort(String amount) {
    return 'Возврат $amount подтверждён';
  }

  @override
  String get offiNoCourierYetNote =>
      'Курьер ещё не вызван: его вызывают, только когда заказ готов. О нехватке нужно сообщить сейчас, а не потом.';

  @override
  String get offiCancelWholeOrder => 'Отменить весь заказ';

  @override
  String offiCancelPaidBody(String patient, String amount) {
    return '$patient получит полный возврат $amount в течение 2 ч, только на номер, с которого была оплата.';
  }

  @override
  String get offiCancelPaidReason => 'Заказ отменён аптекой; полный возврат';

  @override
  String offiRefundTitle(String patient) {
    return 'Возврат: $patient';
  }

  @override
  String offiCancelledAt(String time) {
    return 'Заказ отменён в $time';
  }

  @override
  String offiRequestedAt(String time) {
    return 'Запрошено в $time';
  }

  @override
  String offiPatientKeepsRest(String patient) {
    return '$patient получает остальное';
  }

  @override
  String offiPatientCancelsAll(String patient) {
    return '$patient предпочитает отменить всё';
  }

  @override
  String get offiToRefund => 'К возврату';

  @override
  String offiOnTheirNumber(String phone) {
    return 'На её номер · $phone';
  }

  @override
  String get offiTheNumberThatPaid => 'Номер, с которого вам заплатили';

  @override
  String get offiCopyNumber => 'Скопировать номер';

  @override
  String get offiRefundOnlyThisNumber =>
      'Возвращайте деньги только на этот номер, даже если вам называют другой.';

  @override
  String get offiTransferReference => 'Номер перевода';

  @override
  String get offiTransferReferenceHint => 'Он указан в SMS с подтверждением';

  @override
  String offiRefundBefore(String time, String patient, String amount) {
    return 'Сделайте это до $time. $patient должна получить $amount: если есть комиссия, её оплачиваете вы.';
  }

  @override
  String offiIRefunded(String patient) {
    return 'Я вернул(а) деньги: $patient';
  }

  @override
  String offiWaitingPatientConfirm(String patient) {
    return 'Ожидается подтверждение: $patient';
  }

  @override
  String get offiCancelledTitle => 'Заказ отменён';

  @override
  String offiPatientCancelledAt(String patient, String time) {
    return '$patient · отменён в $time';
  }

  @override
  String get offiRefundConfirmed => 'Возврат подтверждён';

  @override
  String offiRefundSentTo(String amount, String patient) {
    return '$amount отправлено: $patient';
  }

  @override
  String offiRefundSentToAt(String amount, String patient, String time) {
    return '$amount отправлено: $patient, в $time';
  }

  @override
  String offiReference(String reference) {
    return '№ $reference';
  }

  @override
  String offiPatientConfirmedAt(String patient, String time) {
    return '$patient подтвердила получение в $time';
  }

  @override
  String get offiCancelledNothingPaid =>
      'Заказ отменён до оплаты: возвращать нечего.';

  @override
  String offiCollectedFrom(String patient) {
    return 'Получено от $patient';
  }

  @override
  String offiRefundedTo(String patient) {
    return 'Возвращено: $patient';
  }

  @override
  String get offiCourseNoCourier => 'Доставка, курьер не вызывался';

  @override
  String get offiLeftForPharmacy => 'Остаётся аптеке';

  @override
  String get offiWhatHonamKeeps => 'Что удерживает Honam';

  @override
  String offiKeptInHistory(String reason) {
    return 'Заказ остаётся в вашей истории с причиной: $reason';
  }

  @override
  String get offiAskCourierTitle => 'Вызвать курьера';

  @override
  String offiOrderOf(String patient, String address) {
    return 'Заказ: $patient · $address';
  }

  @override
  String get offiSearching => 'Идёт поиск…';

  @override
  String offiSince(int minutes, int seconds) {
    return 'Уже $minutes мин $seconds';
  }

  @override
  String get offiProposedAttached => 'Предложено вашим закреплённым курьерам';

  @override
  String offiProposedAttachedHint(int minutes) {
    return 'Они видят заказ на $minutes мин раньше остальных';
  }

  @override
  String get offiProposedZone => 'Предложено курьерам района';

  @override
  String get offiCourierAccepts => 'Курьер принимает заказ';

  @override
  String get offiCourierAcceptsHint =>
      'Вы видите его имя, и экран переходит к доставке';

  @override
  String get offiCoursePaidToCourier => 'Доставку курьеру оплачивает';

  @override
  String get offiBy => 'Кто';

  @override
  String get offiByYourWallet => 'Ваша аптека, со своего счёта Mobile Money';

  @override
  String offiSealedNote(String patient) {
    return 'Посылка остаётся запечатанной, на имя $patient. Курьер не видит ни рецепт, ни товары.';
  }

  @override
  String get offiNoCourierTitle => 'Нет свободных курьеров';

  @override
  String offiNoCourierBody(int minutes) {
    return 'Уже $minutes мин ни один курьер не принял доставку.';
  }

  @override
  String get offiRetrySearch => 'Обновить поиск';

  @override
  String get offiProposePickupTitle => 'Предложить самовывоз из аптеки';

  @override
  String offiProposePickupBody(String patient, String amount) {
    return '$patient получит уведомление. Если она согласится прийти, вы вернёте ей стоимость доставки — $amount.';
  }

  @override
  String get offiProposePickup => 'Предложить самовывоз';

  @override
  String offiPickupMessage(String patient, String amount) {
    return 'Здравствуйте, $patient! Сейчас нет свободных курьеров. Вы можете забрать заказ в аптеке: тогда мы вернём вам стоимость доставки — $amount.';
  }

  @override
  String get offiInviteCouriers => 'Пригласить своих постоянных курьеров';

  @override
  String get offiBackToOrders => 'Вернуться к заказам';

  @override
  String offiDeliveryTitle(String patient) {
    return 'Доставка: $patient';
  }

  @override
  String get offiVerifiedCourier => 'Проверенный курьер';

  @override
  String offiAcceptedAt(String time) {
    return 'Принял(а) доставку в $time.';
  }

  @override
  String get offiWrite => 'Написать';

  @override
  String get offiHandover => 'Передача посылки';

  @override
  String offiCheckSealed(String patient) {
    return 'Пакет запечатан, на имя $patient.';
  }

  @override
  String get offiCheckDosage => 'Дозировка указана на каждой упаковке';

  @override
  String get offiCheckPhoto => 'Человек у прилавка совпадает с фото';

  @override
  String get offiAfterDelivery => 'После доставки';

  @override
  String offiAfterDeliveryBody(String patient, String courier) {
    return '$patient называет код курьеру ($courier), который вводит его в Honam: заказ закрывается.';
  }

  @override
  String offiCourseToPay(String courier) {
    return 'Оплатить доставку: $courier';
  }

  @override
  String offiHandedTo(String courier) {
    return 'Посылка передана: $courier';
  }

  @override
  String get offiFollowDelivery => 'Следить за доставкой';

  @override
  String get offiReportDefault => 'Сообщить о проблеме с курьером';

  @override
  String offiHandedAt(String courier, String time) {
    return 'Посылка передана: $courier, в $time';
  }

  @override
  String get offiTrackingNote =>
      'Местоположение обновляется каждые 15 секунд и видно до ввода кода. После доставки оно не хранится.';

  @override
  String offiDeliveredTo(String patient) {
    return 'Доставлен: $patient';
  }

  @override
  String offiCodeEnteredBy(String courier, String time) {
    return 'Код введён: $courier, в $time';
  }

  @override
  String get offiToSettle => 'К оплате';

  @override
  String offiPayCourierOn(String courier) {
    return 'Оплатите $courier на его счёт Mobile Money:';
  }

  @override
  String get offiNoFeeOnPayment =>
      'Pokou ничего не удерживает с этого платежа.';

  @override
  String offiPaidToCourier(String courier) {
    return 'Оплата доставки передана: $courier';
  }

  @override
  String offiIPaid(String courier) {
    return 'Я оплатил(а): $courier';
  }

  @override
  String offiWaitingCourierConfirm(String courier) {
    return 'Ожидается подтверждение: $courier';
  }

  @override
  String get offiOriginal => 'Оригинал рецепта';

  @override
  String get offiOriginalBack => 'Получен';

  @override
  String offiOriginalCollected(String courier, String time) {
    return 'Забран курьером $courier в $time, будет привезён в следующий приезд.';
  }

  @override
  String offiOriginalWithCourier(String courier) {
    return 'У курьера $courier, будет привезён в следующий приезд.';
  }

  @override
  String offiOriginalReturnedAt(String date) {
    return 'Привезён в аптеку $date.';
  }

  @override
  String get offiOriginalReceived => 'Оригинал получен';

  @override
  String get offiClosedTitle => 'Заказ закрыт';

  @override
  String offiPatientDeliveredAt(String patient, String time) {
    return '$patient · доставлен в $time';
  }

  @override
  String get offiCourseSettled => 'Доставка оплачена';

  @override
  String offiCourseSettledBody(String amount, String courier, String time) {
    return '$amount выплачено курьеру $courier; $courier подтвердил(а) получение в $time.';
  }

  @override
  String get offiReportDeliveryDefault => 'Сообщить о проблеме с доставкой';

  @override
  String get offiCouriersTitle => 'Ваши курьеры';

  @override
  String get offiInviteYourCouriers => 'Пригласите своих постоянных курьеров';

  @override
  String offiInviteYourCouriersBody(int minutes) {
    return 'Ваши доставки сначала предлагаются им — в течение $minutes мин, раньше других курьеров района. Они могут свободно работать и с другими аптеками. Это должны быть подтверждённые курьеры Pokou.';
  }

  @override
  String get offiNoAttachedCourier => 'Пока нет закреплённых курьеров.';

  @override
  String offiDefaults(int count) {
    return 'Нарушений: $count';
  }

  @override
  String offiUnpaidCourses(int count) {
    return 'Неоплаченных доставок: $count';
  }

  @override
  String offiCoursesCount(int count) {
    return 'Доставок: $count';
  }

  @override
  String get offiAttached => 'Закреплён';

  @override
  String get offiCourierSuspended => 'Приостановлен';

  @override
  String get offiShareLink => 'Поделиться ссылкой';

  @override
  String get offiAttachByNumber => 'Закрепить';

  @override
  String get offiAttachHint => 'Номер уже подтверждённого курьера Pokou.';

  @override
  String get offiCourierNumber => 'Номер курьера';

  @override
  String get offiAttach => 'Закрепить';

  @override
  String get offiCourierAttached => 'Курьер закреплён';

  @override
  String get offiCouriersNote =>
      'Если свободного закреплённого курьера нет, доставка, как обычно, уходит курьерам района.';

  @override
  String get offiDetachHint =>
      'Нажмите и удерживайте курьера, чтобы открепить его.';

  @override
  String offiDetachTitle(String name) {
    return 'Открепить: $name?';
  }

  @override
  String get offiDetachBody =>
      'Он больше не будет видеть ваши доставки первым.';

  @override
  String get offiDetach => 'Открепить';

  @override
  String offiCourierInviteText(String pharmacy) {
    return 'Доставляйте для $pharmacy с Honam: установите Pokou и станьте курьером';
  }

  @override
  String offiChatSubtitle(String patient) {
    return 'Проверенный курьер · доставка для $patient';
  }

  @override
  String offiChatNotice(String patient) {
    return 'Чат аптеки и курьера, связанный с доставкой для $patient. Пациентка его не видит. Номера остаются скрытыми.';
  }

  @override
  String get offiQuickReady => 'Посылка готова';

  @override
  String get offiQuickWhere => 'Где вы?';

  @override
  String get offiQuickThanks => 'Спасибо';

  @override
  String offiWriteTo(String courier) {
    return 'Написать: $courier…';
  }

  @override
  String get offiSend => 'Отправить';

  @override
  String get offiDefectTitle => 'Сообщить о нарушении';

  @override
  String offiCourseOf(String courier, String date) {
    return 'Доставка: $courier · $date';
  }

  @override
  String get offiWhatHappened => 'Что случилось?';

  @override
  String get offiDefectNoShow => 'Курьер так и не пришёл';

  @override
  String get offiDefectLate => 'Сильное опоздание без предупреждения';

  @override
  String get offiDefectDamaged => 'Посылка вскрыта или повреждена';

  @override
  String get offiDefectOriginal => 'Оригинал рецепта не возвращён';

  @override
  String get offiDefectBehaviour => 'Неподобающее поведение';

  @override
  String get offiDetails => 'Подробности';

  @override
  String offiDefectNoteOngoing(String courier) {
    return 'Нарушение засчитывается курьеру $courier, а заказ снова становится «готовым» для другого курьера. После 3-го нарушения аккаунт курьера приостанавливается.';
  }

  @override
  String offiDefectNoteDelivered(String courier) {
    return 'Нарушение засчитывается курьеру $courier. После 3-го нарушения аккаунт курьера приостанавливается.';
  }

  @override
  String get offiSendReport => 'Отправить жалобу';

  @override
  String get offiDefaultSent => 'Жалоба отправлена';

  @override
  String get offiHistoryTitle => 'История';

  @override
  String get offiPreviousMonth => 'Предыдущий месяц';

  @override
  String get offiNextMonth => 'Следующий месяц';

  @override
  String get offiStatDelivered => 'Доставлено';

  @override
  String get offiStatCollected => 'Получено';

  @override
  String get offiStatCollectedHint => 'лекарства и доставки';

  @override
  String get offiStatCancelled => 'Отменено';

  @override
  String get offiFilterAll => 'Все';

  @override
  String get offiFilterDelivered => 'Доставленные';

  @override
  String get offiFilterCancelled => 'Отменённые';

  @override
  String get offiHistoryEmpty => 'В этом месяце ничего';

  @override
  String get offiHistoryEmptyBody =>
      'Здесь отображаются доставленные, отклонённые и отменённые заказы.';

  @override
  String offiDeliveredAtShort(String time) {
    return 'доставлен в $time';
  }

  @override
  String get offiExportMonth => 'Экспортировать месяц в CSV';

  @override
  String get offiCsvDate => 'Дата';

  @override
  String get offiCsvOrder => 'Заказ';

  @override
  String get offiCsvPatient => 'Пациентка';

  @override
  String get offiCsvStatus => 'Статус';

  @override
  String get offiCsvMedicines => 'Лекарства (FCFA)';

  @override
  String get offiCsvCourse => 'Доставка (FCFA)';

  @override
  String get offiCsvTotal => 'Получено (FCFA)';

  @override
  String get offiCsvRefunded => 'Возвращено (FCFA)';

  @override
  String get offiCsvCourier => 'Курьер';

  @override
  String get offiSubscriptionTitle => 'Подписка';

  @override
  String get offiPlanWetri => 'Wétri HONAM';

  @override
  String get offiPlanEpe => 'ÉPÉ HONAM';

  @override
  String get offiActive => 'Активна';

  @override
  String offiPerMonthHt(String amount) {
    return '$amount без НДС в месяц';
  }

  @override
  String offiTtcWithVat(String amount, int vat) {
    return 'То есть $amount с НДС $vat %';
  }

  @override
  String offiNextPayment(String date) {
    return 'Следующий платёж $date';
  }

  @override
  String get offiRenewNow => 'Продлить сейчас';

  @override
  String get offiChoose => 'Выбрать этот тариф';

  @override
  String get offiPaidByCashPay => 'Оплата на pokou.app: Mobile Money или карта';

  @override
  String offiFreeMonths(int months) {
    return '$months мес. в подарок';
  }

  @override
  String offiEpePitch(String price, String instead, String ttc) {
    return '$price без НДС в год вместо $instead, то есть $ttc с НДС';
  }

  @override
  String get offiSwitchToYearly => 'Перейти на годовой тариф';

  @override
  String get offiCreditTitle => 'Кредит заказов';

  @override
  String get offiCreditSubtitle => '100 FCFA за оплаченный заказ';

  @override
  String get offiCreditBalance => 'Кредит';

  @override
  String offiOrdersLeft(int count) {
    return 'То есть оплаченных заказов: $count';
  }

  @override
  String get offiCreditLow => 'Кредит скоро закончится';

  @override
  String offiBuyCredit(String ht, String ttc) {
    return 'Купить за $ht без НДС · $ttc с НДС';
  }

  @override
  String get offiPricesHt =>
      'Цены без налогов, НДС страны добавляется. До подтверждения оплаты ничего не предоставляется.';

  @override
  String get offiPaymentPending =>
      'Оплата обрабатывается: подписка или кредит появятся сразу после подтверждения.';

  @override
  String get offiAccountTitle => 'Аккаунт';

  @override
  String get offiOpeningHours => 'Часы работы';

  @override
  String get offiCounterPhone => 'Телефон аптеки';

  @override
  String get offiReceivingWallet => 'Счёт Mobile Money для получения оплаты';

  @override
  String get offiWalletVerified => 'подтверждён';

  @override
  String get offiWalletPending => 'ожидает проверки';

  @override
  String offiAttachedCount(int count) {
    return 'Закреплено: $count';
  }

  @override
  String get offiOnDuty => 'Дежурная аптека';

  @override
  String get offiOnDutyHint =>
      'Пациенты видят отметку «Дежурная» в справочнике.';

  @override
  String get offiTeamNote =>
      'Чтобы изменить адрес, часы работы, счёт Mobile Money или добавить сотрудника, напишите в поддержку Pokou.';

  @override
  String get courierTransportMoto => 'мотоцикл';

  @override
  String get courierTransportBike => 'велосипед';

  @override
  String get courierTransportWalk => 'пешком';

  @override
  String get honamPAddAddress => 'Добавить адрес доставки';

  @override
  String get honamPAmountToSend => 'Сумма к отправке';

  @override
  String honamPArrivesAround(String name, String time) {
    return '$name будет около $time';
  }

  @override
  String honamPArrivesIn(String name, int minutes) {
    return '$name будет через $minutes мин';
  }

  @override
  String honamPAtKm(String km) {
    return 'в $km км';
  }

  @override
  String honamPCallRelayed(String name) {
    return 'Позвонить $name через Pokou, номер скрыт';
  }

  @override
  String honamPCancelAllBody(String amount) {
    return 'Ничего не доставляется. Аптека вернёт вам $amount.';
  }

  @override
  String honamPCheckRecipient(String pharmacy) {
    return 'Перед подтверждением проверьте, что оператор показывает «$pharmacy». Взимается комиссия оператора.';
  }

  @override
  String get honamPCodeLater =>
      'Код получения появится, когда курьер будет в пути. Называйте его только курьеру, в момент передачи посылки.';

  @override
  String get honamPCopyAmount => 'Скопировать сумму';

  @override
  String honamPCurrentLine(String pharmacy, String amount) {
    return '$pharmacy · $amount, включая доставку';
  }

  @override
  String get honamPCurrentOrder => 'Текущий заказ';

  @override
  String honamPDeliverTo(String address) {
    return 'Доставить по адресу: $address';
  }

  @override
  String get honamPDeliveryByHonam => 'Доставка, добавлена Honam';

  @override
  String get honamPDialUssd => 'Набрать USSD-код';

  @override
  String get honamPFollowOrder => 'Следить за заказом';

  @override
  String get honamPFollowWithoutMap => 'Следить без карты';

  @override
  String get honamPGeneric => 'Дженерик';

  @override
  String honamPGenericOffered(String names) {
    return 'Вам предложен дженерик для: $names. Есть вопрос? Напишите в аптеку до оплаты.';
  }

  @override
  String honamPGiveCodeOnly(String name) {
    return 'Называйте его только курьеру ($name), когда он передаёт вам посылку.';
  }

  @override
  String honamPGoingToPharmacy(String name) {
    return '$name едет за вашим заказом в аптеку';
  }

  @override
  String get honamPHome => 'Дом';

  @override
  String get honamPInDelivery => 'Заказ доставляется';

  @override
  String get honamPInProgress => 'Текущие';

  @override
  String honamPKeepRestBody(String amount) {
    return 'Остальная часть заказа будет доставлена. Аптека вернёт вам $amount.';
  }

  @override
  String honamPLandmark(String landmark) {
    return 'Ориентир: $landmark';
  }

  @override
  String get honamPLandmarkHint => 'Синие ворота напротив киоска';

  @override
  String get honamPLandmarkLabel => 'Ориентир для курьера';

  @override
  String get honamPLater => 'Позже';

  @override
  String get honamPLightTracking =>
      'Лёгкое отслеживание, почти без трафика: карта загружается, только если вы её запросите. Это режим по умолчанию при экономии трафика.';

  @override
  String get honamPMessageHint => 'Доставить до 13:00, спасибо';

  @override
  String get honamPMessageToPharmacy => 'Сообщение для аптеки';

  @override
  String honamPMissingLead(String pharmacy, String reason) {
    return 'В $pharmacy больше нет этого товара: $reason. Что вы предпочитаете?';
  }

  @override
  String get honamPMissingNoAnswer =>
      'Если вы не ответите в течение 15 минут, всё будет отменено, а деньги возвращены.';

  @override
  String get honamPMore => 'Другие варианты';

  @override
  String get honamPMyOrder => 'Мой заказ';

  @override
  String honamPNothingPaid(String pharmacy) {
    return '$pharmacy · ничего не оплачено';
  }

  @override
  String get honamPOnItsWallet => 'В своём приложении Mobile Money';

  @override
  String honamPOrderOf(String pharmacy) {
    return 'Заказ в $pharmacy';
  }

  @override
  String honamPPaidOrderOf(String pharmacy) {
    return '$pharmacy · заказ оплачен';
  }

  @override
  String get honamPPast => 'Прошлые';

  @override
  String get honamPPastQuestion =>
      'Вопрос по прошлому заказу? Откройте его: там сохраняется чат с аптекой.';

  @override
  String honamPPayAmount(String amount) {
    return 'Оплатить $amount';
  }

  @override
  String get honamPPayDirectly =>
      'Вы платите аптеке напрямую со своего счёта Mobile Money. Pokou не касается денег и ничего не берёт с лекарств.';

  @override
  String get honamPPayTitle => 'Оплатить аптеке';

  @override
  String honamPPharmacyHonam(String pharmacy) {
    return '$pharmacy · Honam';
  }

  @override
  String get honamPPhotoAdded => 'Фото добавлено';

  @override
  String get honamPPhotoHelp => 'Видна вся страница, включая имя врача.';

  @override
  String get honamPPillCancelled => 'Отменён';

  @override
  String get honamPPillDelivered => 'Доставлен';

  @override
  String get honamPPillExpired => 'Истёк';

  @override
  String get honamPPillOnTheWay => 'В пути';

  @override
  String get honamPPillPreparing => 'Собирается';

  @override
  String get honamPPillRefundPending => 'Ожидается возврат';

  @override
  String get honamPPillRefunded => 'Возвращён';

  @override
  String get honamPPillRejected => 'Отклонён';

  @override
  String get honamPPillToPay => 'Смету нужно оплатить';

  @override
  String get honamPPillWaitingQuote => 'Ожидается смета';

  @override
  String get honamPPrescriptionSent => 'Рецепт отправлен';

  @override
  String get honamPPrivacyNotice =>
      'Ваше фото видит только выбранная аптека. Курьер не видит ни рецепт, ни товары.';

  @override
  String honamPProducts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count товара',
      many: '$count товаров',
      few: '$count товара',
      one: '$count товар',
    );
    return '$_temp0';
  }

  @override
  String honamPQuoteFrom(String pharmacy) {
    return 'Смета от $pharmacy';
  }

  @override
  String get honamPReason => 'Причина';

  @override
  String honamPReceivedAt(String when) {
    return 'Получено $when';
  }

  @override
  String honamPRef(String reference) {
    return '№ $reference';
  }

  @override
  String honamPReferenceHelp(String operator) {
    return 'В SMS с подтверждением от $operator';
  }

  @override
  String honamPRefundDone(String amount) {
    return 'Возврат $amount получен.';
  }

  @override
  String honamPRefundToPayer(String wallet) {
    return 'Возврат придёт в течение 2 ч, только на номер, с которого была оплата: $wallet.';
  }

  @override
  String get honamPRefuseQuote => 'Отклонить смету';

  @override
  String get honamPRefusedTitle => 'Рецепт отклонён';

  @override
  String get honamPRetake => 'Переснять';

  @override
  String get honamPSamePhoto =>
      'Будет отправлено то же фото: переделывать ничего не нужно.';

  @override
  String get honamPSeeQuoteAndPay => 'Посмотреть смету и оплатить';

  @override
  String get honamPSendElsewhere => 'Отправить в другую аптеку';

  @override
  String honamPSendTo(String pharmacy) {
    return 'Отправить в $pharmacy';
  }

  @override
  String honamPSentAt(String pharmacy, String when) {
    return '$pharmacy · отправлен $when';
  }

  @override
  String get honamPShowMap => 'Показать карту';

  @override
  String get honamPStepDelivered => 'Доставлен';

  @override
  String get honamPStepOnTheWay => 'В пути';

  @override
  String get honamPStepPaid => 'Оплачен';

  @override
  String get honamPStepPaymentReceived => 'Аптека получила вашу оплату';

  @override
  String get honamPStepPaymentSignaled => 'Об оплате сообщено';

  @override
  String get honamPStepPharmacyChecks => 'Аптека проверяет поступление';

  @override
  String get honamPStepPreparing => 'Сборка, затем выезд курьера';

  @override
  String get honamPStepPreparingBody =>
      'Вы следите за доставкой и получаете свой код';

  @override
  String get honamPStepQuote => 'Смета';

  @override
  String get honamPStepSent => 'Отправлен';

  @override
  String honamPToPharmacy(String pharmacy) {
    return 'В $pharmacy';
  }

  @override
  String honamPTodayAt(String time) {
    return 'сегодня, $time';
  }

  @override
  String honamPTomorrowAt(String time) {
    return 'завтра, $time';
  }

  @override
  String get honamPTotalToPay => 'Итого к оплате';

  @override
  String honamPUpdatedSecondsAgo(int seconds) {
    return 'обновлено $seconds с назад';
  }

  @override
  String honamPValidUntil(String when) {
    return 'действительна до $when';
  }

  @override
  String get honamPValidateChoice => 'Подтвердить выбор';

  @override
  String get honamPVerifiedCourier => 'Проверенный курьер';

  @override
  String honamPWaitingQuoteBody(String pharmacy) {
    return '$pharmacy читает ваш рецепт и готовит смету. Вы получите уведомление, как только она придёт.';
  }

  @override
  String get honamPWriteToPharmacy => 'Написать в аптеку';

  @override
  String honamPYesterdayAt(String time) {
    return 'вчера, $time';
  }

  @override
  String get courierAccept => 'Принять';

  @override
  String get courierAcceptConditions => 'Я принимаю условия для курьеров';

  @override
  String get courierAccident => 'Авария или поломка';

  @override
  String get courierAccidentBody =>
      'Аптека получит уведомление, а доставка будет передана другому курьеру';

  @override
  String get courierAddZone => 'Добавить район';

  @override
  String get courierAddressNotFound => 'Адрес не найден';

  @override
  String courierAddressNotFoundBody(String name) {
    return '$name получит уведомление и сможет подсказать дорогу в сообщениях';
  }

  @override
  String courierAfterHandover(String pharmacy, String amount) {
    return 'После передачи: доставка списывается с вашего пробного периода или пакета, а $pharmacy платит вам $amount на ваш счёт Mobile Money. Вы подтверждаете получение в режиме курьера.';
  }

  @override
  String get courierAfternoon => 'День';

  @override
  String get courierAlreadyValidated => 'Уже подтверждено';

  @override
  String get courierAnswerIn30 => 'Ответьте в течение 30 секунд';

  @override
  String get courierApplicationOpen30 =>
      'Ваша заявка остаётся открытой 30 дней.';

  @override
  String courierAskCode(String name) {
    return 'Спросите код у $name: он отображается в приложении получателя. Введите его, когда передаёте посылку.';
  }

  @override
  String courierAtTheLatest(String when) {
    return 'Не позднее $when';
  }

  @override
  String get courierAvailable => 'На линии';

  @override
  String get courierAvailableBody =>
      'Заказы на доставку приходят, даже когда вы в чате';

  @override
  String get courierAwaitingPayment => 'Доставлен · ожидается оплата от аптеки';

  @override
  String get courierBack => 'оборотная сторона';

  @override
  String get courierBackToPokou => 'Вернуться в Pokou';

  @override
  String get courierBackWhereYouWere =>
      'Вы были в другом разделе: после ответа вы туда вернётесь.';

  @override
  String get courierBecome => 'Я присоединяюсь к Win Pokou';

  @override
  String courierBefore(String when) {
    return 'до $when';
  }

  @override
  String get courierBirthDate => 'Дата рождения';

  @override
  String courierCallAgain(String name) {
    return 'Перезвонить $name, номер скрыт';
  }

  @override
  String courierCallPatient(String name) {
    return 'Позвонить $name';
  }

  @override
  String get courierCallRelayed => 'Звонок через Pokou, номер скрыт';

  @override
  String get courierChooseDate => 'Выбрать дату';

  @override
  String courierChoosePack(String pack) {
    return 'Выбрать $pack';
  }

  @override
  String get courierChooseYourPack =>
      'Выберите пакет, чтобы продолжить доставлять';

  @override
  String get courierCodeRefused => 'Код не принят';

  @override
  String courierCodeRefusedBody(String name) {
    return 'Сверьте цифры с $name и попробуйте ещё раз';
  }

  @override
  String get courierContactSupport => 'Связаться с поддержкой';

  @override
  String get courierContest => 'Оспаривание';

  @override
  String get courierContestDefault => 'Оспорить нарушение';

  @override
  String get courierContestHint => 'Что произошло, в нескольких словах';

  @override
  String get courierContestHow =>
      'Если вы оспариваете, поддержка сравнит время забора, ваше местоположение во время доставки и звонки через Pokou.';

  @override
  String get courierContestSent => 'Возражение отправлено в поддержку';

  @override
  String get courierContinue => 'Продолжить';

  @override
  String get courierCopyLink => 'Скопировать мою ссылку';

  @override
  String get courierCouldNotVerify =>
      'Поддержке не удалось подтвердить вашу личность.';

  @override
  String courierCountOf(int count, int total) {
    return '$count из $total';
  }

  @override
  String courierDefaultLead(String pharmacy, String when) {
    return '$pharmacy сообщила о нарушении при доставке $when.';
  }

  @override
  String get courierDefaultTitle => 'Сообщено о нарушении';

  @override
  String get courierDefaults => 'Нарушения';

  @override
  String get courierDefaultsInProgress => 'Текущие нарушения';

  @override
  String get courierDelivered => 'Посылка передана: доставка засчитана.';

  @override
  String get courierDelivery => 'Доставка';

  @override
  String courierDeliveryAt(String address) {
    return 'Доставка: $address';
  }

  @override
  String courierDeliveryTo(String name) {
    return 'Доставка для $name';
  }

  @override
  String get courierDocCni => 'Удостоверение личности';

  @override
  String get courierDocPassport => 'Паспорт';

  @override
  String get courierDocVoter => 'Карта избирателя';

  @override
  String get courierDone => 'Готово';

  @override
  String courierEarned(String amount) {
    return 'Заработано: $amount';
  }

  @override
  String courierEarningsNote(String wallet) {
    return 'Каждая аптека оплачивает вам доставку на ваш счёт Mobile Money $wallet. О задержке оплаты можно сообщить из карточки доставки.';
  }

  @override
  String get courierEarningsTitle => 'Мои доставки и заработок';

  @override
  String get courierEnterCode => 'Ввести код';

  @override
  String get courierEvening => 'Вечер';

  @override
  String get courierFirstDeliveryDone => 'Первая доставка выполнена';

  @override
  String get courierFiveAttempts =>
      'Не более 5 попыток. Каждая попытка записывается.';

  @override
  String get courierFree => 'Бесплатно';

  @override
  String get courierFri => 'Пт';

  @override
  String get courierFriendActive => 'Активный курьер';

  @override
  String get courierFriendApplying => 'Идёт регистрация';

  @override
  String get courierFriendDeclined => 'Не принят';

  @override
  String courierFriendMessage(String code) {
    return 'Привет! Я доставляю для Honam с Pokou: оплата за каждую доставку, рядом с домом, когда хочешь. Присоединяйся с моим кодом $code.';
  }

  @override
  String get courierFriendNotice =>
      'Вы получаете бесплатные доставки, когда ваш друг завершает свою первую доставку. Приглашение доступно только с 18 лет, в городе, где открыт Honam.';

  @override
  String courierFromPerMonth(String amount) {
    return '$amount в месяц';
  }

  @override
  String get courierFront => 'лицевая сторона';

  @override
  String get courierGains => 'Заработок';

  @override
  String courierGiftNotice(int count) {
    return 'Вы получите бесплатные доставки ($count), когда приглашённый вами курьер завершит первую доставку.';
  }

  @override
  String get courierGoOffline => 'Уйти с линии';

  @override
  String get courierGoOnline => 'Выйти на линию';

  @override
  String get courierGoToMode => 'Перейти в режим курьера';

  @override
  String get courierHandoverCode => 'Код получения';

  @override
  String get courierHonamOpen => 'Honam открыт';

  @override
  String get courierHowDoYouDeliver => 'На чём вы доставляете?';

  @override
  String get courierHowMuch => 'Сколько я могу заработать?';

  @override
  String courierHt(String amount) {
    return '$amount без НДС';
  }

  @override
  String get courierIdDocument => 'Документ, удостоверяющий личность';

  @override
  String get courierIdNameNotice =>
      'Имя в документе должно совпадать с именем владельца вашего счёта Mobile Money.';

  @override
  String get courierIdPrivacy =>
      'Документ нужен только для проверки вашей личности. Он шифруется и удаляется через 30 дней после решения.';

  @override
  String courierInviteMessage(String code, String link) {
    return 'Доставляй для Honam вместе со мной: оплата за каждую доставку, рядом с домом. Мой код: $code — $link';
  }

  @override
  String courierInviteSubtitle(int count) {
    return 'Бесплатные доставки ($count) после его первой доставки';
  }

  @override
  String get courierInviteTitle => 'Пригласить курьера';

  @override
  String courierInvitedBy(String name) {
    return 'Пригласил(а): $name';
  }

  @override
  String courierInviterCodeApplied(String code) {
    return 'Проверенный курьер · код $code применён';
  }

  @override
  String courierInviterGets(String name, int count) {
    return 'Вас порекомендовал(а) $name: этот курьер получит бесплатные доставки ($count), когда вы завершите первую доставку.';
  }

  @override
  String get courierItemBack => 'Оборотная сторона документа неразборчива';

  @override
  String get courierItemFront => 'Лицевая сторона документа неразборчива';

  @override
  String get courierItemSelfie => 'Селфи';

  @override
  String get courierItemWallet => 'Счёт Mobile Money';

  @override
  String get courierItinerary => 'Маршрут';

  @override
  String courierKmAfterPickup(String km) {
    return '$km км после забора';
  }

  @override
  String courierKmFromYou(String km) {
    return 'в $km км от вас';
  }

  @override
  String get courierLaunchCaption =>
      '5 бесплатных поездок и 2 месяца членства в подарок: вы платите только за пакет';

  @override
  String get courierLaunchLine =>
      'Если Honam только что открылся в вашем городе';

  @override
  String get courierLetGo => 'Пропустить эту доставку';

  @override
  String courierMembershipAndPack(String pack) {
    return 'Членство и пакет $pack';
  }

  @override
  String courierMembershipAndPackOf(String month) {
    return 'Членство и пакет на $month';
  }

  @override
  String courierMembershipAndPackTtc(String amount) {
    return 'Членство и пакет: $amount с НДС в месяц';
  }

  @override
  String get courierMembershipFirst =>
      'Сначала оплачивается членство; пакет выбирается потом, на том же экране.';

  @override
  String get courierMembershipLine => 'Членство Win Pokou';

  @override
  String courierMinutesOf(int minutes, int total) {
    return '$minutes мин из $total';
  }

  @override
  String get courierMon => 'Пн';

  @override
  String get courierMonthEarnings => 'Заработок за месяц';

  @override
  String get courierMoreRides => 'Дополнительные доставки в этом месяце';

  @override
  String get courierMorning => 'Утро';

  @override
  String get courierNeedAge =>
      '18 лет или старше, документ, удостоверяющий личность';

  @override
  String get courierNeedPhone => 'Смартфон и счёт Mobile Money';

  @override
  String get courierNeedVehicle =>
      'Права A для мотоцикла, B для автомобиля; иначе велосипед или пешком для близких поездок';

  @override
  String get courierNetForYou => 'Вам чистыми';

  @override
  String get courierNewRide => 'Новая доставка';

  @override
  String get courierNewRideMode => 'Новая доставка · режим курьера';

  @override
  String get courierNewRideNearby => 'Новая доставка рядом с вами';

  @override
  String courierNoAnswer(String name) {
    return '$name не отвечает';
  }

  @override
  String get courierNoAnswerBody =>
      'Pokou звонит получателю и предупреждает его. Подождите 10 минут на месте.';

  @override
  String courierNoAnswerReturn(String pharmacy) {
    return 'Если ответа нет через 10 мин, верните закрытую посылку в $pharmacy. Для вас это не нарушение.';
  }

  @override
  String get courierNoReferrals => 'Пока никого: поделитесь своей ссылкой.';

  @override
  String get courierNoon => 'Полдень';

  @override
  String get courierNotNow => 'Не сейчас';

  @override
  String courierNotYetBody(String city) {
    return 'Ни одна аптека в городе $city ещё не подключилась к Honam: доставок для вас не было бы. Мы сообщим вам, как только они появятся.';
  }

  @override
  String courierNotYetIn(String city) {
    return 'Honam ещё не работает в городе $city';
  }

  @override
  String get courierNotifyMe => 'Сообщить мне';

  @override
  String courierOfferCityOpen(String city) {
    return '$city · Honam открыт';
  }

  @override
  String get courierOfferTitle => 'Присоединяйтесь к Win Pokou';

  @override
  String get courierOriginalToReturn => 'Нужно вернуть оригинал';

  @override
  String courierPackDifference(String from, String to) {
    return 'Разница $from → $to';
  }

  @override
  String courierPackExhausted(String pack) {
    return 'Ваш пакет $pack исчерпан';
  }

  @override
  String courierPackExhaustedBody(String amount, String pack) {
    return 'Эта доставка принесёт вам $amount. Перейдите на $pack, доплатив только разницу, и примите её.';
  }

  @override
  String get courierPackExhaustedNoNext =>
      'У вас самый большой пакет: дождитесь следующего месяца или пропустите эту доставку.';

  @override
  String get courierPackForYou => 'Подходящий вам пакет';

  @override
  String courierPackLeft(String pack, int left, int total) {
    return '$pack: осталось доставок $left из $total';
  }

  @override
  String courierPackLine(String pack) {
    return 'Пакет $pack';
  }

  @override
  String courierPackRides(String pack, int count) {
    return '$pack · доставок: $count';
  }

  @override
  String get courierPaid => 'Оплачена';

  @override
  String get courierPaidByPharmacy =>
      'выплачивает аптека на ваш счёт Mobile Money — когда хотите, рядом с домом';

  @override
  String get courierPaidByPharmacyShort =>
      'выплачивает аптека на ваш счёт Mobile Money';

  @override
  String get courierPaidOnYourWallet =>
      'Оплачена аптекой на ваш счёт Mobile Money.';

  @override
  String courierPaidRides(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count оплаченной доставки',
      many: '$count оплаченных доставок',
      few: '$count оплаченные доставки',
      one: '$count оплаченная доставка',
      zero: 'нет оплаченных доставок',
    );
    return '$_temp0';
  }

  @override
  String courierPayByCashPay(String amount) {
    return 'Оплатить $amount';
  }

  @override
  String get courierPending => 'Ожидается';

  @override
  String courierPeopleWaiting(String city) {
    return 'человек ждут Honam в городе $city: курьеры и пациенты';
  }

  @override
  String courierPerRide(String amount) {
    return '$amount за доставку';
  }

  @override
  String get courierPharmacyWrote => 'Что написала аптека';

  @override
  String courierPickedUpAt(String when) {
    return 'Посылка забрана $when';
  }

  @override
  String courierPickupAt(String pharmacy) {
    return 'Забрать: $pharmacy';
  }

  @override
  String courierPlusRides(int count) {
    return 'Доставок: +$count';
  }

  @override
  String courierPositionShared(String name) {
    return 'Ваше местоположение видят $name и аптека до момента передачи.';
  }

  @override
  String get courierProblem => 'Проблема?';

  @override
  String get courierProblemDuringRide => 'Проблема во время доставки?';

  @override
  String get courierProposeToFriend => 'Предложить другу';

  @override
  String courierProposedFirst(String pharmacy) {
    return 'Предложено сначала вам: $pharmacy вас пригласила';
  }

  @override
  String get courierQueenUnlocked =>
      'Открыто: ни одного нарушения в прошлом месяце';

  @override
  String courierQuestionOf(int index, int total) {
    return 'Вопрос $index из $total';
  }

  @override
  String get courierQuiz1 =>
      'Пациент хочет заплатить вам за доставку наличными. Что вы сделаете?';

  @override
  String get courierQuiz1Right => 'Откажусь: мне платит аптека';

  @override
  String get courierQuiz1Wrong => 'Соглашусь, так проще';

  @override
  String get courierQuiz2 =>
      'Пациент просит вас открыть посылку. Что вы сделаете?';

  @override
  String get courierQuiz2Right =>
      'Посылка остаётся закрытой: он откроет её после передачи';

  @override
  String get courierQuiz2Wrong => 'Открою при нём';

  @override
  String get courierQuiz3 =>
      'Пациент не может найти свой код. Что вы сделаете?';

  @override
  String get courierQuiz3Right =>
      'Без кода ничего не передаю: он найдёт его в своём приложении';

  @override
  String get courierQuiz3Wrong => 'Всё равно передам посылку';

  @override
  String get courierQuizPassed => 'Тест пройден: вы знаете золотые правила.';

  @override
  String get courierQuizRetry =>
      'Ответ неверный: перечитайте правила и попробуйте ещё раз.';

  @override
  String get courierRecommended => 'Рекомендуем';

  @override
  String get courierReminder =>
      'Напоминание: посылка остаётся закрытой, вы ничего не берёте с пациента, и именно пациент называет вам код получения.';

  @override
  String get courierRequestReview => 'Запросить пересмотр';

  @override
  String get courierResendCode => 'Отправить код ещё раз';

  @override
  String courierRetake(String item) {
    return 'Переснять: $item';
  }

  @override
  String get courierReturnParcel => 'Вернуть посылку в аптеку';

  @override
  String get courierReviewNotice =>
      'Вы можете запросить пересмотр в поддержке. Тем временем ваши чаты, Kory и заказы Honam остаются доступны.';

  @override
  String get courierReviewRequested => 'Пересмотр запрошен';

  @override
  String get courierRides => 'Доставки';

  @override
  String courierRidesAndDefaults(int rides, int defaults) {
    return 'Выполнено доставок: $rides · нарушений: $defaults';
  }

  @override
  String courierRidesLeftOf(int left, int total) {
    return 'Осталось доставок: $left из $total';
  }

  @override
  String courierRidesPerMonth(int count) {
    return 'Доставок в месяц: $count';
  }

  @override
  String get courierRule1 => 'Посылка остаётся закрытой';

  @override
  String get courierRule1Body => 'Вы не видите ни рецепт, ни товары.';

  @override
  String get courierRule2 => 'Вы ничего не берёте с пациента';

  @override
  String get courierRule2Body =>
      'Аптека оплачивает вам доставку на ваш счёт Mobile Money.';

  @override
  String get courierRule3 => 'Код даёт пациент';

  @override
  String get courierRule3Body =>
      'Он отображается в его приложении при передаче.';

  @override
  String get courierRule4 => '3 нарушения — аккаунт приостановлен';

  @override
  String get courierRule4Body => 'С возможностью обжалования в поддержке.';

  @override
  String get courierRulesAccepted => 'Золотые правила приняты';

  @override
  String get courierSat => 'Сб';

  @override
  String get courierSeeAllPacks => 'Все пакеты';

  @override
  String get courierSeeDefault => 'Посмотреть нарушение';

  @override
  String get courierSelfieDone => 'Селфи сделано';

  @override
  String get courierSendCode => 'Получить код по SMS';

  @override
  String get courierSendInvite => 'Отправить приглашение';

  @override
  String get courierSentBody =>
      'Поддержка проверит вашу личность в течение 48 ч. Вы получите уведомление, как только режим курьера будет включён.';

  @override
  String get courierSentStep1 => 'Заявка отправлена';

  @override
  String get courierSentStep2 => 'Проверка личности';

  @override
  String get courierSentStep3 => 'Режим курьера включён';

  @override
  String get courierSentStep3Body => 'Вы выходите на линию, когда хотите';

  @override
  String get courierShareLink => 'Поделиться моей ссылкой';

  @override
  String courierShoot(String side) {
    return 'Сфотографировать: $side';
  }

  @override
  String courierShotDone(String side) {
    return '$side · готово';
  }

  @override
  String get courierShowOrShare => 'Показать или отправить ссылкой';

  @override
  String get courierSkip => 'Пропустить';

  @override
  String get courierSlots => 'Время';

  @override
  String get courierSmsCode => 'Код из SMS';

  @override
  String get courierStepBefore => 'Перед началом';

  @override
  String get courierStepIdentity => 'Ваша личность';

  @override
  String courierStepOf(int step, int total) {
    return 'Присоединиться к Win Pokou · шаг $step из $total';
  }

  @override
  String get courierStepRules => 'Золотые правила';

  @override
  String get courierStepSent => 'Заявка отправлена';

  @override
  String get courierStepWallet => 'Куда получать заработок';

  @override
  String get courierStepZones => 'Ваши районы и время';

  @override
  String get courierSun => 'Вс';

  @override
  String courierSuspendedLead(int count) {
    return 'У вас подтверждённых нарушений: $count. Вы больше не получаете доставки.';
  }

  @override
  String get courierSuspendedTitle => 'Аккаунт курьера приостановлен';

  @override
  String get courierSuspensionScope =>
      'Приостановка касается только режима курьера, а не вашего аккаунта Pokou.';

  @override
  String courierSwitchTo(String pack, String amount) {
    return 'Перейти на $pack · $amount';
  }

  @override
  String get courierTakeSelfie => 'Сделать селфи';

  @override
  String get courierThePatient => 'пациент';

  @override
  String get courierThenWinPokou => 'Затем — членство Win Pokou';

  @override
  String get courierThenWinPokouCaption => 'Плюс пакет доставок на выбор';

  @override
  String get courierThirdDefault =>
      'После 3-го подтверждённого нарушения ваш аккаунт курьера приостанавливается.';

  @override
  String get courierThisMonth => 'В этом месяце с Pokou';

  @override
  String get courierThu => 'Чт';

  @override
  String get courierToComplete => 'Заявку нужно дополнить';

  @override
  String get courierToPay => 'К оплате';

  @override
  String get courierToRedo => 'Нужно переделать';

  @override
  String get courierTooYoung => 'Режим курьера недоступен до 18 лет.';

  @override
  String get courierTransportBikeTitle => 'Велосипед';

  @override
  String get courierTransportMotoTitle => 'Мотоцикл';

  @override
  String get courierTransportNote =>
      'Предлагаемые доставки учитывают ваш вид транспорта. Режим курьера недоступен до 18 лет.';

  @override
  String get courierTransportWalkTitle => 'Пешком';

  @override
  String get courierTrial => 'Пробный период';

  @override
  String get courierTrialCaption => 'Сразу после подтверждения, на месяц';

  @override
  String get courierTrialEndTitle => 'Ваш пробный период закончился';

  @override
  String courierTrialLeft(int left, int total) {
    return 'Пробный период: осталось доставок $left из $total';
  }

  @override
  String courierTrialLeftAfter(int count) {
    return 'У вас останется пробных доставок: $count.';
  }

  @override
  String courierTrialOffered(int count) {
    return 'Бесплатных пробных доставок: $count';
  }

  @override
  String get courierTrialOfferedBody =>
      'Без членства и пакета, на месяц. Первые доставки — заказы дешевле 15 000 FCFA.';

  @override
  String courierTrialRides(int count) {
    return 'Бесплатных доставок: $count';
  }

  @override
  String courierTrialWaiting(int count) {
    return 'Сразу после активации вас ждут пробные доставки ($count) — без членства и пакета.';
  }

  @override
  String courierTtc(String amount) {
    return '$amount с НДС';
  }

  @override
  String get courierTue => 'Вт';

  @override
  String get courierUnavailable => 'Не на линии';

  @override
  String get courierUnavailableBody =>
      'Вы не получаете доставки. Выйдите на линию, когда захотите доставлять.';

  @override
  String get courierUnderstood => 'Понятно';

  @override
  String courierUntil(String when) {
    return 'до $when';
  }

  @override
  String courierUpToKm(String km) {
    return 'до $km км';
  }

  @override
  String get courierValidateHandover => 'Подтвердить передачу';

  @override
  String get courierWaitingOnSite => 'Ожидание на месте';

  @override
  String get courierWaitlistHelps =>
      'Эти заявки помогают Pokou выбрать следующие города.';

  @override
  String get courierWaitlistJoined => 'Мы вам сообщим';

  @override
  String get courierWallet => 'Счёт Mobile Money';

  @override
  String courierWalletLabel(String wallet) {
    return 'Счёт Mobile Money $wallet';
  }

  @override
  String get courierWalletNotice =>
      'Аптеки платят вам напрямую на этот счёт Mobile Money после каждой доставки. Pokou никогда не касается этих денег.';

  @override
  String get courierWalletNumber => 'Номер счёта Mobile Money';

  @override
  String get courierWalletVerified => 'Номер подтверждён по SMS.';

  @override
  String get courierWed => 'Ср';

  @override
  String courierWelcomeBody(String name) {
    return 'Ваша личность подтверждена, $name. Режим курьера включён.';
  }

  @override
  String get courierWelcomeTitle => 'Добро пожаловать в команду курьеров';

  @override
  String get courierWhatItCosts => 'Сколько это стоит';

  @override
  String get courierWhenAvailable => 'Когда вы обычно свободны?';

  @override
  String courierWriteToPatient(String name) {
    return 'Написать $name';
  }

  @override
  String get courierYouEarn => 'Вы зарабатываете';

  @override
  String get courierYouNeed => 'Нужно';

  @override
  String get courierYourCode => 'Ваш код';

  @override
  String courierYourCodeIs(String code) {
    return 'Ваш код: $code';
  }

  @override
  String get courierYourMessage => 'Ваше сообщение, можно изменить';

  @override
  String get courierYourReferrals => 'Приглашённые вами';

  @override
  String get courierZones => 'Районы';

  @override
  String get courierZonesAndSlots => 'Районы и время';

  @override
  String get courierZonesNotice =>
      'Этот выбор нужен, чтобы предлагать вам доставки. Вы остаётесь свободны: значение имеет только кнопка «На линии».';

  @override
  String get courierZonesTitle => 'Районы, где вы доставляете';

  @override
  String get courierRideReleased =>
      'Доставка возвращена аптеке, которая передаст её другому курьеру. Это не нарушение.';

  @override
  String get courierParcelReturned =>
      'Закрытую посылку нужно вернуть в аптеку. Это не нарушение.';

  @override
  String get courierBecomeHonam => 'Присоединиться к Win Pokou';

  @override
  String get courierOfferSubtitle => 'Оплата за каждую доставку, рядом с домом';

  @override
  String get courierLaunchShort => 'Запуск · членство в подарок';

  @override
  String courierTrialRidesLeftShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Осталось $count пробной доставки',
      many: 'Осталось $count пробных доставок',
      few: 'Осталось $count пробные доставки',
      one: 'Осталась $count пробная доставка',
    );
    return '$_temp0';
  }

  @override
  String get courierBannerTitle => 'Зарабатывай от 1 000 FCFA за поездку';

  @override
  String get courierDiscover => 'Узнать';

  @override
  String courierAfterDelivery(String who) {
    return 'Доставил(а): $who. Вы тоже можете доставлять для Honam, когда захотите.';
  }

  @override
  String get courierLearnMore => 'Подробнее';

  @override
  String get courierDontPropose => 'Больше не предлагать';

  @override
  String courierByAt(String name, String when) {
    return '$name $when';
  }

  @override
  String get forwardTitle => 'Переслать…';

  @override
  String get forwardLimit => 'До 5 чатов';

  @override
  String get forwardSearch => 'Поиск';

  @override
  String get forwardRecent => 'Недавние';

  @override
  String get forwardContacts => 'Контакты';

  @override
  String get forwardGroup => 'Группа';

  @override
  String get forwardNote =>
      'Сообщение помечается как «Переслано». Если его переслали больше 5 раз, оно становится «Пересылалось много раз».';

  @override
  String forwardSendTo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Отправить в $count чата',
      many: 'Отправить в $count чатов',
      few: 'Отправить в $count чата',
      one: 'Отправить в $count чат',
      zero: 'Выберите до 5 чатов',
    );
    return '$_temp0';
  }

  @override
  String get forwardMaxReached => 'Не более 5 чатов.';

  @override
  String forwardDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Переслано в $count чата.',
      many: 'Переслано в $count чатов.',
      few: 'Переслано в $count чата.',
      one: 'Переслано в $count чат.',
    );
    return '$_temp0';
  }

  @override
  String forwardPartial(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Не удалось переслать в $count чата.',
      many: 'Не удалось переслать в $count чатов.',
      few: 'Не удалось переслать в $count чата.',
      one: 'Не удалось переслать в $count чат.',
    );
    return '$_temp0';
  }

  @override
  String get forwardedLabel => 'Переслано';

  @override
  String get forwardedManyLabel => 'Пересылалось много раз';

  @override
  String get contactAvailable => 'На связи';

  @override
  String reportTitle(String name) {
    return 'Пожаловаться на $name';
  }

  @override
  String get reportGroup => 'Пожаловаться на группу';

  @override
  String get reportReasonScam => 'Мошенничество или просьба о деньгах';

  @override
  String get reportReasonImpersonation => 'Выдаёт себя за другого';

  @override
  String get reportReasonSpam => 'Спам или реклама';

  @override
  String get reportReasonShocking => 'Шокирующий контент';

  @override
  String get reportReasonOther => 'Другое';

  @override
  String get reportNote =>
      'Ваша жалоба уходит в поддержку Pokou с выбранной причиной. Сообщения прикладываются, только если вы отметите пункт ниже.';

  @override
  String get reportAttachConsent =>
      'Приложить 5 последних сообщений этого чата, чтобы поддержке было легче проверить (они будут расшифрованы на вашем телефоне и переданы в поддержку в зашифрованном виде)';

  @override
  String get reportAlsoBlock => 'Также заблокировать этот номер';

  @override
  String get reportSend => 'Отправить жалобу';

  @override
  String get reportSent => 'Жалоба отправлена. Спасибо.';

  @override
  String get reportSentBlocked => 'Жалоба отправлена, номер заблокирован.';

  @override
  String get reportFailed => 'Жалоба не отправлена — проверьте подключение.';

  @override
  String get blockedTitle => 'Заблокированные контакты';

  @override
  String blockedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count человека',
      many: '$count человек',
      few: '$count человека',
      one: '$count человек',
      zero: 'Никого',
    );
    return '$_temp0';
  }

  @override
  String get blockedEmpty => 'Вы никого не заблокировали.';

  @override
  String get blockedInfo =>
      'Заблокированный человек не может ни звонить вам, ни писать. Он больше не видит ваше фото, время последнего посещения и статусы. Он об этом не узнает.';

  @override
  String get blockedGroupsNote =>
      'Блокировка действует и в общих группах: вы больше не получаете его групповые звонки.';

  @override
  String get blockedAdd => 'Заблокировать контакт';

  @override
  String get blockedUnblock => 'Разблокировать';

  @override
  String blockedUnblocked(String name) {
    return '$name: разблокирован(а).';
  }

  @override
  String blockedOn(String date) {
    return 'Заблокирован(а) $date';
  }

  @override
  String blockedOnAfterReport(String date) {
    return 'Заблокирован(а) $date · после жалобы';
  }

  @override
  String get unknownSenderTitle => 'Этого номера нет в ваших контактах';

  @override
  String get unknownSenderBody =>
      'Отображаемое имя выбрал отправитель: оно не проверено. Pokou никогда не попросит у вас секретный код или деньги.';

  @override
  String get unknownSenderSubtitle => 'Нет в ваших контактах';

  @override
  String get unknownSenderBlock => 'Заблокировать';

  @override
  String get unknownSenderReport => 'Пожаловаться';

  @override
  String get unknownSenderAdd => 'Добавить';

  @override
  String get secretCodeAlertTitle => 'В этом сообщении просят секретный код.';

  @override
  String get secretCodeAlertBody =>
      'Никогда не сообщайте его, даже сотруднику.';

  @override
  String convEditWindow(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'В течение $minutes минуты после отправки',
      many: 'В течение $minutes минут после отправки',
      few: 'В течение $minutes минут после отправки',
      one: 'В течение $minutes минуты после отправки',
    );
    return '$_temp0';
  }

  @override
  String get messageInfoTitle => 'Данные сообщения';

  @override
  String messageInfoSentAt(String time) {
    return 'Отправлено $time';
  }

  @override
  String messageInfoDeliveredAt(String time) {
    return 'Доставлено $time';
  }

  @override
  String messageInfoReadAt(String time) {
    return 'Прочитано $time';
  }

  @override
  String get messageInfoSentOnly => 'Отправлено';

  @override
  String attachTo(String name) {
    return 'Прикрепить для $name';
  }

  @override
  String get attachGallery => 'Галерея';

  @override
  String get attachCamera => 'Камера';

  @override
  String get attachPoll => 'Опрос';

  @override
  String get attachKory => 'Сбор Kory';

  @override
  String get attachKoryGroupsOnly => 'Сбор можно создать только в группе.';

  @override
  String get chatsMenuDirectChat => 'Личный чат';

  @override
  String get chatsMenuGroupChat => 'Группа';

  @override
  String get chatsPinHint => 'Не более трёх закреплённых чатов';

  @override
  String get chatsAddFavorite => 'Добавить в избранное';

  @override
  String get chatsRemoveFavorite => 'Убрать из избранного';

  @override
  String get chatsFavoriteHint => 'Его можно найти в фильтре «Избранное»';

  @override
  String get chatsArchiveHint => 'Чат исчезает из списка, но не удаляется';

  @override
  String get archivedScreenTitle => 'Архив';

  @override
  String archivedScreenCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count чата',
      many: '$count чатов',
      few: '$count чата',
      one: '$count чат',
      zero: 'Нет чатов',
    );
    return '$_temp0';
  }

  @override
  String get archivedScreenNote =>
      'Архивированный чат остаётся здесь, даже когда приходит сообщение. Его содержимое и режим доказательства не меняются.';

  @override
  String get archivedScreenHelpTitle => 'Нажмите и удерживайте чат';

  @override
  String get archivedScreenUnarchive => 'Вернуть из архива';

  @override
  String get archivedScreenAddFavorite => 'Добавить в избранное';

  @override
  String get archivedScreenEmpty => 'Нет архивированных чатов.';

  @override
  String get callGroupTitle => 'Групповой звонок';

  @override
  String callParticipants(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count участника',
      many: '$count участников',
      few: '$count участника',
      one: '$count участник',
    );
    return '$_temp0';
  }

  @override
  String callSpeaking(String name) {
    return '$name говорит';
  }

  @override
  String get callPoorNetwork => 'Слабая сеть. Звонок продолжается.';

  @override
  String callPoorNetworkVideoPaused(String name) {
    return 'Слабая сеть. Видео $name приостановлено, звонок продолжается в аудио.';
  }

  @override
  String get callMinimize => 'Свернуть';

  @override
  String get callFlipShort => 'Повернуть';

  @override
  String get callVideoShort => 'Видео';

  @override
  String get callQuit => 'Выйти';

  @override
  String get callHangUpShort => 'Завершить';

  @override
  String get callIncomingAudioTitle => 'Входящий аудиозвонок';

  @override
  String get callIncomingVideoTitle => 'Входящий видеозвонок';

  @override
  String get callIncomingPokouAudio => 'Pokou · аудиозвонок';

  @override
  String get callIncomingPokouVideo => 'Pokou · видеозвонок';

  @override
  String get callReplyWithMessage => 'Ответить сообщением';

  @override
  String get callReplyCallBack => 'Я перезвоню';

  @override
  String get callReplyCantTalk => 'Не могу говорить';

  @override
  String get callReplyWriteMe => 'Напиши мне';

  @override
  String get callReplyFailed =>
      'Сообщение не отправлено — звонок был отклонён.';

  @override
  String get callDecline => 'Отклонить';

  @override
  String get callAccept => 'Принять';

  @override
  String get callsSearchHint => 'Поиск по имени';

  @override
  String get callsIncoming => 'Входящий';

  @override
  String get callsOutgoing => 'Исходящий';

  @override
  String get callsGroupAudio => 'Групповой аудиозвонок';

  @override
  String get callsGroupVideo => 'Групповой видеозвонок';

  @override
  String callsPeople(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count человека',
      many: '$count человек',
      few: '$count человека',
      one: '$count человек',
    );
    return '$_temp0';
  }

  @override
  String callsDurationSeconds(int seconds) {
    return '$seconds с';
  }

  @override
  String callsDurationMinutes(int minutes) {
    return '$minutes мин';
  }

  @override
  String callsDurationMinSec(int minutes, String seconds) {
    return '$minutes мин $seconds';
  }

  @override
  String get offlineMessagesWillSend =>
      'Нет подключения. Ваши сообщения отправятся, как только появится сеть.';

  @override
  String get groupInfoTitle => 'Данные группы';

  @override
  String groupInfoSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Группа · $count участника',
      many: 'Группа · $count участников',
      few: 'Группа · $count участника',
      one: 'Группа · $count участник',
    );
    return '$_temp0';
  }

  @override
  String get groupInfoAudio => 'Аудио';

  @override
  String get groupInfoVideo => 'Видео';

  @override
  String get groupInfoAdd => 'Добавить';

  @override
  String get groupInfoProofOn => 'Режим доказательства: включён';

  @override
  String get groupInfoProofOff => 'Режим доказательства: выключен';

  @override
  String get groupInfoProofHint =>
      'Включить его может любой участник со значком';

  @override
  String get groupInfoProofEnable => 'Включить';

  @override
  String get groupInfoProofDisable => 'Выключить';

  @override
  String get groupInfoInviteHint =>
      'Можно отозвать в любой момент, только для администраторов';

  @override
  String groupInfoMessage(String name) {
    return 'Написать $name';
  }

  @override
  String get groupSettingsMembers => 'Участники';

  @override
  String get groupSettingsAdmins => 'Администраторы';

  @override
  String get groupSettingsMe => 'вы';

  @override
  String get groupSettingsProof => 'Режим доказательства';

  @override
  String get groupSettingsProofOn => 'Включён';

  @override
  String get groupSettingsProofOff => 'Выключен';

  @override
  String groupKoryOngoing(String title) {
    return 'Текущий сбор · $title';
  }

  @override
  String groupKoryProgress(String collected, String goal) {
    return '$collected из $goal FCFA';
  }

  @override
  String groupKoryCollected(String collected) {
    return '$collected FCFA подтверждено';
  }

  @override
  String groupKoryCloses(String date) {
    return 'закрывается $date';
  }

  @override
  String get contactNotifications => 'Уведомления';

  @override
  String get contactNotificationsOn => 'Включены';

  @override
  String get contactNotificationsMuted => 'Без звука';

  @override
  String get contactInfoTitle => 'Данные контакта';

  @override
  String get composerWriteHint => 'Напишите сообщение…';

  @override
  String newChatOnPokouCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count контакта в Pokou',
      many: '$count контактов в Pokou',
      few: '$count контакта в Pokou',
      one: '$count контакт в Pokou',
      zero: 'Нет контактов в Pokou',
    );
    return '$_temp0';
  }

  @override
  String get newChatNewGroupHint => 'Соберите близких в одном чате';

  @override
  String get newChatInviteRow => 'Пригласить в Pokou';

  @override
  String get newChatInviteRowHint => 'Поделиться ссылкой-приглашением';

  @override
  String get newChatOnPokouSection => 'Контакты в Pokou';

  @override
  String get mentionPickerTitle => 'Упомянуть';

  @override
  String statusReplyCardTitle(String name) {
    return '$name · Статус';
  }

  @override
  String get statusReplyCardMine => 'Ваш статус';

  @override
  String get statusReplyUnavailable => 'Этот статус истёк или был удалён.';

  @override
  String statusReplyNotice(String name) {
    return 'Ваш ответ на статус $name пришёл сюда, лично. Другие контакты его не видят.';
  }

  @override
  String get proofEditNote =>
      'Режим доказательства включён. Исходная версия вашего сообщения останется видна вам обоим вместе со временем изменения.';

  @override
  String get pollKindSingle => 'Опрос · один вариант';

  @override
  String get pollKindMultiple => 'Опрос · несколько вариантов';

  @override
  String pollVotes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count голоса',
      many: '$count голосов',
      few: '$count голоса',
      one: '$count голос',
      zero: 'Нет голосов',
    );
    return '$_temp0';
  }

  @override
  String get pollSeeVotes => 'Посмотреть голоса';

  @override
  String get pollVoterUnknown => 'Участник';

  @override
  String get searchScopeAll => 'Всё';

  @override
  String get searchScopeChats => 'Чаты';

  @override
  String get searchScopeMessages => 'Сообщения';

  @override
  String get searchScopePhotos => 'Фото';

  @override
  String get searchScopeLinks => 'Ссылки';

  @override
  String get searchChatsSection => 'Чаты';

  @override
  String searchMessagesSection(int count) {
    return 'Сообщения · $count';
  }

  @override
  String searchPhotosSection(int count) {
    return 'Фото · $count';
  }

  @override
  String searchLinksSection(int count) {
    return 'Ссылки · $count';
  }

  @override
  String searchLastMessage(String text) {
    return 'Последнее сообщение: $text';
  }

  @override
  String get viewerReply => 'Ответить';

  @override
  String get viewerForward => 'Переслать';

  @override
  String get viewerSave => 'Сохранить';

  @override
  String get viewerReact => 'Реакция';

  @override
  String viewerSubtitle(String place, String when) {
    return '$place · $when';
  }

  @override
  String composerSendTo(String name) {
    return 'Отправить $name';
  }

  @override
  String get composerCompressedNote => 'Фото сжаты для экономии трафика.';

  @override
  String groupMembersChosen(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Выбрано $count участника',
      many: 'Выбрано $count участников',
      few: 'Выбрано $count участника',
      one: 'Выбран $count участник',
      zero: 'Участники не выбраны',
    );
    return '$_temp0';
  }

  @override
  String groupMembersSection(int count) {
    return 'Участники · $count';
  }

  @override
  String get groupNewAdminsOnly =>
      'Изменять группу могут только администраторы';

  @override
  String get groupNewAdminsOnlyHint => 'Название, фото и описание';

  @override
  String get groupNewInviteHint => 'Можно отозвать в любой момент';

  @override
  String get groupNewFootnote =>
      'Вы управляете группой и можете назначать других администраторов. Каждый участник получает уведомление о добавлении.';

  @override
  String get groupNewCreate => 'Создать группу';

  @override
  String get groupNoPokouContacts =>
      'Никого из ваших контактов ещё нет в Pokou. Пригласите их, чтобы создать группу.';

  @override
  String get groupCreateSettingsFailed =>
      'Группа создана. Не удалось применить фото или одну из настроек: попробуйте ещё раз в разделе «Данные группы».';

  @override
  String get newChatNotOnPokou => 'Ещё не в Pokou';

  @override
  String reportGroupNamed(String name) {
    return 'Пожаловаться на $name';
  }

  @override
  String get groupLeaveLot1Note =>
      'Если вы выйдете из группы, ваши сообщения останутся у других участников. Администраторы получат уведомление.';

  @override
  String get offiChatPatientSubtitle => 'Пациентка · чат по заказу';

  @override
  String offiChatPatientNotice(String patient) {
    return 'Чат аптеки и $patient. Курьер его не видит. Номера остаются скрытыми.';
  }

  @override
  String offiChatWithPatient(String patient) {
    return 'Написать: $patient';
  }

  @override
  String offiPatientWriteToCourier(String courier) {
    return 'Написать: $courier';
  }

  @override
  String get assimeFilters => 'Фильтры';

  @override
  String assimeFiltersCount(int count) {
    return 'Фильтры · $count';
  }

  @override
  String get assimeFiltersClear => 'Сбросить';

  @override
  String get assimeFilterCategory => 'Категория';

  @override
  String get assimeFilterPrice => 'Цена';

  @override
  String get assimeFilterMin => 'Минимум';

  @override
  String get assimeFilterMax => 'Максимум';

  @override
  String get assimeFilterCondition => 'Состояние';

  @override
  String get assimeConditionNew => 'Новое';

  @override
  String get assimeConditionVeryGood => 'Очень хорошее';

  @override
  String get assimeConditionGood => 'Хорошее';

  @override
  String get assimeConditionToRepair => 'Требует ремонта';

  @override
  String get assimeFilterPublished => 'Опубликовано';

  @override
  String get assimeFilterPublishedAny => 'Неважно';

  @override
  String assimeFilterPublishedDays(int days) {
    return 'Менее $days дн. назад';
  }

  @override
  String get assimeFilterCertified => 'Только сертифицированные продавцы';

  @override
  String get assimeFilterCertifiedSub => 'Значок Pokou certifié или Pro';

  @override
  String get assimeFilterApply => 'Показать объявления';

  @override
  String assimeResultsCount(int count) {
    return 'Объявлений: $count';
  }

  @override
  String get assimeSortRecent => 'Сначала новые';

  @override
  String get assimeSortPriceAsc => 'Сначала дешёвые';

  @override
  String get assimeSortPriceDesc => 'Сначала дорогие';

  @override
  String get assimeReportListing => 'Пожаловаться на объявление';

  @override
  String get assimeReportScam => 'Мошенничество или требование предоплаты';

  @override
  String get assimeReportForbidden => 'Запрещённый товар';

  @override
  String get assimeReportForbiddenSub =>
      'Лекарство, оружие, охраняемое животное…';

  @override
  String get assimeReportCounterfeit => 'Подделка';

  @override
  String get assimeReportMisleading =>
      'Обманчивое или уже проданное объявление';

  @override
  String get assimeReportOther => 'Другое';

  @override
  String get assimeReportNote =>
      'Продавец не узнает о вашей жалобе. Объявление, на которое пожаловались несколько раз, скрывается до проверки.';

  @override
  String get assimeReportSend => 'Отправить жалобу';

  @override
  String get assimeReportSent => 'Спасибо, ваша жалоба передана команде Pokou.';

  @override
  String get assimeShareTitle => 'Поделиться объявлением';

  @override
  String get assimeShareChat => 'Чат';

  @override
  String get assimeShareCopy => 'Скопировать ссылку';

  @override
  String get assimeShareOther => 'Другие приложения';

  @override
  String get assimeShareCopied => 'Скопировано';

  @override
  String assimeShareSent(String name) {
    return 'Объявление отправлено: $name';
  }

  @override
  String get assimeShareNote =>
      'Вне Pokou ссылка открывает ограниченный предпросмотр: фото, название, цену и район. Чтобы написать продавцу, нужен Pokou.';

  @override
  String assimeShareText(String name, String price, String link) {
    return '$name · $price в Assimé, объявлениях Pokou: $link';
  }

  @override
  String get assimeShareNoContact => 'Пока нет контактов в Pokou.';

  @override
  String get assimePreviewTitle => 'Предпросмотр';

  @override
  String assimePublishStep(int step) {
    return 'Новое объявление · шаг $step из 3';
  }

  @override
  String get assimePreviewWhat => 'Так его увидят покупатели.';

  @override
  String get assimePreviewExpiry =>
      'Объявление размещается на 30 дней, затем срок истекает; его можно продлить.';

  @override
  String get assimePreviewPledge =>
      'В моём объявлении нет лекарств, оружия, подделок и охраняемых животных.';

  @override
  String get assimePreviewBoost => 'Продвинуть';

  @override
  String get assimePreviewBoostSub =>
      'От 600 FCFA за 3 дня, вверху результатов. Выбрать можно после публикации.';

  @override
  String get assimePublishListing => 'Опубликовать объявление';

  @override
  String get assimeSeePreview => 'Предпросмотр';

  @override
  String get assimeNegotiable => 'Цена договорная';

  @override
  String get assimeNegotiableSub => 'Рядом с ценой будет пометка «торг»';

  @override
  String get assimeNegotiableTag => 'торг';

  @override
  String get assimeForbiddenTitle => 'Лекарства в Assimé не продаются';

  @override
  String get assimeForbiddenBody =>
      'Для лекарств воспользуйтесь Honam: аптека составит смету, а курьер доставит заказ.';

  @override
  String get assimeGoHonam => 'Перейти в Honam';

  @override
  String get assimeAlsoForbidden => 'Также запрещено в Assimé';

  @override
  String get assimeForbiddenWeapons => 'Оружие и боеприпасы';

  @override
  String get assimeForbiddenCounterfeit => 'Подделки';

  @override
  String get assimeForbiddenAnimals => 'Охраняемые животные';

  @override
  String get assimeChangeItem => 'Выбрать другой товар';

  @override
  String assimeReviewsTitle(String name) {
    return 'Отзывы о $name';
  }

  @override
  String assimeReviewsCount(int count) {
    return 'Оценённых продаж: $count';
  }

  @override
  String assimeReviewReplyFrom(String name) {
    return 'Ответ $name: ';
  }

  @override
  String get assimeReportReview => 'Пожаловаться на отзыв';

  @override
  String get assimeReviewReported =>
      'Жалоба на отзыв отправлена команде Pokou.';

  @override
  String get assimeSeeReviews => 'Посмотреть отзывы';

  @override
  String get assimeNoReviews =>
      'Отзывов пока нет. Оценить может только покупатель продажи, подтверждённой продавцом.';

  @override
  String get assimeReplyAction => 'Ответить';

  @override
  String get assimeReplyHint => 'Ваш ответ, виден всем';

  @override
  String get assimeContactSeller => 'Связаться с продавцом';

  @override
  String get assimeNoPaymentNotice =>
      'Pokou не принимает никаких платежей в Assimé. Посмотрите товар до оплаты, в людном месте.';

  @override
  String assimeSellerListings(int count) {
    return 'Объявлений: $count';
  }

  @override
  String assimeRateInvite(String seller, String price) {
    return '$seller указал(а), что вы купили этот товар за $price.';
  }

  @override
  String get assimeMyListings => 'Мои объявления';

  @override
  String assimeMyListingsSub(String name, int count) {
    return '$name · объявлений: $count';
  }

  @override
  String assimeTabOnline(int count) {
    return 'Активные · $count';
  }

  @override
  String assimeTabSold(int count) {
    return 'Проданные · $count';
  }

  @override
  String assimeTabExpired(int count) {
    return 'Истёкшие · $count';
  }

  @override
  String assimeBadgeSponsored(int days) {
    return 'Спонсорское · $days дн.';
  }

  @override
  String assimeBadgeExpiresIn(int days) {
    return 'Истекает через $days дн.';
  }

  @override
  String get assimeBadgeOnline => 'Активно';

  @override
  String get assimeBadgeExpired => 'Истекло';

  @override
  String get assimeBadgeSold => 'Продано';

  @override
  String assimeStatsLine(int views, int favorites, int messages) {
    return 'Просмотры: $views · в избранном: $favorites · сообщения: $messages';
  }

  @override
  String get assimeMarkSold => 'Отметить как проданное';

  @override
  String get assimeRenew => 'Продлить';

  @override
  String get assimeRenewed => 'Объявление продлено на 30 дней.';

  @override
  String get assimePromote => 'Продвинуть';

  @override
  String get assimeStatsPrivate =>
      'Просмотры и добавления в избранное видите только вы.';

  @override
  String get assimePublishCta => 'Разместить объявление';

  @override
  String get assimeNoneInTab => 'Здесь пока ничего нет.';

  @override
  String get assimeDeleteTitle => 'Удалить объявление?';

  @override
  String get assimeDeleteNotSelling => 'Я больше не продаю';

  @override
  String get assimeDeleteSoldPokou => 'Продано через Pokou';

  @override
  String get assimeDeleteSoldPokouSub =>
      'Выберите покупателя, чтобы он мог оставить оценку';

  @override
  String get assimeDeleteSoldElsewhere => 'Продано в другом месте';

  @override
  String get assimeDeleteNote =>
      'Связанные чаты остаются в ваших Чатах. Это действие необратимо.';

  @override
  String get assimeDeleteAction => 'Удалить объявление';

  @override
  String get assimeEditTitle => 'Изменить объявление';

  @override
  String get assimeSaveChanges => 'Сохранить изменения';

  @override
  String get assimeTitleLabel => 'Название';

  @override
  String get assimeAreaLabel => 'Город и район';

  @override
  String get assimeSavedSearches => 'Сохранённые поиски';

  @override
  String get assimeFavoriteListings => 'Избранные объявления';

  @override
  String assimeAlertFound(int count) {
    return 'Найдено объявлений: $count';
  }

  @override
  String get assimeAlertPaused => 'Оповещение отключено';

  @override
  String get assimeWhyPrivacy =>
      'Pokou никогда не читает ваши сообщения и статусы, чтобы подбирать объявления. Не более одного спонсорского статуса на каждые 5 статусов.';

  @override
  String get assimeHideListing => 'Скрыть это объявление';

  @override
  String get assimeHideSeller =>
      'Больше не показывать объявления этого продавца';

  @override
  String get assimeHidden => 'Объявление скрыто.';

  @override
  String get assimeSellerHidden =>
      'Вы больше не увидите объявления этого продавца.';

  @override
  String get assimeProfileTitle => 'Профиль';

  @override
  String assimePrivateSince(String date) {
    return 'Частное лицо · в Pokou с $date';
  }

  @override
  String assimeProSince(String date) {
    return 'Продавец Pro · в Pokou с $date';
  }

  @override
  String assimeRatedSales(int count) {
    return 'Оценённых продаж: $count';
  }

  @override
  String get assimeMessage => 'Сообщение';

  @override
  String get assimeReport => 'Пожаловаться';

  @override
  String assimeListingsOf(String name, int count) {
    return 'Объявления $name · $count';
  }

  @override
  String get assimeBadgeNote =>
      'Значок показывает имя, подтверждённое Pokou certifié. У частного лица нет значка Pro.';

  @override
  String get assimeBoostRunning => 'Продвижение идёт';

  @override
  String get assimeBoostEnded => 'Продвижение завершено';

  @override
  String assimeBoostSub(String name, int days) {
    return '$name · $days дн.';
  }

  @override
  String assimeBoostDayOf(int day, int total) {
    return 'День $day из $total';
  }

  @override
  String assimeBoostEnds(String date) {
    return 'до $date';
  }

  @override
  String get assimeViewsResults => 'Просмотры в результатах';

  @override
  String get assimeViewsStatus => 'Просмотры в статусах';

  @override
  String get assimeOpens => '«Посмотреть объявление»';

  @override
  String get assimeMessagesReceived => 'Полученные сообщения';

  @override
  String assimeMessagesBefore(int count) {
    return 'против $count раньше';
  }

  @override
  String get assimeViewsPerDay => 'Просмотры в день';

  @override
  String get assimeLegendResults => 'Результаты';

  @override
  String get assimeLegendStatus => 'Статусы';

  @override
  String get assimeBoostNote =>
      'Эти цифры видите только вы. Автоматического продления нет: вы решите в конце.';

  @override
  String get assimeSeeListing => 'Посмотреть объявление';

  @override
  String get assimeBeforeBuying => 'Перед покупкой';

  @override
  String get assimeTipPublicPlace =>
      'Встречайтесь с продавцом в людном месте, днём.';

  @override
  String get assimeTipNoAdvance =>
      'Никогда не платите заранее: сначала посмотрите товар.';

  @override
  String get assimeTipNoCode =>
      'Pokou не принимает никаких платежей и никогда не попросит у вас секретный код.';

  @override
  String get assimeNumberHidden => 'Ваш номер не показывается продавцу.';

  @override
  String get assimeQuickPhotos => 'Есть ещё фото?';

  @override
  String get assimeQuickAvailable => 'Ещё в продаже?';

  @override
  String get assimeQuickNegotiable => 'Возможен торг?';

  @override
  String get assimeSee => 'Смотреть';

  @override
  String assimePromoteDays(int days) {
    return '$days дн.';
  }

  @override
  String get assimePromoteTop =>
      'Вверху результатов своей категории, в своём городе';

  @override
  String get assimePromoteStatus =>
      'Место среди статусов покупателей своего города';

  @override
  String get assimePromoteCheaper =>
      'Дешевле в день · для статусов нужен платный значок';

  @override
  String get assimePromoteTtc =>
      'Цена с НДС. Ваше объявление помечается как «Спонсорское». Автоматического продления нет.';

  @override
  String get assimePromoteStart => 'Начало';

  @override
  String get assimePromoteStartNow => 'Сразу после подтверждения';

  @override
  String get assimePromoteEnd => 'Конец';

  @override
  String get assimePromotePayment => 'Оплата';

  @override
  String get assimePromotePaymentMm => 'Mobile Money';

  @override
  String get assimePromoteModeration =>
      'Место в статусах проверяется модерацией перед показом. Запрещённую категорию продвигать нельзя.';

  @override
  String assimePromotePay(String amount) {
    return 'Оплатить $amount FCFA';
  }

  @override
  String get assimeAdAssime => 'объявление Assimé';

  @override
  String get assimeWrite => 'Написать';

  @override
  String get assimeNextHint =>
      'Коснитесь справа, чтобы перейти к следующему статусу.';

  @override
  String get assimeCover => 'Обложка';

  @override
  String get assimeAddPhotoShort => 'Добавить';

  @override
  String assimePhotosHint(int count) {
    return 'Фото: $count из 5. Первое служит обложкой. Другие фото можно будет отправить в чате с покупателем.';
  }

  @override
  String get assimeNumberNeverShown =>
      'Ваш номер никогда не показывается: покупатели пишут вам в Pokou.';

  @override
  String get assimeContinue => 'Продолжить';

  @override
  String get assimeStep1Title => 'Фото и категория';

  @override
  String get assimeStep2Title => 'Цена, состояние и место';

  @override
  String get assimeToday => 'сегодня';

  @override
  String get assimeYesterday => 'вчера';

  @override
  String get assimeNearYou => 'Рядом с вами';

  @override
  String get assimeSoldBadge => 'Продано';

  @override
  String get courierInviteCardLabel => 'Приглашение курьером Honam';

  @override
  String courierInviteCardTitle(String name) {
    return '$name приглашает тебя доставлять для Honam';
  }

  @override
  String courierInviteCardTitleMine(String name) {
    return 'Ты приглашаешь $name доставлять для Honam';
  }

  @override
  String courierInviteCardCode(String code) {
    return 'код $code';
  }

  @override
  String get courierInviteSeeOffer => 'Посмотреть предложение';

  @override
  String courierInviteHello(String name) {
    return 'Привет, $name!';
  }

  @override
  String get courierInviteHelloAll => 'Привет!';

  @override
  String courierInviteBody(String amount, String code) {
    return 'Я доставляю для Honam с Pokou: $amount за поездку, рядом с домом, когда захочешь. Присоединяйся с моим кодом $code.';
  }

  @override
  String courierInviteBodyNoPrice(String code) {
    return 'Я доставляю для Honam с Pokou: оплата за каждую поездку, рядом с домом, когда захочешь. Присоединяйся с моим кодом $code.';
  }

  @override
  String courierInviteFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count приглашения не отправлены. Попробуй ещё раз.',
      many: '$count приглашений не отправлено. Попробуй ещё раз.',
      few: '$count приглашения не отправлены. Попробуй ещё раз.',
      one: 'Одно приглашение не отправлено. Попробуй ещё раз.',
    );
    return '$_temp0';
  }

  @override
  String courierInviteSent(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count приглашения отправлены',
      many: '$count приглашений отправлено',
      few: '$count приглашения отправлены',
      one: 'Приглашение отправлено',
    );
    return '$_temp0';
  }

  @override
  String courierInviteSendTo(String name) {
    return 'Отправить: $name';
  }

  @override
  String courierInviteSendToCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Отправить контактам: $count',
      one: 'Отправить 1 контакту',
    );
    return '$_temp0';
  }

  @override
  String get courierInviteSearch => 'Найти контакт';

  @override
  String get courierInviteOnPokou => 'В Pokou';

  @override
  String get courierInviteBySms => 'Ещё не в Pokou · приглашение по SMS';

  @override
  String get courierInviteNoContact =>
      'Контакты не найдены. Если никто не отмечен, сообщение уйдёт через меню «Поделиться» телефона.';

  @override
  String get courierInviteCardAdded =>
      'Карточка «Присоединиться к Win Pokou» добавлена к сообщению.';

  @override
  String courierInviteFriendNotice(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Ты получишь $count бесплатные поездки, когда друг выполнит первую доставку. Приглашение получат только люди от 18 лет в городе, где работает Honam.',
      many:
          'Ты получишь $count бесплатных поездок, когда друг выполнит первую доставку. Приглашение получат только люди от 18 лет в городе, где работает Honam.',
      few:
          'Ты получишь $count бесплатные поездки, когда друг выполнит первую доставку. Приглашение получат только люди от 18 лет в городе, где работает Honam.',
      one:
          'Ты получишь 1 бесплатную поездку, когда друг выполнит первую доставку. Приглашение получат только люди от 18 лет в городе, где работает Honam.',
    );
    return '$_temp0';
  }

  @override
  String courierInviteCodeApplied(String code) {
    return 'Код $code применён';
  }

  @override
  String get courierInviteNeeds =>
      'Нужно быть старше 18 лет, иметь удостоверение личности, смартфон и счёт Mobile Money. Мотоцикл, велосипед или свои ноги для близких поездок.';

  @override
  String get courierInviteTrialCaption =>
      'Сразу после подтверждения регистрации, без взноса и пакета';

  @override
  String get courierInviteSimpleRides => 'Простые первые поездки';

  @override
  String get courierInviteSimpleRidesCaption =>
      'Заказы до 15 000 FCFA, пока ты осваиваешься';

  @override
  String courierInviteRecommended(String name) {
    return '$name рекомендует тебя';
  }

  @override
  String courierInviteRecommendedCaption(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Получит $count бесплатные поездки, когда ты выполнишь первую доставку',
      many:
          'Получит $count бесплатных поездок, когда ты выполнишь первую доставку',
      few:
          'Получит $count бесплатные поездки, когда ты выполнишь первую доставку',
      one: 'Получит 1 бесплатную поездку, когда ты выполнишь первую доставку',
    );
    return '$_temp0';
  }

  @override
  String get officineRegEntryTitle => 'Зарегистрировать мою аптеку';

  @override
  String get officineRegEntrySubtitle =>
      'Получайте рецепты от пациентов поблизости';

  @override
  String get officineRegEntryPending => 'Заявка на проверке';

  @override
  String get officineRegEntryRejected =>
      'Заявка отклонена: исправьте её и отправьте снова';

  @override
  String officineRegStep(int step) {
    return 'Шаг $step из 3';
  }

  @override
  String get officineRegInfoTitle => 'Регистрация аптеки';

  @override
  String get officineRegName => 'Название аптеки';

  @override
  String get officineRegAddress => 'Адрес';

  @override
  String get officineRegLicense => '№ разрешения на деятельность';

  @override
  String get officineRegLicenseHint => 'Как указано в приказе';

  @override
  String get officineRegWallet => 'Счёт Mobile Money для оплаты';

  @override
  String get officineRegWalletHint => 'Номер счёта Mobile Money';

  @override
  String get officineRegWalletHelp =>
      'Пациенты платят вам на этот номер. Он должен быть оформлен на аптеку.';

  @override
  String get officineRegAuthorization => 'Разрешение на открытие';

  @override
  String get officineRegAuthorizationHint => 'Фото или PDF';

  @override
  String get officineRegAuthorizationAdded => 'Добавлено';

  @override
  String get officineRegMobilePaymentNote =>
      'Honam доступен только аптекам, принимающим мобильные платежи.';

  @override
  String get officineRegContinue => 'Продолжить';

  @override
  String officineRegRejected(String reason) {
    return 'Заявка отклонена: $reason';
  }

  @override
  String get officineRegPlanTitle => 'Выберите тариф';

  @override
  String get officineRegPerMonth => 'в месяц';

  @override
  String officineRegAmountHt(String amount) {
    return '$amount без НДС';
  }

  @override
  String officineRegWetriCaption(String ttc, int vat) {
    return '$ttc с НДС в месяц, НДС $vat %';
  }

  @override
  String officineRegEpeCaption(String instead, String ttc) {
    return 'вместо $instead, то есть $ttc с НДС в год';
  }

  @override
  String get officineRegBenefitVisible =>
      'Ваша аптека видна пациентам поблизости';

  @override
  String get officineRegBenefitPrescriptions => 'Рецепты и сметы в телефоне';

  @override
  String get officineRegBenefitCouriers => 'Курьеры Honam в вашем районе';

  @override
  String get officineRegBenefitInvoices => 'Счета для вашей бухгалтерии';

  @override
  String get officineRegNoPaymentYet =>
      'Никаких платежей до проверки аптеки. Затем вы платите на pokou.app: Mobile Money или карта.';

  @override
  String get officineRegSend => 'Отправить на проверку';

  @override
  String get officineRegPendingTitle => 'Идёт проверка';

  @override
  String officineRegPendingText(int hours) {
    return 'Поддержка Pokou проверит ваше разрешение и счёт Mobile Money в течение $hours ч. Вы получите уведомление о решении.';
  }

  @override
  String get officineRegStepSent => 'Заявка отправлена';

  @override
  String officineRegToday(String time) {
    return 'Сегодня, $time';
  }

  @override
  String officineRegOn(String date, String time) {
    return '$date в $time';
  }

  @override
  String get officineRegStepReview => 'Проверка поддержкой';

  @override
  String officineRegDueBy(String date, String time) {
    return 'Не позднее $date в $time';
  }

  @override
  String officineRegStepPayment(String plan) {
    return 'Оплата $plan, затем открытие';
  }

  @override
  String officineRegPaymentAmount(String amount) {
    return '$amount с НДС';
  }

  @override
  String get officineRegPrepareNote =>
      'А пока подготовьте прилавок: плакат с QR-кодом и список ваших постоянных курьеров.';

  @override
  String get officineRegDone => 'Готово';

  @override
  String get officineRegPickPhoto => 'Выбрать фото';

  @override
  String get officineRegPickPdf => 'Выбрать PDF';

  @override
  String get groupPollSendFailed => 'Опрос не отправлен — попробуйте ещё раз.';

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
    return 'Заказ $patient · $address · $distance км';
  }

  @override
  String officineDispatchNoAnswer(String name, int minutes) {
    return '$name не ответил за $minutes мин';
  }

  @override
  String officineDispatchNoAnswerMany(int count, int minutes) {
    return 'Постоянные курьеры ($count) не ответили за $minutes мин';
  }

  @override
  String officineDispatchAvailableAround(int count, String area) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count свободны рядом с $area',
      many: '$count свободны рядом с $area',
      few: '$count свободны рядом с $area',
      one: '$count свободен рядом с $area',
      zero: 'Рядом с $area никого нет',
    );
    return '$_temp0';
  }

  @override
  String officineDispatchAvailable(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count свободны в зоне',
      many: '$count свободны в зоне',
      few: '$count свободны в зоне',
      one: '$count свободен в зоне',
      zero: 'В зоне никого нет',
    );
    return '$_temp0';
  }

  @override
  String get officineDispatchCancel => 'Отменить запрос';

  @override
  String get officineDispatchCancelTitle => 'Отменить запрос курьера?';

  @override
  String get officineDispatchCancelBody =>
      'Доставка больше не будет предлагаться курьерам. Можно возобновить поиск или предложить самовывоз из аптеки.';

  @override
  String get officineDispatchKeep => 'Продолжить поиск';

  @override
  String get officineDispatchCancelledTitle => 'Запрос отменён';

  @override
  String get officineDispatchCancelledBody =>
      'Доставка больше не предлагается курьерам.';

  @override
  String get officineDispatchRelaunch => 'Возобновить поиск';

  @override
  String get officineDispatchRelaunched => 'Поиск возобновлён';

  @override
  String officineDispatchWiden(String km) {
    return 'Расширить зону до $km км';
  }

  @override
  String officineDispatchWidened(String km) {
    return 'Зона расширена до $km км';
  }

  @override
  String officineDispatchPickupProposed(String patient) {
    return 'Самовывоз предложен: $patient. Поиск курьера приостановлен до ответа.';
  }

  @override
  String officineDispatchPickupAccepted(String patient) {
    return '$patient: согласие получено';
  }

  @override
  String get officineDispatchPickupTitle => 'Самовывоз из аптеки';

  @override
  String officineDispatchPickupBody(String patient) {
    return '$patient заберёт заказ у стойки. Спросите 6-значный код выдачи.';
  }

  @override
  String get officineDispatchPickupCode => 'Код выдачи';

  @override
  String get officineDispatchPickupHandOver => 'Выдать заказ';

  @override
  String get officineDispatchPickupDone => 'Заказ выдан у стойки';

  @override
  String officineDispatchPickupRefund(String amount) {
    return 'Верните $amount за доставку на номер, с которого платили, в течение 2 ч.';
  }

  @override
  String get officineDispatchPickupRefundAction => 'Вернуть плату за доставку';

  @override
  String officineDispatchChatNotice(String patient) {
    return 'Чат по доставке для $patient. Закрывается через 24 ч после доставки. Номера скрыты.';
  }

  @override
  String get officineDispatchChatClosed =>
      'Чат закрылся через 24 ч после доставки.';

  @override
  String get officineDispatchChatRead => 'Прочитано';

  @override
  String officineDispatchCall(String name) {
    return 'Позвонить: $name';
  }

  @override
  String officineDispatchDefectNoteDelivered(String courier) {
    return '$courier получит уведомление и может оспорить его в течение 48 ч. После 3-го подтверждённого нарушения аккаунт курьера блокируется.';
  }

  @override
  String officineDispatchDefectNoteOngoing(String courier) {
    return '$courier получит уведомление и может оспорить его в течение 48 ч. Заказ снова «готов» для другого курьера. После 3-го подтверждённого нарушения аккаунт курьера блокируется.';
  }

  @override
  String get officineAccountNextDuty => 'Следующее дежурство';

  @override
  String get officineAccountNextDutyNone => 'Не задано';

  @override
  String get officineAccountChooseDate => 'Выбрать дату';

  @override
  String get officineAccountClearDuty => 'Удалить дату';

  @override
  String get officineAccountCounterPhones => 'Телефоны аптеки';

  @override
  String get officineAccountRing => 'Звонок при каждом рецепте';

  @override
  String get officineAccountRingHint => 'На этом телефоне';

  @override
  String get officineAccountClose => 'Временно закрыть';

  @override
  String get officineAccountCloseHint => 'Пациенты вас больше не видят';

  @override
  String get officineAccountCloseTitle => 'Временно закрыть аптеку?';

  @override
  String get officineAccountCloseBody =>
      'Аптека исчезнет из каталога и не будет получать рецепты, пока вы её не откроете. Текущие заказы продолжаются.';

  @override
  String get officineAccountCloseYes => 'Закрыть';

  @override
  String get officineAccountLogout => 'Выйти на этом телефоне';

  @override
  String get officineAccountLogoutTitle => 'Выйти на этом телефоне?';

  @override
  String get officineAccountLogoutBody =>
      'Этот телефон потеряет доступ к разделу аптеки. Владелец сможет добавить его снова.';

  @override
  String get officineAccountInfoTitle => 'Данные аптеки';

  @override
  String get officineAccountAddress => 'Адрес';

  @override
  String get officineAccountPhone => 'Телефон аптеки';

  @override
  String get officineAccountNameNote =>
      'Название аптеки меняется через команду Pokou.';

  @override
  String get officineAccountSave => 'Сохранить';

  @override
  String get officineAccountSaved => 'Сохранено';

  @override
  String get officineAccountHoursHint => 'Пн–Сб, 8:00–21:00';

  @override
  String get officineAccountWalletTitle =>
      'Сменить счёт Mobile Money для оплаты';

  @override
  String get officineAccountWalletBody =>
      'Новый номер должен быть оформлен на аптеку. Команда Pokou его проверит; до этого пациенты платят на текущий счёт Mobile Money.';

  @override
  String officineAccountWalletPending(String phone) {
    return 'Новый счёт Mobile Money на проверке: $phone';
  }

  @override
  String officineAccountWalletName(String phone) {
    return '$phone · на имя аптеки';
  }

  @override
  String get officineAccountTitulaireOnly =>
      'Это может изменить только владелец аптеки.';

  @override
  String get officineAccountPhonesNote =>
      'Каждый телефон аптеки получает рецепты и обрабатывает заказы. Номера скрыты.';

  @override
  String get officineAccountAddPhone => 'Добавить телефон';

  @override
  String get officineAccountAddPhoneHint => 'Номер аккаунта Pokou';

  @override
  String get officineAccountAdd => 'Добавить';

  @override
  String get officineAccountRemovePhone => 'Убрать этот телефон';

  @override
  String get officineAccountThisPhone => 'Этот телефон';

  @override
  String get officineAccountTitulaire => 'Владелец';

  @override
  String get officineAccountCollaborator => 'Сотрудник';

  @override
  String get messageReadMore => 'Показать ещё';

  @override
  String get callsOngoingSection => 'ИДУТ СЕЙЧАС';

  @override
  String callsInCallCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count человек в звонке',
      one: 'Один человек в звонке',
    );
    return '$_temp0';
  }

  @override
  String get callsYouAreIn => 'Ты в этом звонке';

  @override
  String get tagBusiness => 'Бизнес';

  @override
  String get tagSupplier => 'Поставщик';

  @override
  String get tagClient => 'Клиент';

  @override
  String get tagBoss => 'Начальник';

  @override
  String get tagFriend => 'Друг';

  @override
  String get msgPinAction => 'Закрепить';

  @override
  String get msgPinUnpin => 'Открепить';

  @override
  String get msgPinDurationTitle => 'На сколько закрепить это сообщение?';

  @override
  String get msgPinDurationHint =>
      'Все в чате увидят его вверху. Открепить можно в любой момент.';

  @override
  String get msgPin24h => '24 часа';

  @override
  String get msgPin7d => '7 дней';

  @override
  String get msgPin30d => '30 дней';

  @override
  String get msgPinReplaceNote =>
      'Уже закреплены три сообщения: самое старое будет заменено.';

  @override
  String get msgPinDone => 'Сообщение закреплено';

  @override
  String get msgPinRemoved => 'Сообщение откреплено';

  @override
  String get msgPinFailed =>
      'Не удалось изменить закрепление. Проверь соединение и попробуй ещё раз.';

  @override
  String get msgPinForbidden =>
      'В этой группе закреплять сообщения могут только администраторы.';

  @override
  String get msgPinBannerLabel => 'Закреплённое сообщение';

  @override
  String msgPinCounter(int current, int total) {
    return '$current/$total';
  }

  @override
  String get msgStarAction => 'Отметить как важное';

  @override
  String get msgStarRemove => 'Убрать из важных';

  @override
  String get msgStarTitle => 'Важные сообщения';

  @override
  String get msgStarEmpty =>
      'Важных сообщений пока нет. Нажми и удерживай сообщение, затем выбери «Отметить как важное», чтобы найти его здесь.';

  @override
  String get msgStarOnlyHere => 'Видно только на этом телефоне.';

  @override
  String get msgStarA11y => 'Важное';

  @override
  String msgStarFrom(String author, String conversation) {
    return '$author · $conversation';
  }

  @override
  String get locOffTitle => 'Включить геолокацию';

  @override
  String get locOffBody =>
      'Геолокация телефона выключена. Включи её, чтобы район определился автоматически.';

  @override
  String get locDeniedTitle => 'Разрешить геолокацию';

  @override
  String get locDeniedBody =>
      'Pokou нужна твоя геопозиция, чтобы найти то, что рядом. Разреши её в настройках телефона.';

  @override
  String get locOpenSettings => 'Открыть настройки';

  @override
  String get locNear => 'Рядом с тобой';

  @override
  String locSaved(String place) {
    return 'Местоположение сохранено: $place';
  }

  @override
  String get wallpaperTitle => 'Обои чатов';

  @override
  String get wallpaperMenu => 'Обои';

  @override
  String wallpaperOnlyFor(String name) {
    return 'Только для «$name»';
  }

  @override
  String get wallpaperAllChatsHint =>
      'Применяется к чатам без собственных обоев. Этот выбор хранится только на этом телефоне.';

  @override
  String get wallpaperFamilyUnis => 'Однотонные';

  @override
  String get wallpaperFamilyMotifs => 'Узоры';

  @override
  String get wallpaperFamilyPaysages => 'Пейзажи';

  @override
  String get wallpaperFamilyFetes => 'Праздники';

  @override
  String get wallpaperIntensity => 'Насыщенность';

  @override
  String get wallpaperUseDefault => 'Использовать обои по умолчанию';

  @override
  String get wallpaperUseDefaultHint =>
      'Те, что выбраны в настройках для всех чатов';

  @override
  String get wallpaperDefaultBadge => 'по умолчанию';

  @override
  String get wallpaperSelected => 'выбрано';

  @override
  String get wallpaperPreviewReceived => 'Видел новые обои?';

  @override
  String get wallpaperPreviewSent => 'Да, они чудесные!';

  @override
  String get wallpaperFeastsEmpty =>
      'Праздничные обои появляются здесь за несколько дней до каждого праздника.';

  @override
  String get koryTSearch => 'Поиск';

  @override
  String get koryTSearchHint => 'Найти сбор';

  @override
  String get koryTSearchPrompt =>
      'Введите название копилки, взноса или тонтины.';

  @override
  String get koryTSearchInArchives => 'В архиве';

  @override
  String get koryTArchives => 'Архив';

  @override
  String get koryTArchivesHint => 'Завершённые сборы, которые вы убрали';

  @override
  String get koryTArchivesEmptyTitle => 'Архив пуст';

  @override
  String get koryTArchivesEmptyBody =>
      'Завершённый или истёкший сбор можно убрать сюда из списка. Он остаётся доступным, и его можно вернуть в любой момент.';

  @override
  String get koryTArchive => 'В архив';

  @override
  String get koryTUnarchive => 'Вернуть из архива';

  @override
  String get koryTArchivedToast => 'Сбор перемещён в архив';

  @override
  String get koryTUnarchivedToast => 'Сбор возвращён в список';

  @override
  String get koryTUndo => 'Отменить';

  @override
  String get koryTSectionAll => 'Мои сборы';

  @override
  String get koryTSectionCotisations => 'Мои взносы';

  @override
  String get koryTSectionTontines => 'Мои тонтины';

  @override
  String get koryTSectionOpen => 'Мои текущие сборы';

  @override
  String get koryTSectionClosed => 'Мои закрытые сборы';

  @override
  String get koryTDescCagnotte =>
      'Создайте быструю копилку, чтобы устроить событие с близкими. Это бесплатно. Pokou не касается денег. Каждый свободно переводит свою долю прямо на счёт Mobile Money сборщика.';

  @override
  String get koryTDescCotisation =>
      'Создайте сбор средств с фиксированной суммой, сроком и периодичностью. Это бесплатно. Pokou не касается денег. В каждый срок каждый переводит свою долю прямо на счёт Mobile Money сборщика.';

  @override
  String get koryTDescTontine =>
      'Создайте настоящую тонтину с фиксированными суммами, очередями сбора и периодичностью. Для каждого участника действуют сборы Kory Plus.';

  @override
  String get koryTPickContacts => 'Выбрать из контактов';

  @override
  String get koryTPickGroupMembers => 'Участники группы';

  @override
  String get koryTPickSearch => 'Поиск по имени или номеру';

  @override
  String get koryTPickOnPokou => 'В Pokou';

  @override
  String get koryTPickBySms => 'Ещё не в Pokou · приглашение по SMS';

  @override
  String get koryTPickAlready => 'Уже в сборе';

  @override
  String koryTPickConfirm(String count) {
    return 'Добавить · $count';
  }

  @override
  String get koryTPickNoMatch => 'Нет контактов по вашему запросу.';

  @override
  String get koryTPickEmpty => 'Пока некого добавить.';

  @override
  String get koryTAddGroupMembers => 'Добавить участников группы';

  @override
  String get koryTAddGroupMembersHint =>
      'Приглашаются как остальные: тонтина начнётся, когда все согласятся.';

  @override
  String get koryTActSomeone => 'Участник';

  @override
  String koryTActCreatedCagnotte(String name, String title) {
    return '$name открывает копилку «$title»';
  }

  @override
  String koryTActCreatedCotisation(String name, String title) {
    return '$name открывает взнос «$title»';
  }

  @override
  String koryTActCreatedTontine(String name, String title) {
    return '$name открывает тонтину «$title»';
  }

  @override
  String koryTActContribution(String name) {
    return 'Взнос участника $name подтверждён';
  }

  @override
  String koryTActContributionAmount(String name, String amount) {
    return 'Взнос участника $name подтверждён: $amount';
  }

  @override
  String koryTActTotal(String total) {
    return 'Подтверждено всего: $total';
  }

  @override
  String koryTActStarted(String name) {
    return 'Тонтина начинается. Очередь 1: получает $name.';
  }

  @override
  String koryTActRound(String round, String rounds, String name) {
    return 'Очередь $round из $rounds: получает $name.';
  }

  @override
  String koryTActClosed(String title) {
    return '«$title»: сбор закрыт';
  }

  @override
  String koryTActDissolved(String title) {
    return 'Тонтина «$title» распущена';
  }

  @override
  String koryTActReminder(String name, String title) {
    return '$name отправляет напоминание о «$title»';
  }

  @override
  String get koryTActOpen => 'Открыть в Kory';

  @override
  String get koryTActNoMoney =>
      'Со счёта Mobile Money на счёт Mobile Money · Pokou не касается денег';

  @override
  String get msgFixViewOncePhoto => 'Фото';

  @override
  String get msgFixViewOnceVideo => 'Видео';

  @override
  String get msgFixViewOnceOpened => 'Открыто';

  @override
  String get msgFixViewOnceUnavailable =>
      'Не удалось открыть это одноразовое медиа. Повторите при подключении.';

  @override
  String get msgFixViewOnceLabel => 'Одноразовый просмотр';

  @override
  String get msgFixMediaRetry => 'Нажмите, чтобы повторить';

  @override
  String msgFixPollEditableFor(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Можно изменить ещё $count мин',
      many: 'Можно изменить ещё $count мин',
      few: 'Можно изменить ещё $count мин',
      one: 'Можно изменить ещё $count мин',
    );
    return '$_temp0';
  }

  @override
  String get msgFixPollFinal => 'Окончательный ответ';

  @override
  String get msgFixPollSingleChoice => 'Только один ответ';

  @override
  String get msgFixPollMultipleChoice => 'Несколько ответов';

  @override
  String get msgFixPollChoiceRule =>
      'Голосующие смогут передумать в течение 15 минут.';

  @override
  String get msgFixPollVoteRefused => 'Не удалось сохранить ваш голос.';

  @override
  String get hnxEmergencyGendarmerie => 'Жандармерия';

  @override
  String get hnxEmergencyUnique => 'Единый номер';

  @override
  String get hnxEmergencyOthers => 'Другие экстренные службы';

  @override
  String hnxEmergencyAlternatives(String numbers) {
    return 'Также: $numbers';
  }

  @override
  String get hnxEmergencyLowReliability =>
      'Низкая надёжность: не все эти номера подтверждены. Сохраните и местные номера.';

  @override
  String get hnxEmergencyNone =>
      'Для вашей страны не известно ни одного экстренного номера.';

  @override
  String hnxEmergencyCall(String number) {
    return 'Позвонить по номеру $number';
  }

  @override
  String get hnxCourierRestart => 'Начать заново';

  @override
  String get hnxCourierRestartTitle => 'Начать заявку заново?';

  @override
  String get hnxCourierRestartBody =>
      'Все введённые шаги будут удалены, как и уже отправленная заявка, если она ещё ждёт проверки. Вы начнёте с шага 1.';

  @override
  String get hnxCourierRestartConfirm => 'Удалить всё';

  @override
  String get hnxCourierRestarted => 'Заявка удалена: вы снова на шаге 1.';

  @override
  String get hnxTestPaymentDone =>
      'Тестовый режим: платёж смоделирован, без списания. Уже активно.';

  @override
  String get hnxTestPaymentNote =>
      'Тестовая страна: платёж моделируется, без Mobile Money и списания.';

  @override
  String get hnxPriceUnset => 'Тариф для этой страны ещё не установлен';

  @override
  String get homeXSearchContacts => 'Контакты';

  @override
  String get homeXSearchGroups => 'Группы';

  @override
  String get homeXSearchKory => 'Сборы Kory';

  @override
  String get homeXSearchPharmacies => 'Аптеки Honam';

  @override
  String get homeXSearchAds => 'Объявления Assimé';

  @override
  String get homeXOnDuty => 'Дежурная';

  @override
  String get homeXDiscoverTitle => 'Узнать о Pokou';

  @override
  String get homeXDiscoverSubtitle => 'Видеопрезентация';

  @override
  String get homeXCertUnavailable =>
      'Pokou certified пока недоступен в вашей стране.';

  @override
  String get assXInPersonTitle => 'Продажа из рук в руки';

  @override
  String get assXInPersonInfo =>
      'На Assimé покупатель и продавец встречаются: товар передаётся из рук в руки. При покупателе продавец нажимает «Заказ подтверждён и передан»; покупатель получает код и называет его продавцу, чтобы закрыть продажу.';

  @override
  String get assXDelivered => 'Заказ подтверждён и передан';

  @override
  String get assXCodeLabel => 'Код от покупателя';

  @override
  String get assXCloseSale => 'Закрыть продажу';

  @override
  String assXAskCode(String buyer, String minutes) {
    return 'Попросите у $buyer код, который только что пришёл в Pokou. Он действует $minutes мин.';
  }

  @override
  String assXWrongCode(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Неверный код: осталось $count попыток.',
      few: 'Неверный код: осталось $count попытки.',
      one: 'Неверный код: осталась 1 попытка.',
      zero: 'Неверный код.',
    );
    return '$_temp0';
  }

  @override
  String get assXNewCode => 'Создать новый код';

  @override
  String get assXCancelHandover => 'Отменить передачу';

  @override
  String assXSaleClosed(String buyer) {
    return 'Продажа закрыта. $buyer может вас оценить.';
  }

  @override
  String get assXOutsideNoCode =>
      'Покупатель не в Pokou: объявление просто помечается проданным, без кода.';

  @override
  String get assXCodeTitle => 'Ваш код передачи';

  @override
  String assXCodeBody(String seller) {
    return 'Назовите этот код $seller, когда товар будет у вас в руках. Не раньше.';
  }

  @override
  String assXCodeUntil(String time) {
    return 'Действует до $time';
  }

  @override
  String get assXCodeExpired =>
      'Этот код больше не действует: попросите продавца создать новый.';

  @override
  String get assXCodeDone => 'Продажа закрыта. Как прошла сделка?';

  @override
  String get assXNoHandover => 'Для этого товара нет текущей передачи.';

  @override
  String get assXShowCode => 'Показать мой код';

  @override
  String assXCodeReady(String seller) {
    return '$seller подтвердил передачу: ваш код готов.';
  }

  @override
  String get chatXAttachLocation => 'Геопозиция';

  @override
  String get chatXAttachContact => 'Контакт';

  @override
  String get chatXChangePhoto => 'Изменить фото';

  @override
  String get chatXDeleteDiscussion => 'Удалить чат';

  @override
  String get chatXDeleteDiscussionAction => 'Удалить';

  @override
  String chatXDeleteDiscussionTitle(String name) {
    return 'Удалить чат с $name?';
  }

  @override
  String get chatXDeleteDiscussionBody =>
      'Чат и его сообщения исчезнут с вашего телефона. У собеседника они останутся.';

  @override
  String get chatXDeleteDiscussionDone => 'Чат удалён';

  @override
  String get chatXDeleteDiscussionOffline => 'Нет соединения: чат не удалён.';

  @override
  String get chatXDeleteDiscussionFailed => 'Не удалось удалить чат.';

  @override
  String get chatXLearnMore => 'Подробнее';

  @override
  String get chatXLocationCurrent => 'Моё текущее местоположение';

  @override
  String get chatXLocationNearYou => 'Рядом с вами';

  @override
  String get chatXLocationEncrypted =>
      'Ваше местоположение передаётся со сквозным шифрованием: его видят только получатели.';

  @override
  String get chatXLocationSend => 'Отправить местоположение';

  @override
  String get chatXLocationFailed =>
      'Не удалось определить местоположение. Попробуйте ещё раз.';

  @override
  String get chatXMediaEmpty => 'Здесь пока ничего нет.';

  @override
  String get chatXMediaTabMedia => 'Медиа';

  @override
  String get chatXMediaTabDocs => 'Документы';

  @override
  String get chatXMediaTabLinks => 'Ссылки';

  @override
  String get chatXMore => 'Ещё';

  @override
  String get chatXOnPokou => 'В Pokou';

  @override
  String get chatXPhoneHidden => 'Номер скрыт';

  @override
  String get chatXPrivacyPhone => 'Мой номер телефона';

  @override
  String get chatXPrivacyPhoneSub => 'Никогда не виден в группах';

  @override
  String get chatXPrivacyPhoneBody =>
      'Кто видит ваш номер в профиле. Участники групп его никогда не видят: они связываются с вами через группу.';

  @override
  String get chatXPrivacyPhoneContacts => 'Виден моим контактам';

  @override
  String get chatXPrivacyPhoneHidden => 'Скрыт';

  @override
  String get chatXPrivacyPhoneHiddenSub =>
      'Кроме контактов, которым вы разрешите';

  @override
  String get chatXPrivacyPhoneAllowed => 'Разрешённые контакты';

  @override
  String get chatXSeeMedia => 'Медиафайлы';

  @override
  String get chatXShareAction => 'Поделиться';

  @override
  String get chatXShareContactTitle => 'Поделиться этим контактом?';

  @override
  String get chatXShareContactBody =>
      'Вы собираетесь поделиться номером другого человека. Убедитесь, что он согласен, прежде чем отправлять. Вы несёте ответственность за информацию, которой делитесь в Pokou.';

  @override
  String get chatXShareContactPick => 'Поделиться контактом';

  @override
  String get chatXShareContactSearch => 'Поиск по имени или номеру';

  @override
  String get chatXShareContactEmpty => 'Нет контактов';

  @override
  String get chatXShareFromPhoneBook => 'Вся адресная книга телефона';

  @override
  String get chatXShareFromPhoneBookRefused =>
      'Доступ к контактам запрещён: разрешите его в настройках телефона.';

  @override
  String get pokoumojiTab => 'Pokoumoji';

  @override
  String get pokoumojiTooMany =>
      'Сообщение слишком длинное: не более 50 Pokoumoji и 4000 символов.';

  @override
  String get pokoumojiSearchHint => 'Найти Pokoumoji';

  @override
  String pokoumojiNoResults(String query) {
    return 'Нет Pokoumoji для «$query»';
  }

  @override
  String get pokoumojiRecents => 'Недавние';

  @override
  String get pokoumojiRecentsEmpty => 'Здесь появятся ваши недавние Pokoumoji.';

  @override
  String pokoumojiSkinTone(String tone) {
    return 'Оттенок кожи $tone';
  }

  @override
  String get pokoumojiBubbles => 'Пузыри';

  @override
  String get pokoumojiVariantsHint => 'Долгое нажатие: другие варианты';

  @override
  String get statusAudioMute => 'Выключить звук';

  @override
  String get statusAudioUnmute => 'Включить звук';

  @override
  String get statusFilters => 'Фильтры';

  @override
  String get statusFilterNone => 'Без фильтра';

  @override
  String get statusFilterWarm => 'Тёплый';

  @override
  String get statusFilterCool => 'Холодный';

  @override
  String get statusFilterMono => 'Чёрно-белый';

  @override
  String get statusFilterSepia => 'Сепия';

  @override
  String get statusGif => 'GIF';

  @override
  String get statusGifTooLarge =>
      'Этот GIF слишком большой для статуса (не более 15 МБ).';

  @override
  String get statusMusic => 'Музыка';

  @override
  String get statusMusicRemove => 'Убрать музыку';

  @override
  String statusMusicStart(String time) {
    return 'Начало фрагмента: $time';
  }

  @override
  String get statusMusicClipNote =>
      'Во время статуса звучит не более 30 секунд.';

  @override
  String get statusMusicTooLarge =>
      'Этот аудиофайл слишком большой (не более 15 МБ).';

  @override
  String get statusMusicUnreadable =>
      'Этот аудиофайл невозможно воспроизвести.';

  @override
  String get statusOverlayTextHint => 'Напиши поверх медиа…';

  @override
  String get statusColorFilter => 'Цвет';

  @override
  String get statusOriginalColor => 'Оригинал';

  @override
  String get babaSemanticLabel => 'БАБА, ИИ Pokou';

  @override
  String get babaStateAsleep => 'отдыхает';

  @override
  String get babaStateWaking => 'просыпается';

  @override
  String get babaStateListening => 'слушает';

  @override
  String get babaStateThinking => 'думает';

  @override
  String get babaStateFallingAsleep => 'засыпает';

  @override
  String get searchScopeAds => 'Объявления';

  @override
  String get searchScopePots => 'Сборы';

  @override
  String get searchScopePharmacies => 'Аптеки';

  @override
  String get searchScopeChannels => 'Каналы';

  @override
  String get koryTestPaymentNotice =>
      'Тестовый платёж: без списания, действует сразу.';

  @override
  String get koryXTransactionRefRequired => 'Номер транзакции (обязательно)';

  @override
  String koryXTransactionRefError(int min, int max) {
    return 'Укажите номер транзакции (от $min до $max символов): сборщик проверит его перед подтверждением.';
  }

  @override
  String koryWeroSendVia(String id) {
    return 'Отправьте свой взнос через Wero на $id';
  }

  @override
  String get koryWeroHint =>
      'Из приложения вашего банка. Kory не проводит деньги через себя.';

  @override
  String get koryWeroCopy => 'Скопировать идентификатор Wero';

  @override
  String get koryWeroSetupTitle => 'Получать также через Wero';

  @override
  String get koryWeroSetupNone => 'Не указано: только мобильные деньги';

  @override
  String get koryWeroIdLabel => 'Номер телефона или e-mail Wero';

  @override
  String get koryWeroIdHelp =>
      'Тот, что указан в вашем аккаунте Wero (+33… или e-mail). Участники увидят его, чтобы отправить вам взнос.';

  @override
  String get koryWeroRemove => 'Удалить';

  @override
  String get koryWeroSave => 'Сохранить';

  @override
  String get koryWeroSaved => 'Способ получения сохранён';

  @override
  String get koryWeroInvalid =>
      'Неверный идентификатор Wero: номер (+33…) или адрес e-mail.';

  @override
  String get paymentConfirmedOnReturn => 'Платёж подтверждён.';

  @override
  String get assimeThreadsTitle => 'Сообщения Assimé';

  @override
  String get assimeThreadsEmpty =>
      'Пока нет чатов. Напишите продавцу из объявления: ваша переписка по этому объявлению появится здесь.';

  @override
  String get assimeThreadYouSell => 'Вы продаёте';

  @override
  String get assimeThreadYouBuy => 'Вы покупаете';

  @override
  String get assimeThreadSoldBadge => 'Продано';

  @override
  String get assimeThreadUnavailable => 'Объявление снято';

  @override
  String get assimeThreadCodeUsed => 'Код использован: продажа завершена.';

  @override
  String get assimeThreadSaleClosed => 'Продажа завершена';

  @override
  String assimeThreadSoldSeller(String buyer, String price) {
    return 'Продажа $buyer за $price завершена. $buyer может оценить вас.';
  }

  @override
  String get assimeThreadSoldElsewhere => 'Это объявление продано.';

  @override
  String get assimeThreadPickListing => 'По какому объявлению?';

  @override
  String get assimeThreadNoListing => 'У этого продавца сейчас нет объявлений.';

  @override
  String get assimeThreadOpenFailed => 'Не удалось открыть чат.';

  @override
  String get attachEvent => 'Событие';

  @override
  String get mediaEvent => '📅 Событие';

  @override
  String get eventComposerTitle => 'Новое событие';

  @override
  String get eventTitleLabel => 'Название';

  @override
  String get eventTitleHint => 'День рождения Авы';

  @override
  String get eventTitleRequired => 'Укажите название события.';

  @override
  String get eventStartsLabel => 'Начало';

  @override
  String get eventEndsLabel => 'Окончание';

  @override
  String get eventAddEnd => 'Добавить время окончания';

  @override
  String get eventRemoveEnd => 'Убрать время окончания';

  @override
  String get eventEndBeforeStart => 'Окончание должно быть позже начала.';

  @override
  String get eventOnline => 'Онлайн';

  @override
  String get eventPlaceLabel => 'Место';

  @override
  String get eventPlaceHint => 'Le Baobab, Ломе';

  @override
  String get eventDescriptionLabel => 'Описание (необязательно)';

  @override
  String get eventSend => 'Отправить событие';

  @override
  String get eventRsvpYes => 'Приду';

  @override
  String get eventRsvpMaybe => 'Возможно';

  @override
  String get eventRsvpNo => 'Нет';

  @override
  String get eventRsvpFailed => 'Ответ не отправлен. Повторите попытку.';

  @override
  String get eventAddToCalendar => 'Добавить в календарь';

  @override
  String get eventRemindMe => 'Напомнить';

  @override
  String get eventReminderOn => 'Напоминание установлено';

  @override
  String get eventReminderSet => 'Напоминание за час до начала.';

  @override
  String get eventReminderCancelled => 'Напоминание отменено.';

  @override
  String get eventReminderFailed => 'Не удалось установить напоминание.';

  @override
  String get eventReminderChannel => 'Напоминания о событиях';

  @override
  String eventReminderTitle(String title) {
    return 'Скоро: $title';
  }

  @override
  String get eventPast => 'Событие прошло';

  @override
  String get eventCalendarFailed => 'Не удалось открыть календарь.';

  @override
  String get eventNeedsEncryption =>
      'События отправляются только в зашифрованном виде: контакту нужно обновить Pokou.';

  @override
  String get channelToolsMenu => 'Инструменты канала';

  @override
  String get channelStatsTitle => 'Статистика';

  @override
  String get channelStatsFollowers => 'Подписчики';

  @override
  String get channelStats7d => 'Последние 7 дней';

  @override
  String get channelStats30d => 'Последние 30 дней';

  @override
  String channelStatsChange(int gained, int lost) {
    return '+$gained пришли · −$lost ушли';
  }

  @override
  String get channelStatsViews => 'Просмотры';

  @override
  String get channelStatsAverageViews => 'Просмотров на публикацию';

  @override
  String get channelStatsReactions => 'Реакции';

  @override
  String get channelStatsPosts => 'Публикации';

  @override
  String get channelStatsTopPosts => 'Самые просматриваемые';

  @override
  String get channelStatsRecentPosts => 'Просмотры последних публикаций';

  @override
  String get channelStatsNoPosts => 'Публикаций пока нет.';

  @override
  String get channelStatsAttachment => 'Вложение';

  @override
  String get channelStatsLoadFailed => 'Статистика недоступна.';

  @override
  String get channelFollowersTitle => 'Подписчики и админы';

  @override
  String get channelFollowersSearch => 'Поиск подписчика';

  @override
  String get channelFollowersEmpty => 'На канал пока никто не подписан.';

  @override
  String get channelRoleAdmin => 'Админ';

  @override
  String get channelMakeAdmin => 'Сделать админом';

  @override
  String get channelRemoveAdmin => 'Снять с админов';

  @override
  String get channelInviteAdmin => 'Пригласить контакт в админы';

  @override
  String get channelInviteAdminSent => 'Приглашение отправлено.';

  @override
  String get channelActionFailed => 'Не получилось. Повторите попытку.';

  @override
  String get channelTransfer => 'Передать канал';

  @override
  String get channelTransferHint =>
      'Выберите админа. Чтобы передать другому, сначала сделайте его админом.';

  @override
  String get channelTransferNoAdmin =>
      'Админов пока нет: сначала назначьте подписчика.';

  @override
  String channelTransferTitle(String name) {
    return 'Передать канал: $name?';
  }

  @override
  String channelTransferBody(String name) {
    return '$name станет владельцем. Вы останетесь админом, но не сможете управлять админами или передать канал.';
  }

  @override
  String get channelTransferConfirm => 'Передать';

  @override
  String get channelTransferDone => 'Канал передан.';

  @override
  String get channelAdminInvitationsTitle => 'Приглашения в админы';

  @override
  String channelAdminInvitationBody(String channel) {
    return 'Вас приглашают администрировать «$channel».';
  }

  @override
  String get channelAdminAccept => 'Принять';

  @override
  String get channelAdminDecline => 'Отклонить';

  @override
  String get channelTranslate => 'Перевести';

  @override
  String get channelShowOriginal => 'Показать оригинал';

  @override
  String get channelTranslateFailed => 'Перевод сейчас недоступен.';

  @override
  String get comFilter => 'Сообщества';

  @override
  String get comNewCommunityHint =>
      'Объедини несколько групп вокруг одной темы';

  @override
  String get comAnnouncements => 'Объявления';

  @override
  String comMembersAndGroups(int members, int groups) {
    String _temp0 = intl.Intl.pluralLogic(
      members,
      locale: localeName,
      other: 'Участников: $members',
      one: '1 участник',
    );
    String _temp1 = intl.Intl.pluralLogic(
      groups,
      locale: localeName,
      other: 'групп: $groups',
      one: '1 группа',
      zero: 'нет групп',
    );
    return '$_temp0 · Объявления и $_temp1';
  }

  @override
  String comSeeAllGroups(int count) {
    return 'Все группы: $count';
  }

  @override
  String get comNoMessageYet => 'Пока нет сообщений';

  @override
  String get comYesterday => 'Вчера';

  @override
  String get comEmptyTitle => 'Пока нет сообществ';

  @override
  String get comEmptyBody =>
      'Сообщество объединяет несколько групп вокруг одной темы: твоя школа, твой район, твоя ассоциация.';

  @override
  String get comCreateCta => 'Создать сообщество';

  @override
  String get comEmptyLinkHint =>
      'Получил ссылку? Открой её в чате, где тебе её прислали.';

  @override
  String get comIntroTitle => 'Объедини свои группы в сообщество';

  @override
  String get comIntroBody =>
      'Для школы, района, ассоциации: одно место для всех и группы по темам.';

  @override
  String get comIntroAnnounceTitle => 'Одно объявление для всех';

  @override
  String get comIntroAnnounceBody =>
      'Группа «Объявления» отправляет твои сообщения всем участникам сразу.';

  @override
  String get comIntroGroupsTitle => 'Группы по темам';

  @override
  String get comIntroGroupsBody =>
      'Классы, поездки, попутчики: каждый вступает в те, что ему нужны.';

  @override
  String get comIntroNumbersTitle => 'Номера защищены';

  @override
  String get comIntroNumbersBody =>
      'Участник видит номера только в своих группах. В остальных местах — имя профиля.';

  @override
  String get comIntroControlTitle => 'Ты всё контролируешь';

  @override
  String get comIntroControlBody =>
      'Администраторы одобряют новых участников и предложенные группы.';

  @override
  String get comStart => 'Начать';

  @override
  String get comStepName => 'Название';

  @override
  String get comStepGroups => 'Группы';

  @override
  String get comStepCheck => 'Проверка';

  @override
  String get comStepSubtitleName => 'название и описание';

  @override
  String get comStepSubtitleGroups => 'группы';

  @override
  String get comStepSubtitleCheck => 'проверка';

  @override
  String comStepOf(int step, int total, String label) {
    return 'Шаг $step из $total · $label';
  }

  @override
  String get comContinue => 'Продолжить';

  @override
  String comContinueWithGroups(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'групп: $count',
      one: '1 группа',
    );
    return 'Продолжить ($_temp0)';
  }

  @override
  String get comCreateCommunity => 'Создать сообщество';

  @override
  String get comPhotoTitle => 'Фото сообщества';

  @override
  String get comPhotoHint =>
      'Необязательно. Отображается квадратом, чтобы отличать от группы.';

  @override
  String comNameCounter(int count, int max) {
    return '$count из $max символов';
  }

  @override
  String get comDescriptionLabel => 'Описание';

  @override
  String get comPublicInfoNote =>
      'Название, фото и описание видны всем, кто получит ссылку-приглашение.';

  @override
  String get comNewGroupHint => 'Она создаётся прямо в сообществе';

  @override
  String get comYourGroups => 'Твои группы';

  @override
  String get comYourGroupsShort => 'Твои группы';

  @override
  String get comOnlyAdminGroups =>
      'Можно добавить только группы, где ты администратор.';

  @override
  String comMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Участников: $count',
      one: '1 участник',
    );
    return '$_temp0';
  }

  @override
  String get comAnnouncementsCreatedNote =>
      'Группа «Объявления» создаётся автоматически: её получают все участники добавленных групп.';

  @override
  String get comCreatedByYou => 'Сообщество · создано тобой';

  @override
  String get comCheckGroups => 'Группы';

  @override
  String get comCheckMembers => 'Участники';

  @override
  String get comCheckAdmin => 'Администратор';

  @override
  String get comCheckWhoAddsGroups => 'Кто добавляет группы';

  @override
  String get comCheckNewMembers => 'Новые участники';

  @override
  String comAnnouncementsPlus(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'групп: $count',
      one: '1 группа',
      zero: 'нет групп',
    );
    return 'Объявления + $_temp0';
  }

  @override
  String comAnnouncementsPlusShort(int count) {
    return 'Объявления + $count';
  }

  @override
  String comPeople(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Человек: $count',
      one: '1 человек',
    );
    return '$_temp0';
  }

  @override
  String get comYou => 'Ты';

  @override
  String get comTheAdmins => 'Администраторы';

  @override
  String get comAdminsShort => 'Админы';

  @override
  String get comValidatedByAdmin => 'Одобряет админ';

  @override
  String comMembersWarned(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Участники ($count) получат уведомление',
      one: 'Участник получит уведомление',
    );
    return '$_temp0 в своей группе. Теперь они получают объявления и могут покинуть сообщество в любой момент.';
  }

  @override
  String get comReadyTitle => 'Твоё сообщество готово';

  @override
  String comReadyBody(String name, int groups, int members) {
    String _temp0 = intl.Intl.pluralLogic(
      groups,
      locale: localeName,
      other: 'групп: $groups',
      one: '1 группа',
      zero: 'нет групп',
    );
    String _temp1 = intl.Intl.pluralLogic(
      members,
      locale: localeName,
      other: 'Участники ($members) уведомлены',
      one: '1 участник',
    );
    return '$name: Объявления и $_temp0. $_temp1.';
  }

  @override
  String get comInviteOthers => 'Пригласить других';

  @override
  String get comInviteOthersBody =>
      'Поделись ссылкой: каждый увидит превью, затем администратор одобрит вступление.';

  @override
  String get comCopy => 'Копировать';

  @override
  String get comShare => 'Поделиться';

  @override
  String get comSave => 'Сохранить';

  @override
  String get comQrCode => 'QR-код';

  @override
  String get comLinkCopied => 'Ссылка скопирована';

  @override
  String get comOpenCommunity => 'Открыть сообщество';

  @override
  String get comWriteFirstAnnouncement => 'Написать первое объявление';

  @override
  String get comQrSaved => 'QR-код сохранён в фото';

  @override
  String get comResetLink => 'Сбросить ссылку';

  @override
  String get comResetLinkHint => 'Старые ссылка и код перестанут работать';

  @override
  String get comResetLinkConfirm => 'Сбросить';

  @override
  String get comInviteLinkTitle => 'Ссылка-приглашение';

  @override
  String get comNoLink => 'Сейчас нет активной ссылки.';

  @override
  String get comApproveMembers => 'Одобрять новых участников';

  @override
  String get comApproveMembersHint =>
      'Администратор одобряет каждое вступление';

  @override
  String get comApproveMembersLinkHint =>
      'Рекомендуется для школы или ассоциации';

  @override
  String get comLinkOutsideNote =>
      'Вне Pokou ссылка открывает страницу превью с предложением установить приложение.';

  @override
  String get comNoLongerMember => 'Ты больше не состоишь в этом сообществе.';

  @override
  String comHeaderSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'участников: $count',
      one: '1 участник',
    );
    return 'Сообщество · $_temp0';
  }

  @override
  String get comManageTitle => 'Управление сообществом';

  @override
  String get comInfoTitle => 'О сообществе';

  @override
  String get comDeactivatedNote =>
      'Сообщество отключено. Группы продолжают работать без него; «Объявления» доступны только для чтения.';

  @override
  String get comWelcomeMember =>
      'Добро пожаловать! Ты получаешь объявления сообщества. Вступай в интересные группы.';

  @override
  String get comOtherGroups => 'Другие группы';

  @override
  String get comGroupsToJoin => 'Группы, в которые можно вступить';

  @override
  String comMembersOnRequest(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'участников: $count',
      one: '1 участник',
    );
    return '$_temp0 · по заявке';
  }

  @override
  String get comRequested => 'Заявка отправлена';

  @override
  String get comAsk => 'Попросить';

  @override
  String get comJoin => 'Вступить';

  @override
  String get comOnRequestNote =>
      'Группы «по заявке» открываются после согласия администратора группы.';

  @override
  String get comInvite => 'Пригласить';

  @override
  String get comGroup => 'Группа';

  @override
  String get comMembers => 'Участники';

  @override
  String get comRequests => 'Заявки';

  @override
  String get comGroupRequestSent => 'Заявка отправлена администраторам группы.';

  @override
  String get comCommunityGroup => 'Группа сообщества';

  @override
  String comMembersCreatedBy(int count, String name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'участников: $count',
      one: '1 участник',
    );
    return '$_temp0 · создал(а) $name';
  }

  @override
  String comContactsInGroup(String names, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'контактов: $count',
      one: '1 твой контакт',
    );
    return '$names и ещё $_temp0';
  }

  @override
  String comGroupVisibilityNote(int count) {
    return 'В этой группе твои имя и номер увидят её участники ($count).';
  }

  @override
  String get comAskToJoin => 'Попросить вступить';

  @override
  String get comJoinGroup => 'Вступить в группу';

  @override
  String get comNotNow => 'Не сейчас';

  @override
  String get comPermissions => 'Разрешения';

  @override
  String get comWhoAddsGroups => 'Кто добавляет группы';

  @override
  String get comEveryone => 'Все';

  @override
  String get comEveryoneShort => 'все';

  @override
  String get comMembersProposeHint => 'Участники предлагают, админ одобряет';

  @override
  String get comOnlyAdminsAddGroups => 'Группы добавляют только администраторы';

  @override
  String get comPrivateReplies => 'Личные ответы на объявления';

  @override
  String get comPrivateRepliesHint => 'Участники отвечают только автору';

  @override
  String get comNamePhotoDescription => 'Название, фото и описание';

  @override
  String get comAdminsOnly => 'Только для администраторов';

  @override
  String get comGroupsTitle => 'Группы';

  @override
  String get comMembersAndAdmins => 'Участники и администраторы';

  @override
  String get comPendingRequests => 'Ожидающие заявки';

  @override
  String get comLinkActive => 'Активна';

  @override
  String get comLinkInactive => 'Неактивна';

  @override
  String get comDeactivate => 'Отключить сообщество';

  @override
  String get comGroupsKeepSettings =>
      'Каждая группа сохраняет своих администраторов и настройки, включая режим доказательства.';

  @override
  String comNameAndMembers(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'участников: $count',
      one: '1 участник',
    );
    return '$name · $_temp0';
  }

  @override
  String get comAddOneOfYourGroups => 'Добавить свою группу';

  @override
  String comInCommunity(String groups) {
    return 'В сообществе · $groups';
  }

  @override
  String get comFixed => 'Постоянная';

  @override
  String get comRemove => 'Убрать';

  @override
  String get comRemoveGroupNote =>
      'Удаление группы из сообщества не удаляет её: она снова становится самостоятельной.';

  @override
  String comAddGroups(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'групп: $count',
      one: '1 группа',
    );
    return 'Добавить ($_temp0)';
  }

  @override
  String comAgoMinutes(int count) {
    return '$count мин назад';
  }

  @override
  String comAgoHours(int count) {
    return '$count ч назад';
  }

  @override
  String comAgoDays(int count) {
    return '$count дн. назад';
  }

  @override
  String comProposedBy(String name, int count) {
    return 'Предложил(а) $name · участников: $count';
  }

  @override
  String comByCommunityLink(String ago) {
    return 'По ссылке сообщества · $ago';
  }

  @override
  String get comRefuse => 'Отклонить';

  @override
  String get comAccept => 'Принять';

  @override
  String get comNoRequests => 'Нет ожидающих заявок.';

  @override
  String get comNewMembers => 'Новые участники';

  @override
  String get comProposedGroups => 'Предложенные группы';

  @override
  String get comRefusedNote =>
      'Те, чью заявку отклонили, не узнают подробностей: они видят «Заявка не принята».';

  @override
  String get comRequestNotAccepted => 'Заявка не принята';

  @override
  String comMemberSince(String date) {
    return 'Участник с $date';
  }

  @override
  String comWriteTo(String name) {
    return 'Написать $name';
  }

  @override
  String get comSeeProfile => 'Профиль';

  @override
  String get comMakeAdmin => 'Назначить администратором сообщества';

  @override
  String get comMakeAdminHint =>
      'Сможет управлять группами, участниками и объявлениями';

  @override
  String get comDismissAdmin => 'Снять права администратора';

  @override
  String get comRemoveFromCommunity => 'Удалить из сообщества';

  @override
  String comRemoveFromCommunityHint(String name) {
    return '$name также покинет свои группы в сообществе';
  }

  @override
  String get comMemberMenuNote =>
      'Это меню видят только администраторы. Удалённый участник увидит «Ты больше не состоишь в этом сообществе».';

  @override
  String get comCreator => 'Создатель';

  @override
  String get comAdmin => 'Админ';

  @override
  String get comAdmins => 'Администраторы';

  @override
  String get comSearchMember => 'Найти участника';

  @override
  String get comNumbersVisibleNote =>
      'Ты видишь номера, потому что ты администратор. Участник видит их только в своих группах.';

  @override
  String get comDeactivated => 'Сообщество отключено.';

  @override
  String comDeactivateTitle(String name) {
    return 'Отключить «$name»?';
  }

  @override
  String get comDeactivateBody =>
      'Группы не исчезают: прекращает работу только объединяющее их сообщество.';

  @override
  String get comWhatChanges => 'Что изменится';

  @override
  String comDeactivateGroupsStay(int count) {
    return 'Группы ($count) остаются с участниками и сообщениями: они снова становятся самостоятельными.';
  }

  @override
  String get comDeactivateReadOnly =>
      '«Объявления» становятся только для чтения: история сохраняется у всех.';

  @override
  String get comDeactivateLinkStops =>
      'Ссылка-приглашение и QR-код перестанут работать.';

  @override
  String comDeactivateMembersWarned(int count) {
    return 'Участники ($count) получат уведомление.';
  }

  @override
  String get comDefinitive => 'Я понимаю, что это навсегда.';

  @override
  String comCreatedByOn(String name, String date) {
    return 'создано: $name, $date';
  }

  @override
  String comCreatedBy(String name) {
    return 'создатель: $name';
  }

  @override
  String get comAnnouncementNotifications => 'Уведомления об объявлениях';

  @override
  String get comNumberPrivacy =>
      'Твой номер видят администраторы и участники твоих групп. В остальной части сообщества видно имя профиля.';

  @override
  String comLeaveBody(String name, String groups) {
    return 'Ты покидаешь «$name» и свои группы: $groups.';
  }

  @override
  String get comLeaveNote =>
      'Уведомление получат только администраторы. История чатов сохранится.';

  @override
  String get comStay => 'Остаться';

  @override
  String get comReport => 'Пожаловаться на сообщество';

  @override
  String get comReportBody =>
      'Команда Pokou проверит сообщество. Администраторы не узнают, кто пожаловался.';

  @override
  String get comReportConfirm => 'Пожаловаться';

  @override
  String get comReported => 'Спасибо, жалоба отправлена.';

  @override
  String get comJoinCommunity => 'Вступить в сообщество';

  @override
  String get comJoinRequestSent =>
      'Заявка отправлена: администратор должен её одобрить.';

  @override
  String get comOnRequest => 'по заявке';

  @override
  String get comInviteNumberNote =>
      'Твой номер видят только администраторы и участники групп, в которые ты вступишь.';

  @override
  String get comAnnouncementsAdminsOnly =>
      'Объявления отправляют только администраторы.';

  @override
  String get comAnnouncementsLongPress =>
      'Нажми и удерживай объявление, чтобы отреагировать или ответить автору лично.';

  @override
  String get forwardContactNotToGroup =>
      'Карточку контакта нельзя переслать в группу: номер увидят все участники.';

  @override
  String proofLowerTierTitle(String name) {
    return 'Решает $name';
  }

  @override
  String proofLowerTierBody(String name) {
    return 'У $name тариф Pokou certifié выше вашего: в вашем чате режимом доказательства управляет этот тариф. Перейдите на тот же тариф, чтобы управлять им.';
  }

  @override
  String proofUpgradeDifference(String plan, String amount) {
    return '$plan: только разница, $amount с НДС';
  }

  @override
  String get proofUpgradeAction => 'Перейти на тариф выше';

  @override
  String get proofUpgradeDecline => 'Оставить решение за ним';

  @override
  String proofLeaveHand(String name) {
    return 'Хорошо: режимом доказательства по-прежнему управляет $name.';
  }

  @override
  String get proofProForcedTitle => 'Автоматический режим доказательства';

  @override
  String get proofProForcedBody =>
      'Чат с Pokou certifié Pro: режим доказательства включён автоматически и не может быть отключён, пока один из вас — Pro.';

  @override
  String get proofProForcedNotice =>
      'Режим доказательства включён автоматически: чат с Pokou certifié Pro';

  @override
  String get dmDisappearingTitle => 'Исчезающие сообщения';

  @override
  String get dmDisappearingHint =>
      'Ваши новые сообщения в этом чате исчезнут через выбранное время.';

  @override
  String dmDisappearingCertifiedWarning(String name) {
    return '$name — Pokou certifié: $name продолжит видеть эти сообщения после того, как они исчезнут у вас.';
  }

  @override
  String get dmDisappearingFailed =>
      'Не удалось изменить исчезающие сообщения.';

  @override
  String get presenceOnlineNow => 'в сети';

  @override
  String presenceLastSeenToday(String time) {
    return 'был(а) сегодня в $time';
  }

  @override
  String presenceLastSeenOn(String date) {
    return 'был(а) $date';
  }

  @override
  String get groupReceiptsReadBy => 'Прочитали';

  @override
  String get groupReceiptsDeliveredTo => 'Доставлено';

  @override
  String get groupReceiptsRemaining => 'Ещё не доставлено';

  @override
  String get groupReceiptsLoadFailed =>
      'Не удалось загрузить информацию о сообщении.';

  @override
  String get storageSaveToGallery => 'Сохранять в галерею';

  @override
  String get storageSaveToGallerySub => 'Полученные фото, автоматически';

  @override
  String get privacyScreenshots => 'Скриншоты';

  @override
  String get privacyScreenshotsSub =>
      'Заблокированы для фото профиля и статусов';

  @override
  String get aboutCopyright => '© 2026 P & ASSOCIÉS. Все права защищены.';

  @override
  String get babaConsentTitle => 'Разговор с Бабой';

  @override
  String get babaConsentBody =>
      'Баба — искусственный интеллект. Сообщения, которые вы ей пишете, отправляются в её ИИ-сервис, чтобы она могла ответить. Она не читает другие ваши чаты. Вы согласны?';

  @override
  String get babaConsentAccept => 'Согласен';

  @override
  String get babaConsentDecline => 'Не сейчас';

  @override
  String get notifLockedPhone => 'Телефон заблокирован';

  @override
  String get notifLockedPhoneSub =>
      'Звонит и вибрирует, пока ты не ответишь или не отклонишь';

  @override
  String get dossierCardCourier => 'Твоя заявка в Win Pokou';

  @override
  String dossierCardPharmacy(String name) {
    return '$name в Honam';
  }

  @override
  String dossierCardPoints(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count пункта',
      many: '$count пунктов',
      few: '$count пункта',
      one: '$count пункт',
    );
    return 'Нужно доработать · $_temp0';
  }

  @override
  String get dossierTitleCourier => 'Твоя заявка на доработку';

  @override
  String get dossierTitlePharmacy => 'Ваша заявка на доработку';

  @override
  String get dossierSubCourier => 'Заявка в Win Pokou';

  @override
  String dossierSubPharmacy(String name) {
    return 'Регистрация $name';
  }

  @override
  String dossierIntroCourier(String reviewed, String due, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'эти $count пункта',
      many: 'эти $count пунктов',
      few: 'эти $count пункта',
      one: 'этот пункт',
    );
    return 'Поддержка проверила твою заявку $reviewed. Доработай $_temp0 до $due, чтобы включить режим курьера.';
  }

  @override
  String dossierIntroPharmacy(String reviewed, String due, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'эти $count пункта',
      many: 'эти $count пунктов',
      few: 'эти $count пункта',
      one: 'этот пункт',
    );
    return 'Поддержка проверила вашу заявку $reviewed. Доработайте $_temp0 до $due, чтобы открыть вашу аптеку в Honam.';
  }

  @override
  String get dossierPieceId => 'Удостоверение личности';

  @override
  String get dossierPieceSelfie => 'Селфи';

  @override
  String get dossierPieceLicense => 'Водительские права';

  @override
  String get dossierPieceAuthorization => 'Разрешение на открытие';

  @override
  String get dossierPieceOrder => 'Членство в Палате';

  @override
  String get dossierRefusedF => 'Отклонено';

  @override
  String get dossierRefusedM => 'Отклонено';

  @override
  String get dossierRequested => 'Запрошено';

  @override
  String get dossierReplace => 'Заменить';

  @override
  String get dossierAdd => 'Добавить';

  @override
  String dossierSupportFrom(String date) {
    return 'Поддержка Honam · $date';
  }

  @override
  String get dossierAlreadyValidated => 'Уже подтверждено';

  @override
  String get dossierStart => 'Начать';

  @override
  String dossierOkNameAddress(String name, String address) {
    return '$name · $address';
  }

  @override
  String get dossierOkLicense => 'Номер разрешения на практику';

  @override
  String dossierOkWallet(String wallet) {
    return 'Счёт Mobile Money $wallet';
  }

  @override
  String dossierOkPlan(String plan) {
    return 'Тариф $plan';
  }

  @override
  String dossierStepOf(int index, int total) {
    return 'Доработка · $index из $total';
  }

  @override
  String get dossierReplaceTitleCourier => 'Замени свой документ';

  @override
  String get dossierSelfieTitle => 'Сделай селфи заново';

  @override
  String get dossierLicenseTitle => 'Твои водительские права';

  @override
  String dossierBannerRefusedF(String reason) {
    return 'Документ отклонён: $reason';
  }

  @override
  String dossierBannerRefusedM(String reason) {
    return 'Документ отклонён: $reason';
  }

  @override
  String get dossierReasonIllegible => 'нечитаем';

  @override
  String get dossierReasonExpiredF => 'просрочена';

  @override
  String get dossierReasonExpiredM => 'просрочен';

  @override
  String get dossierReasonNameMismatch =>
      'имя не совпадает с владельцем счёта Mobile Money';

  @override
  String get dossierReasonIncompleteF => 'неполная';

  @override
  String get dossierReasonIncompleteM => 'неполный';

  @override
  String get dossierReasonOther => 'другая причина';

  @override
  String get dossierSentenceCourierIllegible =>
      'Твой документ нечитаем. Отправь чёткое фото.';

  @override
  String get dossierSentenceCourierExpired =>
      'Срок действия документа истёк. Отправь действующий.';

  @override
  String get dossierSentenceCourierNameMismatch =>
      'Имя не совпадает с владельцем твоего счёта Mobile Money.';

  @override
  String get dossierSentenceCourierIncomplete =>
      'Документ неполный: должны быть видны все четыре угла.';

  @override
  String get dossierSentenceCourierOther => 'Поддержка объяснит причину ниже.';

  @override
  String get dossierSentencePharmacyIllegible =>
      'Документ нечитаем: отправьте чёткое фото или PDF.';

  @override
  String get dossierSentencePharmacyExpired =>
      'Срок действия документа истёк: отправьте действующий.';

  @override
  String get dossierSentencePharmacyNameMismatch =>
      'Имя не совпадает с владельцем счёта Mobile Money аптеки.';

  @override
  String get dossierSentencePharmacyIncomplete =>
      'Документ неполный: должен быть виден весь документ, включая печать и подпись.';

  @override
  String get dossierSentencePharmacyOther => 'Поддержка объяснит причину ниже.';

  @override
  String get dossierIdTip1 => 'Действующий документ';

  @override
  String get dossierIdTip2 => 'Видны все четыре угла, без бликов';

  @override
  String get dossierIdTip3 =>
      'То же имя, что у владельца твоего счёта Mobile Money';

  @override
  String get dossierCourierDeleteNote =>
      'Отклонённый документ удаляется. Новый шифруется и удаляется через 30 дней после решения.';

  @override
  String get dossierTakePhoto => 'Сфотографировать';

  @override
  String get dossierReadable => 'Читаемо';

  @override
  String dossierCapturedReadable(String piece) {
    return '$piece · читаемо';
  }

  @override
  String get dossierSelfieTip1 => 'Всё лицо, анфас';

  @override
  String get dossierSelfieTip2 => 'Хорошее освещение, без очков и шлема';

  @override
  String get dossierWhyTitle => 'Зачем этот документ?';

  @override
  String get dossierPhotoFront => 'Сфотографировать лицевую сторону';

  @override
  String get dossierPhotoBack => 'Сфотографировать оборотную сторону';

  @override
  String get dossierFrontReadable => 'Лицевая сторона · читаемо';

  @override
  String get dossierBackReadable => 'Оборотная сторона · читаемо';

  @override
  String get dossierValidUntil => 'Действительно до';

  @override
  String get dossierValidUntilHint => 'Дата, указанная на твоих правах';

  @override
  String get dossierLicenseTip1 => 'Права на твоё имя, действующие';

  @override
  String get dossierLicenseTip2 => 'Категория A видна';

  @override
  String get dossierNoLicense => 'Нет прав? Доставляй на велосипеде или пешком';

  @override
  String get dossierTransportTitle => 'Доставлять на велосипеде или пешком?';

  @override
  String get dossierTransportBody =>
      'Выбери транспорт. Запрос прав снимается, а предлагаемые заказы подстраиваются.';

  @override
  String get dossierPhotograph => 'Сфотографировать';

  @override
  String get dossierChoosePdf => 'Выбрать PDF';

  @override
  String dossierFileAdded(String name) {
    return '$name · добавлено сегодня';
  }

  @override
  String get dossierAuthTip1 => 'Весь документ, печать и подпись видны';

  @override
  String get dossierAuthTip2 =>
      'Номер приказа совпадает с указанным в вашей заявке';

  @override
  String get dossierAuthTip3 =>
      'Фото на ровной поверхности без бликов или PDF из министерства';

  @override
  String get dossierPharmacyDeleteNote =>
      'Отклонённый документ удаляется. Новый нужен только для проверки вашей аптеки.';

  @override
  String get dossierHolder => 'Фармацевт-владелец';

  @override
  String get dossierHolderHint => 'Как указано в справке';

  @override
  String get dossierOrderAccepted =>
      'Принимается: справка о членстве в Палате за текущий год или профессиональная карта.';

  @override
  String get dossierReviewTitle => 'Проверить и отправить';

  @override
  String get dossierReviewIntroCourier =>
      'Проверь изменения, прежде чем снова отправить заявку в поддержку.';

  @override
  String get dossierReviewIntroPharmacy =>
      'Проверьте изменения, прежде чем снова отправить заявку в поддержку.';

  @override
  String dossierToReverify(int count) {
    return 'На повторную проверку · $count';
  }

  @override
  String get dossierNew => 'Новое';

  @override
  String get dossierToProvide => 'Нужно загрузить';

  @override
  String get dossierModify => 'Изменить';

  @override
  String get dossierValidatedUnchanged => 'Уже подтверждено, без изменений';

  @override
  String get dossierCertifyCourier =>
      'Подтверждаю, что эти документы мои и действительны';

  @override
  String get dossierCertifyPharmacy =>
      'Подтверждаю, что эти документы подлинные и актуальные';

  @override
  String get dossierResendCourier => 'Отправить заявку повторно';

  @override
  String get dossierResendPharmacy => 'Отправить заявку повторно';

  @override
  String dossierLineLicense(String year) {
    return 'Категория A · действительно до $year';
  }

  @override
  String get dossierSentTitle => 'Заявка отправлена повторно';

  @override
  String dossierSentIntroCourier(int count, int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Поддержка перепроверит только $count документа, которые ты заменил, в течение $hours ч.',
      many:
          'Поддержка перепроверит только $count документов, которые ты заменил, в течение $hours ч.',
      few:
          'Поддержка перепроверит только $count документа, которые ты заменил, в течение $hours ч.',
      one:
          'Поддержка перепроверит только документ, который ты заменил, в течение $hours ч.',
    );
    return '$_temp0';
  }

  @override
  String dossierSentIntroPharmacy(int count, int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Поддержка перепроверит только $count документа, которые вы заменили, в течение $hours ч.',
      many:
          'Поддержка перепроверит только $count документов, которые вы заменили, в течение $hours ч.',
      few:
          'Поддержка перепроверит только $count документа, которые вы заменили, в течение $hours ч.',
      one:
          'Поддержка перепроверит только документ, который вы заменили, в течение $hours ч.',
    );
    return '$_temp0';
  }

  @override
  String get dossierTlSentCourier => 'Заявка отправлена';

  @override
  String get dossierTlSentPharmacy => 'Заявка отправлена';

  @override
  String get dossierTlResume => 'Заявка на доработку';

  @override
  String dossierTlResumeSub(String date, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count пункта',
      many: '$count пунктов',
      few: '$count пункта',
      one: '$count пункт',
    );
    return '$date · $_temp0';
  }

  @override
  String dossierTodayAt(String time) {
    return 'Сегодня, $time';
  }

  @override
  String get dossierTlRecheck => 'Повторная проверка';

  @override
  String dossierTlRecheckSub(String date) {
    return 'Не позднее $date';
  }

  @override
  String get dossierTlCourierEnd => 'Режим курьера включён';

  @override
  String get dossierTlCourierEndSub => 'Ты включаешь «Доступен», когда хочешь';

  @override
  String get dossierTlPharmacyEnd => 'Счёт за тариф, затем открытие';

  @override
  String get dossierTlPharmacyEndSub =>
      'Отправляется вашим торговым представителем после подтверждения';

  @override
  String get dossierSentNoteCourier =>
      'Ты получишь уведомление о решении. Если документ снова отклонят, ты увидишь это здесь с причиной.';

  @override
  String get dossierSentNotePharmacy =>
      'Вы получите уведомление о решении. Если документ снова отклонят, вы увидите это здесь с причиной.';

  @override
  String koryXLinkReceivedFrom(String name) {
    return 'Ссылка от $name';
  }

  @override
  String koryXJoinChatNote(String group) {
    return 'Присоединившись, вы также попадёте в чат «$group».';
  }

  @override
  String koryFinishJournalNoteGroup(String group) {
    return 'Участники узнают об этом в чате $group. Журнал сохраняет дату и ваш выбор.';
  }

  @override
  String koryTActExtended(String title, String date) {
    return '«$title» продлена до $date';
  }

  @override
  String get koryXNoChatMembersNote =>
      'Без связанного чата вы добавляете каждого участника сами: из контактов или по номеру. Тем, кого нет в Pokou, придёт SMS-приглашение.';

  @override
  String get koryXPickContactsTitle => 'Выбрать из контактов';

  @override
  String get koryXPickContactsSub =>
      'Отметьте людей из телефонной книги. Те, кто есть в Pokou, помечены.';

  @override
  String get koryXNotInContacts => 'Нет в контактах? Введите номер';

  @override
  String get koryXPlusActivatedBy =>
      'Kory Plus, активируется каждым участником';

  @override
  String get koryXPlusOnceOpen => 'Один раз, чтобы открыть тонтину.';

  @override
  String get koryXPlusToActivate => 'Нужно активировать, чтобы вступить';

  @override
  String get koryXPlusOncePerMember => 'один раз, каждым участником';

  @override
  String koryXPlusActivatedOf(String count, String total) {
    return '$count из $total участников активировали';
  }

  @override
  String get koryXPlusActivateTest => 'Активировать Kory Plus (тест)';

  @override
  String get koryXPlusActive => 'Активировано';

  @override
  String koryXPlusStartsWhenAll(String total) {
    return 'Тонтина начнётся, когда все $total активируют Kory Plus. Иначе активация останется действительной для другой тонтины.';
  }

  @override
  String koryXPlusRemindMembers(String count) {
    return 'Напомнить $count участникам';
  }

  @override
  String koryCurYourCurrency(String prefix) {
    return 'Ваша валюта · по номеру $prefix';
  }

  @override
  String get koryCurChange => 'Изменить';

  @override
  String get koryCurTitle => 'Ваша валюта';

  @override
  String get koryCurIntro =>
      'Pokou предлагает валюту вашего номера. Измените её, если платите из другой страны: способы оплаты подстроятся.';

  @override
  String koryCurFromNumber(String prefix) {
    return 'По вашему номеру $prefix';
  }

  @override
  String get koryCurOthers => 'Другие валюты';

  @override
  String get koryCurEur => 'Евро';

  @override
  String get koryCurEurSub => 'Карта, Wero или перевод · посредник в Европе';

  @override
  String get koryCurXof => 'Франк КФА (XOF)';

  @override
  String get koryCurXofSub => 'Того, Кот-д’Ивуар, Бенин… · Mobile Money';

  @override
  String get koryCurXaf => 'Франк КФА (XAF)';

  @override
  String get koryCurXafSub => 'Камерун, Габон, Конго… · Mobile Money';

  @override
  String get koryCurUsd => 'Доллар США';

  @override
  String get koryCurGbp => 'Фунт стерлингов';

  @override
  String get koryCurCardOrTransfer => 'Карта или сервис переводов';

  @override
  String get koryCurNote =>
      'Сбор ведётся в франках КФА. Курс евро к франку КФА фиксирован; для других валют эквивалент ориентировочный.';

  @override
  String get koryCurValidate => 'Подтвердить';

  @override
  String koryCurAmountToReceive(String name) {
    return 'Сумма к получению для $name';
  }

  @override
  String koryCurEquivalent(String amount) {
    return '≈ $amount · фиксированный курс: 1 € = 655,957 FCFA · без комиссий';
  }

  @override
  String get koryCurEquivalentOther =>
      'Эквивалент в вашей валюте ориентировочный: он зависит от сервиса переводов или банка.';

  @override
  String get koryAccSimplest => 'Проще всего: платите посреднику';

  @override
  String get koryAccOneTransfer => 'один перевод';

  @override
  String koryAccRelayEurope(String details) {
    return 'Посредник в Европе · $details';
  }

  @override
  String koryAccOrIban(String iban) {
    return 'или перевод на его IBAN · $iban';
  }

  @override
  String koryAccRelayExplain(String relay, String collector) {
    return '$relay собирает платежи из Европы и отправляет $collector один перевод: комиссия платится один раз.';
  }

  @override
  String koryAccDirectlyTo(String name) {
    return 'Или напрямую $name';
  }

  @override
  String koryAccDirectOnlyTo(String name) {
    return 'Напрямую $name';
  }

  @override
  String koryAccDirectIntl(String operator, String amount) {
    return 'Через международный сервис переводов с доставкой на $operator. Укажите $amount к получению и референс.';
  }

  @override
  String get koryAccAcceptsAllZone => 'Принимает всех операторов зоны ЮЕМОА';

  @override
  String koryAccNoticeIntl(String name) {
    return 'Pokou не переводит деньги. Учитывается только полученная сумма в FCFA: $name подтверждает получение. Комиссии вашего сервиса или банка — за ваш счёт.';
  }

  @override
  String get koryAccTitle => 'Счета получения';

  @override
  String get koryAccOnePerZone => 'по одному на зону';

  @override
  String get koryAccWestAfrica => 'Западная Африка · Mobile Money';

  @override
  String get koryAccRelayOptional => 'Посредник в Европе · необязательно';

  @override
  String get koryAccEuropeDirect => 'Европа · счёт сборщика';

  @override
  String get koryAccVerified => 'проверено';

  @override
  String get koryAccAccepted => 'принял';

  @override
  String get koryAccPending => 'в ожидании';

  @override
  String get koryAccAdd => 'Добавить счёт или посредника';

  @override
  String get koryAccSingleTransfer => 'Один общий перевод вам';

  @override
  String get koryAccAddTitle => 'Счёт получения в Европе';

  @override
  String get koryAccMethod => 'Способ';

  @override
  String get koryAccIdWero => 'Номер или e-mail Wero';

  @override
  String get koryAccIdIban => 'IBAN';

  @override
  String get koryAccViaRelay => 'Через посредника';

  @override
  String get koryAccRelayHint =>
      'Посредник собирает платежи из Европы и отправляет вам один перевод. Он должен согласиться.';

  @override
  String get koryAccChooseRelay => 'Выбрать посредника';

  @override
  String get koryAccSave => 'Добавить';

  @override
  String get koryAccRemove => 'Удалить этот счёт';

  @override
  String get koryAccInvalid => 'Неверный счёт: проверьте введённые данные.';

  @override
  String koryAccRelayInvite(String name) {
    return '$name предлагает вам стать посредником в Европе: вы собираете платежи и отправляете сборщику один перевод.';
  }

  @override
  String get koryAccAccept => 'Принять';

  @override
  String get koryAccDecline => 'Отклонить';

  @override
  String get koryAccRelayRole => 'Посредник';

  @override
  String get koryAccCopyIban => 'Скопировать IBAN';

  @override
  String get koryHomeReassure =>
      'Pokou никогда не прикасается к деньгам: каждый платит со своего Mobile Money.';

  @override
  String get koryHomeCreateSection => 'Создать';

  @override
  String get koryTileCagnotteHint => 'Каждый даёт, сколько хочет';

  @override
  String get koryTileCotisationHint => 'Одна и та же сумма к каждому сроку';

  @override
  String get koryTileTontineHint => 'Каждый получает по очереди';

  @override
  String get koryTileNoFees => 'Без комиссий';

  @override
  String get koryTilePlusTag => 'Kory Plus';

  @override
  String get callsNewCall => 'Новый звонок';

  @override
  String get callsNewCallAudio => 'Аудио';

  @override
  String get callsNewCallHint =>
      'Выбери одного человека или нескольких для группового звонка.';

  @override
  String get callsNewCallStart => 'Позвонить';

  @override
  String callsNewCallStartGroup(int count) {
    return 'Позвонить ($count)';
  }

  @override
  String get callsUnknownCut => 'Неизвестный, звонок заглушён';

  @override
  String get callsUnknownNote =>
      'Заглушённые звонки от неизвестных остаются в списке. Можно перезвонить или заблокировать.';

  @override
  String get callsVideoIncoming => 'Входящее видео';

  @override
  String get callsVideoOutgoing => 'Исходящее видео';

  @override
  String get composerAddText => 'Добавить текст';

  @override
  String get composerTextHint => 'Напиши текст';

  @override
  String get composerTextDone => 'Готово';

  @override
  String get composerAddPhoto => 'Добавить фото';

  @override
  String get composerRemovePhoto => 'Убрать это фото';

  @override
  String composerPhotoN(int number) {
    return 'Фото $number';
  }

  @override
  String get composerHd => 'HD';

  @override
  String get composerHdNote =>
      'Фото сжимаются для экономии трафика. «HD» отправляет оригинальное качество.';

  @override
  String get composerHdOnNote => 'Оригинальное качество: фото будут тяжелее.';

  @override
  String composerSendPhotos(int count) {
    return 'Отправить фото: $count';
  }

  @override
  String get proofCardActive => 'Режим доказательства включён';

  @override
  String proofCardBody(String who, String date) {
    return 'Включил(а) $who, $date. В личном чате отключить может только тот, кто включил.';
  }

  @override
  String get proofExportSubtitle => 'С датой, с пометкой удалённых сообщений';

  @override
  String get proofChip => 'Режим доказательства';

  @override
  String get securityCodeTitle => 'Проверка кода безопасности';

  @override
  String get securityCodeUnavailable =>
      'Не удаётся вычислить код. Проверь соединение.';

  @override
  String securityCodeNoKeys(String name) {
    return 'У $name пока нет ключа шифрования: сравнивать нечего.';
  }

  @override
  String securityCodeBody(String name) {
    return 'Сравни этот код с кодом у $name — лично или другим способом. Если они совпадают, ваш чат защищён сквозным шифрованием, посторонних нет.';
  }

  @override
  String get securityCodeCopied => 'Код скопирован';

  @override
  String get securityCodeCopy => 'Скопировать код';

  @override
  String get securityCodeEncryption => 'Шифрование';

  @override
  String get securityCodeEncryptionSub =>
      'Сообщения и звонки защищены сквозным шифрованием. Проверить код безопасности.';

  @override
  String get voiceSpeedLabel => 'Скорость воспроизведения';

  @override
  String get messageDeletedGeneric => 'Это сообщение удалено';

  @override
  String get messageDeletedByYou => 'Ты удалил(а) это сообщение';

  @override
  String get statusForwardUnavailable => 'Этот статус нельзя переслать.';

  @override
  String get statusSearchTooltip => 'Найти статус';

  @override
  String get statusSearchNone => 'Нет статусов, подходящих под запрос.';

  @override
  String get actionClear => 'Очистить';

  @override
  String comAnnouncementsHeader(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count участников',
      few: '$count участника',
      one: '$count участник',
    );
    return '$name · $_temp0';
  }

  @override
  String comAnnouncementReach(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'все $count участников',
      few: '$count участника',
      one: '$count участник',
    );
    return 'Ваше объявление получат $_temp0';
  }

  @override
  String get comAnnouncementsSystemNote =>
      'Здесь пишут только администраторы. Участники реагируют или отвечают автору объявления лично.';

  @override
  String get comJoinedGroupNote => 'Вы вступили в группу из сообщества.';

  @override
  String get comReplyPrivately => 'Ответить лично';

  @override
  String get comAdminTag => 'админ';

  @override
  String get captureBlockedTitle => 'Снимок экрана заблокирован';

  @override
  String get captureBlockedNote =>
      'Статусы защищены ради конфиденциальности их автора. Снимок экрана получается чёрным.';

  @override
  String get captureBlockedProfile =>
      'Фото профиля защищены. Снимок экрана получается чёрным.';

  @override
  String get statusMediaToolsHint =>
      'Карандаш: меняет цвет фото или видео. Текст: пишите поверх. Музыка: выберите фрагмент.';

  @override
  String annSoldDiscussionExcerpt(String date, String extrait) {
    return 'Чат от $date · «$extrait»';
  }

  @override
  String assimeReviewsSubPro(int count) {
    return 'Продавец Pro · оценено продаж: $count';
  }

  @override
  String assimeReviewsSubPrivate(int count) {
    return 'Частное лицо · оценено продаж: $count';
  }

  @override
  String get assimeNegotiableCheck => 'Цена договорная';

  @override
  String get assimeAlertsDaily =>
      'Оповещение присылает не более одного уведомления в день.';

  @override
  String get honamPPhotoSharp => 'Чёткое фото';

  @override
  String get honamPPhotoBlurry => 'Фото размыто';

  @override
  String get honamPPhotoBlurryHelp =>
      'Аптека может не разобрать текст. Переснимите: рецепт ровно и при хорошем освещении.';

  @override
  String offiProposedAttachedHintSec(int seconds) {
    return 'Они видят её на $seconds с раньше остальных';
  }

  @override
  String officineDispatchNoAnswerSec(String name, int seconds) {
    return '$name не ответил за $seconds с';
  }

  @override
  String officineDispatchNoAnswerManySec(int count, int seconds) {
    return 'Постоянные курьеры ($count) не ответили за $seconds с';
  }

  @override
  String offiInviteYourCouriersBodySec(int seconds) {
    return 'Ваши заказы сначала предлагаются им в течение $seconds с, прежде чем другим курьерам района. Они вправе брать заказы других аптек. Они должны быть проверенными курьерами Pokou.';
  }

  @override
  String get courierPacksOutside =>
      'Членство и пакеты оплачиваются вне приложения. Здесь вы видите своё членство, пакет и оставшиеся поездки.';

  @override
  String get courierMembershipOn => 'Активно';

  @override
  String get courierMembershipOff => 'Ещё не активно';

  @override
  String get courierCurrentPackLine => 'Текущий пакет';

  @override
  String get courierNoPack => 'Нет';

  @override
  String get courierRidesLeftLine => 'Осталось поездок';

  @override
  String get courierPacksTitle => 'Пакеты';

  @override
  String get courierCurrentPack => 'Текущий';

  @override
  String courierPackExhaustedOutside(String gain) {
    return 'За эту поездку вы получите $gain. Когда вы продлите пакет вне приложения, вы снова сможете принимать поездки.';
  }

  @override
  String get offiInvoiceBySales =>
      'Подписку и кредит вам выставляет коммерческий представитель Pokou: вы получаете счёт. В приложении ничего не оплачивается.';

  @override
  String get officineRegPerYear => 'в год';

  @override
  String get offiInvoiceBySalesShort =>
      'Счёт присылает ваш представитель Pokou';

  @override
  String get courierLicenceQuestion => 'У вас есть водительские права?';

  @override
  String get courierLicenceA => 'Права A · мотоцикл';

  @override
  String get courierLicenceB => 'Права B · автомобиль';

  @override
  String get courierNoLicence => 'У меня нет прав';

  @override
  String get courierTransportCarTitle => 'Автомобиль';

  @override
  String get courierLicenceARequired => 'нужны права A';

  @override
  String get courierLicenceBRequired => 'нужны права B';

  @override
  String get courierTransportNote2 =>
      'Права проверяются на следующем шаге вместе с удостоверением личности. Предлагаемые заказы зависят от вашего транспорта. Режим курьера недоступен до 18 лет.';

  @override
  String courierLicenceShot(String licence) {
    return 'Сфотографируйте права $licence';
  }

  @override
  String courierLicenceShotHint(String licence) {
    return 'Лицевая сторона, категория $licence видна';
  }

  @override
  String get courierNoLicenceTitle => 'Без прав';

  @override
  String get courierNoLicenceLead =>
      'Чтобы возить на мотоцикле или автомобиле, нужны соответствующие права: A для мотоцикла, B для автомобиля. Вот почему исключений нет.';

  @override
  String get courierNoLicenceLawTitle => 'Это закон';

  @override
  String get courierNoLicenceLawBody =>
      'И в Того, и в Кот-д’Ивуаре управлять мотоциклом или автомобилем без прав запрещено. Мотоцикл могут изъять.';

  @override
  String get courierNoLicenceInsTitle => 'Ваша страховка';

  @override
  String get courierNoLicenceInsBody =>
      'Без прав страховая компания может предъявить вам иск после аварии: ущерб придётся оплачивать самому.';

  @override
  String get courierNoLicenceWaitTitle => 'Те, кто вас ждёт';

  @override
  String get courierNoLicenceWaitBody =>
      'Пациенты ждут лекарства, клиенты — посылки. Каждая доставка должна пройти безопасно — для них и для вас.';

  @override
  String get courierNoLicenceNow => 'Вы можете возить прямо сейчас';

  @override
  String get courierNoLicenceLater =>
      'Когда получите права, добавьте их в профиль курьера: после проверки вы будете получать и заказы на мотоцикле или автомобиле.';

  @override
  String get courierNoLicenceGo => 'Возить на велосипеде или пешком';

  @override
  String get courierHaveLicence => 'У меня есть права';

  @override
  String courierPackOffered(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count бесплатных поездок',
      many: '$count бесплатных поездок',
      few: '$count бесплатные поездки',
      one: '$count бесплатная поездка',
    );
    return '$_temp0';
  }

  @override
  String get courierPackExactTen => 'Точная цена 10 % поездок';

  @override
  String get courierCarryNote =>
      'Если Honam не предложит вам достаточно заказов, остаток кредита переходит на следующий месяц, а Honam дарит вам месяц Win Pokou. Если вы откажетесь от 3 предложенных заказов, кредит всё равно переносится, но членство за месяц нужно оплатить.';

  @override
  String courierPackSpentSubtitle(String month) {
    return 'Win Pokou · $month';
  }

  @override
  String courierPackSpentBody(int done, String amount) {
    return '$done заказов из $done выполнено в этом месяце, заработано $amount. Новые заказы придут, как только пакет будет активен.';
  }

  @override
  String courierPackSpentNote(String month) {
    return 'Ваше членство Win Pokou за $month активно. Текущий заказ никогда не прерывается.';
  }

  @override
  String get courierPackSpentCardSub =>
      'Новые заказы придут, как только пакет будет активен';

  @override
  String get honamMyPosition => 'Моё местоположение';

  @override
  String get honamAnotherAddress => 'Другой адрес';

  @override
  String get honamSortedFromPosition => 'Отсортированы по расстоянию от вас';

  @override
  String get honamNearAddress => 'Аптеки рядом с этим адресом';

  @override
  String get honamSearchAction => 'Искать';

  @override
  String get honamRelativeHint =>
      'Для близкого в другом городе или другой стране.';

  @override
  String get honamPlaceTitle => 'Адрес или район вашего близкого';

  @override
  String get honamPlaceHint => 'Район, город или страна';

  @override
  String get honamPlaceNone => 'Ничего не найдено';

  @override
  String get honamChange => 'Изменить';

  @override
  String get honamSearchTitle => 'Найти аптеку';

  @override
  String get honamSearchSub => 'Ручной поиск, если нет препарата';

  @override
  String get honamSearchHint => 'Аптека или район';

  @override
  String get honamFilterNearest => 'Ближайшие';

  @override
  String get honamFilterOnDuty => 'Дежурные';

  @override
  String honamSearchAround(String place) {
    return 'Вокруг: $place, от ближайшей к дальней';
  }

  @override
  String get honamSearchStockNote =>
      'Honam не знает наличия: аптека подтвердит его в своём предложении. Будет отправлено то же фото рецепта.';

  @override
  String get honamSearchNone => 'Аптеки не найдены';

  @override
  String get honamPMissingElse => 'Искать препарат в другом месте';

  @override
  String honamPMissingElseBody(String amount) {
    return 'Вы получаете остальное, аптека возвращает вам $amount. Honam откроет поиск ближайших аптек, где он есть.';
  }

  @override
  String get hnxEmergencyScreenTitle => 'Экстренные службы';

  @override
  String get hnxEmergencyScreenSub => 'Номера экстренных служб страны';

  @override
  String get hnxEmergencyFootnote =>
      'Номера зависят от страны, где вы находитесь. Например, в Кот-д’Ивуаре: полиция 170, пожарные 180, скорая 185.';

  @override
  String get honamAbroadLink => 'Платите из-за границы?';

  @override
  String get honamAbroadLinkSub => 'Через сервис переводов на Mobile Money';

  @override
  String get honamAbroadTitle => 'Оплата из-за границы';

  @override
  String honamAbroadCurrency(String dial) {
    return 'Ваша валюта · по номеру $dial';
  }

  @override
  String get honamAbroadAmount => 'Сумма, которую должна получить аптека';

  @override
  String honamAbroadRate(String amount) {
    return '≈ $amount · фиксированный курс: 1 € = 655,957 FCFA · без комиссий';
  }

  @override
  String get honamAbroadStep1 => 'Откройте приложение для переводов';

  @override
  String get honamAbroadStep1Sub =>
      'Сервис с выплатой на Mobile Money в Того или приложение вашего Mobile Money';

  @override
  String get honamAbroadStep2 => 'Отправьте аптеке';

  @override
  String honamAbroadStep2Sub(String wallet, String amount) {
    return '$wallet, к получению $amount';
  }

  @override
  String get honamAbroadStep3 => 'Укажите референс';

  @override
  String honamAbroadStep3Sub(String reference) {
    return '$reference, затем вернитесь сюда';
  }

  @override
  String get honamAbroadStep3Empty =>
      'Из SMS-подтверждения, затем вернитесь сюда';

  @override
  String get honamAbroadNote =>
      'Pokou не переводит деньги. Аптека подтверждает получение суммы в FCFA и затем готовит заказ. Комиссии вашего сервиса — за ваш счёт.';

  @override
  String get honamAbroadSent => 'Я отправил(а) платёж';

  @override
  String get courierPackSpentTitle => 'Пакет исчерпан';

  @override
  String get assimeMessagesSubtitle => 'Ваши переписки по объявлениям';

  @override
  String assimeMessagesBuying(int count) {
    return 'Покупаю · $count';
  }

  @override
  String assimeMessagesSelling(int count) {
    return 'Продаю · $count';
  }

  @override
  String get assimeMessagesNote =>
      'Сообщения по объявлению остаются здесь, в Assimé: они не смешиваются с вашими чатами Pokou. Ваш номер никогда не показывается.';

  @override
  String get assimeMessagesSearchHint => 'Товар или человек';

  @override
  String get assimeMessagesNoMatch =>
      'Ни одна переписка не соответствует поиску.';

  @override
  String assimeCodeIntro(String seller) {
    return '$seller подтвердил(а) передачу товара. Вот ваш код подтверждения:';
  }

  @override
  String assimeCodeGive(String seller) {
    return 'Назовите его продавцу, только когда товар будет у вас в руках. Продавец закроет сделку, и вы сможете оценить $seller.';
  }

  @override
  String assimeRateInviteCode(String price, String seller) {
    return 'Сделка закрыта вашим кодом: вы купили этот товар за $price. Оцените $seller.';
  }

  @override
  String get assimeHandoverPick =>
      'Покупатель рядом с вами? Выберите его: он получит код подтверждения, который назовёт вам, чтобы закрыть сделку.';

  @override
  String assimeCloseWith(String product, String buyer) {
    return '$product · с $buyer';
  }

  @override
  String assimeCloseDelivered(String time) {
    return 'Заказ подтверждён и передан · $time';
  }

  @override
  String assimeCloseSent(String buyer) {
    return '$buyer только что получил(а) код подтверждения в вашем чате Assimé.';
  }

  @override
  String assimeCloseAsk(int digits, String buyer) {
    return 'Попросите у него код из $digits цифр и введите его: сделка закроется, и $buyer сможет вас оценить.';
  }

  @override
  String assimeCloseFinalPrice(String price) {
    return 'Итоговая цена: $price, её видите только вы и покупатель.';
  }

  @override
  String get assimeCloseSafety =>
      'Передавайте товар лично, в общественном месте. Pokou не принимает никаких платежей и никогда не спросит ваш секретный код Mobile Money.';

  @override
  String assimeCloseNoCode(String buyer) {
    return '$buyer не получил(а) код?';
  }

  @override
  String onbStepOf(String step, String total) {
    return 'Шаг $step из $total';
  }

  @override
  String get ageBirthTitle => 'Твоя дата рождения';

  @override
  String get ageBirthLabel => 'Твоя дата рождения';

  @override
  String get ageBirthHint => 'дд / мм / гггг';

  @override
  String get ageBirthWhy =>
      'Pokou спрашивает дату рождения, чтобы подстроить приложение под твой возраст.';

  @override
  String get ageBirthPrivacy =>
      'Никто не увидит твою дату рождения. Исправить её можно только один раз.';

  @override
  String get ageBirthInvalid => 'Эта дата рождения недействительна.';

  @override
  String get ageBirthRequired => 'Укажи дату рождения, чтобы продолжить.';

  @override
  String get ageBirthLocked =>
      'Дату рождения можно исправить только один раз. Напиши в поддержку: там исправят её по документу, удостоверяющему личность.';

  @override
  String parTeenNoticeTitle(int age) {
    return 'Тебе $age';
  }

  @override
  String get parTeenNoticeBody =>
      'До 18 лет тебя в Pokou сопровождает родитель. Он вместе с тобой решает, кто может тебе писать и чем ты делишься. Он никогда не читает твои сообщения.';

  @override
  String get parContinueWithParent => 'Продолжить с родителем';

  @override
  String ageReservedTitle(String module) {
    return '$module откроется в 18 лет';
  }

  @override
  String get ageReservedKoryIntro =>
      'Копилки, взносы и тонтины связаны с деньгами: они доступны с 18 лет, как и Assimé, Honam и Pokou с подтверждением.';

  @override
  String ageReservedOtherIntro(String module) {
    return '$module доступен с 18 лет.';
  }

  @override
  String get ageReservedCanTeen =>
      'Уже сейчас ты можешь переписываться, звонить, делиться статусами и смотреть Griot.';

  @override
  String get ageReservedCanChild =>
      'Уже сейчас ты можешь переписываться и звонить тем, кого выбрал твой родитель.';

  @override
  String get ageReservedBack => 'Вернуться к чатам';

  @override
  String get ageReservedNote =>
      'Твоя дата рождения нигде не показывается. Ошибка? Напиши в поддержку: там исправят её по документу.';

  @override
  String get griotTitle => 'Griot';

  @override
  String get griotSubtitle => 'Наши истории на видео';

  @override
  String get griotHeroKicker => 'Сериалы Pokou';

  @override
  String get griotHeroTitle => 'Наши истории и наши обычаи — на видео';

  @override
  String get griotHeroBody => 'Для любого возраста.';

  @override
  String get griotAll => 'Все';

  @override
  String griotEpisodeOf(String series, int number) {
    return '$series · серия $number';
  }

  @override
  String griotMinutes(int minutes) {
    return '$minutes мин';
  }

  @override
  String get griotEmpty => 'Пока нет ни одной серии.';

  @override
  String get griotLoadFailed =>
      'Не удалось загрузить Griot. Попробуй ещё раз чуть позже.';

  @override
  String get griotHomeTitle => 'Griot · Сериалы Pokou';

  @override
  String griotNewEpisode(String series) {
    return 'Новая серия · $series';
  }

  @override
  String get griotPlayError => 'Не удаётся воспроизвести это видео.';

  @override
  String get griotWatchYoutube => 'Смотреть на YouTube';

  @override
  String get parPairingTitle => 'С родителем';

  @override
  String get parPairingStep => 'Регистрация · шаг 4 из 4';

  @override
  String get parPairingIntro =>
      'Покажи этот код родителю. Он отсканирует его своим телефоном.';

  @override
  String get parPairingValid => 'Действует 10 минут';

  @override
  String get parPairingExpired => 'Срок действия кода истёк';

  @override
  String get parPairingStep1 => 'Родитель открывает Pokou';

  @override
  String get parPairingStep1Sub =>
      'Ещё, затем Родительский контроль, затем Сопровождать ребёнка';

  @override
  String get parPairingStep2 => 'Он сканирует этот код';

  @override
  String get parPairingStep2Sub =>
      'Подтверждает, что он твой родитель и совершеннолетний';

  @override
  String get parPairingStep3 => 'Он выбирает PIN-код';

  @override
  String get parPairingStep3Sub => 'Этот код защищает твои настройки';

  @override
  String get parPairingScanned => 'Родитель отсканировал';

  @override
  String get parPairingNotYet =>
      'Родитель ещё не подтвердил. Попроси его отсканировать этот код.';

  @override
  String get parPairingNewCode => 'Показать новый код';

  @override
  String get parPairingInvite => 'У родителя нет Pokou: пригласить по SMS';

  @override
  String get parInviteSms =>
      'Я регистрируюсь в Pokou, и мне нужна твоя помощь, чтобы включить родительский контроль. Скачай Pokou: https://pokou.app';

  @override
  String get parMoreRow => 'Родительский контроль';

  @override
  String get parMoreRowSub => 'Сопровождать ребёнка';

  @override
  String get parHubTitle => 'Родительский контроль';

  @override
  String parHubSubtitle(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'детей под опекой: $count',
      one: '1 ребёнок под опекой',
    );
    return '$name · $_temp0';
  }

  @override
  String get parHubSubtitleNone => 'Нет детей под опекой';

  @override
  String get parHubEmpty =>
      'Сопровождай ребёнка младше 18 лет: ты решаешь, кто может ему писать и что он видит, и получаешь уведомления. Ты никогда не читаешь его сообщения.';

  @override
  String get parHubAdd => 'Сопровождать ребёнка';

  @override
  String get parHubPrivacy =>
      'Ты видишь, что меняется в его аккаунте, но никогда не видишь сообщения и звонки: они остаются зашифрованными end-to-end.';

  @override
  String parChildTitle(String name, int age) {
    return '$name · $age лет';
  }

  @override
  String parChildSince(String date) {
    return 'Контроль включён с $date · до 18 лет';
  }

  @override
  String parRequestTitle(String name) {
    return '$name просит твоего согласия';
  }

  @override
  String parRequestBody(String other) {
    return 'Получать сообщения от $other, которого нет в его контактах.';
  }

  @override
  String get parRequestRefuse => 'Отклонить';

  @override
  String get parRequestAccept => 'Принять с моим PIN';

  @override
  String get parAlerts => 'Уведомления';

  @override
  String get parAlertsNone => 'Пока ничего нового.';

  @override
  String parAlertContact(String name, String detail) {
    return '$name добавил(а) контакт: $detail';
  }

  @override
  String parAlertGroup(String name, String detail) {
    return '$name вступил(а) в группу «$detail»';
  }

  @override
  String parAlertName(String name, String detail) {
    return '$name сменил(а) имя: $detail';
  }

  @override
  String parAlertPhoto(String name) {
    return '$name сменил(а) фото';
  }

  @override
  String get parAlertKindContact => 'новый контакт';

  @override
  String get parAlertKindGroup => 'новая группа';

  @override
  String get parAlertKindProfile => 'профиль';

  @override
  String get parScanTitle => 'Сопровождать ребёнка';

  @override
  String get parScanSubtitle => 'Родительский контроль';

  @override
  String get parScanIntro => 'Отсканируй код на телефоне ребёнка.';

  @override
  String get parScanManual => 'Код не считывается?';

  @override
  String get parScanManualHint => 'Введи код';

  @override
  String get parScanNoCamera =>
      'Камера недоступна. Введи код с телефона ребёнка.';

  @override
  String parConfirmTitle(String name) {
    return 'Сопровождать: $name';
  }

  @override
  String parConfirmAsks(int age) {
    return '$age лет · просит тебя сопровождать его';
  }

  @override
  String get parConfirmParent => 'Я его родитель или законный представитель';

  @override
  String get parConfirmAdult => 'Мне больше 18 лет';

  @override
  String get parConfirmChecks =>
      'Подтверди, что ты его родитель (или законный представитель) и совершеннолетний.';

  @override
  String get parConfirmPinTitle => 'Твой родительский PIN-код';

  @override
  String get parPinLabel => 'PIN-код (6 цифр)';

  @override
  String get parPinAgain => 'Подтверди PIN-код';

  @override
  String parConfirmPinHelp(String name) {
    return 'Он защищает настройки $name. Чтобы ослабить настройку, понадобится этот код; ужесточить её $name может и сам.';
  }

  @override
  String get parPinSix => 'PIN-код состоит из 6 цифр.';

  @override
  String get parPinMismatch => 'Два PIN-кода не совпадают.';

  @override
  String get parPinWrong => 'Неверный родительский PIN-код.';

  @override
  String get parPinLocked =>
      'Слишком много попыток. Попробуй снова через несколько минут.';

  @override
  String get parParentMustBeAdult => 'Родителю должно быть не менее 18 лет.';

  @override
  String parSettingsTitle(String name) {
    return 'Настройки: $name';
  }

  @override
  String get parSettingsProtected => 'Защищены твоим PIN-кодом';

  @override
  String get parWho => 'Кто может писать и звонить';

  @override
  String get parWhoContacts => 'Его контакты';

  @override
  String get parWhoContactsSub => 'Остальные ждут твоего согласия';

  @override
  String get parWhoApproved => 'Только контакты, которые я одобрю';

  @override
  String get parPrivacy => 'Конфиденциальность';

  @override
  String get parGroups => 'Группы';

  @override
  String get parGroupsSub => 'Добавлять его могут только контакты';

  @override
  String get parProfile => 'Фото, статусы и «был(а) в сети»';

  @override
  String get parProfileSub => 'Видны его контактам';

  @override
  String get parServices => 'Сервисы';

  @override
  String get parStatuses => 'Статусы';

  @override
  String get parGriot => 'Griot, наши истории на видео';

  @override
  String get parBaba => 'Baba, контент для молодых';

  @override
  String get parClosedNote =>
      'Kory, Assimé, Honam и Pokou с подтверждением закрыты до 18 лет.';

  @override
  String get parChildRule =>
      'До 13 лет аккаунтом управляет родитель: только сообщения и звонки, с теми контактами, которых ты одобришь. Kory, Assimé, Honam и Pokou с подтверждением закрыты до 18 лет.';

  @override
  String get parActivate => 'Включить родительский контроль';

  @override
  String get parUnlinkTitle => 'Прекратить сопровождение';

  @override
  String get parUnlinkBody =>
      'Аккаунт ребёнка останется закрытым, пока родитель снова не возьмёт контроль (или до 18 лет).';

  @override
  String get parUnlinkConfirm => 'Прекратить';

  @override
  String parPlusBanner(String parent) {
    return 'Родительский контроль · с $parent';
  }

  @override
  String get parPlusBannerSub => 'Твои сообщения остаются личными';

  @override
  String get parPlusBannerNone => 'Родительский контроль';

  @override
  String get parPlusBannerNoneSub =>
      'Тебя должен сопровождать родитель: покажи свой код';

  @override
  String get parServicesOpenAt18 =>
      'Kory, Honam, Assimé и другие сервисы откроются в 18 лет.';

  @override
  String get parNoParentTitle => 'Тебя должен сопровождать родитель';

  @override
  String get parNoParentBody =>
      'Покажи свой код: сообщения и звонки откроются, когда он его отсканирует.';

  @override
  String parManagedBy(String parent) {
    return 'Аккаунтом управляет $parent';
  }

  @override
  String get parManagedBody =>
      'Писать и звонить тебе могут только контакты, выбранные родителем.';

  @override
  String get parManagedFooter =>
      'До 13 лет нет статусов и других сервисов. Griot есть на твоём главном экране, если родитель разрешит. Кто-то новый хочет тебе написать? Запрос уйдёт родителю: он примет или откажет.';

  @override
  String get parPendingTitle => 'Сообщение ожидает';

  @override
  String parPendingTile(String other) {
    return '$other пытался(ась) тебе написать';
  }

  @override
  String get parPendingBody =>
      'Этот человек пытался тебе написать. Вы с родителем решили, кто может это делать: он сможет писать тебе, если родитель согласится.';

  @override
  String get parRequestScreenTitle => 'Запрос на сообщение';

  @override
  String get parRequestUnknown => 'Неизвестный номер';

  @override
  String get parRequestNotContact => 'нет в твоих контактах';

  @override
  String get parAskParent => 'Спросить у родителя';

  @override
  String get parAskParentSent => 'Запрос отправлен родителю.';

  @override
  String get parBlockReport => 'Заблокировать и пожаловаться';

  @override
  String get parRequestAdvice =>
      'Если кто-то вызывает у тебя неловкость, заблокируй его и расскажи родителю или взрослому, которому доверяешь.';

  @override
  String get parMineTitle => 'Мой родительский контроль';

  @override
  String get parMineIntro =>
      'Родитель настраивает твой аккаунт. Он видит, что меняется (новый контакт, группа, имя, фото), но никогда не видит твои сообщения.';

  @override
  String get parMineLoosen =>
      'Ты можешь сам закрыть настройку. Чтобы открыть её снова, родитель должен ввести свой PIN-код.';

  @override
  String get proofKeptLead => 'Удалённое сообщение, остаётся видимым:';

  @override
  String proofDeletedByAuthorAt(String time) {
    return 'Удалено автором в $time';
  }

  @override
  String proofReadySubtitlePages(String name, String pages, String size) {
    return '$name · стр.: $pages · $size КБ';
  }

  @override
  String get proRecentStatus => 'Недавний статус';

  @override
  String welcomeBackBadgeActive(String badge) {
    return 'значок «$badge» активен';
  }

  @override
  String get badgeCertifiedLabel => 'Pokou сертифицирован';

  @override
  String get certPitchIdentity =>
      'Ваша подтверждённая личность и след того, что вам пишут.';

  @override
  String get certAdvIdentityTitle => 'Подтверждённая личность';

  @override
  String get certAdvIdentityBody =>
      'Pokou проверяет ваш документ. Затем вы показываете проверенное имя или псевдоним со значком.';

  @override
  String get certOfferFooter =>
      'Пробный период начинается с проверки документа. Значок появляется, когда подписка активна.';

  @override
  String get certOfferFooterIos =>
      'После проверки документа вы подтверждаете пробный период в App Store. Отмена в настройках iPhone, не позднее чем за 24 ч до конца периода.';

  @override
  String get certAfterTrial => 'После пробного месяца';

  @override
  String certPricePerMonth(String price) {
    return '$price в месяц';
  }

  @override
  String certPricePerYear(String price) {
    return '$price в год';
  }

  @override
  String certSubscribeIos(String price) {
    return 'Подписаться · $price';
  }

  @override
  String get certRestorePurchases => 'Восстановить покупки';

  @override
  String get certPurchaseFailed => 'Покупка не удалась.';

  @override
  String get certPurchasePending => 'Покупка ожидает одобрения.';

  @override
  String get certStoreUnavailable => 'App Store сейчас недоступен.';

  @override
  String get certIdTitle => 'Подтвердить личность';

  @override
  String get certIdSubtitle => 'Pokou сертифицирован · до пробного периода';

  @override
  String get certIdIntro =>
      'Выберите документ и сфотографируйте его. Селфи не нужно: достаточно документа.';

  @override
  String get certIdCni => 'ID-карта';

  @override
  String get certIdPassport => 'Паспорт';

  @override
  String get certIdVoter => 'Карта избирателя';

  @override
  String get certIdFrontAdd => 'Сфотографировать лицевую сторону';

  @override
  String get certIdFrontDone => 'Лицевая сторона · читается';

  @override
  String get certIdBackAdd => 'Сфотографировать оборот';

  @override
  String get certIdBackDone => 'Оборот · читается';

  @override
  String get certIdNameLabel => 'Имя, прочитанное в документе';

  @override
  String get certIdNameHint =>
      'Ошибка распознавания? Переснимите лицевую сторону.';

  @override
  String get certIdConsent =>
      'Я согласен(на), чтобы Pokou проверил(а) мой документ для подтверждения личности.';

  @override
  String get certIdPrivacy =>
      'Документ нужен только для этой проверки. Он зашифрован и удаляется через 30 дней после решения; Pokou хранит только проверенное имя и дату.';

  @override
  String get certIdSend => 'Отправить документ';

  @override
  String get certIdPendingTitle => 'Идёт проверка';

  @override
  String certIdPendingBody(String hours) {
    return 'Поддержка проверит документ в течение $hours ч. Вы получите уведомление о решении, и тогда начнётся пробный месяц.';
  }

  @override
  String get certIdRejectedTitle => 'Документ нужно отправить заново';

  @override
  String certIdRejectedBody(String note) {
    return 'Не удалось проверить документ: «$note».';
  }

  @override
  String get certIdResend => 'Отправить другой документ';

  @override
  String get certIdChoose => 'Сделать фото';

  @override
  String get certIdFromGallery => 'Выбрать из галереи';

  @override
  String get certDisplayTitle => 'Проверенное имя или псевдоним';

  @override
  String get certDisplaySubtitle => 'Pokou сертифицирован · что видят другие';

  @override
  String certIdVerifiedLine(String name) {
    return 'Личность подтверждена: $name';
  }

  @override
  String get certDisplayWho => 'Что видят ваши контакты и группы';

  @override
  String get certDisplayName => 'Моё проверенное имя';

  @override
  String get certDisplayNameSub => 'Ваше имя, как в документе';

  @override
  String get certDisplayPseudo => 'Мой псевдоним';

  @override
  String certDisplayPseudoSub(String name) {
    return '$name · можно изменить в профиле';
  }

  @override
  String get certDisplayNote =>
      'С псевдонимом все знают, что личность подтверждена, но не видят имени. Экспорт режима доказательств всегда содержит проверенное имя. С Pro остаются коммерческое название и «Управляет».';

  @override
  String get certDisplayShownLabel => 'Отображается';

  @override
  String get certDisplayShownName => 'Подтверждённое имя';

  @override
  String get certDisplayShownPseudo => 'Личность подтверждена';

  @override
  String get certDisplayRow => 'Проверенное имя или псевдоним';

  @override
  String get certDisplayRowSub => 'Выберите, что видят другие';

  @override
  String get certBadgeActiveBodyId =>
      'Ваши контакты видят значок подтверждённой личности.';

  @override
  String get certIdentityVerifiedSub => 'Личность подтверждена · документ';

  @override
  String get certActiveUntilLabel => 'Активно до';

  @override
  String get certPauseRow => 'Приостановить сертификацию';

  @override
  String certPauseRowSub(String date) {
    return 'Можно возобновить до $date';
  }

  @override
  String get certPauseAppbar => 'Приостановить';

  @override
  String get certPauseHeading => 'Приостановить сертификацию?';

  @override
  String get certPauseSub =>
      'Вы можете возобновить её в любой момент до конца подписки.';

  @override
  String get certPauseDuring => 'Во время паузы скрыто';

  @override
  String get certPauseHideBadge => 'Ваш значок подтверждённой личности';

  @override
  String get certPauseHideProof =>
      'Режим доказательств для новых сообщений и экспорт с датами';

  @override
  String certPauseWarn(String date) {
    return 'Пауза не продлевает подписку: она заканчивается $date, на паузе или нет.';
  }

  @override
  String get certPauseAction => 'Приостановить';

  @override
  String get certHeldAppbarSub => 'На паузе';

  @override
  String get certHeldTitle => 'Ваша сертификация на паузе';

  @override
  String certHeldSince(String date) {
    return 'С $date. Ваши контакты больше не видят значок.';
  }

  @override
  String get certHeldUntil => 'Подписка до';

  @override
  String get certHeldReactivable => 'Можно возобновить ещё';

  @override
  String certHeldDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days дня',
      many: '$days дней',
      few: '$days дня',
      one: '1 день',
      zero: 'меньше дня',
    );
    return '$_temp0';
  }

  @override
  String get certHeldPausedLabel => 'На паузе';

  @override
  String certHeldNote(String date) {
    return 'После $date пауза заканчивается вместе с подпиской. Pokou сертифицирован Pro приостанавливается так же: значок и профиль Pro скрыты.';
  }

  @override
  String get certHeldResume => 'Возобновить сертификацию';

  @override
  String get certStoppedTitle => 'Значок остановлен';

  @override
  String certStoppedBody(String due, String since, String days) {
    return 'Подписка не была продлена $due. Значок скрыт с $since, после $days дней отсрочки.';
  }

  @override
  String get certStoppedStopped => 'Что остановлено';

  @override
  String get certStoppedBadge => 'Значок подтверждённой личности';

  @override
  String get certStoppedNote =>
      'Значок снова появится, как только подписка будет продлена.';

  @override
  String get certUnderstood => 'Понятно';

  @override
  String get certWithBadge => 'С вашим значком';

  @override
  String get certWithoutBadge => 'Без значка';

  @override
  String get certWithBadgeShown =>
      'Ваш значок отображается, имя подтверждено документом';

  @override
  String get certNoPurchaseHere => 'Подпиской управляют вне приложения.';

  @override
  String get proStepActivateTitle => 'Подписка активируется, значок появляется';

  @override
  String get proStepActivateBody => 'Ничего платить до проверки не нужно';

  @override
  String get proStepActivateBadge => 'Активация и значок Pro';

  @override
  String get proNameShownAfterActivation =>
      'Коммерческое название появится после активации';

  @override
  String get proReplacesCertifiedNoDouble =>
      'Значок Pokou сертифицирован заканчивается: его заменяет значок Pro, без двойной подписки.';

  @override
  String get proPendingKeepShort =>
      'Пока вы сохраняете значок Pokou сертифицирован, чаты и режим доказательств.';

  @override
  String get proofEphemeralStops =>
      'Исчезающие сообщения в этом чате прекращаются.';

  @override
  String get proofEphemeralStopsGroup =>
      'Исчезающие сообщения в этой группе прекращаются.';

  @override
  String get certIdCniLong => 'Удостоверение личности';

  @override
  String certIdVerifiedOn(String document, String date) {
    return '$document · $date';
  }

  @override
  String get hnxEmergencyMore => 'Другие номера страны';

  @override
  String get hnxEmergencyWarning =>
      'Pokou — не экстренная служба: звоните спасателям напрямую. Звонок идёт с вашего телефона, не через Pokou.';

  @override
  String get hnxEmergencyByPhone => 'По вашему номеру';

  @override
  String hnxEmergencyByPosition(String place) {
    return 'Определено по местоположению · $place';
  }

  @override
  String get hnxEmergencyChosen => 'Выбрано вами';

  @override
  String get hnxEmergencyPickCountry => 'Выберите страну';

  @override
  String get honamCurrencyEur => 'Евро';

  @override
  String get honamCurrencyXof => 'Франк КФА';

  @override
  String get honamPlaceSearching => 'Поиск места…';

  @override
  String courierEarnRange(String min, String max) {
    return 'от $min до $max';
  }

  @override
  String get courierEarnCaption =>
      'за поездку в зависимости от расстояния, на ваш счёт Mobile Money, когда хотите, рядом с домом';

  @override
  String get courierOffered => 'В подарок';

  @override
  String offiPricePerMonth(String amount) {
    return '$amount в месяц';
  }

  @override
  String offiPriceLaunchPerMonth(String amount) {
    return '$amount в месяц · стартовое предложение';
  }

  @override
  String offiPriceWetriThen(int months, String amount) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: 'В течение $months месяца',
      many: 'В течение $months месяцев',
      few: 'В течение $months месяцев',
      one: 'В течение $months месяца',
    );
    return '$_temp0, затем $amount в месяц';
  }

  @override
  String offiPriceWetriThenFrom(int months, String amount, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: 'В течение $months месяца',
      many: 'В течение $months месяцев',
      few: 'В течение $months месяцев',
      one: 'В течение $months месяца',
    );
    return '$_temp0, затем $amount в месяц с $date';
  }

  @override
  String offiPriceWetriThenShort(int months, String amount) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: 'в течение $months месяца',
      many: 'в течение $months месяцев',
      few: 'в течение $months месяцев',
      one: 'в течение $months месяца',
    );
    return '$_temp0, затем $amount в месяц';
  }

  @override
  String offiPricePerYear(String amount) {
    return '$amount в год';
  }

  @override
  String offiPriceEpeThen(String amount, String after) {
    return '$amount за первые 12 месяцев, затем $after в год при продлении';
  }

  @override
  String offiPriceFirstYear(String amount) {
    return '$amount за первый год';
  }

  @override
  String offiPriceEpeThenShort(String after) {
    return 'за первые 12 месяцев, затем $after в год при продлении';
  }

  @override
  String get offiPriceLaunchNote =>
      'Стартовое предложение только для аптек, имеющих законное разрешение на работу, при первой подписке в течение 90 дней после официального запуска Honam. Никаких платежей в приложении: после проверки ваш менеджер по продажам пришлёт вам счёт.';

  @override
  String get deskNavCommunities => 'Сообщества';

  @override
  String get deskNavMedia => 'Медиа';

  @override
  String get deskNavStarred => 'Избранное';

  @override
  String get deskYourCommunities => 'Твои сообщества';

  @override
  String get deskYouMenu => 'Параметры аккаунта';

  @override
  String get deskMenuTheme => 'Тема';

  @override
  String get deskThemeSystem => 'Как на компьютере';

  @override
  String get deskThemeLight => 'Светлая';

  @override
  String get deskThemeDark => 'Тёмная';

  @override
  String get deskMenuShortcuts => 'Сочетания клавиш';

  @override
  String get deskMenuLogout => 'Выйти на этом компьютере';

  @override
  String get deskCollapseSidebar => 'Свернуть боковую панель';

  @override
  String get deskExpandSidebar => 'Развернуть боковую панель';

  @override
  String get deskNewChat => 'Новый чат';

  @override
  String get deskChatsMenu => 'Другие параметры';

  @override
  String get deskSearchHint => 'Спросить Бабу или найти';

  @override
  String deskAskBaba(Object query) {
    return 'Спросить Бабу: «$query»';
  }

  @override
  String get deskFilterAll => 'Все';

  @override
  String get deskFilterUnread => 'Непрочитанные';

  @override
  String get deskFilterFavorites => 'Избранные';

  @override
  String get deskFilterGroups => 'Группы';

  @override
  String deskNoResults(Object query) {
    return 'Нет чатов по запросу «$query».';
  }

  @override
  String get deskChatsEmpty => 'Чатов пока нет.';

  @override
  String get deskChatsError => 'Не удалось загрузить чаты.';

  @override
  String get deskMissedVoiceCall => 'Пропущенный голосовой звонок';

  @override
  String get deskPinned => 'Закреплён';

  @override
  String get deskMuted => 'Без звука';

  @override
  String get deskChatOptions => 'Параметры чата';

  @override
  String get deskActionOpen => 'Открыть';

  @override
  String get deskActionPin => 'Закрепить';

  @override
  String get deskActionUnpin => 'Открепить';

  @override
  String get deskActionMarkRead => 'Отметить как прочитанный';

  @override
  String get deskActionMarkUnread => 'Отметить как непрочитанный';

  @override
  String get deskActionMute => 'Отключить звук';

  @override
  String get deskActionUnmute => 'Включить звук';

  @override
  String get deskActionFavorite => 'Добавить в избранные';

  @override
  String get deskActionUnfavorite => 'Убрать из избранных';

  @override
  String get deskActionArchive => 'Архивировать';

  @override
  String get deskEmptyTitle => 'Pokou для компьютера';

  @override
  String get deskEmptyBody =>
      'Отправляй и получай сообщения, не доставая телефон. Выбери чат слева, чтобы начать.';

  @override
  String get deskEncrypted =>
      'Твои личные сообщения защищены сквозным шифрованием';

  @override
  String get deskVoiceCall => 'Голосовой звонок';

  @override
  String get deskVideoCall => 'Видеозвонок';

  @override
  String get deskSearchInChat => 'Поиск в чате';

  @override
  String get deskChatMenu => 'Меню чата';

  @override
  String get deskCloseChat => 'Закрыть чат';

  @override
  String get deskComposerHint => 'Напиши сообщение';

  @override
  String get deskAttach => 'Прикрепить';

  @override
  String get deskEmoji => 'Эмодзи';

  @override
  String get deskVoiceNote => 'Голосовое сообщение';

  @override
  String get deskSend => 'Отправить';

  @override
  String get deskAttachPhoto => 'Фото и видео';

  @override
  String get deskAttachDocument => 'Документ';

  @override
  String get deskAttachContact => 'Контакт';

  @override
  String get deskAttachPoll => 'Опрос';

  @override
  String get deskMsgReply => 'Ответить';

  @override
  String get deskMsgCopy => 'Копировать';

  @override
  String get deskMsgReact => 'Отреагировать';

  @override
  String get deskMsgForward => 'Переслать';

  @override
  String get deskMsgStar => 'Отметить как важное';

  @override
  String get deskMsgMenu => 'Параметры сообщения';

  @override
  String get deskCopied => 'Скопировано';

  @override
  String deskReplyingTo(Object name) {
    return 'Ответ для $name';
  }

  @override
  String get deskYouLabel => 'Ты';

  @override
  String get deskDemoBadge => 'ДЕМО';

  @override
  String get deskDemoBanner =>
      'Демо-режим: вымышленные данные, ничего не отправляется.';

  @override
  String get deskNotInDemo => 'Недоступно в демо-режиме.';

  @override
  String get deskComingSoon => 'Скоро на компьютере.';

  @override
  String get deskSelectItem => 'Выбери элемент в списке.';

  @override
  String get deskMyStatus => 'Мой статус';

  @override
  String get deskStatusAdd => 'Нажми, чтобы добавить статус';

  @override
  String get deskStatusRecent => 'Недавние';

  @override
  String get deskStatusViewed => 'Просмотренные';

  @override
  String get deskStatusOpen => 'Выбери статус, чтобы посмотреть его здесь.';

  @override
  String get deskCallsRecent => 'Недавние';

  @override
  String get deskCallIncoming => 'Входящий';

  @override
  String get deskCallOutgoing => 'Исходящий';

  @override
  String get deskCallMissed => 'Пропущенный';

  @override
  String get deskCallsHint =>
      'Звонки с компьютера используют его микрофон и камеру.';

  @override
  String get deskMediaPhotos => 'Фото и видео';

  @override
  String get deskMediaDocs => 'Документы';

  @override
  String get deskMediaLinks => 'Ссылки';

  @override
  String deskCommunityGroups(int count) {
    return 'Групп: $count';
  }

  @override
  String get deskBabaIntro =>
      'Задай вопрос Бабе: пересказать чат, перевести, написать сообщение…';

  @override
  String get deskBabaHint => 'Спроси Бабу';

  @override
  String deskBabaDemoAnswer(Object query) {
    return 'Демо-ответ: на самом деле здесь Баба ответил бы на «$query».';
  }

  @override
  String get deskNewChatSearch => 'Найти контакт';

  @override
  String get deskShortcutSend => 'Отправить сообщение';

  @override
  String get deskShortcutNewline => 'Новая строка';

  @override
  String get deskShortcutSearch => 'Поиск';

  @override
  String get deskShortcutNewChat => 'Новый чат';

  @override
  String get deskShortcutClose => 'Закрыть';

  @override
  String get deskKeyEnter => 'Enter';

  @override
  String get deskKeyShift => 'Shift';

  @override
  String get deskKeyEscape => 'Esc';

  @override
  String get deskLinkTitle => 'Используй Pokou на компьютере';

  @override
  String get deskLinkStep1 => 'Открой Pokou на телефоне';

  @override
  String get deskLinkStep2 => 'Перейди в Настройки > Связанные устройства';

  @override
  String get deskLinkStep3 => 'Нажми «Привязать устройство»';

  @override
  String get deskLinkStep4 => 'Отсканируй этот код телефоном';

  @override
  String get deskLinkStayConnected => 'Оставаться в системе';

  @override
  String get deskLinkStayConnectedHint =>
      'Компьютер останется привязанным после закрытия приложения.';

  @override
  String get deskLinkHelp => 'Нужна помощь со входом?';

  @override
  String get deskLinkHelpBody =>
      'Код регулярно меняется. Телефон должен быть подключён к интернету. Отвязать этот компьютер можно в любой момент с телефона: Настройки > Связанные устройства.';

  @override
  String deskLinkRefreshIn(int seconds) {
    return 'Новый код через $seconds с';
  }

  @override
  String get deskLinkScanned => 'Код отсканирован';

  @override
  String get deskLinkAwaiting =>
      'Подтверди на телефоне, чтобы привязать этот компьютер.';

  @override
  String get deskLinkLinked => 'Привязано';

  @override
  String get deskLinkExpired => 'Срок действия кода истёк.';

  @override
  String get deskLinkReload => 'Нажми, чтобы обновить код';

  @override
  String get deskLinkUnavailableTitle => 'Скоро';

  @override
  String get deskLinkUnavailableBody =>
      'Привязка компьютера к аккаунту пока недоступна. Чтобы защитить твои зашифрованные сообщения, Pokou не выполняет вход здесь по SMS: иначе телефон больше не смог бы их прочитать.';

  @override
  String get deskLinkRejected => 'Привязка отклонена на телефоне.';

  @override
  String get deskLinkNetwork =>
      'Не удалось подключиться. Проверь подключение к интернету.';

  @override
  String get deskLinkFailed => 'Не удалось привязать.';

  @override
  String get deskLinkSimulateScan => 'Имитировать сканирование (разработка)';

  @override
  String get deskLinkOpenDemo => 'Открыть демо';

  @override
  String get deskLinkQrLabel => 'QR-код для привязки этого компьютера';

  @override
  String get linkedDevicesConnect => 'Привязать устройство';

  @override
  String get linkedDevicesIntro =>
      'Пользуйся Pokou на компьютере: открой там Pokou и отсканируй показанный код.';

  @override
  String get linkedDevicesComputers => 'Привязанные компьютеры';

  @override
  String get linkedDevicesNone => 'Нет привязанных компьютеров.';

  @override
  String get linkedDevicesNotReadyTitle => 'Пока недоступно';

  @override
  String get linkedDevicesNotReadyBody =>
      'Привязка компьютера скоро появится. А пока твои сообщения остаются зашифрованными и доступными на этом телефоне.';

  @override
  String get linkedDevicesPushRow => 'Устройства, получающие уведомления';

  @override
  String linkedDevicesLastActive(Object date) {
    return 'Активность: $date';
  }

  @override
  String get linkedDevicesUnlink => 'Отвязать';

  @override
  String get linkedDevicesUnlinkTitle => 'Отвязать это устройство?';

  @override
  String linkedDevicesUnlinkBody(Object device) {
    return 'Pokou закроется на «$device». Его можно снова привязать, отсканировав новый код.';
  }

  @override
  String get linkedDevicesUnlinkFailed => 'Не удалось отвязать это устройство.';

  @override
  String get linkedDevicesScanTitle => 'Сканировать код';

  @override
  String get linkedDevicesScanIntro =>
      'Наведи камеру на код на экране компьютера.';

  @override
  String get linkedDevicesScanNoCamera =>
      'Камера недоступна. Разреши доступ к камере в настройках телефона.';

  @override
  String get linkedDevicesNotAPokouCode => 'Это не код привязки Pokou.';

  @override
  String get linkedDevicesConfirmTitle => 'Привязать это устройство?';

  @override
  String linkedDevicesConfirmBody(Object device) {
    return '«$device» сможет читать и отправлять сообщения от твоего имени. Сканируй только код на ТВОЁМ компьютере.';
  }

  @override
  String get linkedDevicesConfirm => 'Привязать';

  @override
  String get linkedDevicesLinked => 'Устройство привязано.';

  @override
  String get linkedDevicesExpired =>
      'Срок действия кода истёк. Обнови его на компьютере.';

  @override
  String get linkedDevicesFailed => 'Не удалось привязать. Попробуй ещё раз.';

  @override
  String get linkedDevicesDevNote =>
      'Фиктивная служба привязки (разработка): на сервер ничего не отправляется.';

  @override
  String get deskLinkProvisioning => 'Привязка этого компьютера…';

  @override
  String deskLinkSyncing(int count) {
    return 'Получение сообщений: $count';
  }

  @override
  String get deskLinkPhoneTooOld =>
      'Обнови Pokou на телефоне, чтобы привязать этот компьютер.';

  @override
  String get deskLinkTooManyDevices =>
      'Слишком много привязанных устройств. Отвяжи одно с телефона.';

  @override
  String get deskLinkUnlinkedRevoked => 'Этот компьютер отвязан с телефона.';

  @override
  String get deskLinkUnlinkedInactive =>
      'Этот компьютер отвязан после долгого бездействия.';

  @override
  String get linkedDevicesNotPrimary =>
      'Привязать устройство можно только с основного телефона.';

  @override
  String get linkedDevicesTooMany =>
      'Слишком много привязанных устройств. Сначала отвяжи одно.';

  @override
  String get linkedDevicesMain => 'Основной телефон';

  @override
  String get foldEmptyTitle => 'Выберите чат';

  @override
  String get foldEmptyBody => 'Он откроется здесь, рядом со списком.';

  @override
  String get griotRewind => 'Назад на 10 секунд';

  @override
  String get griotForward => 'Вперёд на 10 секунд';

  @override
  String get griotPlay => 'Воспроизвести';

  @override
  String get griotPause => 'Пауза';

  @override
  String get watchTitle => 'Часы';

  @override
  String get watchConnected => 'Pokou установлен на ваших часах';

  @override
  String get watchNotInstalled =>
      'Установите Pokou на часы, чтобы пользоваться им';

  @override
  String get watchSectionContent => 'Содержимое';

  @override
  String get watchShowContent => 'Показывать текст сообщений на часах';

  @override
  String get watchShowContentNote =>
      'Если выключено, часы показывают только имена, время и непрочитанные. Отвечать по-прежнему можно.';

  @override
  String get watchSectionReplies => 'Быстрые ответы';

  @override
  String get watchRepliesNote =>
      'Предлагаются на часах и в кнопке «Ответить» уведомлений.';

  @override
  String get watchReplyAdd => 'Добавить ответ';

  @override
  String get watchReplyEdit => 'Изменить ответ';

  @override
  String get watchReplyHint => 'Ваш ответ';

  @override
  String get watchRepliesReset => 'Вернуть ответы Pokou';

  @override
  String get watchSectionData => 'Данные на часах';

  @override
  String get watchPurge => 'Стереть данные на часах';

  @override
  String get watchPurgeConfirm =>
      'Чаты на часах будут стерты. Они вернутся при следующей синхронизации.';

  @override
  String get watchPurgeDone => 'Данные на часах стерты';

  @override
  String get watchPrivacyNote =>
      'У часов нет ключей: телефон передаёт им уже расшифрованные сообщения по защищённому каналу часов. Они работают только рядом с телефоном. Сообщения хранятся на часах под защитой их блокировки, пока вы их не сотрёте.';

  @override
  String get watchReplyOnMyWay => 'Уже иду';

  @override
  String get watchReplyYes => 'Да';

  @override
  String get watchReplyNo => 'Нет';

  @override
  String get watchReplyLater => 'Отвечу позже';

  @override
  String get watchReplyThanks => 'Спасибо!';

  @override
  String get watchReplyCallMe => 'Позвони мне';

  @override
  String get watchMessageLocked => '🔒 Откройте сообщение на телефоне';

  @override
  String get watchViewOnce => '👁 Одноразовый просмотр';

  @override
  String watchRepliesMax(int count) {
    return 'Не более $count ответов';
  }

  @override
  String get shareInTitle => 'Отправить…';

  @override
  String get shareInMyStatus => 'Мой статус';

  @override
  String get shareInMyStatusSubtitle => 'Опубликовать в статусе на 24 ч';

  @override
  String get shareInGroups => 'Группы';

  @override
  String get shareInGroupsBlockedByParent =>
      'Группы отключены твоим родителем.';

  @override
  String get shareInContactNotToGroup =>
      'Карточку контакта нельзя отправить в группу: номер увидят все участники.';

  @override
  String get shareInChooseHint => 'Выбери до 5 чатов';

  @override
  String shareInSendTo(String names) {
    return 'Отправить: $names';
  }

  @override
  String shareInSentCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Отправлено в $count чата.',
      many: 'Отправлено в $count чатов.',
      few: 'Отправлено в $count чата.',
      one: 'Отправлено в $count чат.',
    );
    return '$_temp0';
  }

  @override
  String shareInPartial(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Не удалось отправить в $count чата.',
      many: 'Не удалось отправить в $count чатов.',
      few: 'Не удалось отправить в $count чата.',
      one: 'Не удалось отправить в $count чат.',
    );
    return '$_temp0';
  }

  @override
  String shareInTooLarge(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count файла больше 25 МБ и не будут отправлены.',
      many: '$count файлов больше 25 МБ и не будут отправлены.',
      few: '$count файла больше 25 МБ и не будут отправлены.',
      one: '$count файл больше 25 МБ и не будет отправлен.',
    );
    return '$_temp0';
  }

  @override
  String shareInTooMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Не больше 30 файлов: $count файла пропущено.',
      many: 'Не больше 30 файлов: $count файлов пропущено.',
      few: 'Не больше 30 файлов: $count файла пропущено.',
      one: 'Не больше 30 файлов: $count файл пропущен.',
    );
    return '$_temp0';
  }

  @override
  String get shareInTextTruncated =>
      'Текст был длиннее 4000 символов и сокращён.';

  @override
  String get shareInNothingToSend =>
      'Нечего отправить: все файлы больше 25 МБ.';

  @override
  String get shareInCaptionHint => 'Добавь подпись…';

  @override
  String get shareInMessageHint => 'Напиши сообщение…';

  @override
  String get shareInEncryptionBlocked =>
      'Для одного чата не удалось гарантировать сквозное шифрование — туда ничего не отправлено.';

  @override
  String shareInFilesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count файла',
      many: '$count файлов',
      few: '$count файла',
      one: '$count файл',
    );
    return '$_temp0';
  }

  @override
  String shareInContactCards(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count карточки контакта',
      many: '$count карточек контакта',
      few: '$count карточки контакта',
      one: '$count карточка контакта',
    );
    return '$_temp0';
  }

  @override
  String get shareInNoContactInCard =>
      'В этой карточке нет номера — нечего отправить.';

  @override
  String get shareInNoResults => 'Нет подходящих чатов.';

  @override
  String get griotSearchHint => 'Название, серия, язык…';

  @override
  String get griotResumeKicker => 'Продолжить';

  @override
  String griotRemainingMinSec(int minutes, int seconds) {
    return 'Осталось $minutes мин $seconds с';
  }

  @override
  String griotRemainingMin(int minutes) {
    return 'Осталось $minutes мин';
  }

  @override
  String get griotUpNext => 'Смотреть дальше';

  @override
  String get griotNewest => 'Новинки';

  @override
  String get griotMyList => 'Мой список';

  @override
  String get griotSend => 'Отправить';

  @override
  String get griotShare => 'Поделиться';

  @override
  String get griotNextEpisode => 'Следующая серия';

  @override
  String griotNextIn(int seconds) {
    return 'Через $seconds с';
  }

  @override
  String get griotCancel => 'Отмена';

  @override
  String get griotSameSeries => 'В этой же серии';

  @override
  String get griotSeeSeries => 'Открыть серию';

  @override
  String get griotSeen => 'Просмотрено';

  @override
  String griotEpisodeInProgress(String series, int number) {
    return '$series · серия $number · смотрю';
  }

  @override
  String griotEpisodesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count серии',
      many: '$count серий',
      few: '$count серии',
      one: '1 серия',
    );
    return '$_temp0';
  }

  @override
  String griotSeriesLabel(String episodes) {
    return 'Серия · $episodes';
  }

  @override
  String griotResumeEpisode(int number) {
    return 'Продолжить серию $number';
  }

  @override
  String griotStartEpisode(int number) {
    return 'Смотреть серию $number';
  }

  @override
  String get griotSeriesNote =>
      'По порядку серий воспроизведение переходит к следующей. «Просмотрено» и место остановки сохраняются в твоём аккаунте.';

  @override
  String get griotSortFilterTitle => 'Сортировка и фильтры';

  @override
  String get griotClear => 'Сбросить';

  @override
  String get griotSortBy => 'Сортировать';

  @override
  String get griotSortOrder => 'По порядку серий';

  @override
  String get griotSortRecent => 'Сначала новые';

  @override
  String get griotSortPopular => 'Самые популярные';

  @override
  String get griotSortShortest => 'Самые короткие';

  @override
  String get griotLanguage => 'Язык';

  @override
  String get griotAllLanguagesShort => 'Все';

  @override
  String get griotAllLanguages => 'Все языки';

  @override
  String get griotDuration => 'Длительность';

  @override
  String get griotDurationShort => 'Меньше 3 мин';

  @override
  String get griotDurationMedium => 'От 3 до 10 мин';

  @override
  String get griotDurationLong => 'Больше 10 мин';

  @override
  String griotShowEpisodes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Показать $count серии',
      many: 'Показать $count серий',
      few: 'Показать $count серии',
      one: 'Показать 1 серию',
      zero: 'Нет серий',
    );
    return '$_temp0';
  }

  @override
  String get griotFilter => 'Фильтр';

  @override
  String griotSearchSeries(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count сериала',
      many: '$count сериалов',
      few: '$count сериала',
      one: '1 сериал',
      zero: 'Нет серий',
    );
    return '$_temp0';
  }

  @override
  String griotSearchSummary(String series, String episodes) {
    return '$series и $episodes';
  }

  @override
  String get griotSearchNote =>
      'Поиск идёт по названиям, сериям, языкам и ключевым словам каждой серии.';

  @override
  String get griotSearchEmpty => 'Ничего не найдено.';

  @override
  String get griotSearchClear => 'Очистить поиск';

  @override
  String get griotAddedToList => 'Добавлено в мой список';

  @override
  String get griotRemovedFromList => 'Удалено из моего списка';

  @override
  String griotShareText(String title, String series) {
    return '«$title» · $series, в Griot — сериалах Pokou';
  }

  @override
  String get griotActionFailed => 'Сейчас не получается. Попробуй ещё раз.';

  @override
  String griotEpisodeNumber(int number) {
    return 'Серия $number';
  }

  @override
  String get griotOpenMyList => 'Открыть мой список';

  @override
  String get griotMyListEmpty =>
      'Твой список пуст. Нажми «Мой список» во время просмотра серии, чтобы добавить её.';

  @override
  String get medecinServiceName => 'Honam Врач';

  @override
  String get medecinHonamDoctors => 'Honam · врачи';

  @override
  String get medecinHomeTitle => 'Honam · Врачи';

  @override
  String get medecinBookTitle => 'Записаться на приём';

  @override
  String get medecinPrescription => 'Рецепт';

  @override
  String medecinHomeNext(String day, String time) {
    return 'Приём $day · $time';
  }

  @override
  String get medecinSearchHint => 'Врач, специальность или район';

  @override
  String get medecinAroundMe => 'Рядом со мной';

  @override
  String get medecinTapSlot => 'Нажми на время, чтобы записаться.';

  @override
  String get medecinNoDoctor => 'Здесь пока нет врачей.';

  @override
  String get medecinNoSlotSoon => 'Нет свободного времени в ближайшие 14 дней.';

  @override
  String get medecinNoSlotThatDay => 'В этот день нет свободного времени.';

  @override
  String medecinSlotsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'свободно: $count',
      zero: 'нет свободных мест',
    );
    return '$_temp0';
  }

  @override
  String medecinDistanceKm(String km) {
    return '$km км';
  }

  @override
  String get medecinLoadFailed => 'Не удалось загрузить. Проверь подключение.';

  @override
  String get medecinActionFailed => 'Не получилось. Попробуй ещё раз.';

  @override
  String get medecinSlotTaken => 'Это время уже занято. Выбери другое.';

  @override
  String get medecinTooLate => 'Менее чем за 2 часа до приёма звони в кабинет.';

  @override
  String medecinConsultationPaid(String price) {
    return 'Приём: $price, оплата в кабинете';
  }

  @override
  String get medecinOnlineClosed =>
      'Этот кабинет сейчас не принимает онлайн-записи. Позвони напрямую.';

  @override
  String get medecinMoveChoose => 'Выбери другое время';

  @override
  String get medecinMoveTitle => 'Перенести приём?';

  @override
  String medecinMoveBody(String when) {
    return 'Новое время: $when. Врач получит уведомление.';
  }

  @override
  String get medecinMoved => 'Приём перенесён. Врач уведомлён.';

  @override
  String get medecinConfirmTitle => 'Подтвердить';

  @override
  String get medecinConfirmButton => 'Подтвердить запись';

  @override
  String get medecinForWhom => 'Для кого?';

  @override
  String get medecinForMe => 'Для меня';

  @override
  String get medecinForRelative => 'Близкий человек';

  @override
  String get medecinRelativeName => 'Имя близкого человека';

  @override
  String get medecinRelativeNameNeeded => 'Напиши имя близкого человека.';

  @override
  String get medecinCabinetSees =>
      'Кабинет видит только твоё имя и номер. Напоминание накануне и за 2 часа. Никакой оплаты в Pokou: приём оплачивается в кабинете.';

  @override
  String get medecinConsentTitle => 'Твоё согласие перед записью';

  @override
  String get medecinConsentBody =>
      'Запись к врачу может раскрыть сведения о твоём здоровье. Pokou передаёт кабинету только то, что нужно для приёма: твоё имя (или имя близкого), номер, день и время. Никакой причины визита, никакой медкарты. Записи удаляются по истечении срока, указанного в политике конфиденциальности. Ты можешь отозвать согласие в любой момент; уже сделанные записи сохранятся.';

  @override
  String get medecinConsentAccept => 'Согласен(на) и записываюсь';

  @override
  String get medecinAppointmentTitle => 'Приём';

  @override
  String get medecinBooked => 'Запись подтверждена';

  @override
  String get medecinReminders => 'Напоминания';

  @override
  String get medecinRemindersWhen => 'Накануне и за 2 часа';

  @override
  String get medecinDirections => 'Маршрут';

  @override
  String get medecinChangeRule =>
      'Перенести или отменить можно не позже чем за 2 часа, в разделе «Мои записи».';

  @override
  String get medecinAddToCalendar => 'Добавить в календарь';

  @override
  String get medecinSeeMyAppointments => 'Мои записи';

  @override
  String medecinCalendarTitle(String doctor) {
    return 'Приём · $doctor';
  }

  @override
  String get medecinMyAppointments => 'Мои записи';

  @override
  String get medecinUpcoming => 'Предстоящие';

  @override
  String get medecinPast => 'Прошедшие';

  @override
  String get medecinNoUpcoming => 'Нет предстоящих записей.';

  @override
  String get medecinStatusBooked => 'Записан(а)';

  @override
  String get medecinStatusCancelledByYou => 'Отменено тобой';

  @override
  String get medecinStatusCancelledByPatient => 'Отменено пациентом';

  @override
  String get medecinStatusCancelledByCabinet => 'Отменено кабинетом';

  @override
  String get medecinStatusNoShow => 'Неявка';

  @override
  String medecinForName(String name) {
    return 'для $name';
  }

  @override
  String get medecinMove => 'Перенести';

  @override
  String get medecinCancelAction => 'Отменить';

  @override
  String get medecinKeep => 'Оставить';

  @override
  String get medecinCancelTitle => 'Отменить запись?';

  @override
  String get medecinCancelBody =>
      'Время снова станет свободным, врач получит уведомление.';

  @override
  String get medecinCancelled => 'Запись отменена.';

  @override
  String get medecinBookAgain => 'Записаться снова';

  @override
  String medecinInProgressTitle(String doctor) {
    return 'Врач · $doctor';
  }

  @override
  String get medecinTilePharmacy => 'Аптека';

  @override
  String get medecinTilePharmacySub => 'Отправить рецепт';

  @override
  String get medecinTileDoctor => 'Врач';

  @override
  String get medecinTileDoctorSub => 'Записаться на приём';

  @override
  String get medecinTileDelivery => 'Доставка';

  @override
  String get medecinTileDeliverySub => 'Доставить посылку';

  @override
  String get medecinAgendaToday => 'Моё расписание · сегодня';

  @override
  String get medecinOpen => 'Открыть';

  @override
  String get medecinNoNextToday => 'Сегодня записей больше нет';

  @override
  String medecinNextAt(String time, String name) {
    return 'Следующий: $time · $name';
  }

  @override
  String get medecinPatient => 'Пациент';

  @override
  String get medecinLoading => 'Загрузка…';

  @override
  String medecinAppointmentsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'записей: $count',
    );
    return '$_temp0';
  }

  @override
  String medecinFreeSlotsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'свободно: $count',
    );
    return '$_temp0';
  }

  @override
  String medecinNewOnlineCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'новых в Pokou: $count',
    );
    return '$_temp0';
  }

  @override
  String get medecinSpaceTitle => 'Кабинет врача';

  @override
  String get medecinSpaceSub =>
      'Pokou certifié Pro · Здоровье · твоё расписание';

  @override
  String get medecinMyAgenda => 'Моё расписание';

  @override
  String medecinSubOffered(String date) {
    return 'Расписание бесплатно до $date.';
  }

  @override
  String medecinSubActive(String date) {
    return 'Подписка активна до $date.';
  }

  @override
  String get medecinSubLate =>
      'Подписка просрочена: твой менеджер Pokou пришлёт ссылку на оплату.';

  @override
  String get medecinOpenAgendaTitle => 'Открыть расписание';

  @override
  String medecinWithCommercial(String name) {
    return 'С $name, твоим менеджером Pokou';
  }

  @override
  String get medecinOpenAgendaIntro =>
      'Менеджер Pokou открывает твоё расписание вместе с тобой в кабинете. Кабинет врача виден только на проверенных аккаунтах.';

  @override
  String get medecinOrdreNumber => 'Регистрационный номер в медицинской палате';

  @override
  String medecinOrdreSeen(String name) {
    return 'Карточку палаты проверил(а) $name · Pokou certifié Pro · Здоровье';
  }

  @override
  String get medecinSpecialtyLabel => 'Специальность';

  @override
  String get medecinCabinetAddress => 'Адрес кабинета';

  @override
  String get medecinConsultationPrice => 'Стоимость приёма';

  @override
  String get medecinPriceHelp => 'Видна пациентам, оплачивается в кабинете.';

  @override
  String get medecinHoursTitle => 'Мои часы приёма';

  @override
  String get medecinDaysAndHours => 'Дни и часы';

  @override
  String get medecinClosed => 'Закрыто';

  @override
  String get medecinAddRange => 'Добавить интервал';

  @override
  String get medecinOnlineBooking => 'Онлайн-запись';

  @override
  String get medecinSlotDuration => 'Длительность приёма';

  @override
  String medecinMinutes(int minutes) {
    return '$minutes мин';
  }

  @override
  String get medecinBookUntil => 'Запись не позже чем';

  @override
  String get medecinCutoffNone => 'До самого начала';

  @override
  String medecinCutoffHours(int hours) {
    return 'за $hours ч';
  }

  @override
  String medecinCutoffMinutes(int minutes) {
    return 'за $minutes мин';
  }

  @override
  String get medecinHoursSaved => 'Часы приёма сохранены.';

  @override
  String get medecinHoursInvalid =>
      'Проверь часы: интервалы пересекаются или пусты.';

  @override
  String get medecinMonday => 'Понедельник';

  @override
  String get medecinTuesday => 'Вторник';

  @override
  String get medecinWednesday => 'Среда';

  @override
  String get medecinThursday => 'Четверг';

  @override
  String get medecinFriday => 'Пятница';

  @override
  String get medecinSaturday => 'Суббота';

  @override
  String get medecinSunday => 'Воскресенье';

  @override
  String get medecinAddAbsence => 'Добавить отсутствие';

  @override
  String get medecinAbsenceHelp =>
      'Отпуск, обучение: время закрывается, уже записанные пациенты получают уведомление.';

  @override
  String get medecinAbsenceLabel => 'Причина отсутствия (видишь только ты)';

  @override
  String medecinAbsenceCancelled(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Отсутствие сохранено. Уведомлено пациентов: $count.',
    );
    return '$_temp0';
  }

  @override
  String get medecinBlockMoment => 'Заблокировать время';

  @override
  String get medecinBlockHelp =>
      'Визит на дом, встреча: это время больше нельзя забронировать онлайн.';

  @override
  String get medecinBlockLabel => 'Что показать в расписании';

  @override
  String get medecinBlockSaved => 'Время заблокировано.';

  @override
  String get medecinBlockConflict =>
      'На это время есть запись: сначала перенеси или отмени её.';

  @override
  String get medecinFrom => 'С';

  @override
  String get medecinTo => 'По';

  @override
  String get medecinUnblockTitle => 'Освободить это время?';

  @override
  String get medecinUnblock => 'Освободить';

  @override
  String get medecinAddAppointment => 'Добавить запись';

  @override
  String get medecinAppointmentAdded => 'Запись добавлена.';

  @override
  String get medecinPatientName => 'Имя пациента';

  @override
  String get medecinPatientPhoneOptional => 'Номер (необязательно)';

  @override
  String get medecinPickDate => 'Выбрать день';

  @override
  String get medecinPreviousWeek => 'Предыдущая неделя';

  @override
  String get medecinNextWeek => 'Следующая неделя';

  @override
  String get medecinClosedDay => 'В этот день кабинет закрыт.';

  @override
  String get medecinFree => 'Свободно';

  @override
  String get medecinBookableOnline => 'Можно записаться онлайн';

  @override
  String get medecinNotBookable => 'Онлайн-запись закрыта';

  @override
  String get medecinBlocked => 'Заблокировано';

  @override
  String get medecinBlockedSub => 'Заблокированное время';

  @override
  String get medecinTakenByPhone => 'Записан(а) по телефону';

  @override
  String get medecinBookedOnPokou => 'Запись через Pokou';

  @override
  String get medecinBookedOnPokouNew => 'Запись через Pokou · новая';

  @override
  String get medecinBookedFirstVisit => 'Запись через Pokou · первый визит';

  @override
  String get medecinWrite => 'Написать';

  @override
  String get medecinWriteSub => 'В чате Pokou';

  @override
  String get medecinCall => 'Позвонить';

  @override
  String get medecinCallSub => 'Через Pokou, не видя номера';

  @override
  String medecinMoveSub(String name) {
    return '$name получит уведомление о новом времени';
  }

  @override
  String medecinCancelSub(String name) {
    return '$name сразу получит уведомление';
  }

  @override
  String get medecinDoctorCancelBody =>
      'Пациент сразу получит уведомление и сможет записаться снова.';

  @override
  String get medecinAbsent => 'Неявка';

  @override
  String get medecinAbsentSub => 'Отмечается после времени приёма';

  @override
  String get medecinEachChangeSent =>
      'Каждое изменение Pokou отправляет пациенту. Никаких медицинских данных в Pokou.';

  @override
  String get medecinPatientWarned => 'Готово: пациент уведомлён.';

  @override
  String medecinWeekOf(String date) {
    return 'Неделя с $date';
  }

  @override
  String get medecinPickAppointment =>
      'Нажми на запись, чтобы открыть её здесь.';

  @override
  String get medecinMenuAgenda => 'Расписание';

  @override
  String get medecinMenuAppointments => 'Записи';

  @override
  String get medecinMenuAccount => 'Аккаунт';

  @override
  String get medecinOnlineOpen => 'Онлайн-запись открыта';

  @override
  String get medecinOnlineClosedShort => 'Онлайн-запись закрыта';

  @override
  String medecinUntilCutoff(int hours) {
    return 'Не позже чем за $hours ч';
  }

  @override
  String get medecinLegendPokou => 'Pokou';

  @override
  String get medecinLegendPhone => 'Телефон';

  @override
  String get medecinSpecGeneralist => 'Терапевт';

  @override
  String get medecinSpecPediatrician => 'Педиатр';

  @override
  String get medecinSpecGynecologist => 'Гинеколог';

  @override
  String get medecinSpecDentist => 'Стоматолог';

  @override
  String get medecinSpecOphthalmologist => 'Офтальмолог';

  @override
  String get medecinSpecCardiologist => 'Кардиолог';

  @override
  String get medecinSpecDermatologist => 'Дерматолог';

  @override
  String get medecinSpecEnt => 'ЛОР';

  @override
  String get medecinSpecOther => 'Другая специальность';

  @override
  String get tindaAcceptParcel => 'Принимаю посылку';

  @override
  String get tindaAccepted =>
      'Посылка принята: отправитель оплачивает точный вес.';

  @override
  String get tindaActionFailed => 'Не получилось. Попробуй ещё раз.';

  @override
  String get tindaAddTicket => 'Добавить авиабилет';

  @override
  String get tindaAirlineAllows => 'Авиакомпания разрешает мне этот багаж';

  @override
  String get tindaAlertCreated =>
      'Оповещение создано: сообщим, как только путешественник опубликует этот маршрут.';

  @override
  String get tindaAlertPrompt => 'Нет рейса на твою дату? Создай оповещение';

  @override
  String get tindaAlertPromptSub =>
      'Сообщим, как только путешественник опубликует маршрут';

  @override
  String get tindaAll => 'Все';

  @override
  String tindaAllCount(int n) {
    return 'Все · $n';
  }

  @override
  String get tindaAlreadyCertified => 'Ты уже Pokou certifié';

  @override
  String get tindaArrivalHandover => 'Передача по прибытии';

  @override
  String get tindaArrivalHandoverHint => 'Ломе, Бе · 20 дек.';

  @override
  String get tindaArriveBefore => 'Желаемое прибытие до';

  @override
  String tindaArriveBeforeShort(String a) {
    return 'Прибытие до $a';
  }

  @override
  String get tindaAtHandover => 'При передаче';

  @override
  String tindaAvailableKg(String a) {
    return 'Из $a свободных.';
  }

  @override
  String get tindaBackToOffer => 'Вернуться к предложению';

  @override
  String get tindaBadgeActive =>
      'Значок «Путешественник» активен в месяц поездки.';

  @override
  String get tindaBadgeActiveFlight =>
      'Pokou certifié «Путешественник» · активен · рейс проверен';

  @override
  String get tindaBadgeAwaitingPayment =>
      'Билет проверен. Значок активируется, как только месяц поездки будет оплачен.';

  @override
  String get tindaBadgeInactive =>
      'Pokou certifié «Путешественник» · не активен';

  @override
  String get tindaBadgeInactiveSub => 'Включается на месяц поездки';

  @override
  String get tindaBadgeName => 'Pokou certifié «Путешественник»';

  @override
  String get tindaBadgeSubtitle => 'Tinda · продажа килограммов';

  @override
  String get tindaBadgeTitle => 'Значок «Путешественник»';

  @override
  String get tindaBeforePublish => 'Перед публикацией';

  @override
  String get tindaBoat => 'Судно';

  @override
  String get tindaBoatDelay => '45–60 дней';

  @override
  String get tindaBoatPerM3 => 'Судно · цена за м³';

  @override
  String get tindaBook => 'Забронировать';

  @override
  String tindaBookAbout(String a) {
    return 'Забронировать · около $a';
  }

  @override
  String tindaBookKilosCta(String a, String b) {
    return 'Забронировать $a · $b';
  }

  @override
  String get tindaBookKilosSubtitle => 'У путешественника с проверенным рейсом';

  @override
  String get tindaBookKilosTitle => 'Забронировать килограммы';

  @override
  String get tindaBookTitle => 'Бронирование';

  @override
  String get tindaBooked => 'Забронировано';

  @override
  String tindaBookedAt(String a) {
    return 'Забронировано у $a';
  }

  @override
  String tindaBookedBanner(String a, String b) {
    return 'Забронировано · $a у $b';
  }

  @override
  String tindaBookedWith(String a) {
    return 'Забронировано у $a';
  }

  @override
  String get tindaC1 => 'Ты отвечаешь за то, что везёшь';

  @override
  String get tindaC1Sub =>
      'Перед авиакомпанией и таможней при вылете и прилёте';

  @override
  String get tindaC2 => 'Ты открываешь и проверяешь каждую посылку';

  @override
  String get tindaC2Sub =>
      'Откажись от закрытой, запечатанной или сомнительной посылки';

  @override
  String get tindaC3 => 'Никаких запрещённых предметов';

  @override
  String get tindaC3Sub =>
      'Наличные, оружие, наркотики, горючие вещества, подделки';

  @override
  String get tindaC4 => 'Твои килограммы в пределах нормы багажа';

  @override
  String get tindaC4Sub => 'Сверхнормативный багаж оплачиваешь ты';

  @override
  String get tindaC5 => 'Ты декларируешь товар на таможне';

  @override
  String get tindaC5Sub => 'Посылки для продажи декларируются по прибытии';

  @override
  String get tindaC6 => 'Ты передаёшь каждую посылку нужному получателю';

  @override
  String get tindaC6Sub => 'По его коду, никому другому';

  @override
  String get tindaC7 => 'Если не летишь — сразу предупреди';

  @override
  String get tindaC7Sub => 'Клиентам вернут деньги, ты оплачиваешь сборы Pokou';

  @override
  String get tindaCancelTrip => 'Моя поездка отменена';

  @override
  String get tindaCancelTripBody =>
      'Каждому клиенту вернут всю сумму. Ты оплачиваешь платёжные сборы за возвраты до следующей поездки; при повторе значок приостанавливается.';

  @override
  String get tindaCard => 'Банковская карта';

  @override
  String get tindaCardSub => 'Visa, Mastercard';

  @override
  String get tindaCarriers => 'Перевозчики';

  @override
  String get tindaCatClothing => 'Одежда';

  @override
  String get tindaCatCosmetics => 'Косметика';

  @override
  String get tindaCatElectronics => 'Электроника';

  @override
  String get tindaCatFood => 'Продукты';

  @override
  String get tindaCatOther => 'Другое';

  @override
  String get tindaCatShoes => 'Обувь';

  @override
  String get tindaCertifiedActive => 'Твой значок Pokou certifié активен';

  @override
  String get tindaCertifiedActiveCanBook =>
      'Твой значок Pokou certifié активен: можно бронировать';

  @override
  String get tindaCertifiedContinues =>
      'Значок Pokou certifié работает как раньше (проверенное имя, режим доказательства).';

  @override
  String get tindaCertifiedIdentityOk =>
      'Pokou certifié · активен · личность проверена';

  @override
  String get tindaCertifiedInactive => 'Pokou certifié · не активен';

  @override
  String get tindaCertifiedInactiveSub => 'У твоего аккаунта ещё нет значка';

  @override
  String get tindaChecksRequired => 'Отметь оба пункта, чтобы продолжить.';

  @override
  String get tindaChipPaid => 'Оплачено';

  @override
  String get tindaChipToDeposit => 'Сдать';

  @override
  String get tindaChipToPay => 'К оплате';

  @override
  String get tindaClearFilters => 'Сбросить фильтры';

  @override
  String get tindaCodeScanned => 'Код отсканирован';

  @override
  String get tindaCodeValidated => 'Код передачи подтверждён';

  @override
  String get tindaCommission12 => 'Комиссия Pokou 12 % без НДС';

  @override
  String get tindaCommissionVat => 'НДС на комиссию';

  @override
  String get tindaCommitmentsAccept =>
      'Я прочитал эти обязательства и соблюдаю их. Нарушение может приостановить значок.';

  @override
  String get tindaCommitmentsIntro =>
      'Эти посылки едут на твоё имя. Прочитай обязательства перед публикацией.';

  @override
  String get tindaCommitmentsSubtitle => 'Твои обязательства путешественника';

  @override
  String get tindaContentAndValue => 'Содержимое и стоимость';

  @override
  String get tindaContentHint => 'Одежда, обувь';

  @override
  String get tindaContentPhoto =>
      'Фото содержимого, посылка открыта (режим доказательства)';

  @override
  String get tindaContentPhotoOk => 'Фото сделано и сохранено';

  @override
  String get tindaContest => 'Оспорить взвешивание';

  @override
  String get tindaContestHint => 'Что не так';

  @override
  String get tindaContestSent =>
      'Спор отправлен: поддержка решит по фото с датой.';

  @override
  String get tindaContinue => 'Продолжить';

  @override
  String get tindaCustomsProvision => 'Таможенный резерв';

  @override
  String tindaCustomsProvisionBuyer(String a) {
    return '$a включил его в предложении. Оценивается по категории и выплачивается по таможенной квитанции; разницу вернут или запросят.';
  }

  @override
  String tindaCustomsProvisionTraveler(String a) {
    return 'Включён в твоём предложении: оплачивает $a, передаётся тебе по квитанции.';
  }

  @override
  String get tindaCustomsReceipt => 'Таможенная квитанция';

  @override
  String get tindaCustomsSwitchSub =>
      'Для товара на продажу его вносит отправитель; тебе — по квитанции.';

  @override
  String tindaDeclared(String a, String b) {
    return '$a · заявлено $b';
  }

  @override
  String tindaDeliveryAt(String a) {
    return 'Доставка в $a';
  }

  @override
  String tindaDepositBefore(String a, String b) {
    return 'Сдать до $a · $b';
  }

  @override
  String tindaDepositInfo(String a) {
    return 'При сдаче $a взвешивает и фотографирует посылку. Затем ты получишь точную сумму к оплате в Pokou.';
  }

  @override
  String tindaDepositLine(String a, String b) {
    return 'Приём до $a · прибытие около $b';
  }

  @override
  String tindaDropBefore(String a) {
    return 'Сдай посылку до $a.';
  }

  @override
  String get tindaEnterRecipientCode => 'Код получателя';

  @override
  String tindaEscrowCarrier(String a) {
    return 'Платёжный провайдер держит деньги и выплачивает $a при отправке. Если посылка не уедет, деньги вернут.';
  }

  @override
  String tindaEscrowTraveler(String a) {
    return 'Провайдер держит деньги до кода в $a, затем платит путешественнику.';
  }

  @override
  String get tindaEstimatedWeight => 'Примерный вес';

  @override
  String get tindaFillForm => 'Заполни нужные поля.';

  @override
  String get tindaFiltersSubtitle => 'Дата, вес, перевозчик';

  @override
  String get tindaFiltersTitle => 'Найти перевозку';

  @override
  String get tindaFinalPriceHint =>
      'Итоговая цена зависит от взвешивания при сдаче.';

  @override
  String get tindaFlightDate => 'Дата рейса';

  @override
  String tindaFlightLine(String a, String b) {
    return 'Рейс $a · свободно $b';
  }

  @override
  String get tindaFlightNumber => 'Номер рейса';

  @override
  String get tindaFrom => 'Откуда';

  @override
  String get tindaGoodsCategory => 'Категория товара';

  @override
  String get tindaGoodsDeclare => 'Товар на продажу: задекларирую по прибытии';

  @override
  String get tindaGoodsForSale =>
      'Товар на продажу: будет задекларирован на таможне';

  @override
  String get tindaHandOver => 'Передать';

  @override
  String tindaHandedTo(String a) {
    return 'Посылка передана: $a';
  }

  @override
  String tindaHandoverAt(String a) {
    return 'Передача: $a';
  }

  @override
  String get tindaHandoverPlace => 'Приём посылок';

  @override
  String get tindaHandoverPlaceHint => 'Масси (91)';

  @override
  String get tindaHandoverUntil => 'До…';

  @override
  String tindaHandoverUntilDate(String a) {
    return 'До $a';
  }

  @override
  String tindaHeldUntilHandover(String a, String b) {
    return '$a · у провайдера до передачи · оплачивает $b';
  }

  @override
  String get tindaHonamDelivery => 'Доставка Honam на дом';

  @override
  String get tindaHonamDeliverySub => 'Оплата по прибытии, по расстоянию';

  @override
  String get tindaHowItWorks => 'Как это работает';

  @override
  String get tindaK1Body =>
      'Чтобы доверить посылку путешественнику, твоя личность должна быть проверена.';

  @override
  String get tindaK1R1 => 'Путешественник знает, кто ты';

  @override
  String get tindaK1R1Sub => 'Имя проверено Pokou, как и его';

  @override
  String get tindaK1R2 => 'Посылку проверяют при тебе';

  @override
  String get tindaK1R2Sub =>
      'Открыта, взвешена и сфотографирована при передаче';

  @override
  String get tindaK1R3 => 'Твои деньги защищены';

  @override
  String get tindaK1R3Sub =>
      'Выплачивается путешественнику только при передаче по прибытии';

  @override
  String get tindaK1Title => 'Только для проверенных аккаунтов';

  @override
  String tindaK2bStep1(String a) {
    return '$a сканирует твой код';
  }

  @override
  String get tindaK2bStep1Sub => 'Бронь открывается на его телефоне';

  @override
  String get tindaK2bStep2 => 'Он открывает и взвешивает посылку при тебе';

  @override
  String get tindaK2bStep2Sub => 'Фото содержимого сохраняется';

  @override
  String get tindaK2bStep3 => 'Ты оплачиваешь точный вес в Pokou';

  @override
  String tindaK2bStep3Sub(String a) {
    return 'Провайдер держит деньги до $a';
  }

  @override
  String tindaK2bStep4(String a, String b) {
    return '$a называет код $b';
  }

  @override
  String tindaK2bStep4Sub(String a) {
    return '$a получает оплату в этот момент';
  }

  @override
  String get tindaK3Body =>
      'Чтобы перевозить посылки за плату, нужен значок Pokou certifié «Путешественник».';

  @override
  String get tindaK3R1 => 'Клиенты знают, кто ты';

  @override
  String get tindaK3R1Sub => 'Имя и рейс проверены в предложении';

  @override
  String get tindaK3R2 => 'Ты видишь каждую посылку';

  @override
  String get tindaK3R2Sub => 'Открыта и взвешена при тебе до приёма';

  @override
  String get tindaK3R3 => 'Оплата — при передаче';

  @override
  String get tindaK3R3Sub =>
      'За вычетом 12 % комиссии без НДС и платёжных сборов';

  @override
  String get tindaK3Title => 'Продай свои килограммы';

  @override
  String get tindaK3bBody =>
      'Чтобы продавать килограммы в месяц поездки. Без обязательств и документов компании.';

  @override
  String get tindaK3bR1 => 'Имя и рейс проверены';

  @override
  String get tindaK3bR1Sub => 'Показаны в предложении';

  @override
  String get tindaK3bR2 => 'Твои килограммы в Tinda';

  @override
  String get tindaK3bR2Sub => 'Видны проверенным покупателям';

  @override
  String get tindaK3bR3 => 'Защищённая оплата';

  @override
  String get tindaK3bR3Sub => 'Выплата при передаче по коду';

  @override
  String get tindaK3cBody =>
      'Добавляется к Pokou certifié на месяц поездки и сам отключается.';

  @override
  String get tindaK3cTitle => 'Добавь значок «Путешественник»';

  @override
  String get tindaK4Info =>
      'Оплата — когда получатель называет код, за вычетом 12 % комиссии без НДС (минимум 2,10 € за посылку), НДС и платёжных сборов. Если не летишь, клиентам вернут деньги, а ты оплатишь сборы Pokou до следующей поездки.';

  @override
  String get tindaK7AdTitle => 'Заголовок объявления';

  @override
  String get tindaK7Body =>
      'Assimé не принимает объявления о килограммах или месте в багаже. В Tinda каждую посылку открывают и взвешивают при тебе, а оплата — при передаче.';

  @override
  String get tindaK7Cta => 'Продать килограммы в Tinda';

  @override
  String get tindaK7Edit => 'Изменить объявление';

  @override
  String get tindaK7NewAd => 'Новое объявление';

  @override
  String get tindaK7Subtitle => 'Assimé · объявления';

  @override
  String get tindaK7Title => 'Килограммы продаются в Tinda';

  @override
  String get tindaKgHint => 'кг';

  @override
  String get tindaKilosBetweenTravelers =>
      'Продажа килограммов между путешественниками';

  @override
  String get tindaKilosSold => 'Tinda · проданные килограммы';

  @override
  String tindaKilosSummary(String a, String b, String c) {
    return 'Забронировано $a из $b · $c за кг';
  }

  @override
  String get tindaKilosToBook => 'Сколько килограммов';

  @override
  String get tindaKilosToSell => 'Килограммы на продажу';

  @override
  String get tindaLater => 'Позже';

  @override
  String get tindaLoadFailed => 'Не удалось загрузить. Проверь соединение.';

  @override
  String get tindaMobileMoney => 'Счёт Mobile Money';

  @override
  String get tindaMobileMoneySub => 'T-Money, Flooz, Orange Money, Wave…';

  @override
  String get tindaMyKilos => 'Мои килограммы';

  @override
  String get tindaMyParcels => 'Мои посылки';

  @override
  String get tindaNoForbidden => 'Нет запрещённых предметов';

  @override
  String get tindaNoOffers => 'Пока нет предложений на этом маршруте.';

  @override
  String get tindaNoParcels => 'Пока нет посылок.';

  @override
  String get tindaNotCarrier => 'Pokou только знакомит: он не перевозчик.';

  @override
  String get tindaOnArrival => 'По прибытии';

  @override
  String get tindaOpenEach =>
      'Открываю и проверяю каждую посылку перед приёмом';

  @override
  String tindaPaidBy(String a) {
    return 'Оплатил(а) $a';
  }

  @override
  String get tindaPaidToYou => 'Выплачено тебе';

  @override
  String tindaParcelFor(String a) {
    return 'Посылка в $a';
  }

  @override
  String tindaParcelForName(String a) {
    return 'Посылка для $a';
  }

  @override
  String tindaParcelOf(String a) {
    return 'Посылка от $a';
  }

  @override
  String get tindaParcelWeight => 'Вес посылки';

  @override
  String get tindaPassengerName => 'Имя на билете';

  @override
  String get tindaPassengerNameHint => 'Как в документе';

  @override
  String tindaPayCta(String a) {
    return 'Оплатить $a';
  }

  @override
  String get tindaPayFailed => 'Не удалось открыть оплату. Попробуй ещё раз.';

  @override
  String get tindaPayTitle => 'Оплатить перевозку';

  @override
  String get tindaPayWith => 'Оплатить через';

  @override
  String tindaPayWithAppStore(String a) {
    return 'Оплатить через App Store · $a';
  }

  @override
  String get tindaPaymentFees => 'Платёжные сборы';

  @override
  String tindaPayoutInfo(String a) {
    return 'Сборы зависят от способа, выбранного $a. Провайдер переведёт тебе сумму.';
  }

  @override
  String get tindaPerKg => 'за кг';

  @override
  String get tindaPerM3 => 'за м³';

  @override
  String tindaPhotoTaken(String a) {
    return 'Фото от $a';
  }

  @override
  String tindaPickupAgency(String a) {
    return 'Получение в агентстве в $a';
  }

  @override
  String get tindaPickupShort => 'Получение в агентстве';

  @override
  String get tindaPlane => 'Самолёт';

  @override
  String get tindaPlaneDelay => '7–12 дней';

  @override
  String get tindaPlanePerKg => 'Самолёт · цена за кг';

  @override
  String get tindaPledgeNoForbidden => 'В посылке нет запрещённых предметов';

  @override
  String tindaPledgeOpen(String a) {
    return 'Посылка остаётся открытой до передачи $a';
  }

  @override
  String get tindaPlusSub => 'Посылки на родину';

  @override
  String get tindaPrice => 'Цена';

  @override
  String tindaPricePerKgHint(String a) {
    return '$a за кг';
  }

  @override
  String tindaPricePerM3Hint(String a) {
    return '$a за м³';
  }

  @override
  String get tindaProAddLine => 'Добавить';

  @override
  String get tindaProAmountSent => 'Сумма отправлена клиенту.';

  @override
  String get tindaProArrivalAbout => 'Прибытие около';

  @override
  String get tindaProArrivalAgency => 'Агентство по прибытии';

  @override
  String get tindaProCapacity => 'Вместимость';

  @override
  String tindaProCardSub(String a) {
    return 'Pokou certifié Pro · Перевозки · $a';
  }

  @override
  String get tindaProClientMessage => 'Сообщение клиентам (необязательно)';

  @override
  String get tindaProClientMessageHint =>
      'Рейс вылетел в 23:40, прибытие 29-го.';

  @override
  String get tindaProCommission => 'Комиссия Pokou · 8 % за оплаченную посылку';

  @override
  String get tindaProCommissionSub =>
      'Без платёжных сборов · удерживается при отправке';

  @override
  String get tindaProDeparture => 'Отправление';

  @override
  String tindaProDepartureOf(String a) {
    return 'Отправление $a';
  }

  @override
  String get tindaProDepositEnd => 'Конец приёма';

  @override
  String get tindaProDepositPoint => 'Пункт приёма';

  @override
  String tindaProDepositedOf(int n, int m) {
    return 'Посылок: $n · сдано: $m';
  }

  @override
  String get tindaProLine => 'Маршрут';

  @override
  String get tindaProLines => 'Обслуживаемые маршруты';

  @override
  String get tindaProNewDeparture => 'Новое отправление';

  @override
  String get tindaProNoBooking => 'Нет бронирований.';

  @override
  String get tindaProNoDeparture => 'Нет опубликованных отправлений.';

  @override
  String get tindaProNoMoreCalls =>
      'Больше никаких звонков «где посылка»: все видят этап в Pokou.';

  @override
  String tindaProNotified(int n) {
    return 'Уведомлено клиентов: $n.';
  }

  @override
  String get tindaProOpenIntro =>
      'Tinda Pro открывается только с менеджером Pokou для зарегистрированных транспортных компаний. Раздел виден только в твоём аккаунте.';

  @override
  String get tindaProOpenTitle => 'Открыть Tinda Pro';

  @override
  String get tindaProOpenedVerified => 'Посылка открыта, содержимое проверено';

  @override
  String tindaProPaidInPokou(String a) {
    return 'Оплачивает $a в Pokou';
  }

  @override
  String tindaProParcelCode(String a) {
    return 'Посылка $a';
  }

  @override
  String get tindaProParcelPhoto => 'Фото посылки (отправляется клиенту)';

  @override
  String get tindaProParcelPhotoOk => 'Фото посылки · отправлено клиенту';

  @override
  String tindaProParcelsCount(int n) {
    return 'Посылок: $n';
  }

  @override
  String get tindaProPickParcel =>
      'Отсканируй или выбери посылку для взвешивания.';

  @override
  String get tindaProPublish => 'Опубликовать отправление';

  @override
  String tindaProReservedOf(String a, String b) {
    return 'Забронировано $a из $b';
  }

  @override
  String get tindaProScan => 'Сканировать посылку';

  @override
  String tindaProScannedAt(String a) {
    return 'Отсканировано в пункте $a';
  }

  @override
  String tindaProSendAmount(String a) {
    return 'Отправить сумму $a';
  }

  @override
  String get tindaProSpace => 'Раздел Tinda Pro';

  @override
  String tindaProStageArrived(String a) {
    return 'Прибыло в $a';
  }

  @override
  String tindaProStageDeparted(String a) {
    return 'Отправлено из $a';
  }

  @override
  String tindaProStageDepartedSub(String a) {
    return 'Оплата посылок переводится $a';
  }

  @override
  String get tindaProStageIntro =>
      'Выбери этап отправления. Все клиенты и получатели получат уведомление сразу.';

  @override
  String get tindaProStageReady => 'Готово к получению в агентстве';

  @override
  String get tindaProStageReadySub => 'Получатели получают свой код';

  @override
  String get tindaProUpdateDeparture => 'Обновить отправление';

  @override
  String get tindaProUpdateStatus => 'Обновить статус';

  @override
  String get tindaProValidateOpening => 'Подтвердить открытие';

  @override
  String get tindaProVolume => 'Объём';

  @override
  String get tindaProVolumeHint => 'Цена за м³ объёма, измеренного при сдаче.';

  @override
  String get tindaProVolumetric => 'Объёмный вес (кг, необязательно)';

  @override
  String tindaProWarnClients(int n) {
    return 'Уведомить клиентов ($n)';
  }

  @override
  String get tindaProWeighingNow => 'Идёт взвешивание';

  @override
  String get tindaProWeightHint =>
      'Фактический или объёмный вес — больший из двух.';

  @override
  String get tindaProWithRep => 'С твоим менеджером Pokou';

  @override
  String tindaProWithRepName(String a) {
    return 'С $a, твоим менеджером Pokou';
  }

  @override
  String get tindaPublishKilos => 'Опубликовать килограммы';

  @override
  String get tindaPublished => 'Твои килограммы опубликованы.';

  @override
  String tindaRate(String a) {
    return 'Оценить $a';
  }

  @override
  String tindaReceiptAmount(String a) {
    return 'Сумма квитанции ($a)';
  }

  @override
  String get tindaReceiptSent =>
      'Квитанция отправлена: резерв переведут после проверки.';

  @override
  String get tindaReceived => 'Для тебя';

  @override
  String get tindaRecipient => 'Получатель';

  @override
  String tindaRecipientAt(String a) {
    return 'Получатель в $a';
  }

  @override
  String tindaRecipientCode(String a) {
    return 'Код передачи: $a';
  }

  @override
  String get tindaRecipientCodeHint => 'Называй его, только получив посылку.';

  @override
  String tindaRecipientCodeSender(String a) {
    return 'Передай его $a: он назовёт код только при получении.';
  }

  @override
  String get tindaRecipientFollows =>
      'Получатель следит за посылкой в Pokou, если у него есть аккаунт.';

  @override
  String get tindaRecipientName => 'Имя получателя';

  @override
  String get tindaRecipientPhone => 'Его номер (необязательно)';

  @override
  String get tindaRefuseParcel => 'Отказаться от посылки';

  @override
  String get tindaRefusedAtDeposit => 'Отклонено при сдаче';

  @override
  String get tindaRefusedAtHandover => 'Отклонено при передаче';

  @override
  String tindaReservedKg(String a) {
    return 'Забронировано: $a';
  }

  @override
  String tindaReviews(int n) {
    return 'отзывов: $n';
  }

  @override
  String get tindaScanManual => 'Или введи код';

  @override
  String get tindaScanNoCamera => 'Камера недоступна: введи код.';

  @override
  String get tindaScanParcel => 'Сканировать посылку';

  @override
  String get tindaScanSubtitle => 'Код TND или TNK клиента';

  @override
  String get tindaScanTitle => 'Сканировать код';

  @override
  String get tindaSeeBadge => 'Значок «Путешественник»';

  @override
  String get tindaSeeCertified => 'О Pokou certifié';

  @override
  String get tindaSeeMyParcels => 'Мои посылки';

  @override
  String get tindaSeeOffers => 'Показать предложения';

  @override
  String get tindaSeePayout => 'Открыть';

  @override
  String get tindaSeeTravelers => 'Показать путешественников';

  @override
  String get tindaSeenAll => 'Я видел всё содержимое';

  @override
  String get tindaSellMyKilos => 'Продать килограммы';

  @override
  String get tindaSellPrompt => 'Летишь? Продай килограммы';

  @override
  String get tindaSellPromptSub => 'Со значком Pokou certifié «Путешественник»';

  @override
  String get tindaSend => 'Отправить';

  @override
  String get tindaSendTicket => 'Отправить билет';

  @override
  String get tindaSent => 'Отправленные';

  @override
  String get tindaShowCodeDeposit => 'Покажи этот код при сдаче';

  @override
  String tindaShowCodeTraveler(String a) {
    return 'Покажи этот код $a при передаче';
  }

  @override
  String get tindaSortBy => 'Сортировать';

  @override
  String get tindaSortDate => 'Дата рейса';

  @override
  String get tindaSortPrice => 'Цена за кило';

  @override
  String get tindaSortRating => 'Оценка';

  @override
  String get tindaStArrived => 'Прибыло';

  @override
  String get tindaStCancelled => 'Отменено';

  @override
  String get tindaStCleared => 'Растаможено';

  @override
  String get tindaStContested => 'Взвешивание оспорено';

  @override
  String get tindaStDelivered => 'Передано по коду';

  @override
  String get tindaStDeparted => 'Отправлено';

  @override
  String get tindaStPaid => 'Оплачено';

  @override
  String get tindaStReady => 'Готово к получению';

  @override
  String get tindaStRefunded => 'Возвращено';

  @override
  String get tindaStRefused => 'Отклонено';

  @override
  String get tindaStReserved => 'Забронировано';

  @override
  String get tindaStWeighed => 'Сдано и взвешено';

  @override
  String get tindaStartVerification => 'Начать проверку';

  @override
  String get tindaStepActive => 'Значок активируется';

  @override
  String get tindaStepActiveSub =>
      'На месяц поездки · до проверки платить ничего не нужно';

  @override
  String get tindaStepActiveSubCertified =>
      'На месяц поездки, в дополнение к Pokou certifié';

  @override
  String get tindaStepId => 'Твой документ';

  @override
  String get tindaStepIdDone => 'Уже проверен: ничего не нужно';

  @override
  String get tindaStepIdSub => 'Проверяется Pokou, без селфи';

  @override
  String get tindaStepTicket => 'Твой авиабилет';

  @override
  String get tindaStepTicketSub => 'Имя и дата рейса проверяются';

  @override
  String get tindaSubtitle => 'Отправить посылку на родину';

  @override
  String get tindaSuspended =>
      'Значок «Путешественник» приостановлен. Напиши в поддержку.';

  @override
  String get tindaSwap => 'Поменять местами';

  @override
  String get tindaTagTraveler => 'Путешественник';

  @override
  String get tindaTagVerified => 'Проверен';

  @override
  String get tindaThanks => 'Спасибо!';

  @override
  String get tindaTicketHint =>
      'Имя в билете должно совпадать с документом. Значок действует в месяц рейса.';

  @override
  String get tindaTicketPending =>
      'Билет на проверке. Сообщим, когда будет готово.';

  @override
  String get tindaTicketPhoto => 'Фото или скриншот билета';

  @override
  String get tindaTicketPhotoOk => 'Билет добавлен';

  @override
  String tindaTicketRejected(String a) {
    return 'Билет не прошёл проверку: $a';
  }

  @override
  String get tindaTicketSent => 'Билет отправлен: сообщим после проверки.';

  @override
  String get tindaTo => 'Куда';

  @override
  String tindaToDepositCount(int n) {
    return 'Сдать · $n';
  }

  @override
  String get tindaToPay => 'К оплате';

  @override
  String tindaToPayCount(int n) {
    return 'К оплате · $n';
  }

  @override
  String tindaTrackInfo(String a) {
    return '$a тоже следит за посылкой и получает код передачи. О каждом этапе ты узнаёшь в Pokou.';
  }

  @override
  String get tindaTravelerSubtitle => 'Tinda · путешественник';

  @override
  String get tindaTravelers => 'Путешественники';

  @override
  String tindaTravelersTitle(String a, String b) {
    return 'Путешественники · $a → $b';
  }

  @override
  String tindaTrips(int n) {
    return 'поездок: $n';
  }

  @override
  String get tindaUnknownCode => 'Код не найден среди твоих отправлений.';

  @override
  String get tindaUploadFailed =>
      'Не удалось отправить фото. Попробуй ещё раз.';

  @override
  String get tindaValidate => 'Подтвердить';

  @override
  String get tindaValueCap =>
      'Не более 500 € на посылку, доверенную путешественнику.';

  @override
  String get tindaValueCapError =>
      'Больше 500 €: используй перевозчика Tinda Pro.';

  @override
  String tindaValueHint(String a) {
    return 'Заявленная стоимость ($a)';
  }

  @override
  String get tindaWarned =>
      'Предупреждение: поездка была отменена. При повторе значок приостановят.';

  @override
  String get tindaWeighedAtDeposit => 'Взвешено при сдаче';

  @override
  String get tindaWeighedAtHandover =>
      'Достаточно примерного веса; посылку взвесят при передаче.';

  @override
  String get tindaWeighedAtHandoverShort => 'Взвешено при передаче';

  @override
  String get tindaWeight => 'Вес';

  @override
  String get tindaWhatsLeft => 'Что осталось сделать';

  @override
  String get tindaWhoCarries => 'Кто везёт?';

  @override
  String get tindaWithCode => 'По коду передачи';

  @override
  String get tindaWrite => 'Написать';

  @override
  String tindaWriteTo(String a) {
    return 'Написать $a';
  }

  @override
  String get tindaWrongCode => 'Неверный код.';

  @override
  String get tindaYourFlight => 'Твой рейс';

  @override
  String livraisonAbsentInfo(String name) {
    return 'Тебя нет? $name ждёт 10 минут и звонит дважды, затем увозит товар обратно. Дорога туда и обратно за твой счёт.';
  }

  @override
  String livraisonAbsentRuleAssime(String shop, String buyer) {
    return 'Через 10 минут и два звонка можешь уехать. Тебе оплатят дорогу туда и обратно, товар вернётся в $shop, а $buyer вернут остаток.';
  }

  @override
  String get livraisonAbsentRuleColis =>
      'Через 10 минут и два звонка можешь уехать и вернуть посылку: поездку тебе оплатят.';

  @override
  String get livraisonAccept => 'Принять';

  @override
  String get livraisonAck =>
      'В моей посылке нет ничего запрещённого, и я упакую её до приезда курьера.';

  @override
  String livraisonAfterPickup(String km) {
    return '$km км после забора';
  }

  @override
  String get livraisonAgreedOnce =>
      'Один раз за переписку: затем покупательница выберет встречу или доставку.';

  @override
  String livraisonAgreedPrice(String price) {
    return 'Согласованная цена: $price';
  }

  @override
  String get livraisonAgreedSellerBoth =>
      'Покупательница может встретиться с тобой или заказать доставку.';

  @override
  String get livraisonAgreedSellerHand =>
      'Передача лично: включи Honam Доставка в объявлении, чтобы предложить доставку.';

  @override
  String get livraisonAllGood => 'Всё в порядке';

  @override
  String get livraisonAllRidesCount => 'По всем поездкам';

  @override
  String livraisonAlreadyPaid(String payer, String recipient) {
    return 'Уже оплачено $payer: сумма удерживается и будет выплачена тебе, когда $recipient назовёт код.';
  }

  @override
  String get livraisonAnswerIn30 => 'Ответь в течение 30 секунд';

  @override
  String get livraisonArrivedTitle => 'Твой товар прибыл';

  @override
  String livraisonArrivesIn(String name, int minutes) {
    return '$name приедет примерно через $minutes мин';
  }

  @override
  String livraisonAskCode(String name) {
    return 'Код доставки от $name';
  }

  @override
  String get livraisonAskPickupCode => 'Код выдачи от продавца';

  @override
  String get livraisonAssimeOrderTitle => 'Заказать доставку товара';

  @override
  String get livraisonAssimeRefuseInfo =>
      'Товар не соответствует объявлению? Откажись при курьере: тебе вернут деньги, а поездку оплатит магазин.';

  @override
  String livraisonAssimeSecure(String shop) {
    return 'Безопасная оплата: деньги удерживаются у нашего лицензированного провайдера. $shop и курьер получат оплату, когда ты назовёшь код после проверки товара.';
  }

  @override
  String get livraisonAtHome => 'у тебя';

  @override
  String livraisonAtPickup(String name, String address) {
    return 'Ты у $name, $address. Проверь перед выездом: после забора посылка под твоей ответственностью.';
  }

  @override
  String get livraisonBeforeLeaving => 'Перед выездом';

  @override
  String get livraisonCall => 'Позвонить';

  @override
  String get livraisonCallDone => 'без ответа';

  @override
  String livraisonCallN(int n) {
    return 'Звонок $n';
  }

  @override
  String livraisonCallName(String name) {
    return 'Позвонить $name';
  }

  @override
  String get livraisonCallToDo => 'сделать';

  @override
  String get livraisonCancel => 'Отменить отправку';

  @override
  String get livraisonCancelRequest => 'Отменить запрос';

  @override
  String livraisonCardAssime(String title) {
    return 'Доставка · покупка Assimé, $title';
  }

  @override
  String livraisonCardFor(String name) {
    return 'Доставка · посылка для $name';
  }

  @override
  String livraisonCardFrom(String name) {
    return 'Доставка · посылка от $name';
  }

  @override
  String get livraisonCheckCourier => 'Я сверяю имя и фото курьера в Pokou.';

  @override
  String get livraisonChipAssime => 'Honam Доставка · покупка Assimé';

  @override
  String livraisonChipColis(String size) {
    return 'Honam Доставка · посылка ($size)';
  }

  @override
  String get livraisonChoose => 'Подтвердить';

  @override
  String get livraisonChosen => 'Выбран';

  @override
  String get livraisonCodeOnlyInHand =>
      'Проси код только после передачи посылки в руки.';

  @override
  String get livraisonConfirmPosition => 'Подтвердить местоположение';

  @override
  String get livraisonConfirmPositionBody =>
      'Подтверди, где ты находишься, чтобы курьер тебя нашёл. Только он увидит твоё местоположение, до передачи.';

  @override
  String get livraisonContentHint => 'Одежда, книги…';

  @override
  String get livraisonContinue => 'Продолжить';

  @override
  String livraisonCourierAtDoor(String name) {
    return '$name у твоей двери';
  }

  @override
  String get livraisonCourierMayCheck =>
      'Курьер может попросить показать содержимое.';

  @override
  String get livraisonCourierMyRides => 'Мои текущие посылки и покупки';

  @override
  String livraisonCourierPaidOnCode(String amount) {
    return 'Поездка завершена: тебе причитается $amount, выплата через платёжного провайдера.';
  }

  @override
  String livraisonCourierTypesSummary(int colis, int assime, String total) {
    return 'Рецепты, посылки, покупки · в этом месяце: посылок $colis, покупок $assime, $total';
  }

  @override
  String get livraisonCourierTypesTitle => 'Поездки, которые ты принимаешь';

  @override
  String get livraisonCourierVerified => 'проверенный курьер';

  @override
  String livraisonCourseHeld(String amount, String name) {
    return 'Поездка уже оплачена: $amount удерживаются для тебя и будут выплачены, когда $name назовёт код.';
  }

  @override
  String get livraisonCourseLabel => 'Поездка';

  @override
  String livraisonCourseTier(int from, int to) {
    return 'Поездка · от $from до $to км';
  }

  @override
  String get livraisonCreditRule => '1 кредит за поездку, 2 — дальше 10 км.';

  @override
  String livraisonCredits(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count кредитов',
      few: '$count кредита',
      one: '1 кредит',
    );
    return '$_temp0';
  }

  @override
  String get livraisonDeclareAbsent => 'Отметить отсутствие';

  @override
  String livraisonDeclareAbsentIn(String time) {
    return 'Отметить отсутствие · через $time';
  }

  @override
  String get livraisonDeliverIt => 'Заказать доставку';

  @override
  String get livraisonDeliveredTitle => 'Посылка доставлена';

  @override
  String livraisonDeliveredTo(String name) {
    return 'Посылка доставлена $name';
  }

  @override
  String livraisonDeliveryTo(String name) {
    return 'Доставка для $name';
  }

  @override
  String livraisonDropoffLine(String name) {
    return 'Доставка: $name';
  }

  @override
  String livraisonEarningsByType(int pharmacy, int colis, int assime) {
    return 'Рецептов $pharmacy · посылок $colis · покупок $assime';
  }

  @override
  String get livraisonEndCancelled =>
      'Отправка отменена. Если ты уже заплатил, деньги вернут.';

  @override
  String get livraisonEndRefusedDelivery =>
      'От товара отказались: он вернётся в магазин, покупательнице вернут деньги.';

  @override
  String get livraisonEndRefusedPickup =>
      'Курьер отказался от посылки при заборе. Удержанные деньги вернут тебе.';

  @override
  String get livraisonEndReturned =>
      'Получателя не было: товар возвращается в пункт забора, остаток вернут.';

  @override
  String livraisonEtaMinutes(int minutes) {
    return 'прибытие через $minutes мин';
  }

  @override
  String get livraisonForYouTitle => 'Посылка для тебя';

  @override
  String get livraisonForbiddenIntro =>
      'Курьер может попросить показать содержимое и отказаться от посылки. Отказ из-за запрещённого содержимого считается жалобой.';

  @override
  String get livraisonForbiddenTitle => 'Что мы не доставляем';

  @override
  String livraisonFromYou(String km) {
    return 'в $km км от тебя';
  }

  @override
  String get livraisonGiveCodeNow => 'Теперь назови код курьеру.';

  @override
  String get livraisonGiveCodeOnlyInHand =>
      'Называй этот код, только когда посылка у тебя в руках.';

  @override
  String get livraisonGivesCodeInHand =>
      'Получатель назовёт его курьеру, держа посылку в руках';

  @override
  String get livraisonHandOnly => 'Только лично';

  @override
  String get livraisonHandOnlySub => 'Встреча в общественном месте';

  @override
  String get livraisonHandOrDelivery => 'Лично или через Honam Доставка';

  @override
  String get livraisonHandOrDeliverySub =>
      'Покупатель может заказать доставку за свой счёт';

  @override
  String get livraisonHowWasIt => 'Как прошла доставка?';

  @override
  String get livraisonIncidentBehaviour => 'Поведение курьера';

  @override
  String get livraisonIncidentDamaged => 'Посылка повреждена';

  @override
  String get livraisonIncidentLate => 'Сильная задержка';

  @override
  String get livraisonIncidentNotDelivered => 'Посылка не передана';

  @override
  String get livraisonIncidentOther => 'Другое';

  @override
  String get livraisonIncidentSent => 'Спасибо: поддержка Pokou займётся этим.';

  @override
  String livraisonItemLine(String shop) {
    return 'Товар, $shop';
  }

  @override
  String get livraisonItemReady => 'Товар готов';

  @override
  String get livraisonKindAssime => 'Покупка Assimé';

  @override
  String livraisonKindColis(String size) {
    return 'Посылка ($size)';
  }

  @override
  String livraisonKm(String km) {
    return '$km км';
  }

  @override
  String get livraisonLandmarkHint => 'Ориентир: синие ворота напротив киоска';

  @override
  String get livraisonLargeLine => 'Большая посылка';

  @override
  String get livraisonLocating => 'Определяем твоё местоположение…';

  @override
  String get livraisonMedicineTitle => 'Никаких лекарств';

  @override
  String get livraisonMedicineWarning =>
      'Лекарства: пользуйся Honam Аптека. Honam Доставка не перевозит лекарства.';

  @override
  String get livraisonMeet => 'Встретиться';

  @override
  String get livraisonMeetInfo =>
      'При личной встрече ничего не меняется: встречаетесь, без комиссии.';

  @override
  String get livraisonMonthEarnings => 'Заработок за месяц';

  @override
  String get livraisonMyPosition => 'Моё местоположение';

  @override
  String get livraisonName => 'Honam Доставка';

  @override
  String get livraisonNewAssimeRide => 'Новая поездка · покупка Assimé';

  @override
  String get livraisonNewColisRide => 'Новая поездка · посылка';

  @override
  String get livraisonNewRide => 'Новая поездка';

  @override
  String get livraisonNoAnimals => 'Живые животные';

  @override
  String livraisonNoAnswerTitle(String name) {
    return '$name не отвечает';
  }

  @override
  String get livraisonNoCourier =>
      'За 10 минут никто не согласился. Повтори или отмени бесплатно: деньги вернут.';

  @override
  String get livraisonNoFood => 'Готовые блюда и свежие продукты';

  @override
  String get livraisonNoFoodSub => 'Не в этой первой версии';

  @override
  String get livraisonNoGas => 'Газ и легковоспламеняющиеся вещества';

  @override
  String get livraisonNoGasSub => 'Газовые баллоны, топливо';

  @override
  String get livraisonNoIllegal => 'Всё, что запрещено законом';

  @override
  String get livraisonNoIllegalSub =>
      'Краденое, подделки, материалы для взрослых';

  @override
  String get livraisonNoMedicines => 'Лекарства';

  @override
  String get livraisonNoMedicinesSub => 'Только через Honam Аптека, по рецепту';

  @override
  String get livraisonNoPosition =>
      'Местоположение недоступно: разреши доступ к геолокации';

  @override
  String get livraisonNoValuables =>
      'Наличные, украшения, официальные документы';

  @override
  String get livraisonNoValuablesSub => 'Pokou не страхует содержимое посылок';

  @override
  String get livraisonNoWeapons => 'Оружие, наркотики, опасные вещества';

  @override
  String get livraisonNoWeaponsSub =>
      'Газ, топливо, легковоспламеняющиеся вещества';

  @override
  String get livraisonNothingForbidden =>
      'Ничего запрещённого. Если сомневаешься, попроси показать содержимое.';

  @override
  String livraisonOfferTier(int from, int to, int credits) {
    String _temp0 = intl.Intl.pluralLogic(
      credits,
      locale: localeName,
      other: '$credits кредитов',
      few: '$credits кредита',
      one: '1 кредит',
    );
    return 'От $from до $to км · $_temp0 из пакета';
  }

  @override
  String get livraisonOpenAndCheck => 'Открой посылку при нём и проверь товар.';

  @override
  String get livraisonOpenMaps => 'Открыть на карте';

  @override
  String get livraisonOtherAddress => 'Выбрать другой адрес';

  @override
  String get livraisonOtherAddressHelp =>
      'Курьер приедет к твоему текущему местоположению; уточни адрес здесь.';

  @override
  String livraisonPackLine(String pack, int left, int total) {
    return 'Пакет $pack: $left из $total кредитов';
  }

  @override
  String livraisonPackedWithName(String name) {
    return 'Я упаковал(а) его и написал(а) имя $name.';
  }

  @override
  String get livraisonPaidChip => 'Доставка оплачена · смотреть';

  @override
  String get livraisonPaidHeld => 'Оплачено: деньги удерживаются до кода';

  @override
  String get livraisonPaidTitle => 'Доставка оплачена';

  @override
  String livraisonPaidTo(String name) {
    return 'Перечислено $name после ввода кода';
  }

  @override
  String get livraisonPaidToCourierOnCode =>
      'Перечисляется курьеру после ввода кода';

  @override
  String livraisonParcelFor(String name) {
    return 'Посылка для $name';
  }

  @override
  String get livraisonParcelTitle => 'Твоя посылка';

  @override
  String get livraisonPass => 'Пропустить';

  @override
  String livraisonPayAmount(String amount) {
    return 'Оплатить $amount';
  }

  @override
  String get livraisonPayCard => 'Банковская карта';

  @override
  String get livraisonPayMobileMoney => 'Счёт Mobile Money';

  @override
  String get livraisonPayMobileMoneySub => 'Flooz, T-Money, Moov Africa…';

  @override
  String get livraisonPayerMe => 'Я, сейчас';

  @override
  String livraisonPayerRecipient(String name) {
    return '$name, до выезда курьера';
  }

  @override
  String get livraisonPayerRecipientSub =>
      'Получатель получит запрос на оплату';

  @override
  String get livraisonPickedUp => 'Посылка забрана';

  @override
  String livraisonPickupAt(String name) {
    return 'Забор у $name';
  }

  @override
  String get livraisonPickupCode => 'Код выдачи — назови его курьеру';

  @override
  String get livraisonPickupCodeSub =>
      'Курьер вводит его, забирая товар: это доказательство передачи.';

  @override
  String get livraisonPickupLandmark => 'Ориентир для забора';

  @override
  String get livraisonPickupLandmarkSub => 'Виден только курьеру';

  @override
  String livraisonPickupLine(String name) {
    return 'Забор: $name';
  }

  @override
  String get livraisonPokouContact => 'Другой контакт Pokou';

  @override
  String get livraisonPositionConfirmed =>
      'Ты подтвердил адрес доставки. Твоё местоположение видит только курьер, до передачи.';

  @override
  String get livraisonPositionRecorded =>
      'Ты у двери; твоё местоположение записано.';

  @override
  String get livraisonProblem => 'Проблема с этой посылкой?';

  @override
  String livraisonRatingNote(String name) {
    return 'Оценка анонимна для $name. Три нарушения доставки приостанавливают курьера, как в Honam Аптека.';
  }

  @override
  String livraisonReceives(String name) {
    return '$name получит';
  }

  @override
  String get livraisonRecipientConfirms =>
      'Получатель подтверждает своё местоположение';

  @override
  String livraisonRecipientHasCode(String name) {
    return 'У $name есть код доставки';
  }

  @override
  String livraisonRecipientInfo(String name) {
    return '$name получит сообщение: подтвердит, где находится, и сохранит код доставки. Без Pokou получит SMS.';
  }

  @override
  String get livraisonRecipientName => 'Имя получателя';

  @override
  String livraisonRecipientNoAnswer(String name) {
    return '$name не отвечает';
  }

  @override
  String get livraisonRecipientPhone => 'Номер получателя';

  @override
  String get livraisonRefuseForbidden => 'Запрещённое содержимое';

  @override
  String get livraisonRefuseItem => 'Отказаться от товара';

  @override
  String get livraisonRefuseItemBody =>
      'Товар вернётся в магазин с курьером. Тебе вернут деньги, а поездку оплатит магазин.';

  @override
  String get livraisonRefuseNotShown => 'Отказ показать содержимое';

  @override
  String get livraisonRefusePackaging => 'Плохо упакована';

  @override
  String get livraisonRefuseParcel => 'Отказаться от посылки';

  @override
  String get livraisonRefuseParcelBody =>
      'Слишком большая, плохо упакована, запрещённое содержимое или отказ его показать. Отказ не засчитывается тебе как нарушение.';

  @override
  String get livraisonRefuseTooBig => 'Слишком большая для мотоцикла';

  @override
  String get livraisonRefuseWithReason => 'Отказаться с причиной';

  @override
  String get livraisonRelayedCallNote =>
      'Звонок через Pokou: твой номер скрыт. После забора посылки твоё местоположение больше не передаётся.';

  @override
  String get livraisonRemiseHandNote =>
      'При личной передаче ничего не меняется: без комиссии, покупатель платит, увидев товар.';

  @override
  String get livraisonRemiseSaved => 'Способ передачи сохранён';

  @override
  String get livraisonRemiseSecure =>
      'С Honam Доставка покупатель платит при заказе. Деньги удерживаются у нашего лицензированного провайдера и перечисляются тебе, как только он назовёт код, за вычетом 10 % комиссии Pokou и платёжных сборов.';

  @override
  String get livraisonRemiseSub => 'Лично или также через Honam Доставка';

  @override
  String get livraisonRemiseTitle => 'Передача товара';

  @override
  String get livraisonReportProblem => 'Сообщить о проблеме';

  @override
  String get livraisonRetry => 'Повторить';

  @override
  String livraisonReturnBody(String name) {
    return 'Верни товар $name. Тебе оплатят дорогу туда и обратно.';
  }

  @override
  String get livraisonReturnTitle => 'Возврат товара';

  @override
  String get livraisonReturnedButton => 'Товар возвращён';

  @override
  String get livraisonRidesYouAccept => 'Поездки, которые ты принимаешь';

  @override
  String get livraisonSave => 'Сохранить';

  @override
  String get livraisonSearchingBody =>
      'Сначала поездку предлагают ближайшему курьеру, у него 30 секунд на ответ.';

  @override
  String get livraisonSearchingHead => 'Ищем курьера';

  @override
  String get livraisonSearchingTitle => 'Идёт поиск';

  @override
  String livraisonSecureNotice(String name) {
    return 'Безопасная оплата: деньги удерживаются у нашего лицензированного платёжного провайдера. Курьер получит оплату, когда $name назовёт код; иначе тебе вернут деньги.';
  }

  @override
  String get livraisonSecurePayment => 'Безопасная оплата';

  @override
  String get livraisonSeeDelivery => 'Посмотреть доставку';

  @override
  String livraisonSellerHeld(
    String buyer,
    String held,
    String receives,
    String commission,
    String fees,
  ) {
    return '$buyer оплатила. $held удерживаются для тебя: ты получишь $receives, как только она назовёт код (цена минус 10 % комиссии, $commission, и $fees платёжных сборов).';
  }

  @override
  String get livraisonSendRating => 'Отправить оценку';

  @override
  String get livraisonSendTitle => 'Отправить посылку';

  @override
  String livraisonSendsYou(String name, String size) {
    return '$name отправляет тебе посылку ($size)';
  }

  @override
  String get livraisonServiceFee => 'Сервисный сбор';

  @override
  String get livraisonSetAgreedPrice => 'Указать согласованную цену';

  @override
  String get livraisonSizeLarge => 'большая';

  @override
  String get livraisonSizeLargeSub => 'Коробка, которая помещается на мотоцикл';

  @override
  String get livraisonSizeLargeTitle => 'Большая';

  @override
  String livraisonSizeMatches(String size) {
    return 'Размер совпадает: посылка ($size) помещается на мотоцикл.';
  }

  @override
  String get livraisonSizeMedium => 'средняя';

  @override
  String get livraisonSizeMediumSub => 'Сумка или обувная коробка';

  @override
  String get livraisonSizeMediumTitle => 'Средняя';

  @override
  String get livraisonSizeSmall => 'маленькая';

  @override
  String get livraisonSizeSmallSub =>
      'Помещается в руке: конверт, телефон, ключи';

  @override
  String get livraisonSizeSmallTitle => 'Маленькая';

  @override
  String get livraisonStAssigned => 'Курьер едет';

  @override
  String get livraisonStAwaitingPayment => 'К оплате';

  @override
  String get livraisonStAwaitingRecipient => 'Местоположение получателя';

  @override
  String get livraisonStCancelled => 'Отменено';

  @override
  String get livraisonStDelivered => 'Доставлено';

  @override
  String get livraisonStPickedUp => 'В пути';

  @override
  String get livraisonStRefusedDelivery => 'От товара отказались';

  @override
  String get livraisonStRefusedPickup => 'Отказ при заборе';

  @override
  String get livraisonStReturned => 'Возвращено';

  @override
  String get livraisonStReturning => 'Возврат';

  @override
  String get livraisonStSearching => 'Поиск курьера';

  @override
  String livraisonStepOf(int step, int total) {
    return 'Honam Доставка · шаг $step из $total';
  }

  @override
  String get livraisonStepParcel => 'Посылка';

  @override
  String get livraisonStepPayment => 'Оплата';

  @override
  String get livraisonStepRoute => 'Маршрут';

  @override
  String get livraisonSummaryTitle => 'Сводка';

  @override
  String get livraisonTenMinutes =>
      'Если никто не согласится за 10 минут, можно повторить или отменить бесплатно.';

  @override
  String get livraisonTileDelivery => 'Доставка';

  @override
  String get livraisonTileDeliverySub => 'Отправить посылку';

  @override
  String get livraisonTilePharmacy => 'Аптека';

  @override
  String get livraisonTilePharmacySub => 'Отправить рецепт';

  @override
  String get livraisonTotal => 'Итого';

  @override
  String get livraisonTrackDelivered => 'Доставлено';

  @override
  String get livraisonTrackOnTheWay => 'В пути';

  @override
  String get livraisonTrackPaid => 'Оплачено';

  @override
  String get livraisonTrackPicked => 'Забрано';

  @override
  String get livraisonTypeAssime => 'Honam Доставка · покупки Assimé';

  @override
  String get livraisonTypeAssimeSub =>
      'Оплачены заранее, выплата после ввода кода';

  @override
  String get livraisonTypeColis => 'Honam Доставка · посылки';

  @override
  String get livraisonTypeColisSub => 'Между двумя людьми, в твоём городе';

  @override
  String get livraisonTypeNumber => 'Ввести номер';

  @override
  String get livraisonTypePharmacy => 'Honam Аптека';

  @override
  String get livraisonTypePharmacySub => 'Рецепты, всегда предлагаются первыми';

  @override
  String get livraisonUnderstood => 'Понятно';

  @override
  String get livraisonValidateCode => 'Подтвердить код';

  @override
  String get livraisonValuablesNote =>
      'Ценную вещь передай сам: Pokou организует перевозку, но не страхует содержимое.';

  @override
  String livraisonWaitingPositionPokou(String name) {
    return '$name получил сообщение: цена определится, как только он подтвердит, где находится.';
  }

  @override
  String livraisonWaitingPositionSms(String name) {
    return '$name получил SMS со ссылкой: цена определится, как только он подтвердит, где находится.';
  }

  @override
  String get livraisonWhatInside => 'Что внутри';

  @override
  String get livraisonWherePickup => 'Где забрать посылку?';

  @override
  String get livraisonWhichSize => 'Какой размер?';

  @override
  String get livraisonWhoPays => 'Кто платит?';

  @override
  String get livraisonWhoReceives => 'Кому передать?';

  @override
  String get livraisonYourCodeIfOk =>
      'Твой код — назови его, если всё в порядке';

  @override
  String get djembeTitle => 'Джембе';

  @override
  String get djembeSubtitle => 'Спектакли, концерты, фестивали';

  @override
  String get djembeFromPosition => 'По твоему местоположению';

  @override
  String get djembeChange => 'Изменить';

  @override
  String get djembeAllCities => 'Все города';

  @override
  String get djembeSearchHint => 'Артист, место, спектакль';

  @override
  String get djembeThisWeek => 'На этой неделе';

  @override
  String get djembeCatConcert => 'Концерты';

  @override
  String get djembeCatHumour => 'Юмор';

  @override
  String get djembeCatTheatre => 'Театр';

  @override
  String get djembeCatFestival => 'Фестивали';

  @override
  String get djembeCatOther => 'Другое';

  @override
  String djembeFrom(String amount) {
    return 'От $amount';
  }

  @override
  String get djembeFreeBooking => 'Бесплатно, по записи';

  @override
  String get djembeOrganizersCertified =>
      'Каждый организатор — аккаунт Pokou certifié Pro.';

  @override
  String get djembeEmpty => 'Пока нет спектаклей';

  @override
  String get djembeEmptyBody => 'Здесь появятся спектакли твоего города.';

  @override
  String get djembeMyTickets => 'Мои билеты';

  @override
  String get djembeYourTickets => 'Твои билеты';

  @override
  String get djembeCertifiedPro => 'Pokou certifié Pro';

  @override
  String get djembeTicketCount => 'Количество билетов';

  @override
  String get djembePriceIsPaid =>
      'Указанная цена — это цена оплаты, без доплат.';

  @override
  String djembeBuyCta(int count, String amount) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count билета',
      many: '$count билетов',
      few: '$count билета',
      one: '1 билет',
    );
    return '$_temp0 · $amount';
  }

  @override
  String get djembeSoldOut => 'Мест нет';

  @override
  String get djembeSalesClosed => 'Продажа закрыта';

  @override
  String djembePostponed(String date) {
    return 'Перенесено на $date';
  }

  @override
  String get djembeCancelled => 'Спектакль отменён';

  @override
  String djembeRemaining(int count) {
    return 'Мест: $count';
  }

  @override
  String get djembePayTitle => 'Оплатить билеты';

  @override
  String get djembeToPay => 'К оплате';

  @override
  String get djembeForWhom => 'Для кого?';

  @override
  String get djembeForMe => 'Для меня';

  @override
  String get djembeForMeHint => 'Билеты появятся в разделе «Мои билеты»';

  @override
  String get djembeGift => 'Подарить близкому';

  @override
  String get djembeGiftHint => 'Он получит билеты в Pokou на своё имя';

  @override
  String get djembeChooseContact => 'Выбрать близкого';

  @override
  String get djembePayWith => 'Оплатить через';

  @override
  String get djembeMobileMoney => 'Счёт Mobile Money';

  @override
  String get djembeMobileMoneyHint => 'Счёт, привязанный к твоему профилю';

  @override
  String get djembeCard => 'Банковская карта';

  @override
  String get djembeCardHint => 'В том числе из-за границы';

  @override
  String get djembeEscrowNote =>
      'Платёжный провайдер держит деньги до спектакля. Если он отменён, тебе вернут всю сумму.';

  @override
  String djembePayCta(String amount) {
    return 'Оплатить $amount';
  }

  @override
  String get djembeBookCta => 'Забронировать';

  @override
  String get djembeBooked =>
      'Билеты забронированы: они в разделе «Мои билеты».';

  @override
  String get djembePaymentPending =>
      'Оплата выполняется. Билеты придут сразу после подтверждения.';

  @override
  String djembeTicketOf(int seq, int count, String category) {
    return 'Билет $seq из $count · $category';
  }

  @override
  String get djembeCodeChanges => 'Код меняется каждые 30 секунд';

  @override
  String djembeDoors(String date, String time) {
    return '$date · вход с $time';
  }

  @override
  String get djembeScreenshotNote =>
      'Скриншот на входе не пройдёт: код действует только в Pokou.';

  @override
  String get djembeGiveTicket => 'Отдать этот билет контакту';

  @override
  String get djembeGiveHint =>
      'Он получит его на своё имя бесплатно; перепродажа вне Pokou запрещена';

  @override
  String get djembeGiven => 'Билет передан.';

  @override
  String get djembeReceivedFrom => 'Получен в подарок';

  @override
  String get djembeTicketUsed => 'Билет использован';

  @override
  String get djembeTicketCancelled => 'Билет отменён: деньги вернут';

  @override
  String get djembeNoTickets => 'Нет билетов';

  @override
  String get djembeNoTicketsBody =>
      'Твои билеты появятся здесь, даже без сети.';

  @override
  String get djembeRequestRefund => 'Запросить возврат';

  @override
  String get djembeRefundRequested => 'Возврат запрошен.';

  @override
  String get djembeOrganizerSpace => 'Кабинет организатора · Джембе';

  @override
  String get djembeOrganizerOpened =>
      'Pokou certifié Pro · кабинет открыт твоим менеджером';

  @override
  String djembeSold(int count) {
    return 'Продано билетов: $count';
  }

  @override
  String djembeOutOf(int count) {
    return 'из $count';
  }

  @override
  String get djembeSales => 'Продажи';

  @override
  String get djembeCommission => 'Комиссия Pokou 8 %';

  @override
  String get djembePaymentFees => 'Платёжные сборы';

  @override
  String get djembePaidAfter => 'Выплата после спектакля';

  @override
  String get djembePayoutNote =>
      'Платёжный провайдер перечислит сумму через 48 ч после спектакля. Если ты его отменишь, всем покупателям вернут деньги полностью, а ты всё равно должен 8 % и сборы за возвраты.';

  @override
  String djembeFirstYear(String date) {
    return 'До $date: только комиссия. Затем Pokou certifié Pro в месяцы, когда открыта продажа.';
  }

  @override
  String djembeOwed(String amount) {
    return 'Ты должен $amount после отмены: новая продажа откроется после оплаты.';
  }

  @override
  String get djembeCreateShow => 'Создать спектакль';

  @override
  String get djembeShare => 'Поделиться';

  @override
  String get djembeControlEntries => 'Контроль входа';

  @override
  String get djembeCancelShow => 'Отменить спектакль';

  @override
  String get djembeCancelReason => 'Почему ты отменяешь?';

  @override
  String get djembeConfirm => 'Подтвердить';

  @override
  String get djembeNoShowsYet => 'Спектаклей нет: создай первый.';

  @override
  String get djembeFieldTitle => 'Название спектакля';

  @override
  String get djembeFieldArtist => 'Артист';

  @override
  String get djembeFieldVenue => 'Место';

  @override
  String get djembeFieldCity => 'Город';

  @override
  String get djembeFieldDate => 'Дата и время';

  @override
  String get djembeFieldType => 'Жанр';

  @override
  String get djembeFieldCategory => 'Категория (Стандарт, VIP…)';

  @override
  String get djembeFieldPrice => 'Цена в FCFA (0 = бесплатно)';

  @override
  String get djembeFieldCapacity => 'Мест';

  @override
  String get djembeAddCategory => 'Добавить категорию';

  @override
  String get djembeOpenBoxOffice => 'Открыть продажу';

  @override
  String get djembeFillAll =>
      'Заполни название, место, город, дату и хотя бы одну категорию.';

  @override
  String get djembeFreeCommission => 'Бесплатно по записи: без комиссии.';

  @override
  String get djembeControlTitle => 'Контроль входа';

  @override
  String get djembeGateDefault => 'Вход 1';

  @override
  String get djembeAimCode => 'Наведи камеру на код билета';

  @override
  String get djembeValid => 'Билет действителен';

  @override
  String get djembeAlreadyUsed => 'Билет уже использован';

  @override
  String djembeAlreadyUsedAt(String time, String gate) {
    return 'Отказ: вход в $time через $gate';
  }

  @override
  String get djembeInvalid => 'Код отклонён';

  @override
  String get djembeInvalidHint =>
      'Скриншот, другой спектакль или билет передан.';

  @override
  String get djembeEntries => 'Вход';

  @override
  String djembeEntriesCount(int entered, int total) {
    return '$entered из $total';
  }

  @override
  String get djembeOfflineNote =>
      'Работает и без сети: список билетов загружается до открытия входа.';

  @override
  String get djembeLoadList => 'Загрузить список билетов';

  @override
  String get djembeListNotYet => 'Список загружается за 24 ч до спектакля.';

  @override
  String djembePendingSync(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Входов к отправке: $count',
      one: '1 вход к отправке',
    );
    return '$_temp0';
  }

  @override
  String get djembeSyncNow => 'Отправить';

  @override
  String djembeEntryValidated(String time) {
    return '$time · вход подтверждён';
  }

  @override
  String djembeEntryRefused(String time) {
    return '$time · отказ';
  }

  @override
  String get djembeTypeCode => 'Ввести код';

  @override
  String get djembeOrganizerEntry => 'Кабинет организатора';

  @override
  String get djembeOrganizerEntryHint => 'Продажи, выплаты и контроль входа';

  @override
  String get djembeNoContacts => 'В твоей книге нет контактов Pokou.';

  @override
  String get groceryTitle => 'Grocery';

  @override
  String get grocerySubtitle => 'Твои покупки с доставкой Win Pokou';

  @override
  String get groceryStep1 => 'Отправь список в магазин';

  @override
  String get groceryStep1b => 'Текстом, фото или голосовым сообщением';

  @override
  String get groceryStep2 => 'Он ответит суммой';

  @override
  String get groceryStep2b => 'И что отсутствует, или замену';

  @override
  String get groceryStep3 => 'Ты платишь в Pokou';

  @override
  String get groceryStep3b => 'Счёт Mobile Money или карта';

  @override
  String get groceryStep4 => 'Курьер Win Pokou доставит';

  @override
  String get groceryStep4b => 'Тебе или близкому';

  @override
  String get groceryStores => 'Магазины-партнёры';

  @override
  String groceryStoresIn(String city) {
    return 'Магазины-партнёры: $city';
  }

  @override
  String groceryRespondsIn(String area, int minutes) {
    return '$area · ответ за $minutes мин';
  }

  @override
  String get groceryMyList => 'Мой список';

  @override
  String get groceryNoCatalog =>
      'Без каталога: магазин сам скажет, что есть и почём. Pokou не трогает покупки, он занимается доставкой.';

  @override
  String get groceryNoStores => 'Здесь пока нет магазинов-партнёров';

  @override
  String get groceryMyOrders => 'Мои покупки';

  @override
  String get groceryNoOrders => 'Нет заказов';

  @override
  String get groceryYourList => 'Твой список';

  @override
  String groceryFor(String name) {
    return 'Для: $name';
  }

  @override
  String get groceryListHint =>
      'Ароматный рис 5 кг\nРастительное масло 1 л × 2…';

  @override
  String get groceryPhoto => 'Фото списка';

  @override
  String get groceryVoice => 'Голосовое сообщение';

  @override
  String get groceryVoiceStop => 'Остановить запись';

  @override
  String get groceryAttached => 'прикреплено';

  @override
  String get groceryDeliverTo => 'Доставить';

  @override
  String get groceryMyPosition => 'Моё местоположение';

  @override
  String get groceryOtherAddress => 'Другой адрес';

  @override
  String get groceryRelative => 'Близкому';

  @override
  String get groceryRecipientName => 'Имя близкого';

  @override
  String get groceryRecipientPhone => 'Его номер';

  @override
  String get groceryAddress => 'Адрес или ориентир';

  @override
  String get grocerySlot => 'Время доставки';

  @override
  String get grocerySlotHint => 'Сегодня, с 17 до 18';

  @override
  String get groceryEquivalent => 'Принять замену';

  @override
  String get groceryEquivalentHint =>
      'Если товара нет, магазин предложит другой';

  @override
  String grocerySendTo(String store) {
    return 'Отправить в $store';
  }

  @override
  String get grocerySent => 'Список отправлен: магазин ответит здесь.';

  @override
  String get groceryWaitingAnswer => 'Магазин готовит ответ';

  @override
  String groceryAnswerFrom(String store) {
    return 'Ответ: $store';
  }

  @override
  String groceryAnswerValid(String time) {
    return 'Получен в $time · действует 1 ч';
  }

  @override
  String get groceryStepSent => 'Отправлен';

  @override
  String get groceryStepAnswer => 'Ответ';

  @override
  String get groceryStepPaid => 'Оплачен';

  @override
  String get groceryStepReady => 'Готов';

  @override
  String get groceryStepOnWay => 'В пути';

  @override
  String get groceryStepDelivered => 'Доставлен';

  @override
  String get groceryEquivalentTag => 'Замена';

  @override
  String get groceryMissingTag => 'Нет в наличии';

  @override
  String get groceryItemOk => 'Есть';

  @override
  String groceryGroceries(String kg) {
    return 'Покупки · $kg кг';
  }

  @override
  String groceryGroceriesStore(String store) {
    return 'Покупки · $store';
  }

  @override
  String get groceryCourse => 'Доставка Win Pokou';

  @override
  String get groceryCourseHeavy => 'Доставка, корзина более 10 кг';

  @override
  String get groceryHeavy => 'Корзина более 10 кг';

  @override
  String get groceryVeryHeavy => 'Корзина более 25 кг (автомобиль)';

  @override
  String get groceryServiceFee => 'Сервисный сбор';

  @override
  String get groceryTotal => 'Итого к оплате';

  @override
  String get groceryEscrowNote =>
      'Ты платишь в Pokou; платёжный провайдер держит деньги до доставки.';

  @override
  String get groceryRefuse => 'Отказаться';

  @override
  String get groceryExpired => 'Ответ устарел: отправь список заново.';

  @override
  String get groceryPayTitle => 'Оплатить покупки';

  @override
  String get groceryPaymentPending =>
      'Оплата выполняется. Магазин начнёт сборку после подтверждения.';

  @override
  String groceryDeliveredTo(String name, String address) {
    return 'Доставка: $name · $address';
  }

  @override
  String get groceryCodeHolder => 'получатель получает код';

  @override
  String get groceryPayEscrow =>
      'Платёжный провайдер держит деньги. Когда получатель назовёт код, он заплатит курьеру и магазину. Если доставка не состоится, деньги вернут.';

  @override
  String groceryTrackTitle(String store) {
    return 'Покупки: $store';
  }

  @override
  String groceryCourierOnWay(String name) {
    return '$name занимается твоими покупками';
  }

  @override
  String get groceryDeliveryCode => 'Код доставки';

  @override
  String get groceryCodeNote =>
      'Получатель называет его курьеру, когда покупки у него в руках.';

  @override
  String groceryPaidNote(String amount) {
    return 'Ты заплатил $amount в Pokou. Провайдер держит деньги и заплатит магазину и курьеру, когда получатель назовёт код.';
  }

  @override
  String get groceryFailed => 'Доставка не удалась: деньги вернут полностью.';

  @override
  String get groceryCancelledStore => 'Заказ отменён.';

  @override
  String get groceryStoreSpace => 'Списки и доставки · кабинет магазина';

  @override
  String get groceryStoreOpened =>
      'Партнёр Pokou · кабинет открыт твоим менеджером';

  @override
  String get groceryStoreEntry => 'Кабинет магазина';

  @override
  String get groceryStoreEntryHint => 'Списки клиентов, доставки и выплаты';

  @override
  String get groceryNewLists => 'Новые списки';

  @override
  String get groceryNothingNew => 'Пока ничего.';

  @override
  String get groceryTagNew => 'Новый';

  @override
  String get groceryToDeliver => 'К доставке';

  @override
  String get groceryCourierComing => 'Курьер в пути';

  @override
  String get groceryMarkReady => 'Готово';

  @override
  String groceryDeliveredAt(String time) {
    return 'Доставлен в $time · код назван';
  }

  @override
  String get groceryPayouts => 'Выплаты';

  @override
  String get groceryTonightPayout => 'Выплата сегодня вечером';

  @override
  String groceryOrdersDelivered(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Доставлено заказов: $count',
      one: '1 заказ доставлен',
    );
    return '$_temp0';
  }

  @override
  String get groceryNothingToPay =>
      'Тебе ничего не нужно платить: провайдер заплатит курьеру, а продажи придут одной выплатой в день.';

  @override
  String get groceryAnswerWithAmount => 'Ответить суммой';

  @override
  String get groceryItemName => 'Товар';

  @override
  String get groceryItemDetail => 'Количество';

  @override
  String get groceryItemPrice => 'Цена';

  @override
  String get groceryAddItem => 'Добавить товар';

  @override
  String get groceryWeight => 'Вес корзины (кг)';

  @override
  String get groceryNote => 'Сообщение клиенту';

  @override
  String get grocerySendAnswer => 'Отправить ответ';

  @override
  String get groceryAnswerIncomplete =>
      'Укажи хотя бы одну цену и вес корзины.';

  @override
  String get groceryAnswerNote =>
      'Pokou добавит доставку, доплату за тяжёлую корзину и сервисный сбор 200 FCFA. Ответ действует 1 ч.';

  @override
  String get groceryPaidTonight => 'Выплата сегодня в 20:00';

  @override
  String groceryOnAccount(String account) {
    return 'На твой счёт $account';
  }

  @override
  String grocerySalesDelivered(int count) {
    return 'Доставленные продажи · заказов: $count';
  }

  @override
  String groceryPokouFee(int count) {
    return 'Сбор Pokou · $count × 200 FCFA';
  }

  @override
  String get groceryPaid => 'Выплачено';

  @override
  String get groceryDayOrders => 'Заказы за день';

  @override
  String get groceryPayoutNote =>
      'Каждый вечер платёжный провайдер перечисляет тебе заказы, доставленные за день. Курьерам платят отдельно. Сбор Pokou и комиссии уже вычтены: счетов к оплате нет.';

  @override
  String get groceryRidesTitle => 'Доставки Grocery';

  @override
  String get groceryNoRides => 'Пока нет доставок Grocery';

  @override
  String get groceryMyRides => 'Мои доставки Grocery';

  @override
  String groceryCourierCard(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Доставок Grocery: $count',
      one: '1 доставка Grocery',
      zero: 'Доставки Grocery',
    );
    return '$_temp0';
  }

  @override
  String get groceryNewRide => 'Новая доставка · ответь за 30 секунд';

  @override
  String groceryRideCredits(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Кредитов: $count',
      one: '1 кредит',
    );
    return '$_temp0';
  }

  @override
  String groceryRideTag(String kg) {
    return 'Grocery · покупки $kg кг';
  }

  @override
  String groceryPickupAt(String store) {
    return 'Забрать: $store';
  }

  @override
  String groceryDeliverAt(String name, String address) {
    return 'Доставка: $name, $address';
  }

  @override
  String get groceryHeavyNote =>
      'Более 10 кг: мотоцикл с кофром или автомобиль, с доплатой; более 25 кг: только автомобиль. Провайдер заплатит, как только получатель назовёт код.';

  @override
  String get groceryPass => 'Пропустить';

  @override
  String get groceryAccept => 'Принять';

  @override
  String get groceryPickedUp => 'Покупки у меня';

  @override
  String get groceryEnterCode => 'Код получателя';

  @override
  String get groceryDeliver => 'Подтвердить передачу';

  @override
  String get groceryFail => 'Доставка невозможна';

  @override
  String get pharmaTabletBrand => 'Honam Аптека';

  @override
  String get pharmaTabletCouriers => 'Курьеры';

  @override
  String get pharmaTabletOpenTitle => 'Аптека открыта';

  @override
  String get pharmaTabletOpenBody => 'Пациенты поблизости вас видят';

  @override
  String get pharmaTabletHiddenTitle => 'Аптека не видна';

  @override
  String get pharmaTabletSelect => 'Выберите заказ';

  @override
  String get pharmaTabletSelectBody =>
      'Подробности появятся здесь, рядом со списком.';

  @override
  String tindaRateStar(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count звезды',
      many: '$count звёзд',
      few: '$count звезды',
      one: '1 звезда',
    );
    return '$_temp0';
  }

  @override
  String get mapsItinerary => 'Маршрут';

  @override
  String get mapsCall => 'Позвонить';

  @override
  String get mapsMessage => 'Сообщение';

  @override
  String mapsDistance(String distance) {
    return '$distance км';
  }

  @override
  String mapsDistanceDuration(String distance, int minutes) {
    return '$distance км · $minutes мин';
  }

  @override
  String get mapsAsTheCrowFlies => 'по прямой';

  @override
  String get mapsNextPickup => 'следующий этап: забрать заказ';

  @override
  String get mapsNextDropoff => 'следующий этап: вручение';

  @override
  String get mapsCourier => 'Курьер';

  @override
  String get mapsPickup => 'Точка получения';

  @override
  String get mapsDropoff => 'Точка вручения';

  @override
  String get mapsDirectionsFailed => 'Не удалось открыть Google Maps';

  @override
  String get mapsPlaceSearchTitle => 'Найти адрес';

  @override
  String get mapsPlaceSearchHint => 'Район, улица, ориентир…';

  @override
  String get mapsPlaceNone => 'Ничего не найдено. Попробуй район или ориентир.';

  @override
  String get mapsPlaceFailed => 'Сейчас это место не найти. Попробуй ещё раз.';

  @override
  String get mapsSearchAddress => 'Найти адрес';

  @override
  String get mapsCourierComesToAddress => 'Курьер приедет по этому адресу.';
}
