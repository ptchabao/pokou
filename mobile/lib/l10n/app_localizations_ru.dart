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
      'Оплата через CashPay. Счёт доступен в вашем аккаунте.';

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
  String get aboutAblavi =>
      '«Абла» на языке эве — так называют девочек, родившихся во вторник.';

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
      'Баба — искусственный интеллект: только сообщения, которые вы ей пишете, отправляются в её ИИ-сервис, с вашего согласия. Она не читает другие ваши чаты и никогда не попросит код из SMS.';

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
      'Оповещение присылает не более одного уведомления в день.';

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
    return '$amount без НДС, один раз, мобильными деньгами или картой';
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
    return 'Оплатить $amount с НДС';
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
    return 'Confirmez-vous avoir reçu $amount sur votre compte Mobile Money ? La commande passe en préparation et 100 FCFA HT sont décomptés de votre crédit.';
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
      'Paiement par CashPay : mobile money ou carte';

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
  String get offiCreditSubtitle => '100 FCFA HT par commande payée';

  @override
  String get offiCreditBalance => 'Crédit HT';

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
  String get honamPPhotoHelp => 'Видна вся страница, включая имя врача.';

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
  String get courierBecome => 'Я присоединяюсь к Win Pokou';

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
    return '$amount в месяц';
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
      '5 бесплатных поездок и 2 месяца членства в подарок: вы платите только за пакет';

  @override
  String get courierLaunchLine => 'Si Honam vient d’ouvrir dans ta ville';

  @override
  String get courierLetGo => 'Laisser passer cette course';

  @override
  String courierMembershipAndPack(String pack) {
    return 'Членство и пакет $pack';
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
      'Права A для мотоцикла, B для автомобиля; иначе велосипед или пешком для близких поездок';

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
  String get courierOfferTitle => 'Присоединяйтесь к Win Pokou';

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
    return 'Payer $amount par CashPay';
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
    return 'Присоединиться к Win Pokou · шаг $step из $total';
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
  String get courierThenWinPokou => 'Затем — членство Win Pokou';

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
  String get courierYouNeed => 'Нужно';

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
  String get courierBecomeHonam => 'Присоединиться к Win Pokou';

  @override
  String get courierOfferSubtitle => 'Payé à chaque course, près de chez toi';

  @override
  String get courierLaunchShort => 'Запуск · членство в подарок';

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
  String get courierBannerTitle => 'Зарабатывай от 1 000 FCFA за поездку';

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
  String get statusReplyUnavailable => 'Этот статус истёк или был удалён.';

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
      one: 'Ты получишь 1 бесплатную поездку, когда друг выполнит первую доставку. Приглашение получат только люди от 18 лет в городе, где работает Honam.',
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
  String get officineRegBenefitInvoices =>
      'Счета CashPay для вашей бухгалтерии';

  @override
  String get officineRegNoPaymentYet =>
      'Никаких платежей до проверки аптеки. Затем вы платите через CashPay: Mobile Money или карта.';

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
    return '$amount с НДС через CashPay';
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
}
