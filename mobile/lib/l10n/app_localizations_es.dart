// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class LEs extends L {
  LEs([String locale = 'es']) : super(locale);

  @override
  String get appName => 'Pokou';

  @override
  String get actionCancel => 'Cancelar';

  @override
  String get actionConfirm => 'Confirmar';

  @override
  String get actionSave => 'Guardar';

  @override
  String get actionDelete => 'Eliminar';

  @override
  String get actionRetry => 'Reintentar';

  @override
  String get actionContinue => 'Continuar';

  @override
  String get actionClose => 'Cerrar';

  @override
  String get actionShare => 'Compartir';

  @override
  String get actionSearch => 'Buscar';

  @override
  String get actionAdd => 'Añadir';

  @override
  String get actionRemove => 'Quitar';

  @override
  String get actionSend => 'Enviar';

  @override
  String get actionJoin => 'Unirse';

  @override
  String get actionCreate => 'Crear';

  @override
  String get navChats => 'Chats';

  @override
  String get navStatus => 'Estados';

  @override
  String get navCalls => 'Llamadas';

  @override
  String get navMarket => 'Mercado';

  @override
  String get chatsEmptyTitle => 'Sin chats';

  @override
  String get chatsEmptyBody => 'Tus conversaciones aparecerán aquí.';

  @override
  String get chatsSearchHint => 'Buscar';

  @override
  String get chatsTyping => 'escribiendo…';

  @override
  String chatsTypingNamed(String name) {
    return '$name está escribiendo…';
  }

  @override
  String get chatsUnknownContact => 'no está en tus contactos';

  @override
  String get chatsNoMessageYet => 'Aún no hay mensajes';

  @override
  String chatsYouPrefix(String message) {
    return 'Tú: $message';
  }

  @override
  String chatsGroupCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count grupos',
      one: '1 grupo',
      zero: 'Ningún grupo',
    );
    return '$_temp0';
  }

  @override
  String get newChatTitle => 'Nuevo chat';

  @override
  String get newChatSearchHint => 'Buscar un contacto';

  @override
  String get newChatNewGroup => 'Nuevo grupo';

  @override
  String get newChatNewCommunity => 'Nueva comunidad';

  @override
  String get newChatJoinByLink => 'Unirse con un enlace';

  @override
  String get newChatOnPokou => 'En Pokou Messenger';

  @override
  String get newChatInvite => 'Invitar a Pokou Messenger';

  @override
  String get newChatNoMatch => 'Ningún contacto coincide.';

  @override
  String get newChatNoRegisteredContact =>
      'Ninguno de tus contactos usa Pokou todavía.';

  @override
  String conversationSayHello(String name) {
    return 'Saluda a $name.';
  }

  @override
  String get conversationMessageHint => 'Mensaje';

  @override
  String get conversationEdit => 'Editar';

  @override
  String get conversationForward => 'Reenviar';

  @override
  String get conversationReply => 'Responder';

  @override
  String get conversationEditWindowOver =>
      'Este mensaje ya no se puede editar.';

  @override
  String get mediaPhoto => 'Foto';

  @override
  String get mediaVideo => 'Vídeo';

  @override
  String get mediaVoice => 'Mensaje de voz';

  @override
  String get mediaDocument => 'Documento';

  @override
  String get mediaLocation => 'Ubicación';

  @override
  String get offlineTitle => 'Sin conexión';

  @override
  String get offlineBody =>
      'Verás lo que ya está en este dispositivo. El resto llegará cuando vuelva la red.';

  @override
  String get offlineNothingCached =>
      'Todavía no hay nada guardado en este dispositivo.';

  @override
  String get offlineSending => 'Pendiente de envío';

  @override
  String get errorNetwork => 'No se puede conectar. Revisa tu red.';

  @override
  String get twoStepTitle => 'Verificación en dos pasos';

  @override
  String get twoStepBody =>
      'Esta cuenta está protegida por un código. Introdúcelo para terminar de iniciar sesión.';

  @override
  String get twoStepHint => 'Código de la cuenta';

  @override
  String get errorGeneric => 'Algo salió mal.';

  @override
  String get profileTitle => 'Perfil';

  @override
  String get profileLanguage => 'Idioma';

  @override
  String get profileLanguageSystem => 'Idioma del teléfono';

  @override
  String get profileLanguageSubtitle => 'Elige el idioma de la aplicación';

  @override
  String get languageFrench => 'Francés';

  @override
  String get languageEnglish => 'Inglés';

  @override
  String get languageSpanish => 'Español';

  @override
  String get languageRussian => 'Ruso';

  @override
  String get languageArabic => 'Árabe';

  @override
  String get languageItalian => 'Italiano';

  @override
  String get sparkTitle => 'Spark';

  @override
  String get sparkSubtitle => 'La cita de hoy';

  @override
  String get sparkTabDiscover => 'Descubrir';

  @override
  String get sparkTabMatches => 'Coincidencias';

  @override
  String get sparkTabDates => 'Citas';

  @override
  String get sparkTabMe => 'Yo';

  @override
  String get sparkAddPhoto => 'Añadir una foto';

  @override
  String get sparkNoPhotoWarning =>
      'Añade una foto — sin ella casi nadie da like';

  @override
  String sparkPhotoCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fotos',
      one: '1 foto',
    );
    return '$_temp0';
  }

  @override
  String get sparkLike => 'Me gusta';

  @override
  String get sparkPass => 'Pasar';

  @override
  String get sparkAgeRestricted => 'Spark es solo para mayores de 18 años.';

  @override
  String get navProfile => 'Perfil';

  @override
  String get authWelcome => 'Bienvenido a Pokou';

  @override
  String get authSubtitle =>
      'Introduce tu número y te enviamos un código. ¿Nuevo en Pokou? Tu cuenta se crea en este paso.';

  @override
  String get authPhoneHint => 'Tu número';

  @override
  String get authPrivacyNote =>
      'Inicio de sesión seguro. Tu número solo sirve para verificar tu identidad.';

  @override
  String get authVerifyTitle => 'Verificación';

  @override
  String authCodeSentTo(String phone) {
    return 'Introduce el código de 6 dígitos enviado al $phone';
  }

  @override
  String get authChangeNumber => 'Cambiar número';

  @override
  String authResendIn(String time) {
    return 'Reenviar el código en $time';
  }

  @override
  String get authResendSms => 'Reenviar por SMS';

  @override
  String get authResendWhatsapp => 'Reenviar por WhatsApp';

  @override
  String get authCodeSentSms => 'Se envió un nuevo código por SMS.';

  @override
  String get authCodeSentWhatsapp => 'Se envió un nuevo código por WhatsApp.';

  @override
  String get otpCallByPhone => 'Recibir el código por llamada';

  @override
  String otpCallByPhoneIn(String time) {
    return 'Recibir el código por llamada (en $time)';
  }

  @override
  String get otpCallSent => 'Recibirás una llamada que te dirá el código.';

  @override
  String get chatsPin => 'Fijar';

  @override
  String get chatsUnpin => 'No fijar';

  @override
  String get chatsArchive => 'Archivar';

  @override
  String get chatsUnarchive => 'Desarchivar';

  @override
  String get chatsMute => 'Silenciar';

  @override
  String get chatsUnmute => 'Reactivar sonido';

  @override
  String get chatsTag => 'Etiquetar';

  @override
  String chatsTagNamed(String name) {
    return 'Etiquetar a $name';
  }

  @override
  String get chatsBlock => 'Bloquear';

  @override
  String chatsBlockTitle(String name) {
    return '¿Bloquear a $name?';
  }

  @override
  String get chatsBlockBody =>
      'Esta persona ya no podrá escribirte ni llamarte. No se le avisará.';

  @override
  String get chatsPinLimit => 'Ya hay tres chats fijados, que es el máximo.';

  @override
  String get chatsMute8h => '8 horas';

  @override
  String get chatsMute1w => '1 semana';

  @override
  String get chatsMuteAlways => 'Siempre';

  @override
  String get chatsAddContact => 'Añadir a mis contactos';

  @override
  String get chatsActionFailed => 'No se pudo hacer ahora mismo.';

  @override
  String get chatsNoResult => 'Sin resultados.';

  @override
  String get chatsConnectFailed => 'No se puede conectar.';

  @override
  String get navModules => 'Módulos';

  @override
  String get navBroadcasts => 'Listas de difusión';

  @override
  String get navYou => 'Tú';

  @override
  String get convProductFallback => 'Producto';

  @override
  String get convOrderUpdated => 'Pedido actualizado';

  @override
  String get convReactionFailed => 'No se pudo reaccionar.';

  @override
  String get convPermissionDenied => 'Permiso denegado.';

  @override
  String get convAttachDocument => 'Documento';

  @override
  String get convAttachGallery => 'Foto (galería)';

  @override
  String get convAttachVideo => 'Vídeo (galería)';

  @override
  String get convAttachCamera => 'Cámara';

  @override
  String get convEditTitle => 'Editar mensaje';

  @override
  String get convEditHint => 'Tu mensaje';

  @override
  String convForwarded(String name) {
    return 'Mensaje reenviado a $name.';
  }

  @override
  String get convForwardFailed => 'No se pudo reenviar.';

  @override
  String get convRecordVoice => 'Grabar una nota de voz';

  @override
  String get mediaVoiceNote => 'Nota de voz';

  @override
  String get mediaMessage => 'Mensaje';

  @override
  String get newChatInviteAction => 'Invitar';

  @override
  String get profileGallery => 'Galería';

  @override
  String get profileCamera => 'Cámara';

  @override
  String get profileEdit => 'Editar perfil';

  @override
  String get profileFullName => 'Nombre completo';

  @override
  String get profileAbout => 'Acerca de';

  @override
  String get profileUpdateFailed => 'No se pudo actualizar.';

  @override
  String get profileVerifiedPhone => 'Identidad verificada por teléfono';

  @override
  String get profilePrivacySecurity => 'Privacidad y seguridad';

  @override
  String get profileShieldMode => 'Modo Escudo';

  @override
  String get profileShieldOn => 'Modo Escudo activado';

  @override
  String get profileShieldOff => 'Modo Escudo desactivado';

  @override
  String get profileConnection => 'Conexión';

  @override
  String get profileEncryptedTls => 'Cifrada (TLS)';

  @override
  String get profileStatusVisibility => 'Visibilidad de los estados';

  @override
  String get commonEnabled => 'Activado';

  @override
  String get commonDisabled => 'Desactivado';

  @override
  String get commonLoading => 'Cargando…';

  @override
  String get profileDevices => 'Dispositivos vinculados';

  @override
  String get profileNotifications => 'Notificaciones';

  @override
  String get profileStorage => 'Almacenamiento y datos';

  @override
  String get profileDataSaver => 'Ahorro de datos';

  @override
  String get profileSystemPrefs => 'Preferencias del sistema';

  @override
  String get profileSignOut => 'Cerrar sesión';

  @override
  String modulesActivated(String name) {
    return '$name está activado.';
  }

  @override
  String get modulesUnavailable => 'Módulos no disponibles';

  @override
  String get modulesCheckNetwork =>
      'Comprueba tu conexión e inténtalo de nuevo.';

  @override
  String get modulesEmptyTitle => 'Nada que añadir por ahora';

  @override
  String get modulesEmptyBody =>
      'Los nuevos módulos aparecerán aquí. No tienes que hacer nada mientras tanto.';

  @override
  String get modulesMine => 'Mis apps';

  @override
  String get modulesRecommended => 'Recomendados';

  @override
  String get modulesRecommendedBy => 'Elegidos por nuestro equipo';

  @override
  String get modulesPopular => 'Populares';

  @override
  String get modulesPopularSub => 'Los más activados ahora mismo';

  @override
  String get modulesEnable => 'Activar';

  @override
  String get modulesDisable => 'Desactivar';

  @override
  String get modulesEnableFailed => 'No se pudo activar.';

  @override
  String modulesComingSoon(String name) {
    return '$name llegará pronto. Actualiza la app para tenerlo en cuanto salga.';
  }

  @override
  String modulesUserCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count personas lo usan',
      one: '1 persona lo usa',
    );
    return '$_temp0';
  }

  @override
  String get sparkEnableLocation => 'Activa la ubicación en tu teléfono.';

  @override
  String get sparkLocationNeeded =>
      'Sin ubicación, Spark no puede saber quién está cerca de ti.';

  @override
  String get sparkLocationFailed => 'No se pudo obtener tu ubicación.';

  @override
  String get sparkFeedUnavailable => 'Flujo no disponible';

  @override
  String get sparkPickIntentTitle => 'Elige tu carta del momento';

  @override
  String get sparkPickIntentBody =>
      'Di qué buscas hoy para ver quién busca lo mismo.';

  @override
  String get sparkLocationStale => 'Tu ubicación no está actualizada';

  @override
  String get sparkLocationStaleBody =>
      'Spark solo muestra gente a menos de 5 km. Sin ubicación reciente no puede mostrar nada.';

  @override
  String get sparkShareLocation => 'Compartir mi ubicación';

  @override
  String get sparkQuotaTitle => 'Ya viste los perfiles de hoy';

  @override
  String get sparkQuotaBody =>
      'Vuelve mañana o consigue Spark+ para ver sin límite.';

  @override
  String get sparkNobodyTitle => 'Nadie por ahora';

  @override
  String get sparkNobodyBody =>
      'Poca gente busca lo mismo aquí y ahora. Inténtalo más tarde o cambia de carta.';

  @override
  String get sparkPickCard => 'Elige tu carta';

  @override
  String get sparkTodayLooking => 'Lo que buscas hoy';

  @override
  String get sparkCardExpired => 'Tu carta ha expirado';

  @override
  String sparkHoursLeft(int hours) {
    return 'Quedan $hours h';
  }

  @override
  String sparkMinutesLeft(int minutes) {
    return 'Quedan $minutes min';
  }

  @override
  String get sparkIntentSheetTitle => 'Hoy busco';

  @override
  String get sparkIntentSheetBody =>
      'Tu carta expira en 24 h. Solo verás gente que eligió lo mismo.';

  @override
  String get sparkLikesExhausted =>
      'Se acabaron tus likes de hoy. Consigue un paquete en «Yo».';

  @override
  String get sparkMatchesUnavailable => 'Coincidencias no disponibles';

  @override
  String get sparkNoMatchTitle => 'Todavía ninguna coincidencia';

  @override
  String get sparkNoMatchBody =>
      'Cuando os gustáis los dos, se abre una sala de diez minutos. Ahí es donde se juega todo.';

  @override
  String get sparkOpenRooms => 'Salas abiertas';

  @override
  String get sparkRoomsClose => 'Se cierran solas';

  @override
  String get sparkMyMatches => 'Mis coincidencias';

  @override
  String get sparkNext => 'Siguiente';

  @override
  String get sparkPhotoFailed => 'No se pudo añadir la foto.';

  @override
  String get sparkGoFaster => 'Ir más rápido';

  @override
  String get sparkNoExpiry => 'Sin caducidad';

  @override
  String get sparkPlusActive => 'Activo — amplía tu suscripción';

  @override
  String get sparkPlusPitch => 'Perfiles ilimitados, un mes';

  @override
  String get sparkBoost => 'Perfil destacado';

  @override
  String get sparkBoostPitch => 'En lo alto del flujo durante una hora';

  @override
  String get sparkAroundMe => 'A mi alrededor';

  @override
  String get sparkSafety => 'Seguridad';

  @override
  String get sparkSafetyPitch => 'Alerta discreta y círculo de confianza';

  @override
  String get sparkWingman => 'La opinión de mis amigos';

  @override
  String get sparkWingmanPitch => 'Perfiles sobre los que te piden opinión';

  @override
  String get sparkUploading => 'Enviando…';

  @override
  String get sparkKarma => 'Street Cred';

  @override
  String get sparkCanInvite => 'Puedes invitar';

  @override
  String get sparkCannotInvite =>
      'Demasiado bajo para invitar. Cumple tus citas.';

  @override
  String sparkLikersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count personas te dieron like',
      one: 'Una persona te dio like',
    );
    return '$_temp0';
  }

  @override
  String get sparkSeeWho => 'Ver quién';

  @override
  String get sparkFindInDiscover => 'Encuéntralos en Descubrir.';

  @override
  String get sparkPaymentPendingLikers =>
      'La lista se abrirá en cuanto se confirme el pago.';

  @override
  String get sparkPaymentPendingLikes =>
      'Tus likes llegarán en cuanto se confirme el pago.';

  @override
  String get sparkPaymentPendingPlus =>
      'Spark+ se activará en cuanto se confirme el pago.';

  @override
  String get sparkPaymentPendingBoost =>
      'Tu perfil subirá en cuanto se confirme el pago.';

  @override
  String get sparkBirthDateLabel => 'Tu fecha de nacimiento';

  @override
  String get sparkNameAndBirthNeeded =>
      'Un nombre y una fecha de nacimiento, como mínimo.';

  @override
  String get sparkProfileFailed => 'No se pudo crear el perfil.';

  @override
  String get sparkCreateProfile => 'Crea tu perfil';

  @override
  String get sparkStep1Title => 'Dices qué buscas, hoy';

  @override
  String get sparkStep1Body =>
      'Tu carta caduca en 24 h. Solo ves gente que busca lo mismo, a menos de 5 km.';

  @override
  String get sparkStep2Title => 'Diez minutos de voz antes de escribir';

  @override
  String get sparkStep2Body =>
      'Tras un match se abre una sala: solo voz y stickers. Los perfiles falsos no la superan.';

  @override
  String get sparkStep3Title => 'Tus allegados saben dónde estás';

  @override
  String get sparkStep3Body =>
      'Un gesto discreto avisa a tu círculo con tu ubicación. También te preguntamos si todo va bien durante la cita.';

  @override
  String get sparkSeparateTitle => 'Tu perfil está separado de Pokou';

  @override
  String get sparkSeparateBody =>
      'Tu nombre y número de Pokou nunca se muestran aquí. Elige qué quieres mostrar.';

  @override
  String get sparkDisplayName => 'Nombre visible';

  @override
  String get sparkNameExample => 'Ej.: Ama';

  @override
  String get sparkBirthDate => 'Fecha de nacimiento';

  @override
  String get sparkBirthDateLocked => 'No podrá cambiarse después.';

  @override
  String get sparkChoose => 'Elegir';

  @override
  String get sparkYouAre => 'Eres';

  @override
  String get sparkWoman => 'Una mujer';

  @override
  String get sparkMan => 'Un hombre';

  @override
  String get sparkOther => 'Otro';

  @override
  String get sparkBioLabel => 'Dos palabras sobre ti (opcional)';

  @override
  String get sparkBioHint => 'Lo que conviene saber antes de conocerte';

  @override
  String get sparkCreateAction => 'Crear mi perfil';

  @override
  String get truthSubtitle => 'Una pregunta pagada, una respuesta libre';

  @override
  String get truthAsk => 'Hacer una pregunta';

  @override
  String get truthForMe => 'Para mí';

  @override
  String get truthMine => 'Mis preguntas';

  @override
  String get truthUnavailable => 'Preguntas no disponibles';

  @override
  String get truthEmptyTitle => 'Sin preguntas por ahora';

  @override
  String get truthEmptyBody =>
      'Cuando alguien pague por hacerte una pregunta, aparecerá aquí. Seguirás siendo libre de rechazar.';

  @override
  String get truthYourAnswer => 'Tu respuesta';

  @override
  String get truthAnswerPrivacy =>
      'Solo va a la persona que pagó. Pokou no la republica en ningún sitio.';

  @override
  String get truthWhatToSay => 'Lo que quieres decir';

  @override
  String get truthSendAnswer => 'Enviar mi respuesta';

  @override
  String get truthAskedAnon => 'Preguntado de forma anónima';

  @override
  String get truthDecline => 'Rechazar';

  @override
  String get truthAnswer => 'Responder';

  @override
  String get truthDeclineFree =>
      'Rechazar no te cuesta nada. Solo cobras si respondes.';

  @override
  String get truthHistoryUnavailable => 'Historial no disponible';

  @override
  String get truthNothingAsked => 'Todavía no has preguntado nada';

  @override
  String get truthNothingAskedBody =>
      'Pregunta a alguien: verá el importe y la pregunta, nunca tu nombre.';

  @override
  String get truthAnswered => 'Respondida';

  @override
  String get truthDeclined => 'Rechazada';

  @override
  String get truthPending => 'Pendiente';

  @override
  String truthToSomeone(String name) {
    return 'A $name';
  }

  @override
  String get truthSomeone => 'alguien';

  @override
  String get truthPreferredNot => 'Prefirió no responder.';

  @override
  String get truthAwaitingAnswer => 'Esperando una respuesta.';

  @override
  String get truthToWhom => '¿A quién?';

  @override
  String truthQuestionTo(String name) {
    return 'Una pregunta para $name';
  }

  @override
  String get truthAnonTitle => 'Tu nombre no se muestra';

  @override
  String get truthAnonBody =>
      'Ve el importe y la pregunta, nunca quién los envió.';

  @override
  String get truthFreeTitle => 'Sigue siendo libre de rechazar';

  @override
  String get truthFreeBody =>
      'Rechazar no le reporta nada: solo cobra si responde.';

  @override
  String get truthPrivateTitle => 'La respuesta solo va a ti';

  @override
  String get truthPrivateBody =>
      'Pokou no la republica en ningún sitio y caduca a los siete días sin respuesta.';

  @override
  String get truthYourQuestion => 'Tu pregunta';

  @override
  String get truthQuestionHint => 'Lo que de verdad te gustaría saber';

  @override
  String get truthHowMuch => 'Cuánto ofreces';

  @override
  String truthAskForAmount(int amount) {
    return 'Hacer la pregunta — $amount FCFA';
  }

  @override
  String get truthWriteFirst => 'Escribe primero tu pregunta.';

  @override
  String get truthPaymentPending =>
      'Tu pregunta saldrá en cuanto se confirme el pago.';

  @override
  String get hypeFinished => 'Terminado';

  @override
  String get hypeSubtitle => 'Un objetivo, toda la sala';

  @override
  String get hypeLaunch => 'Lanzar un objetivo';

  @override
  String get hypeOngoing => 'En curso';

  @override
  String get hypeMine => 'Los míos';

  @override
  String get hypeNoneTitle => 'Ningún objetivo en curso';

  @override
  String get hypeNoneBody =>
      'Cuando un creador lanza un objetivo, aparece aquí hasta que se alcanza.';

  @override
  String get hypeMineEmpty => 'Nada por ahora';

  @override
  String get hypeMineEmptyBody =>
      'Tus objetivos y los que has apoyado aparecerán aquí.';

  @override
  String get hypeUnavailable => 'Objetivos no disponibles';

  @override
  String get hypeCreator => 'Creador';

  @override
  String get hypeTierReached => 'Meta alcanzada';

  @override
  String get hypeGoal => 'Objetivo';

  @override
  String get hypeNotFound => 'Objetivo no encontrado';

  @override
  String get hypeMaybeRemoved => 'Puede que se haya retirado.';

  @override
  String get hypeUnlocked =>
      'Se alcanzó la meta. La promesa está desbloqueada.';

  @override
  String get hypeContribute => 'Hacer avanzar la barra';

  @override
  String get hypePushers => 'Quiénes empujan';

  @override
  String get hypeBeFirst => 'Nadie todavía. Sé el primero.';

  @override
  String get hypeContributor => 'Contribuidor';

  @override
  String commonDueToYou(int amount) {
    return 'Te corresponde: $amount FCFA';
  }

  @override
  String get commonManualPayout =>
      'El pago lo realiza el equipo de Pokou, a petición.';

  @override
  String get hypeStepTogetherTitle => 'Todos empujan juntos';

  @override
  String get hypeStepTogetherBody =>
      'Cada aportación sube la barra, y todos ven alcanzarla a la vez.';

  @override
  String get hypeStepPromiseTitle => 'Lo que prometes';

  @override
  String get hypeStepPromiseBody =>
      'Visible antes de que nadie pague. Es tu compromiso si se alcanza el objetivo.';

  @override
  String get hypeStepOneTitle => 'Un solo objetivo a la vez';

  @override
  String get hypeStepOneBody =>
      'Dos objetivos a la vez pondrían a tus contribuidores a competir consigo mismos.';

  @override
  String get commonTitle => 'Título';

  @override
  String get hypeTitleExample => 'Ej.: 100 000 y canto';

  @override
  String get hypePromiseLabel => 'Lo que desbloqueas si se alcanza el objetivo';

  @override
  String get hypePromiseHint =>
      'Sé concreto: es lo que compran tus contribuidores.';

  @override
  String get hypeGoalAmount => 'Objetivo en FCFA';

  @override
  String get commonDuration => 'Duración';

  @override
  String get hypeLaunchAction => 'Lanzar';

  @override
  String get hypeFieldsNeeded => 'Se necesitan título, promesa y objetivo.';

  @override
  String get hypeAlreadyRunning => 'Ya tienes un objetivo en curso.';

  @override
  String get hypeContributeNote =>
      'Tu aportación hace avanzar la barra y desbloquea contenido. No es reembolsable.';

  @override
  String get commonAmount => 'Importe';

  @override
  String hypeJoinForAmount(int amount) {
    return 'Participar — $amount FCFA';
  }

  @override
  String get hypePaymentPending =>
      'La barra avanzará en cuanto se confirme el pago.';

  @override
  String get ceremonyWedding => 'Boda';

  @override
  String get ceremonyBaptism => 'Bautizo';

  @override
  String get ceremonyFuneral => 'Duelo';

  @override
  String get ceremonyOther => 'Otro';

  @override
  String get ceremonyTitle => 'Botes';

  @override
  String get ceremonySubtitle => 'Las aportaciones, sin insistir';

  @override
  String get ceremonyNew => 'Nuevo bote';

  @override
  String get ceremonyUnavailable => 'Botes no disponibles';

  @override
  String get ceremonyNone => 'Sin botes';

  @override
  String get ceremonyNoneBody =>
      'Boda, bautizo, duelo: crea el bote, invita, y cada uno aporta lo que puede.';

  @override
  String ceremonyGoalHint(int amount) {
    return 'Objetivo orientativo: $amount FCFA';
  }

  @override
  String get ceremonyOne => 'Bote';

  @override
  String get ceremonyNotFound => 'Bote no encontrado';

  @override
  String get ceremonyMaybeClosed => 'Puede que se haya cerrado.';

  @override
  String get ceremonyJoin => 'Participar';

  @override
  String get ceremonyClose => 'Cerrar el bote';

  @override
  String get ceremonyContributions => 'Aportaciones';

  @override
  String get ceremonyNobodyYet => 'Nadie ha aportado todavía.';

  @override
  String get ceremonyAnonGift => 'Aportación anónima';

  @override
  String get ceremonyContributor => 'Contribuidor';

  @override
  String get ceremonyCollected => 'recaudados';

  @override
  String get ceremonyYouOrganize => 'tú organizas';

  @override
  String get ceremonyNewSubtitle =>
      'Tú sigues las aportaciones. Pokou no insiste a quien no ha dado.';

  @override
  String get ceremonyOccasion => 'Ocasión';

  @override
  String get ceremonyTitleExample => 'Ej.: Boda de Kossi y Ama';

  @override
  String get ceremonyFewWords => 'Unas palabras (opcional)';

  @override
  String get ceremonyFewWordsHint =>
      'La fecha, el lugar, para qué será el dinero.';

  @override
  String get ceremonyGoalOptional => 'Objetivo en FCFA (opcional)';

  @override
  String get ceremonyGoalNote =>
      'Orientativo: el bote sigue aceptando más allá.';

  @override
  String get ceremonyCreate => 'Crear el bote';

  @override
  String get ceremonyNeedTitle => 'Ponle un título al bote.';

  @override
  String ceremonyJoinTo(String title) {
    return 'Participar — $title';
  }

  @override
  String get ceremonyOtherAmount => 'O otro importe';

  @override
  String get ceremonyWordOptional => 'Unas palabras (opcional)';

  @override
  String get ceremonyWordHint => 'Lo que quieres decirles';

  @override
  String get ceremonyAnonToggle => 'Aportar de forma anónima';

  @override
  String get ceremonyAnonNote =>
      'Tu nombre se oculta. El importe sigue en el total.';

  @override
  String ceremonyJoinAmount(int amount) {
    return 'Participar — $amount FCFA';
  }

  @override
  String get ceremonyMinimum => 'El mínimo son 100 FCFA.';

  @override
  String get ceremonyPaymentPending =>
      'Tu aportación aparecerá en cuanto se confirme el pago.';

  @override
  String get vipSubtitle => 'Tus suscriptores, tu espacio';

  @override
  String get vipDiscover => 'Descubrir';

  @override
  String get vipMySubs => 'Mis suscripciones';

  @override
  String get vipMyRoom => 'Mi sala';

  @override
  String get vipNoRoomOpen => 'Ninguna sala abierta';

  @override
  String get vipNoRoomOpenBody =>
      'Las salas que abran los creadores aparecerán aquí.';

  @override
  String get vipNoSub => 'Sin suscripciones';

  @override
  String get vipNoSubBody =>
      'Suscríbete a una sala para encontrar aquí todo lo que publica su creador.';

  @override
  String get vipUnavailable => 'Salas no disponibles';

  @override
  String get vipCreator => 'Creador';

  @override
  String vipUntil(String date) {
    return 'Hasta el $date';
  }

  @override
  String get vipPaymentPending =>
      'La sala se abrirá en cuanto se confirme el pago.';

  @override
  String get vipRoom => 'Sala';

  @override
  String get vipNotFound => 'Sala no encontrada';

  @override
  String get vipMaybeClosed => 'Puede que se haya cerrado.';

  @override
  String get vipStepAllTitle => 'Todo lo que se publica aquí';

  @override
  String get vipStepAllBody =>
      'Ves de inmediato lo ya publicado, y todo lo que venga.';

  @override
  String get vipStepDaysTitle => 'Treinta días';

  @override
  String get vipStepDaysBody =>
      'El acceso termina solo al vencimiento. Nada continúa si no lo decides.';

  @override
  String get vipStepNoRenewTitle => 'Sin renovación automática';

  @override
  String get vipStepNoRenewBody =>
      'Pokou no guarda tu método de pago. Para continuar, pagas otra vez, una sola.';

  @override
  String vipSubscribeFor(int amount) {
    return 'Suscribirse — $amount FCFA';
  }

  @override
  String get vipLockedTitle => 'Contenido solo para suscriptores';

  @override
  String get vipLockedBody =>
      'El resto de la sala se abre en cuanto se confirme el pago.';

  @override
  String get vipNothingYet => 'Nada todavía';

  @override
  String get vipNothingYetBody => 'Esta sala aún no tiene publicaciones.';

  @override
  String get vipPosts => 'Publicaciones';

  @override
  String get vipRoomUnavailable => 'Sala no disponible';

  @override
  String get vipOpenYourRoom => 'Abre tu sala';

  @override
  String get vipOpenYourRoomBody =>
      'Tus suscriptores pagan una vez por treinta días y ven todo lo que publicas. Tú pones el precio.';

  @override
  String get vipOpenAction => 'Abrir mi sala';

  @override
  String get vipPublish => 'Publicar';

  @override
  String get vipSeeMyRoom => 'Ver mi sala';

  @override
  String get vipOpen => 'Abierta';

  @override
  String get vipClosed => 'Cerrada';

  @override
  String get vipEarnings => 'Tus ingresos';

  @override
  String vipCollected(int amount) {
    return '$amount FCFA recaudados';
  }

  @override
  String get vipDueNote =>
      'El importe que te corresponde. El pago lo hace el equipo de Pokou, a petición.';

  @override
  String get vipEditRoom => 'Editar mi sala';

  @override
  String get vipPriceNote =>
      'Un precio nuevo solo se aplica a las suscripciones siguientes: cada uno pagó la suya por adelantado.';

  @override
  String get vipRoomName => 'Nombre de la sala';

  @override
  String get vipRoomNameHint => 'Ej.: Entre bastidores';

  @override
  String get vipPitchLabel => 'Lo que encontrarán tus suscriptores';

  @override
  String get vipPitchNote =>
      'Visible antes de pagar: es lo que da ganas de suscribirse.';

  @override
  String get vipPitchHint => 'Fotos, anuncios, mensajes de voz…';

  @override
  String get vipMonthlyPrice => 'Precio mensual en FCFA';

  @override
  String get vipAcceptNew => 'Aceptar nuevos suscriptores';

  @override
  String get vipAcceptNewNote =>
      'Tus suscriptores actuales conservan el acceso hasta el vencimiento.';

  @override
  String get vipFieldsNeeded => 'Se necesitan nombre, descripción y precio.';

  @override
  String get vipPublishTitle => 'Publicar en mi sala';

  @override
  String get vipPublishNote => 'Visible solo para tus suscriptores actuales.';

  @override
  String get vipYourMessage => 'Tu mensaje';

  @override
  String get vipShareHint => 'Lo que quieres compartir';

  @override
  String vipEarningsSummary(int count, int amount) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count suscripciones',
      one: '1 suscripción',
    );
    return '$_temp0 • $amount FCFA recaudados';
  }

  @override
  String get datesUnavailable => 'Salidas no disponibles';

  @override
  String get datesNone => 'Ninguna salida prevista';

  @override
  String get datesNoneBody =>
      'Tras la sala, propón un sitio. Pagas por adelantado y el dinero solo se libera cuando ambos confirmáis.';

  @override
  String get datesNotNow => 'No es el momento para eso.';

  @override
  String get datesCancelTitle => '¿Cancelar la salida?';

  @override
  String get datesCancelFree =>
      'Faltan más de 24 h: se te reembolsará íntegramente.';

  @override
  String get datesCancelLate =>
      'Quedan menos de 24 h. El local ya ha reservado; tu pago queda para él.';

  @override
  String get datesKeep => 'Mantener';

  @override
  String get datesCancelAction => 'Cancelar la salida';

  @override
  String get datesAwaitingPayment => 'Pendiente de pago';

  @override
  String get datesPaidToConfirm => 'Pagado — por confirmar';

  @override
  String get datesDone => 'Terminado';

  @override
  String get datesRefunded => 'Reembolsado';

  @override
  String get datesNoShow => 'Plantón reportado';

  @override
  String get datesCancelled => 'Cancelado';

  @override
  String get datesOne => 'Salida';

  @override
  String datesWithPeer(String venue, String name) {
    return '$venue • con $name';
  }

  @override
  String get datesYourMatch => 'tu match';

  @override
  String get datesWentWell => 'Fue bien';

  @override
  String get datesYouConfirmed =>
      'Has confirmado. Esperamos la confirmación de la otra parte.';

  @override
  String get datesNoShowAction => 'No vino';

  @override
  String get datesVoucher => 'Tu vale, para dar en el sitio';

  @override
  String get datesPickBoth => 'Elige una fórmula y una hora.';

  @override
  String get datesVoucherPending =>
      'Tu vale se emitirá en cuanto se confirme el pago.';

  @override
  String get datesBookingFailed => 'La reserva no se completó.';

  @override
  String get datesWhereTo => '¿Adónde vais?';

  @override
  String get datesStepPayTitle => 'Pagas por adelantado, nada se libera';

  @override
  String get datesStepPayBody =>
      'El dinero queda retenido. Solo llega al local si ambos confirmáis.';

  @override
  String get datesStepCancelTitle => 'Cancelación libre con más de 24 h';

  @override
  String get datesStepCancelBody =>
      'Reembolso íntegro. Por debajo, el local ya ha reservado y se queda tu pago.';

  @override
  String get datesStepNoShowTitle => 'Si la otra persona no viene';

  @override
  String get datesStepNoShowBody =>
      'La mitad vuelve a ti. La app no cobra nada por una cita fallida.';

  @override
  String get datesThePackage => 'La fórmula';

  @override
  String get datesPacksUnavailable =>
      'Las fórmulas no están disponibles ahora mismo.';

  @override
  String get datesNoPackNearby => 'Todavía no hay fórmulas cerca de ti.';

  @override
  String get datesWhen => '¿Cuándo?';

  @override
  String get datesPickWhen => 'Elegir la fecha y la hora';

  @override
  String get datesBook => 'Reservar';

  @override
  String datesBookAmount(int amount) {
    return 'Reservar — $amount FCFA';
  }

  @override
  String get roomNeedMic =>
      'Sin micrófono solo hay stickers: la sala es de voz.';

  @override
  String get roomVoiceFailed => 'La nota de voz no se envió.';

  @override
  String get roomBothYes => 'Adelante. Ya puedes proponer una salida.';

  @override
  String get roomWaitingOther =>
      'Anotado. Esperamos su respuesta antes de que acabe la cuenta atrás.';

  @override
  String get roomExtendPending =>
      'Diez minutos más en cuanto se confirme el pago.';

  @override
  String get roomTitle => 'Sala de entrada';

  @override
  String get roomNotFound => 'Sala no encontrada';

  @override
  String get roomMaybeClosed => 'Puede que se haya cerrado.';

  @override
  String get roomVoiceOnly => 'Solo voz y stickers';

  @override
  String get roomTimeUp => 'Se acabó el tiempo.';

  @override
  String roomTimeLeft(String clock) {
    return 'Quedan $clock para decidir juntos';
  }

  @override
  String get roomSaySomething => 'Di algo';

  @override
  String get roomNoTextBody =>
      'Aquí no hay texto: una nota de voz o un sticker. Eso distingue a una persona real de un mensaje copiado.';

  @override
  String get roomVoice => 'Voz';

  @override
  String get roomWaitingReply => 'Esperando su respuesta';

  @override
  String roomExtendFor(int amount) {
    return 'Diez minutos más — $amount FCFA';
  }

  @override
  String get roomBothSaidYes => 'Ambos habéis dicho que sí.';

  @override
  String get roomSaved => 'El match está salvado. Puedes proponer una salida.';

  @override
  String get roomClosedNoAnswer => 'La sala se cerró sin respuesta.';

  @override
  String get roomSuggestDate => 'Proponer una salida';

  @override
  String get safetyCheckin => '¿Todo bien?';

  @override
  String get safetyCheckinBody =>
      'Si no respondes en cinco minutos, se avisará a tu círculo de seguridad con tu ubicación.';

  @override
  String get safetyAllGood => 'Sí, todo bien';

  @override
  String get safetyCircleAlerted => 'Se ha avisado a tu círculo.';

  @override
  String get safetyNoCircle =>
      'Alerta registrada. Añade allegados para que se les avise la próxima vez.';

  @override
  String get safetyWhoToAlert => '¿A quién avisar?';

  @override
  String get safetyWhoToAlertBody =>
      'Estas personas recibirán tu ubicación en directo si lanzas una alerta.';

  @override
  String get safetyTitle => 'Seguridad';

  @override
  String get safetySubtitle => 'Quién se entera si algo va mal';

  @override
  String get safetyQuietAlert => 'Alerta discreta';

  @override
  String get safetyQuietAlertBody =>
      'Avisa a tu círculo con tu ubicación. No aparece nada en la pantalla de tu teléfono.';

  @override
  String get safetyTrigger => 'Lanzar una alerta';

  @override
  String get safetyMyCircle => 'Mi círculo';

  @override
  String get safetyThreeEnough => 'Con tres personas basta';

  @override
  String get safetyNobodyYet =>
      'Nadie por ahora. Sin círculo, una alerta se registra pero no avisa a nadie.';

  @override
  String get safetyAddSomeone => 'Añadir a alguien';

  @override
  String get wingmanTitle => 'Opinión de amigos';

  @override
  String get wingmanAnon => 'Tu opinión es anónima';

  @override
  String get wingmanUnavailable => 'Solicitudes no disponibles';

  @override
  String get wingmanNothing => 'Nada que valorar';

  @override
  String get wingmanNothingBody =>
      'Cuando un amigo te pregunte qué opinas de un perfil, aparecerá aquí.';

  @override
  String wingmanAsksYou(String name) {
    return '$name pide tu opinión';
  }

  @override
  String get wingmanMeh => 'Meh';

  @override
  String get wingmanWorthIt => 'Vale la pena';

  @override
  String get wingmanPrivacy =>
      'Tu amigo solo verá si el grupo aprueba, nunca quién dijo qué.';

  @override
  String get marketLocationOff => 'El servicio de ubicación está desactivado.';

  @override
  String get marketGpsDenied => 'Permiso de GPS denegado.';

  @override
  String get marketGpsApplied => 'Ubicación GPS aplicada.';

  @override
  String get marketGpsFailed => 'No se pudo obtener tu ubicación.';

  @override
  String get marketYourArea => 'Tu zona';

  @override
  String get marketCityOrArea => 'Ciudad o barrio';

  @override
  String get marketLocationCleared => 'Ubicación desactivada.';

  @override
  String get marketUseGps => 'Usar mi ubicación GPS';

  @override
  String get marketApply => 'Aplicar';

  @override
  String marketRemoveProduct(String name) {
    return '¿Retirar «$name»?';
  }

  @override
  String get marketProductUnavailable => 'Producto no disponible.';

  @override
  String get marketPaymentUnavailable => 'Pago con Mobile Money no disponible.';

  @override
  String get marketCheckoutUnreachable =>
      'Checkout de Mobile Money inaccesible.';

  @override
  String get marketBoostDone => 'Pago realizado: anuncio patrocinado.';

  @override
  String get marketBoostPending => 'Pago del impulso pendiente.';

  @override
  String get marketBoostFailed => 'No se puede impulsar ahora mismo.';

  @override
  String get marketTitle => 'Assimé';

  @override
  String get marketBecomeSeller => 'Hazte vendedor verificado';

  @override
  String get marketAddProduct => 'Añadir un producto';

  @override
  String get marketAroundYou => 'A tu alrededor';

  @override
  String get marketMyGps => 'Mi ubicación GPS';

  @override
  String get marketPickArea => 'Elegir una zona';

  @override
  String get marketNearYou => 'Productos cerca de ti';

  @override
  String get marketUnavailable => 'Marketplace no disponible.';

  @override
  String get marketNoProduct => 'Ningún producto publicado.';

  @override
  String get marketNoMatch => 'Ningún producto coincide con esta búsqueda.';

  @override
  String get marketAllShown => 'Se muestran todos los productos';

  @override
  String get marketMyCatalogue => 'Mi catálogo';

  @override
  String get marketSwipeCatalogue => 'Desliza para ver todos tus productos';

  @override
  String get marketCatalogueEmpty => 'Tu catálogo está vacío';

  @override
  String get marketCatalogueEmptyBody =>
      '¡Añade tu primer producto para empezar a vender!';

  @override
  String get marketBoosted => 'Patrocinado';

  @override
  String get vitrineSeeProduct => 'Ver artículo';

  @override
  String get vitrineHint => 'Toca el artículo para abrirlo';

  @override
  String get vitrineTitle => 'Escaparate del Mercado';

  @override
  String get versesMorning => 'Versículo de la mañana';

  @override
  String get versesEvening => 'Versículo de la tarde';

  @override
  String get versesChannel => 'Versículos del día';

  @override
  String get versesChannelDesc => 'Tus versículos de las 6 h y las 18 h';

  @override
  String get versesSchedule => 'Cada día a las 6 h y a las 18 h';

  @override
  String get versesThisMorning => 'Esta mañana';

  @override
  String get versesThisEvening => 'Esta tarde';

  @override
  String get versesBibleTitle => 'Versículos bíblicos';

  @override
  String get versesQuranTitle => 'Versículos coránicos';

  @override
  String get versesShare => 'Compartir';

  @override
  String get versesOfflineHint =>
      'Los versículos llegan incluso sin conexión: ya están en tu teléfono.';

  @override
  String get marketBoosted48h => 'Patrocinado';

  @override
  String get marketBoost => 'Destacar';

  @override
  String get marketRemove => 'Retirar';

  @override
  String get marketGpsSaved => 'Ubicación GPS guardada.';

  @override
  String get marketNameAndPrice => 'Se necesitan un nombre y un precio.';

  @override
  String get marketEditProduct => 'Editar producto';

  @override
  String get marketMainPhoto => 'Foto principal';

  @override
  String get marketOtherPhotos => 'Otras fotos';

  @override
  String get marketDescription => 'Descripción';

  @override
  String get marketCurrency => 'Moneda';

  @override
  String get marketCategory => 'Categoría';

  @override
  String get marketPickCategory => 'Elegir una categoría';

  @override
  String get marketSpecifyCategory => 'Especificar la categoría';

  @override
  String marketGpsCoords(String lat, String lon) {
    return 'Coordenadas GPS: $lat, $lon';
  }

  @override
  String get marketUploadingPhoto => 'Enviando la foto…';

  @override
  String get marketAddPhoto => 'Añadir una foto';

  @override
  String get groupEditName => 'Editar nombre';

  @override
  String get groupAddPhoto => 'Añadir una foto';

  @override
  String get groupChangePhoto => 'Cambiar la foto';

  @override
  String get groupRemovePhoto => 'Quitar la foto';

  @override
  String get groupNoLink => 'Ningún enlace activo';

  @override
  String get groupLinkActive => 'Hay un enlace activo';

  @override
  String get groupCreator => 'Creador';

  @override
  String get groupAdmin => 'Administrador';

  @override
  String get groupAddMembers => 'Añadir participantes';

  @override
  String get groupLeave => 'Salir del grupo';

  @override
  String get groupName => 'Nombre del grupo';

  @override
  String get groupCopyLink => 'Copiar el enlace';

  @override
  String get groupRegenLink => 'Regenerar el enlace';

  @override
  String get groupDisableLink => 'Desactivar el enlace';

  @override
  String get groupLinkCopied => 'Enlace copiado.';

  @override
  String get groupLinkDisabled => 'Enlace desactivado.';

  @override
  String get groupAllContactsIn =>
      'Todos tus contactos de Pokou ya están en este grupo.';

  @override
  String get groupAddToGroup => 'Añadir al grupo';

  @override
  String groupMembersAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count participantes añadidos.',
      one: 'Participante añadido.',
    );
    return '$_temp0';
  }

  @override
  String get groupLeaveTitle => '¿Salir del grupo?';

  @override
  String groupLeaveBody(String name) {
    return 'Dejarás de recibir los mensajes de «$name».';
  }

  @override
  String get groupLeaveAction => 'Salir';

  @override
  String get groupNoMessage => 'Sin mensajes. Empieza la conversación.';

  @override
  String get groupNotEncryptedNotice =>
      'Cifrado de extremo a extremo: solo los miembros pueden leerlos.';

  @override
  String get botLabel => 'Bot';

  @override
  String get botConversationNotice =>
      'Estás escribiendo al bot de una empresa. Estos mensajes no están cifrados de extremo a extremo: la empresa lee lo que le envías.';

  @override
  String get groupAdminsOnly => 'Solo administradores';

  @override
  String get groupCallOngoing => 'Llamada en curso';

  @override
  String get communityEdit => 'Editar la comunidad';

  @override
  String get commonName => 'Nombre';

  @override
  String get communityEditFailed => 'No se pudo modificar.';

  @override
  String get communityAddGroup => 'Añadir un grupo';

  @override
  String get communityNewGroup => 'Crear un grupo nuevo';

  @override
  String get communityAttachGroup => 'Vincular un grupo existente';

  @override
  String communityDetachTitle(String name) {
    return '¿Desvincular «$name»?';
  }

  @override
  String get communityDetachBody =>
      'El grupo sale de la comunidad pero sigue existiendo: su chat y sus miembros no cambian.';

  @override
  String get communityDetach => 'Desvincular';

  @override
  String get communityDetachFailed => 'No se pudo desvincular este grupo.';

  @override
  String get communityLinkNote =>
      'Quien tenga este enlace entra en la comunidad y su grupo Anuncios, no en los demás, que se unen uno a uno.';

  @override
  String get communityActionFailed => 'No se pudo hacer.';

  @override
  String get communityLeaveTitle => '¿Salir de la comunidad?';

  @override
  String get communityLeaveBody =>
      'Dejarás de recibir sus anuncios. Los grupos a los que te uniste siguen siendo tuyos.';

  @override
  String get communityLeave => 'Salir de la comunidad';

  @override
  String get communityLeaveFailed => 'No se pudo salir de la comunidad.';

  @override
  String get communityOne => 'Comunidad';

  @override
  String get communityUnavailable =>
      'Comunidad no disponible: comprueba tu conexión.';

  @override
  String get communityGroups => 'GRUPOS';

  @override
  String get communityAnnouncements => 'Anuncios · solo administradores';

  @override
  String get communityOnlyAdminGroups =>
      'Solo los grupos que administras pueden unirse a una comunidad.';

  @override
  String get channelPostsUnavailable => 'Publicaciones no disponibles.';

  @override
  String get channelReactionFailed => 'Reacción no registrada.';

  @override
  String get channelPostFailed => 'No se pudo publicar.';

  @override
  String get channelEditPost => 'Editar la publicación';

  @override
  String get channelEditTooOld =>
      'No se puede editar: la publicación es demasiado antigua.';

  @override
  String get channelDeletePost => '¿Eliminar la publicación?';

  @override
  String get channelDeleteBody => 'Desaparecerá para todos los suscriptores.';

  @override
  String get channelDeleteFailed => 'No se pudo eliminar.';

  @override
  String get channelLinkCopied => 'Enlace del canal copiado.';

  @override
  String get channelLinkUnavailable => 'Enlace no disponible.';

  @override
  String get channelEdit => 'Editar el canal';

  @override
  String get channelPublish => 'Publicar';

  @override
  String channelFollowers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count suscriptores',
      one: '1 suscriptor',
    );
    return '$_temp0';
  }

  @override
  String get channelFollowing => 'Suscrito';

  @override
  String get channelEdited => '· editado';

  @override
  String get channelImageFailed => 'Imagen no enviada.';

  @override
  String get channelNewPost => 'Nueva publicación';

  @override
  String get channelPostHint => 'Tu anuncio…';

  @override
  String pollAnswerN(int index) {
    return 'Respuesta $index';
  }

  @override
  String get pollAddAnswer => 'Añadir una respuesta';

  @override
  String get pollMultiple => 'Se permiten varias respuestas';

  @override
  String get pollAddImage => 'Añadir una imagen';

  @override
  String get pollRemove => 'Quitar la encuesta';

  @override
  String get pollOne => 'Encuesta';

  @override
  String get pollQuestion => 'Tu pregunta';

  @override
  String get commonSending => 'Enviando…';

  @override
  String channelPosts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count publicaciones',
      one: '1 publicación',
    );
    return '$_temp0';
  }

  @override
  String get lockChooseCode => 'Elegir un código';

  @override
  String get lockCodeRule =>
      'De 4 a 8 dígitos. El código nunca sale de este dispositivo y no se puede recuperar; si lo olvidas, el bloqueo se levanta verificando tu número de teléfono.';

  @override
  String get lockCode => 'Código';

  @override
  String get lockConfirmCode => 'Confirmar el código';

  @override
  String get lockTooShort => 'El código debe tener al menos 4 dígitos.';

  @override
  String get lockMismatch => 'Los dos códigos no coinciden.';

  @override
  String get lockCurrentCode => 'Código actual';

  @override
  String get lockValidate => 'Validar';

  @override
  String get lockEnabledToast => 'Bloqueo activado.';

  @override
  String get lockSaveFailed => 'No se pudo guardar el código.';

  @override
  String get lockEnterCurrent => 'Introduce el código actual';

  @override
  String get lockWrongCode => 'Código incorrecto.';

  @override
  String get lockCodeChanged => 'Código modificado.';

  @override
  String get lockEnterToDisable => 'Introduce el código para desactivar';

  @override
  String get lockDisabledToast => 'Bloqueo desactivado.';

  @override
  String get lockTitle => 'Bloqueo de la aplicación';

  @override
  String get lockByCode => 'Bloquear con un código';

  @override
  String get lockOn => 'Activado';

  @override
  String get lockOff => 'Desactivado';

  @override
  String get lockChangeCode => 'Cambiar el código';

  @override
  String get lockFootnoteKeystore =>
      'Pokou pide el código cada vez que vuelve a primer plano. El código se guarda en el almacén seguro del sistema (Keystore), no se envía al servidor: protege la pantalla, no los datos del propio dispositivo.';

  @override
  String get lockFootnoteBiometrics =>
      'El desbloqueo por huella aún no está disponible: requiere un cambio de configuración de Android (FlutterFragmentActivity y el permiso USE_BIOMETRIC).';

  @override
  String get lockScreenTitle => 'Pokou está bloqueado';

  @override
  String get lockEnterToContinue => 'Introduce tu código para continuar.';

  @override
  String get lockUnlock => 'Desbloquear';

  @override
  String get lockForgotQuestion => '¿Olvidaste el código?';

  @override
  String get lockSendFailed => 'No se pudo enviar: comprueba tu conexión.';

  @override
  String get lockRemovedToast =>
      'Bloqueo eliminado. Puedes elegir un nuevo código en Perfil.';

  @override
  String get lockVerifyFailed => 'No se pudo verificar: comprueba tu conexión.';

  @override
  String get lockLogoutQuestion => '¿Cerrar sesión?';

  @override
  String get lockLogoutBody =>
      'Úsalo si ya no tienes acceso a este número. Tus conversaciones siguen en el servidor, pero necesitarás un número localizable para volver a entrar.';

  @override
  String get lockLogout => 'Cerrar sesión';

  @override
  String get lockForgotTitle => 'Código olvidado';

  @override
  String get lockNoPhoneOnDevice =>
      'No se pudo encontrar tu número en este dispositivo.';

  @override
  String lockEnterSentCode(String phone) {
    return 'Introduce el código enviado a $phone por SMS y WhatsApp.';
  }

  @override
  String lockForgotExplain(String phone) {
    return 'El código de bloqueo solo se guarda en este dispositivo y no se puede recuperar. Para quitar el bloqueo, verifica tu número $phone.';
  }

  @override
  String get lockLift => 'Quitar el bloqueo';

  @override
  String get lockSendCode => 'Enviar un código';

  @override
  String get lockResendCode => 'Reenviar el código';

  @override
  String get lockNoAccessToNumber => 'Ya no tengo acceso a este número';

  @override
  String get notifInApp => 'En la aplicación';

  @override
  String get notifMessages => 'Mensajes';

  @override
  String get notifMessagesSub => 'Conversaciones individuales';

  @override
  String get notifMessagesSemantic => 'Notificaciones de mensajes';

  @override
  String get notifGroups => 'Grupos';

  @override
  String get notifGroupsSub => 'Conversaciones de grupo';

  @override
  String get notifGroupsSemantic => 'Notificaciones de grupos';

  @override
  String get notifCallsSub => 'Llamadas de audio y vídeo entrantes';

  @override
  String get notifCallsSemantic => 'Notificaciones de llamadas';

  @override
  String get notifSound => 'Sonido y vibración';

  @override
  String get notifSoundSemantic => 'Sonido de las notificaciones';

  @override
  String get notifCallsFootnote =>
      'Desactivar las llamadas aquí solo quita el aviso que se muestra con Pokou abierto: una llamada entrante sigue sonando a pantalla completa, de lo contrario perderías llamadas sin saberlo.';

  @override
  String get notifSystem => 'Sistema';

  @override
  String get notifWebEnable => 'Activar notificaciones del navegador';

  @override
  String get notifWebEnableSub =>
      'Permite que este navegador reciba notificaciones de Pokou.';

  @override
  String get notifWebEnabled => 'Notificaciones del navegador activadas.';

  @override
  String get notifWebEnableFailed =>
      'No se pudieron activar. Revisa los ajustes del sitio en el navegador.';

  @override
  String get notifAndroidSettings => 'Ajustes de Android';

  @override
  String get notifAndroidSettingsSub => 'Permiso, canales, sonido por canal';

  @override
  String get notifSystemFootnote =>
      'Cuando Pokou está cerrado, es Android quien muestra las notificaciones recibidas, sin pasar por la aplicación: solo los ajustes del sistema de arriba pueden modificarlas.';

  @override
  String get devicesRemoveTitle => '¿Quitar este dispositivo?';

  @override
  String get devicesRemoveCurrentBody =>
      'Este dispositivo dejará de recibir notificaciones hasta que vuelvas a abrir Pokou.';

  @override
  String get devicesRemoveOtherBody =>
      'Este dispositivo dejará de recibir notificaciones. Sigue conectado hasta que cierre sesión.';

  @override
  String get devicesRemove => 'Quitar';

  @override
  String get devicesRemoveFailed => 'No se pudo quitar este dispositivo.';

  @override
  String get devicesTitle => 'Dispositivos conectados';

  @override
  String get devicesUnavailable =>
      'Lista no disponible: comprueba tu conexión y desliza para actualizar.';

  @override
  String get devicesEmpty =>
      'Ningún dispositivo registrado para las notificaciones. Se activan la primera vez que se abre Pokou en un dispositivo.';

  @override
  String get devicesThisDevice => ' · este dispositivo';

  @override
  String devicesLastSeen(String date, String hint) {
    return 'Activo el $date · …$hint';
  }

  @override
  String get devicesFootnote =>
      'Un dispositivo aparece aquí en cuanto se registra para las notificaciones push. Quitarlo corta sus notificaciones; no cierra su sesión, que caduca por sí sola.';

  @override
  String get devicesBrowser => 'Navegador';

  @override
  String devicesTodayAt(String time) {
    return 'hoy a las $time';
  }

  @override
  String get storageNoCachedMedia => 'No hay archivos en caché.';

  @override
  String storageFilesCleared(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count archivos eliminados de la caché.',
      one: '1 archivo eliminado de la caché.',
    );
    return '$_temp0';
  }

  @override
  String get storageTitle => 'Almacenamiento y datos';

  @override
  String get storageCachedMedia => 'Archivos en caché';

  @override
  String get storageMediaLabel => 'Fotos, vídeos y notas de voz';

  @override
  String get storageComputing => 'Calculando…';

  @override
  String get storageNoFile => 'Ningún archivo';

  @override
  String storageFileCount(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count archivos',
      one: '1 archivo',
    );
    return '$_temp0 · $size';
  }

  @override
  String get storageClearCache => 'Vaciar la caché';

  @override
  String get storageClearFootnote =>
      'Los archivos borrados se vuelven a descargar cuando reabres la conversación: no se pierde nada, solo se libera espacio.';

  @override
  String get storageMobileData => 'Datos móviles';

  @override
  String get storageDataSaver => 'Ahorro de datos';

  @override
  String get storageDataSaverSub => 'No descargar los archivos automáticamente';

  @override
  String get storageDataSaverFootnote =>
      'Activado, las fotos y vídeos recibidos esperan a que los toques para descargarse, y las fotos que envías se comprimen más.';

  @override
  String get profileAvatarFailed => 'No se pudo actualizar la foto de perfil.';

  @override
  String get profileChooseMonitor => 'Elegir un monitor';

  @override
  String get profileBabaMessaging => 'Mensajería Baba';

  @override
  String profileMonitorAlerts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Alertas de $count monitores',
      one: 'Alertas de 1 monitor',
    );
    return '$_temp0';
  }

  @override
  String get profileBabaAssistant => 'Asistente Baba';

  @override
  String get profileShieldModeBody =>
      'Pone las llamadas en espera y silencia las conversaciones no prioritarias mientras estás concentrado. Tus contactos etiquetados como Business, Cliente, Proveedor o Jefe siempre pasan.';

  @override
  String get contactConnectFailed => 'No se pudo conectar.';

  @override
  String get contactCallFailed => 'No se puede llamar ahora mismo.';

  @override
  String contactBlockTitle(String name) {
    return '¿Bloquear a $name?';
  }

  @override
  String get contactBlockBody =>
      'Esta persona ya no podrá escribirte ni llamarte. No se le informará.';

  @override
  String get contactActionFailed => 'Acción no disponible ahora mismo.';

  @override
  String get contactSavedToast => 'Contacto guardado';

  @override
  String get contactCall => 'Llamada';

  @override
  String get contactSharedTitle => 'Elementos compartidos';

  @override
  String get contactSharedMedia => 'Archivos';

  @override
  String get contactSharedDocuments => 'Documentos';

  @override
  String get contactSharedLinks => 'Enlaces';

  @override
  String get contactNoMedia => 'No se han compartido fotos ni vídeos.';

  @override
  String get contactNoDocuments => 'No se han compartido documentos.';

  @override
  String get contactNoLinks => 'No se han compartido enlaces.';

  @override
  String contactCommonGroups(int count) {
    return 'Grupos en común ($count)';
  }

  @override
  String contactCatalog(int count) {
    return 'Catálogo ($count)';
  }

  @override
  String contactUnblockName(String name) {
    return 'Desbloquear a $name';
  }

  @override
  String contactBlockName(String name) {
    return 'Bloquear a $name';
  }

  @override
  String get contactUnblockHint =>
      'Esta persona puede volver a escribirte y llamarte.';

  @override
  String get contactBlockHint =>
      'Ya no podrá escribirte ni llamarte, y no se le informará.';

  @override
  String get adNeedTitleBody => 'Ponle un título y un mensaje a tu anuncio.';

  @override
  String get adSendFailed => 'No se pudo enviar la solicitud.';

  @override
  String get adCreateTitle => 'Crear un anuncio';

  @override
  String get adWhoSeesTitle => 'Quién lo verá';

  @override
  String get adWhoSeesBody =>
      'Todos los usuarios de Pokou Messenger en la pestaña Mercado, o entre dos estados: tú eliges.';

  @override
  String get adReviewTitle => 'Una revisión antes de publicarse';

  @override
  String get adReviewBody =>
      'Nuestro equipo lee cada campaña antes de publicarla. Cuenta con unas horas.';

  @override
  String get adCountdownTitle => 'La cuenta atrás empieza con la aprobación';

  @override
  String get adCountdownBody =>
      'Tus días de publicación empiezan cuando se acepta la campaña, no al pagar.';

  @override
  String get adRefundTitle => '¿Rechazada? Te devolvemos el dinero';

  @override
  String get adRefundBody =>
      'Si la campaña no puede publicarse, contáctanos: te devolvemos el importe.';

  @override
  String get adTitleHint => 'Ej.: Cemento CIMTOGO en promoción';

  @override
  String get adBodyHint => 'Lo que ofreces y cómo contactarte.';

  @override
  String get adMediaLabel => 'Foto o vídeo (opcional)';

  @override
  String get adMediaHint =>
      'Un vídeo de 30 segundos como máximo. Sin imagen, solo se publica el texto.';

  @override
  String get adVideo30s => 'Vídeo 30 s';

  @override
  String get adPlacement => 'Ubicación';

  @override
  String get adPlacementMarket => 'Pestaña Mercado';

  @override
  String get adPlacementStatus => 'Entre los estados';

  @override
  String get adDuration => 'Duración';

  @override
  String get adOneWeek => '1 semana';

  @override
  String get adTwoWeeks => '2 semanas';

  @override
  String get adOneMonth => '1 mes';

  @override
  String get adPayCaption => 'Pago con Mobile Money';

  @override
  String get adPayAction => 'Pagar y enviar';

  @override
  String productInterestedMessage(String name, String price, String currency) {
    return 'Hola, me interesa tu $name a $price $currency. ¿Está disponible?';
  }

  @override
  String get productWriteFailed =>
      'No se puede escribir al vendedor ahora mismo.';

  @override
  String get productCallFirstWrite => 'No se puede llamar: escríbele primero.';

  @override
  String get productRateSeller => 'Valorar a este vendedor';

  @override
  String get productEditReview => 'Editar mi valoración';

  @override
  String get productReviewScope =>
      'La valoración es sobre el VENDEDOR, no sobre un producto: lo que cuenta es la confianza en la persona, y permanece aunque el artículo salga del catálogo.';

  @override
  String get productReviewHint => 'Tu comentario (opcional)';

  @override
  String get productDeleteReview => 'Eliminar mi valoración';

  @override
  String get productReviewFailed => 'Valoración no guardada.';

  @override
  String get productTitle => 'Producto';

  @override
  String get productOpening => 'Abriendo…';

  @override
  String get productDiscuss => 'Chatear';

  @override
  String get productCallAction => 'Llamar';

  @override
  String get productReviews => 'Valoraciones';

  @override
  String get productNoReviewYet => 'Todavía sin valoraciones';

  @override
  String productRatingSummary(String rating, int reviews) {
    String _temp0 = intl.Intl.pluralLogic(
      reviews,
      locale: localeName,
      other: '$reviews valoraciones',
      one: '1 valoración',
    );
    return '$rating ★ · $_temp0';
  }

  @override
  String productCountSuffix(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count productos',
      one: '1 producto',
    );
    return ' · $_temp0';
  }

  @override
  String get productCertified => 'Cuenta verificada por el equipo de Pokou.';

  @override
  String get productReviewMine => 'Tú';

  @override
  String get verifNeedDocument =>
      'Añade una foto de tu documento de identidad.';

  @override
  String get verifTitle => 'Ser vendedor verificado';

  @override
  String get verifBadgeTitle => 'Una insignia azul en tus anuncios';

  @override
  String get verifBadgeBody =>
      'Los compradores ven que nuestro equipo ha verificado tu identidad.';

  @override
  String get verifWhyTitle => 'Por qué lo cambia todo';

  @override
  String get verifWhyBody =>
      'Un comprador envía dinero por Mobile Money con más facilidad a alguien con identidad confirmada que a un desconocido.';

  @override
  String get verifNeedTitle => 'Qué hay que aportar';

  @override
  String get verifNeedBody =>
      'Una foto nítida de tu DNI, pasaporte o permiso. El nombre debe leerse bien.';

  @override
  String get verifUseTitle => 'Qué hacemos con ello';

  @override
  String get verifUseBody =>
      'Solo la lee nuestro equipo para la verificación, nunca aparece en tu perfil y no se muestra a ningún comprador.';

  @override
  String get verifOneYearTitle => 'Válido un año';

  @override
  String get verifOneYearBody =>
      'La insignia dura doce meses. Cuenta con unos días para la revisión.';

  @override
  String get verifDocumentLabel => 'Tu documento de identidad';

  @override
  String get verifPayCaption => 'Pago con Mobile Money · 1 año';

  @override
  String get verifChoosePhoto => 'Elegir una foto';

  @override
  String get verifChange => 'Cambiar';

  @override
  String get marketRemoveBody =>
      'El anuncio desaparece del mercado. Tus conversaciones sobre él siguen siendo legibles, y los compradores que ya lo recibieron conservan su historial.';

  @override
  String get marketRemoveFailed => 'No se pudo retirar el anuncio.';

  @override
  String get marketImageFailed => 'Imagen no enviada: inténtalo de nuevo.';

  @override
  String get marketMainPhotoHint =>
      'Es la que ilustra el producto en la lista.';

  @override
  String get marketName => 'Nombre';

  @override
  String get marketPrice => 'Precio';

  @override
  String get marketNoReviewYet => 'todavía sin valoraciones';

  @override
  String get marketSearchHint => 'Buscar un producto…';

  @override
  String get callLogEmpty => 'Todavía no hay llamadas.';

  @override
  String get callLogUnknownUser => 'Usuario';

  @override
  String get callStatusMissed => 'Perdida';

  @override
  String get callStatusNoAnswer => 'Sin respuesta';

  @override
  String get callStatusDeclined => 'Rechazada';

  @override
  String get callStatusReceived => 'Recibida';

  @override
  String get callStatusEnded => 'Finalizada';

  @override
  String get callStatusOngoing => 'En curso';

  @override
  String get callStatusOutgoing => 'Llamada realizada';

  @override
  String get callVideoTitle => 'Videollamada';

  @override
  String get callAudioTitle => 'Llamada de audio';

  @override
  String callRedialQuestion(String name) {
    return '¿Volver a llamar a $name?';
  }

  @override
  String get callJoinFailed => 'No se pudo conectar a la llamada.';

  @override
  String get callNobodyToAdd => 'No hay nadie más para añadir.';

  @override
  String get callAddToCall => 'Añadir a la llamada';

  @override
  String get callAdd => 'Añadir';

  @override
  String get callAddFailed => 'No se pudo añadir a este participante.';

  @override
  String get callReactionFailed => 'No se pudo enviar esta reacción.';

  @override
  String get callLeaveConfirmTitle => '¿Salir de la llamada?';

  @override
  String get callLeaveConfirmBody =>
      'Los demás participantes pueden seguir hablando. Puedes cerrar esta pantalla sin colgar y volver desde el aviso de llamada.';

  @override
  String get callYou => 'Tú';

  @override
  String get callContact => 'Contacto';

  @override
  String get callConnecting => 'Conectando a la llamada…';

  @override
  String get callPreparing => 'La llamada se está preparando';

  @override
  String get callWaiting => 'Esperando…';

  @override
  String get callJoinImpossible => 'No se pudo unir a la llamada.';

  @override
  String get callEncryptedJoinFailed =>
      'Esta llamada cifrada no se pudo abrir en este teléfono. Se ha avisado a quien llama.';

  @override
  String get callIncoming => 'Llamada entrante';

  @override
  String callIncomingFrom(String name) {
    return '$name te está llamando';
  }

  @override
  String get callIncomingGroup => 'Llamada de grupo entrante';

  @override
  String get streakSubtitle => 'Un día perdido, unos minutos para recuperarlo';

  @override
  String get streakUnavailable => 'Rachas no disponibles';

  @override
  String get streakCheckConnection =>
      'Comprueba tu conexión e inténtalo de nuevo.';

  @override
  String get streakEmptyTitle => 'Todavía ninguna racha';

  @override
  String get streakEmptyBody =>
      'Intercambia un mensaje cada día con la misma persona: la racha empieza en la primera ida y vuelta.';

  @override
  String get streakToRescue => 'Para salvar ahora';

  @override
  String get streakToRescueSub => 'Pasado el plazo, la racha vuelve a cero';

  @override
  String get streakMine => 'Mis rachas';

  @override
  String get streakRunning => 'En curso';

  @override
  String streakRecord(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days días',
      one: '1 día',
    );
    return 'Récord: $_temp0';
  }

  @override
  String get streakLongest => 'Tu racha más larga';

  @override
  String get streakRestorePending =>
      'Tu racha se reanudará en cuanto se confirme el pago.';

  @override
  String get streakDeadlinePassed => 'Puede que el plazo haya vencido.';

  @override
  String streakBroken(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Racha de $days días rota',
      one: 'Racha de 1 día rota',
    );
    return '$_temp0';
  }

  @override
  String get streakExpired => 'El plazo ha vencido. La racha vuelve a cero.';

  @override
  String streakCountdown(String time) {
    return 'Quedan $time para salvarla';
  }

  @override
  String streakRescueAction(int amount) {
    return 'Salvar la racha — $amount FCFA';
  }

  @override
  String get leagueSubtitle => 'Tu liga sube con lo que recibes';

  @override
  String get leagueUnavailable => 'Clasificación no disponible';

  @override
  String get leagueRanking => 'Clasificación';

  @override
  String get leagueProtectPending =>
      'Tu protección se activará en cuanto se confirme el pago.';

  @override
  String get leaguePaymentFailed => 'No se pudo iniciar el pago.';

  @override
  String get leagueAtTop => 'Estás en lo más alto de la clasificación.';

  @override
  String leaguePointsNeeded(int points, String label) {
    return 'Faltan $points puntos para $label.';
  }

  @override
  String get leagueProtected =>
      'Tus puntos están protegidos. Nada baja esta semana.';

  @override
  String get leagueDecayNow => 'Tus puntos bajan en la próxima pasada.';

  @override
  String leagueDecayIn(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Tus puntos bajan en $days días sin actividad.',
      one: 'Tus puntos bajan en 1 día sin actividad.',
    );
    return '$_temp0';
  }

  @override
  String get leagueProtectAction => 'Proteger mis puntos — 500 FCFA';

  @override
  String get leagueNobodyRanked =>
      'Todavía no hay nadie clasificado. Sé el primero.';

  @override
  String leagueMyRank(int rank, int points) {
    return 'Estás en el puesto $rank con $points puntos.';
  }

  @override
  String get reactWith => 'Reaccionar con…';

  @override
  String get reactPickEmoji => 'Elige un emoji en el teclado';

  @override
  String get reactAction => 'Reaccionar';

  @override
  String get mediaPoll => 'Encuesta';

  @override
  String get mediaContact => 'Contacto';

  @override
  String get mediaSharedContact => 'Contacto compartido';

  @override
  String get convEdited => '· editado';

  @override
  String get convFallbackName => 'Conversación';

  @override
  String get convSomeone => 'Alguien';

  @override
  String get contactsTagFailed => 'No se pudo actualizar la etiqueta.';

  @override
  String get contactsTag => 'Etiquetar';

  @override
  String get contactsTitle => 'Contactos';

  @override
  String get contactsTyping => 'escribiendo…';

  @override
  String contactsTypingNamed(String name) {
    return '$name está escribiendo…';
  }

  @override
  String contactsPreviewMine(String preview) {
    return 'Tú: $preview';
  }

  @override
  String contactsPreviewSender(String name, String preview) {
    return '$name: $preview';
  }

  @override
  String contactsNotInContacts(String preview) {
    return '$preview · no está en tus contactos';
  }

  @override
  String get contactsAssistantSub => 'Tu asistente de IA';

  @override
  String get addContactTitle => 'Añadir un contacto';

  @override
  String get addContactName => 'Nombre';

  @override
  String get addContactAction => 'Añadir';

  @override
  String get addContactFirstName => 'Nombre';

  @override
  String get addContactLastName => 'Apellidos';

  @override
  String get addContactPhone => 'Número de teléfono';

  @override
  String get addContactPhoneLocked =>
      'El número de este chat. No se puede cambiar.';

  @override
  String get addContactSaveToPhone => 'Guardar también en este teléfono';

  @override
  String get addContactSaveToPhoneHint =>
      'El contacto aparecerá en la aplicación Contactos de tu teléfono.';

  @override
  String get addContactNameRequired =>
      'Escribe al menos un nombre o un apellido.';

  @override
  String get addContactInvalidPhone => 'Este número no parece válido.';

  @override
  String get addContactPhoneDenied =>
      'Contacto guardado en Pokou, pero no en tu teléfono: Pokou no tiene acceso a tus contactos. Puedes permitirlo en Ajustes.';

  @override
  String get addContactPhoneFailed =>
      'Contacto guardado en Pokou, pero tu teléfono no ha podido añadirlo a sus contactos.';

  @override
  String get addContactOpenSettings => 'Ajustes';

  @override
  String get addContactPhoneHidden =>
      'Esta persona ha ocultado su número: no puedes guardarla en tus contactos. Aun así, puedes responderle.';

  @override
  String get joinLinkTitle => 'Unirse con un enlace';

  @override
  String get joinLinkBody =>
      'Pega el enlace que te han enviado. Grupo o comunidad, lo reconocemos.';

  @override
  String get joinLinkContinue => 'Continuar';

  @override
  String get joinLinkUnreadable => 'Enlace de invitación ilegible.';

  @override
  String joinAlreadyMember(String name) {
    return 'Ya estás en «$name».';
  }

  @override
  String joinGroupQuestion(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count participantes',
      one: '1 participante',
    );
    return '$_temp0. ¿Unirse a este grupo?';
  }

  @override
  String get joinAction => 'Unirse';

  @override
  String get joinGroupFailed => 'No se pudo unir a este grupo.';

  @override
  String joinCommunityCounts(int members, int groups) {
    String _temp0 = intl.Intl.pluralLogic(
      members,
      locale: localeName,
      other: '$members miembros',
      one: '1 miembro',
    );
    String _temp1 = intl.Intl.pluralLogic(
      groups,
      locale: localeName,
      other: '$groups grupos',
      one: '1 grupo',
    );
    return '$_temp0 · $_temp1.';
  }

  @override
  String get joinCommunityBody =>
      'Recibirás sus anuncios. A los demás grupos hay que unirse uno por uno.';

  @override
  String get joinCommunityFailed => 'No se pudo unir a esta comunidad.';

  @override
  String get newChatOwnNumber => 'Es tu propio número.';

  @override
  String get phoneLookupFailed => 'Número no válido o no se pudo verificar.';

  @override
  String get phoneNotOnPokou => 'Este número todavía no usa Pokou.';

  @override
  String get phoneInviteWhatsApp => 'Invitar por WhatsApp';

  @override
  String get phoneInviteText =>
      '¡Hola! Te invito a probar Pokou, una mensajería privada: descarga la app y añádeme.';

  @override
  String get contactCardTitle => 'Tarjeta de contacto';

  @override
  String get viewOnceSeen => 'Vista';

  @override
  String get viewOnceTapToSee => 'Vista única: toca para ver';

  @override
  String get audioPlayFailed => 'No se puede reproducir';

  @override
  String mediaPhotoSize(Object size) {
    return 'Foto · $size';
  }

  @override
  String get mediaTapToDownload => 'Toca para descargar';

  @override
  String get mediaVideoUnavailable => 'Vídeo no disponible';

  @override
  String get mediaOpenDocFailed => 'No se pudo abrir este documento.';

  @override
  String get mediaOpenRetry => 'Fallo al abrir: toca para reintentar';

  @override
  String get dayToday => 'Hoy';

  @override
  String get dayYesterday => 'Ayer';

  @override
  String get weekdayMonday => 'lunes';

  @override
  String get weekdayTuesday => 'martes';

  @override
  String get weekdayWednesday => 'miércoles';

  @override
  String get weekdayThursday => 'jueves';

  @override
  String get weekdayFriday => 'viernes';

  @override
  String get weekdaySaturday => 'sábado';

  @override
  String get weekdaySunday => 'domingo';

  @override
  String liveHoursLeft(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: 'quedan $hours h',
      one: 'queda 1 h',
    );
    return '$_temp0';
  }

  @override
  String liveMinutesLeft(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'quedan $minutes min',
      one: 'queda 1 min',
    );
    return '$_temp0';
  }

  @override
  String get liveAlmostOver => 'casi termina';

  @override
  String liveLocation(String remaining) {
    return 'En directo · $remaining';
  }

  @override
  String get openInMaps => 'Abrir en Maps';

  @override
  String get composerEditPhoto => 'Editar la foto';

  @override
  String get composerEditorFailed => 'No se pudo abrir el editor.';

  @override
  String get composerCropRotate => 'Recortar o girar';

  @override
  String get composerCaptionHint => 'Añadir un pie de foto…';

  @override
  String composerTo(String name) {
    return 'a $name';
  }

  @override
  String get composerSend => 'Enviar';

  @override
  String get convOfflineNotCached =>
      'Sin conexión: esta conversación todavía no está en memoria.';

  @override
  String get convLoadFailed => 'No se pudo cargar la conversación.';

  @override
  String get convEmptyEdit => 'Un mensaje vacío no puede sustituir a un texto.';

  @override
  String get convEditFailed => 'No se pudo editar: comprueba tu conexión.';

  @override
  String get convOrderUpdateFailed => 'No se pudo actualizar el pedido.';

  @override
  String get convDeleteFailed => 'No se pudo eliminar el mensaje.';

  @override
  String get convForwardFailedMsg => 'No se pudo reenviar el mensaje.';

  @override
  String get convOfflineAttachment =>
      'Sin conexión: los archivos adjuntos necesitan conexión.';

  @override
  String get convAttachmentFailed =>
      'Archivo adjunto no enviado: inténtalo de nuevo.';

  @override
  String get groupOfflineNotCached =>
      'Sin conexión: este grupo todavía no está en memoria.';

  @override
  String get groupLoadFailed => 'No se pudo cargar el grupo.';

  @override
  String get groupRenameFailed => 'No se pudo renombrar el grupo.';

  @override
  String get groupPhotoFailed => 'No se guardó la foto del grupo.';

  @override
  String get groupClearPhotoFailed => 'No se pudo quitar la foto.';

  @override
  String get groupRoleFailed => 'No se pudo cambiar este rol.';

  @override
  String get groupInviteCreateFailed =>
      'No se pudo crear el enlace de invitación.';

  @override
  String get groupInviteRevokeFailed => 'No se pudo desactivar el enlace.';

  @override
  String get groupLeaveFailed => 'No se pudo salir del grupo.';

  @override
  String get groupRemoveMemberFailed => 'No se pudo quitar a este miembro.';

  @override
  String get apiNetworkSilent => 'La red no responde';

  @override
  String apiError(int code) {
    return 'Error ($code)';
  }

  @override
  String get orderProductDiscussed => 'Artículo tratado';

  @override
  String get orderValidate => 'Validar el pedido';

  @override
  String get orderMarkShipped => 'Marcar como enviado';

  @override
  String get orderMarkDelivered => 'Marcar como entregado';

  @override
  String get orderBuyerWaiting => 'Este comprador espera tu respuesta.';

  @override
  String get orderNextStep => 'Siguiente paso del pedido.';

  @override
  String get msgNotSentRetry => 'No enviado: toca para reintentar';

  @override
  String get msgPendingSend => 'Pendiente de envío';

  @override
  String convSearchHint(String name) {
    return 'Buscar en $name…';
  }

  @override
  String get convSearchPrompt =>
      'Escribe una palabra para encontrar un mensaje de esta conversación.';

  @override
  String get convSearchEmpty => 'No se encontró ningún mensaje.';

  @override
  String get commonUnknownName => 'Desconocido';

  @override
  String get groupInviteLink => 'Enlace de invitación';

  @override
  String get groupDemoteAdmin => 'Quitar la administración';

  @override
  String get groupPromoteAdmin => 'Nombrar administrador';

  @override
  String get groupInviteLinkBody =>
      'Cualquiera que abra este enlace se une al grupo directamente, sin más pasos. Regenéralo para invalidar el que ya compartiste.';

  @override
  String get groupNewLinkCreated =>
      'Nuevo enlace creado: el anterior ya no funciona.';

  @override
  String get groupAddFailed => 'No se pudo añadir.';

  @override
  String get groupCreateFailed => 'No se pudo crear el grupo.';

  @override
  String get groupNewTitle => 'Nuevo grupo';

  @override
  String get groupCreateAction => 'Crear';

  @override
  String get groupNameHint => 'Nombre del grupo';

  @override
  String get groupPickParticipants => 'Elige los participantes';

  @override
  String groupSelectedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count participantes seleccionados',
      one: '1 participante seleccionado',
    );
    return '$_temp0';
  }

  @override
  String get pushIncomingVideoCall => 'Videollamada entrante';

  @override
  String get pushIncomingAudioCall => 'Llamada de audio entrante';

  @override
  String get pushAnswer => 'Responder';

  @override
  String get pushDecline => 'Rechazar';

  @override
  String get pushMessagesChannel => 'Mensajes';

  @override
  String get pushMessagesChannelDesc =>
      'Notificaciones de nuevos mensajes de Pokou';

  @override
  String get pushCallsChannel => 'Llamadas';

  @override
  String get pushCallsChannelDesc =>
      'Notificaciones de llamadas entrantes de Pokou';

  @override
  String get pushGroupFallback => 'Grupo';

  @override
  String get notifNewMessage => 'Nuevo mensaje';

  @override
  String get notifPhoto => '📷 Foto';

  @override
  String get notifVideo => '🎥 Vídeo';

  @override
  String get notifVoice => '🎤 Mensaje de voz';

  @override
  String get notifDocument => '📄 Documento';

  @override
  String get notifSticker => 'Sticker';

  @override
  String get notifLocation => '📍 Ubicación';

  @override
  String get notifContact => '👤 Contacto';

  @override
  String get notifPoll => '📊 Encuesta';

  @override
  String get notifMe => 'Yo';

  @override
  String get notifReply => 'Responder';

  @override
  String get notifReplyHint => 'Tu mensaje';

  @override
  String get notifMarkRead => 'Marcar como leído';

  @override
  String get notifReplyQueued => 'se envía al abrir Pokou';

  @override
  String get notifReplyFailed =>
      'Respuesta no enviada: abre Pokou para reintentar';

  @override
  String notifSummary(int count, int conversations) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mensajes',
      one: '1 mensaje',
    );
    String _temp1 = intl.Intl.pluralLogic(
      conversations,
      locale: localeName,
      other: '$conversations conversaciones',
      one: '1 conversación',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String get audienceContacts => 'Mis contactos';

  @override
  String get audienceNobody => 'Nadie';

  @override
  String get audienceExcept => 'Mis contactos excepto…';

  @override
  String get audienceOnly => 'Solo…';

  @override
  String get audienceContactsDesc => 'Todas las personas de tu agenda de Pokou';

  @override
  String get audienceNobodyDesc => 'Tus estados solo serán visibles para ti';

  @override
  String get audienceExceptDesc => 'Tus contactos, salvo los que elijas';

  @override
  String get audienceOnlyDesc => 'Solo las personas que elijas';

  @override
  String get statusViewerFallback => 'Usuario';

  @override
  String get statusPrivacySaved => 'Visibilidad guardada.';

  @override
  String get statusPrivacySaveFailed =>
      'No se pudo guardar: comprueba tu conexión.';

  @override
  String get statusPrivacyTitle => 'Visibilidad de los estados';

  @override
  String get statusExcludePeople => 'Personas a excluir';

  @override
  String get statusAllowedPeople => 'Personas autorizadas';

  @override
  String get statusNoContactToOffer =>
      'Ningún contacto de Pokou que proponer por ahora.';

  @override
  String get statusExceptFootnote =>
      'Estas personas no verán tus estados, aunque estén en tus contactos.';

  @override
  String get statusOnlyFootnote =>
      'Solo estas personas verán tus estados. No hace falta que te tengan como contacto.';

  @override
  String get status24hFootnote =>
      'Un estado desaparece de todos modos al cabo de 24 horas, para todos.';

  @override
  String get statusGallery => 'Galería';

  @override
  String get statusCamera => 'Cámara';

  @override
  String get statusNewTitle => 'Nuevo estado';

  @override
  String get statusText => 'Texto';

  @override
  String get statusTypeHint => 'Escribe tu estado…';

  @override
  String get statusPublish => 'Publicar';

  @override
  String get statusFeedTitle => 'Estados';

  @override
  String get statusFeedUnavailable => 'Estados no disponibles: reintentar';

  @override
  String get statusSection => 'Estados';

  @override
  String get statusMine => 'Yo';

  @override
  String get channelsSection => 'Canales';

  @override
  String get bcastNeedName => 'Ponle un nombre a esta lista.';

  @override
  String get bcastNeedRecipient => 'Elige al menos un destinatario.';

  @override
  String get bcastSaveFailed => 'No se pudo guardar.';

  @override
  String get bcastNewTitle => 'Nueva difusión';

  @override
  String get bcastEditTitle => 'Editar la lista';

  @override
  String get bcastNameHint => 'Nombre de la lista (visible solo para ti)';

  @override
  String get bcastNoRecipient => 'Ningún destinatario';

  @override
  String bcastRecipientCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count destinatarios',
      one: '1 destinatario',
    );
    return '$_temp0';
  }

  @override
  String get bcastContactsUnavailable => 'Contactos no disponibles.';

  @override
  String get bcastNobodyOnPokou =>
      'Ninguno de tus contactos está todavía en Pokou Messenger.';

  @override
  String get bcastNewList => 'Nueva lista';

  @override
  String get bcastListsTitle => 'Listas de difusión';

  @override
  String get bcastListsUnavailable => 'Listas no disponibles.';

  @override
  String bcastDeleteTitle(String name) {
    return '¿Eliminar «$name»?';
  }

  @override
  String get bcastDeleteBody =>
      'Los mensajes ya enviados permanecen con sus destinatarios. Solo desaparece la lista.';

  @override
  String get bcastEmptyTitle => 'Anuncia una vez, a varios';

  @override
  String get bcastEmptyBody =>
      'Cada destinatario recibe el mensaje en su conversación privada. No ve a los demás y solo te responde a ti, a diferencia de un grupo, donde todos se ven.';

  @override
  String bcastSentTo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Enviado a $count destinatarios.',
      one: 'Enviado a 1 destinatario.',
    );
    return '$_temp0';
  }

  @override
  String bcastSentPartly(int sent, int total, int skipped) {
    return 'Enviado a $sent de $total: $skipped ya no reciben tus mensajes.';
  }

  @override
  String get bcastSendFailed => 'El envío falló.';

  @override
  String get bcastEditRecipients => 'Editar los destinatarios';

  @override
  String get bcastHistoryUnavailable => 'Historial no disponible.';

  @override
  String get bcastNothingSent => 'Todavía no se ha difundido nada.';

  @override
  String get bcastMessageHint => 'Mensaje a difundir';

  @override
  String get bcastPrivacyNotice =>
      'Cada destinatario recibe este mensaje en privado. No ve a los demás, y su respuesta te llega en tu conversación con él.';

  @override
  String get channelNameRequired => 'El nombre del canal es obligatorio.';

  @override
  String get channelSaveFailed => 'No se pudo guardar el canal.';

  @override
  String get channelEditTitle => 'Editar el canal';

  @override
  String get channelNewTitle => 'Nuevo canal';

  @override
  String get channelAddImage => 'Añadir una imagen';

  @override
  String get channelChangeImage => 'Cambiar la imagen';

  @override
  String get channelRemoveImage => 'Quitar la imagen';

  @override
  String get channelNameLabel => 'Nombre del canal';

  @override
  String get channelNameHint => 'Ej.: Novedades de mi empresa';

  @override
  String get channelDescriptionLabel => 'Descripción';

  @override
  String get channelDescriptionHint => 'Presenta tu canal';

  @override
  String get channelSaveChanges => 'Guardar los cambios';

  @override
  String get channelCreateAction => 'Crear el canal';

  @override
  String get channelLinkCopiedClipboard => 'Enlace copiado al portapapeles.';

  @override
  String get channelLinkUnavailableShort => 'Enlace no disponible.';

  @override
  String get channelSearchTooltip => 'Buscar un canal';

  @override
  String get channelCreateTooltip => 'Crear un canal';

  @override
  String get channelEmptyHint => 'Crea un canal para compartir tus novedades.';

  @override
  String get channelGenerateLink => 'Generar un enlace';

  @override
  String get channelEditTooltip => 'Editar';

  @override
  String get channelSearchHint => 'Buscar un canal…';

  @override
  String get channelSearchPrompt =>
      'Busca por nombre o descripción. Los canales verificados aparecen primero.';

  @override
  String get channelSearchEmpty => 'No se encontró ningún canal.';

  @override
  String get channelNothingPublishedAdmin =>
      'Nada publicado todavía: toca + para tu primera publicación.';

  @override
  String get channelNothingPublished => 'Este canal aún no ha publicado nada.';

  @override
  String get channelFollow => 'Seguir';

  @override
  String get channelFallbackName => 'Canal';

  @override
  String get communityNewTitle => 'Nueva comunidad';

  @override
  String get communityNewBody =>
      'Una comunidad reúne varios grupos en torno a las mismas personas. Con ella se crea un grupo «Anuncios»: solo tú escribes allí, todos sus miembros leen.';

  @override
  String get communityNameHint => 'Nombre de la comunidad';

  @override
  String get communityDescriptionHint => 'Descripción (opcional)';

  @override
  String get communityCreateAction => 'Crear';

  @override
  String get communityCreateFailed => 'No se pudo crear.';

  @override
  String get communityNoGroupToAttach =>
      'No tienes ningún otro grupo que adjuntar. Solo los grupos que administras pueden unirse a una comunidad.';

  @override
  String get communityAddGroupFailed => 'No se pudo añadir este grupo.';

  @override
  String get communityLinkFailed => 'No se pudo crear el enlace.';

  @override
  String get communityCreateLink => 'Crear un enlace';

  @override
  String get sparkOpenRoomsSub => 'Se cierran solas';

  @override
  String get sparkMore => 'Más';

  @override
  String sparkRoomOpen(String time) {
    return 'Sala abierta — $time';
  }

  @override
  String get sparkBothYes => 'Los dos dijisteis que sí';

  @override
  String get sparkMatchSaved => 'Coincidencia salvada';

  @override
  String get sparkRoomClosed => 'Sala cerrada';

  @override
  String get sparkMatch => 'Coincidencia';

  @override
  String get sparkUnavailable => 'Spark no está disponible';

  @override
  String get sparkTodaysDate => 'La cita de hoy';

  @override
  String get sparkTabOutings => 'Salidas';

  @override
  String sparkPersonAge(String name, int age) {
    return '$name, $age';
  }

  @override
  String get aiSuggestSummary => 'Resumen';

  @override
  String get aiSuggestSummarySub => 'Una visión general rápida';

  @override
  String get aiSuggestSummaryPrompt =>
      'Hazme un resumen de la situación actual.';

  @override
  String get aiSuggestTrend => 'Tendencia';

  @override
  String get aiSuggestTrendSub => 'Analizar una evolución';

  @override
  String get aiSuggestTrendPrompt =>
      '¿Cuál es la tendencia de los últimos 7 días?';

  @override
  String get aiSuggestAlerts => 'Alertas';

  @override
  String get aiSuggestAlertsSub => 'Últimas señales';

  @override
  String get aiSuggestAlertsPrompt =>
      '¿Hay alertas recientes que deba conocer?';

  @override
  String get aiSuggestAdvice => 'Consejo';

  @override
  String get aiSuggestAdviceSub => 'Pedir una idea';

  @override
  String get aiSuggestAdvicePrompt => 'Dame un consejo para organizar mi día.';

  @override
  String get aiSuggestWrite => 'Redactar';

  @override
  String get aiSuggestWriteSub => 'Escribir un texto';

  @override
  String get aiSuggestWritePrompt => 'Ayúdame a redactar un mensaje.';

  @override
  String get aiSuggestQuestion => 'Pregunta';

  @override
  String get aiSuggestQuestionSub => 'Lo que sea';

  @override
  String get aiSuggestQuestionPrompt => 'Tengo una pregunta para ti.';

  @override
  String get aiMessageHint => 'Mensaje…';

  @override
  String get aiHowCanIHelp => '¿En qué puedo ayudarte?';

  @override
  String get aiAskAnything => 'Pregúntame lo que quieras.';

  @override
  String get aiAskAboutData => 'Haz una pregunta sobre tus datos conectados.';

  @override
  String get aiThinking => 'Baba está pensando';

  @override
  String aiHelloIm(String name) {
    return 'Hola, soy $name';
  }

  @override
  String get aiPartner => 'Tu socio digital';

  @override
  String get aiGreetMorning => 'Buenos días';

  @override
  String get aiGreetAfternoon => 'Buenas tardes';

  @override
  String get aiGreetEvening => 'Buenas noches';

  @override
  String get aiNewChat => 'Nueva conversación';

  @override
  String get aiCopy => 'Copiar';

  @override
  String get aiCopied => 'Copiado';

  @override
  String get aiGenerated => 'Generado por IA';

  @override
  String get aiVoiceListening => 'Te escucho…';

  @override
  String get aiVoiceTranscribing => 'Transcribiendo…';

  @override
  String get aiVoiceFailed => 'No pude oírte. Inténtalo de nuevo.';

  @override
  String get aiVoiceSpeak => 'Hablar con el asistente';

  @override
  String get aiVoiceRestart => 'Volver a empezar';

  @override
  String get aiVoiceSend => 'Enviar';

  @override
  String get aiVoiceStop => 'Terminar';

  @override
  String get aiSendFailed => 'Mensaje no enviado: inténtalo de nuevo.';

  @override
  String get digestTitle => 'Resumen del día';

  @override
  String get digestUnread => 'Mensajes sin leer:';

  @override
  String get digestMissedCalls => 'Llamadas perdidas:';

  @override
  String get digestVideoSuffix => ' (vídeo)';

  @override
  String digestShieldDeferred(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mensajes retenidos por el Modo Escudo.',
      one: '1 mensaje retenido por el Modo Escudo.',
    );
    return '$_temp0';
  }

  @override
  String digestMonitorSignals(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count señales de tus monitores por revisar.',
      one: '1 señal de tus monitores por revisar.',
    );
    return '$_temp0';
  }

  @override
  String get digestNothing => 'Nada que señalar hoy: ¡buenas noches!';

  @override
  String get shieldUnknownNumber => 'Número desconocido';

  @override
  String shieldFlushSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mensajes retenidos durante tu reunión.',
      one: '1 mensaje retenido durante tu reunión.',
    );
    return '$_temp0';
  }

  @override
  String get shieldPendingMessages => 'Mensajes en espera';

  @override
  String shieldHandleSemantic(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count mensajes retenidos por el Modo Escudo: desliza hacia abajo para verlos',
      one:
          '1 mensaje retenido por el Modo Escudo: desliza hacia abajo para verlo',
    );
    return '$_temp0';
  }

  @override
  String shieldCallFrom(Object name) {
    return 'Llamada de $name';
  }

  @override
  String get shieldCallHeld => 'En espera: Modo Escudo';

  @override
  String get statusViewersUnavailable => 'Lista de vistas no disponible.';

  @override
  String statusRewrapPending(String name) {
    return 'Este estado se publicó antes de que cambiaras de teléfono. Se mostrará en cuanto $name abra Pokou.';
  }

  @override
  String get statusRewrapUnavailable =>
      'Este estado ya no está disponible en este teléfono.';

  @override
  String statusSeenBy(int count) {
    return 'Visto por $count';
  }

  @override
  String get statusNobodySeen => 'Todavía no lo ha visto nadie.';

  @override
  String get statusDeleteTitle => '¿Eliminar este estado?';

  @override
  String get statusDeleteBody =>
      'Desaparecerá para todos los que pueden verlo.';

  @override
  String get statusDeleteFailed => 'No se pudo eliminar: revisa tu conexión.';

  @override
  String get statusPublishFailed =>
      'No se pudo publicar: revisa tu conexión e inténtalo de nuevo.';

  @override
  String get modulesSubtitle => 'Añade lo que te sirva, deja el resto';

  @override
  String get modulePaymentFailed => 'No se pudo iniciar el pago.';

  @override
  String deeplinkFollowedChannel(String name) {
    return 'Suscrito al canal «$name»';
  }

  @override
  String get deeplinkOpenFailed =>
      'Este enlace de invitación no se pudo abrir por ahora.';

  @override
  String get cropTitle => 'Recortar';

  @override
  String get cropHint => 'Pellizca para acercar, arrastra para encuadrar';

  @override
  String get cropConfirm => 'Validar';

  @override
  String get inviteJoinMe => 'Únete a mí en Pokou Messenger';

  @override
  String inviteJoinMeNamed(String name) {
    return '$name, únete a mí en Pokou Messenger';
  }

  @override
  String get otpNoCodeReceived => '¿No has recibido el código?';

  @override
  String get countryDialCode => 'Prefijo del país';

  @override
  String get countrySearchHint => 'País o prefijo (p. ej. Benín, 229)';

  @override
  String get countryNoneFound => 'No se encontró ningún país.';

  @override
  String get presenceSomeone => 'Alguien';

  @override
  String atTime(String time) {
    return 'a las $time';
  }

  @override
  String dateAtTime(String date, String time) {
    return '$date a las $time';
  }

  @override
  String truthAskedTo(String name) {
    return 'A $name';
  }

  @override
  String get devicesNoPushHere => 'Este dispositivo no recibe notificaciones.';

  @override
  String get devicesNoPushHereBody =>
      'No pudo registrarse en el servicio de notificaciones. Toca para reintentar.';

  @override
  String get devicesRetryDone => 'Este dispositivo ya recibe notificaciones.';

  @override
  String get devicesRetryFailed =>
      'Todavía no se pudo registrar: inténtalo más tarde.';

  @override
  String get chatsProfileMissing =>
      'Perfil no disponible: comprueba tu conexión y vuelve a intentarlo.';

  @override
  String get recSlideToCancel => 'Desliza para cancelar';

  @override
  String get recReleaseToCancel => 'Suelta para cancelar';

  @override
  String get recLocked => 'Bloqueado';

  @override
  String get recSlideUpToLock => 'Desliza hacia arriba para bloquear';

  @override
  String get recDelete => 'Eliminar la grabación';

  @override
  String get recHoldToRecord => 'Mantén pulsado para grabar';

  @override
  String get composerViewOnce => 'Vista única';

  @override
  String get composerViewOnceOn =>
      'Vista única activada: la foto desaparecerá tras abrirse.';

  @override
  String get composerViewOnceOff => 'Vista única desactivada.';

  @override
  String get channelSuggestedTitle => 'Canales para seguir';

  @override
  String get channelSuggestedBody =>
      'Todavía no sigues ninguno. Aquí tienes algunos.';

  @override
  String get channelSuggestedNone => 'Ningún canal que proponer por ahora.';

  @override
  String channelFollowed(String name) {
    return 'Ahora sigues «$name»';
  }

  @override
  String get channelFollowFailed => 'No se pudo seguir: comprueba tu conexión.';

  @override
  String get certifyTitle => 'Canal verificado';

  @override
  String get certifyWhyTitle =>
      'Una insignia, y el primer puesto en las sugerencias';

  @override
  String get certifyWhyBody =>
      'Los canales verificados aparecen primero ante quien busca qué seguir, y la insignia se ve en cada publicación.';

  @override
  String get certifyReviewTitle => 'Un examen, no una compra';

  @override
  String get certifyReviewBody =>
      'Nuestro equipo lee tu canal antes de conceder la insignia. Una insignia que se compra sin más no valdría nada: eso es lo que le da valor.';

  @override
  String get certifyRefundTitle => '¿Rechazada? Te devolvemos el dinero';

  @override
  String get certifyRefundBody =>
      'Si no se puede conceder la insignia, contáctanos: te devolvemos el importe.';

  @override
  String get certifyRenewTitle => 'Una suscripción, no algo definitivo';

  @override
  String get certifyRenewBody =>
      'La insignia dura lo que dure la fórmula elegida. Renovar antes del vencimiento la prolonga sin perder nada.';

  @override
  String get certifyPlanMonthly => 'Mensual — 3 000 FCFA';

  @override
  String get certifyPlanAnnual => 'Anual — 30 000 FCFA (dos meses gratis)';

  @override
  String get certifyAction => 'Pagar y enviar la solicitud';

  @override
  String get certifyPending =>
      'Tu solicitud llega al equipo en cuanto se confirme el pago.';

  @override
  String get certifyFailed => 'Solicitud imposible: inténtalo de nuevo.';

  @override
  String get certifyAlready => 'Este canal está verificado';

  @override
  String get certifyTooltip => 'Verificar este canal';

  @override
  String get chatsStartTitle => 'Empieza una conversación';

  @override
  String get chatsStartBody =>
      'Tus contactos ya están en Pokou. Toca un nombre para escribirle.';

  @override
  String get chatsSeeAllContacts => 'Ver todos mis contactos';

  @override
  String get chatsNoNetworkTitle => 'Tu red todavía no está en Pokou';

  @override
  String get chatsNoNetworkBody =>
      'Invita a alguien o sigue un canal mientras esperas respuesta.';

  @override
  String get chatsInviteContacts => 'Invitar contactos';

  @override
  String get chatsDiscoverChannels => 'Descubrir canales';

  @override
  String get e2eeEncrypted => 'Cifrado de extremo a extremo';

  @override
  String get e2eeNotEncrypted => 'Sin cifrar';

  @override
  String get e2eeNotEncryptedBody =>
      'Esta persona debe actualizar Pokou para el cifrado.';

  @override
  String get e2eeIdentityChangedTitle =>
      'La información de seguridad de este contacto ha cambiado';

  @override
  String e2eeIdentityChangedBody(String name) {
    return 'La clave de seguridad de $name cambió (teléfono nuevo o reinstalación). Si dudas, compruébalo con $name.';
  }

  @override
  String get e2eeIdentityAccept => 'Lo he verificado, continuar';

  @override
  String get e2eeBlockedTitle => 'Mensaje no enviado';

  @override
  String get e2eeBlockedLookup =>
      'No se pudo obtener la clave de cifrado. El mensaje no se envió: Pokou nunca lo enviará sin cifrar sin avisarte.';

  @override
  String get e2eeBlockedInvalid =>
      'La clave recibida no es utilizable. El mensaje no se envió, por precaución.';

  @override
  String get e2eeBlockedIdentity =>
      'La clave de este contacto ha cambiado. Verifica su identidad antes de enviar.';

  @override
  String get e2eeBlockedCrypto => 'El cifrado falló. El mensaje no se envió.';

  @override
  String get e2eeRetry => 'Reintentar';

  @override
  String get profileTheme => 'Apariencia';

  @override
  String get themeSystem => 'Como el teléfono';

  @override
  String get themeLight => 'Claro';

  @override
  String get themeDark => 'Oscuro';

  @override
  String get themeHint =>
      'El modo oscuro descansa la vista por la noche y ahorra batería en pantallas OLED.';

  @override
  String get a11yBack => 'Atrás';

  @override
  String get a11yRefresh => 'Actualizar';

  @override
  String get a11yMoreOptions => 'Más opciones';

  @override
  String get a11yVoiceCall => 'Llamada de voz';

  @override
  String get a11yVideoCall => 'Videollamada';

  @override
  String get a11yAttach => 'Adjuntar un archivo';

  @override
  String get a11yRate => 'Valorar';

  @override
  String get a11yAudioLevel => 'Nivel de audio';

  @override
  String get marketCreateAd => 'Crear un anuncio';

  @override
  String get adSponsored => 'Patrocinado';

  @override
  String get adYours => 'Tu anuncio';

  @override
  String get adContact => 'Contactar';

  @override
  String get adContactFailed => 'No se pudo contactar con el anunciante.';

  @override
  String get mediaSaveToPhone => 'Guardar en el teléfono';

  @override
  String get mediaUndecryptable => 'Archivo cifrado ilegible en este teléfono.';

  @override
  String get mediaSaved => 'Guardado en tu galería';

  @override
  String get mediaExported => 'Elige dónde guardarlo';

  @override
  String get mediaSavePermission =>
      'Pokou necesita acceso a tus fotos para guardar este archivo.';

  @override
  String get mediaSaveNoSpace => 'No hay espacio suficiente en el teléfono.';

  @override
  String get mediaSaveFailed => 'No se pudo guardar.';

  @override
  String get composerEmoji => 'Emojis';

  @override
  String get convAttachGif => 'GIF';

  @override
  String get stickerTabEmoji => 'Emoji';

  @override
  String get stickerTabStickers => 'Stickers';

  @override
  String get stickerSearchHint => 'Buscar un sticker';

  @override
  String get stickerRecents => 'Recientes';

  @override
  String get stickerFavorites => 'Favoritos';

  @override
  String get stickerNoResult => 'No se encontró ningún sticker';

  @override
  String get stickerEmptyPanel => 'Aún no hay stickers';

  @override
  String get stickerBrowsePacks => 'Explorar paquetes';

  @override
  String get stickerManagePacks => 'Gestionar paquetes';

  @override
  String get stickerPacksTitle => 'Paquetes de stickers';

  @override
  String get stickerPackAdd => 'Añadir';

  @override
  String get stickerPackAdded => 'Añadido';

  @override
  String get stickerPackRemove => 'Quitar';

  @override
  String get stickerPackDelete => 'Eliminar el paquete';

  @override
  String get stickerPackDeleteConfirm =>
      '¿Eliminar este paquete y todos sus stickers?';

  @override
  String get stickerMyPackName => 'Mis stickers';

  @override
  String get stickerCreateFromPhoto => 'Crear desde una foto';

  @override
  String get stickerCreated => 'Sticker añadido a tus stickers';

  @override
  String get stickerLimitReached => 'Tu paquete personal está lleno';

  @override
  String get stickerSendFailed => 'Sticker no enviado — inténtalo de nuevo';

  @override
  String get stickerLabel => 'Sticker';

  @override
  String get stickerFavoriteAdded => 'Añadido a favoritos';

  @override
  String get stickerFavoriteRemoved => 'Quitado de favoritos';

  @override
  String get stickerStoreEmpty => 'Todavía no hay paquetes disponibles';

  @override
  String get stickerSaveToMine => 'Añadir a mis stickers';

  @override
  String get stickerSaved => 'Sticker añadido a tus stickers';

  @override
  String get navBaba => 'Baba';

  @override
  String get appBarOnline => 'En línea';

  @override
  String get appBarOffline => 'Sin conexión';

  @override
  String get marketNegotiate => 'Negociar';

  @override
  String get callsCallBack => 'Devolver la llamada';

  @override
  String get callsFilterMissed => 'Perdidas';

  @override
  String get callsFilterAll => 'Todas';

  @override
  String get chatsFilterAll => 'Todas';

  @override
  String get chatsFilterUnread => 'No leídas';

  @override
  String get chatsFilterGroups => 'Grupos';

  @override
  String get chatsSearchOrAsk => 'Buscar o preguntar a Baba…';

  @override
  String get convEncryptedHint => 'Mensaje cifrado…';

  @override
  String get chatsArchivedSection => 'Chats archivados';

  @override
  String get statusMineTitle => 'Mi estado';

  @override
  String get statusMineBody => 'Toca para publicar una novedad (24 h)';

  @override
  String get statusMineVisibility => 'Visible para mis contactos';

  @override
  String get callLeaveConference => 'Salir de la conferencia';

  @override
  String get callQualityExcellent => 'Excelente';

  @override
  String get callQualityGood => 'Correcta';

  @override
  String get callQualityPoor => 'Débil';

  @override
  String get callYouShort => 'Tú';

  @override
  String get callMutedShort => 'Silenciado';

  @override
  String get callMuteLabel => 'Micro';

  @override
  String get callCameraLabel => 'Cámara';

  @override
  String get callSpeakerLabel => 'Altavoz';

  @override
  String get callFlipCamera => 'Girar la cámara';

  @override
  String get callFlipCameraFailed => 'No se pudo cambiar de cámara.';

  @override
  String get callNoAnswer => 'Sin respuesta.';

  @override
  String callOngoingBanner(String duration) {
    return 'Llamada en curso · $duration — toca para volver';
  }

  @override
  String get callOngoingBannerRinging => 'Llamada en curso — toca para volver';

  @override
  String get callHangUp => 'Colgar';

  @override
  String get callInviteLabel => 'Invitar';

  @override
  String get e2eeReassurance =>
      'Cifrado de extremo a extremo: nadie más, ni siquiera Pokou, puede leer estos mensajes.';

  @override
  String get chatsEncryptionFooter =>
      'Tus chats están cifrados de extremo a extremo.';

  @override
  String get callsRecentSection => 'RECIENTES';

  @override
  String get callsGroupChip => 'Grupo';

  @override
  String get callGroupNotEncrypted =>
      'Llamada de grupo estándar — sin cifrado de extremo a extremo';

  @override
  String get marketCatalogueSeeAll => 'Ver todo';

  @override
  String get marketCatalogueOpen => 'Abrir mi catálogo';

  @override
  String get marketCatalogueTotal => 'Anuncios';

  @override
  String get marketCatalogueOnline => 'En línea';

  @override
  String get marketCatalogueBoostedLabel => 'Impulsados';

  @override
  String get marketCatalogueWithdrawn => 'Retirados';

  @override
  String get marketFilterAll => 'Todos';

  @override
  String get marketCertifiedSellers => 'Vendedores certificados';

  @override
  String get marketCatalogueNoneInFilter =>
      'Ningún anuncio coincide con este filtro.';

  @override
  String get marketStatusModerated => 'Retirado del mercado';

  @override
  String get marketStatusModeratedBody =>
      'Los compradores ya no pueden verlo. Escribe al soporte si crees que es un error.';

  @override
  String get callsFilterDirect => 'Cara a cara';

  @override
  String get profileMyAccount => 'Mi cuenta';

  @override
  String get profileVerifyAccount => 'Verificar mi cuenta';

  @override
  String get profileVerifyAccountBody =>
      'Consigue la insignia de vendedor verificado del Mercado';

  @override
  String get profileCertificationPending => 'Certificación pendiente';

  @override
  String get profileCertificationPendingBody =>
      'Tu solicitud está siendo revisada.';

  @override
  String get profileCertificationActive => 'Cuenta certificada';

  @override
  String get profileCertificationActiveBody =>
      'La insignia de certificación aparece junto a tu nombre.';

  @override
  String get profileSellerCertified => 'Vendedor verificado';

  @override
  String profileSellerCertifiedUntil(String date) {
    return 'Insignia de vendedor activa hasta el $date.';
  }

  @override
  String get verifPlanLabel => 'Elige tu plan';

  @override
  String get callEventAudio => 'Llamada de voz';

  @override
  String get callEventVideo => 'Videollamada';

  @override
  String get callEventGroup => 'Llamada de grupo';

  @override
  String get callEventMissed => 'Llamada perdida';

  @override
  String get callEventNoAnswer => 'Sin respuesta';

  @override
  String get callEventDeclined => 'Rechazada';

  @override
  String get callEventYouDeclined => 'La rechazaste';

  @override
  String get callEventEnded => 'Finalizada';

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
      other: '$count participantes',
      one: '1 participante',
    );
    return '$_temp0';
  }

  @override
  String get mediaCall => 'Llamada';

  @override
  String get mediaSticker => 'Sticker';

  @override
  String get identityVerifiedAccount => 'Cuenta verificada';

  @override
  String get privacyTitle => 'Privacidad';

  @override
  String get privacyIntro =>
      'Estos ajustes los aplica el servidor: lo que ocultas no se envía a los demás, no solo se oculta en la aplicación.';

  @override
  String get privacySectionWhoSees => 'Quién puede ver mi información';

  @override
  String get privacySectionMessages => 'Mensajes';

  @override
  String get privacySectionGroups => 'Grupos';

  @override
  String get privacyLastSeen => 'Última actividad';

  @override
  String get privacyLastSeenBody => 'Cuándo te conectaste por última vez.';

  @override
  String get privacyOnline => 'Presencia en línea';

  @override
  String get privacyOnlineBody =>
      'El punto verde que indica que estás disponible ahora. Independiente de la última actividad.';

  @override
  String get privacyProfilePhoto => 'Foto de perfil';

  @override
  String get privacyProfilePhotoBody =>
      'Tu foto, en todos los lugares donde aparece.';

  @override
  String get privacyProfileInfo => 'Información del perfil';

  @override
  String get privacyProfileInfoBody =>
      'Tu descripción y lo que has indicado sobre ti.';

  @override
  String get privacyReadReceipts => 'Confirmaciones de lectura';

  @override
  String get privacyReadReceiptsBody =>
      'Desactivarlas también te priva de las de los demás. Las marcas de entrega siguen visibles.';

  @override
  String get privacyGroupInvites => 'Quién puede invitarme a un grupo';

  @override
  String get privacyGroupInvitesBody =>
      'Permitir no es aceptar: conservas la última palabra sobre cada invitación.';

  @override
  String get privacyGroupMembership => 'Visibilidad de mis grupos';

  @override
  String get privacyGroupMembershipBody =>
      'Quién puede ver en qué grupos estás. Los miembros de un grupo siguen conociéndose entre sí.';

  @override
  String get privacyEveryone => 'Todos';

  @override
  String get privacyMyContacts => 'Mis contactos';

  @override
  String get privacyNobody => 'Nadie';

  @override
  String get privacySaveFailed => 'Ajuste no guardado — inténtalo de nuevo.';

  @override
  String get privacyUnavailable => 'Ajustes de privacidad no disponibles.';

  @override
  String get privacyStatusesNote =>
      'La privacidad de los estados se ajusta desde la pestaña Novedades, donde también puedes excluir a personas concretas.';

  @override
  String groupInvitesSent(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count invitaciones enviadas',
      one: 'Invitación enviada',
      zero: 'Ninguna invitación enviada',
    );
    return '$_temp0';
  }

  @override
  String get groupInvitationTitle => 'Invitación a un grupo';

  @override
  String groupInvitationFrom(Object name) {
    return '$name te invita';
  }

  @override
  String groupInvitationMembers(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count miembros',
      one: '1 miembro',
    );
    return '$_temp0';
  }

  @override
  String get groupInvitationAccept => 'Unirse';

  @override
  String get groupInvitationReject => 'Rechazar';

  @override
  String groupInvitationExpires(Object hours) {
    return 'Caduca en $hours h';
  }

  @override
  String get groupInvitationExpiresSoon => 'Caduca pronto';

  @override
  String groupInvitationsHeader(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count invitaciones',
      one: '1 invitación',
    );
    return '$_temp0';
  }

  @override
  String get groupInvitationFailed =>
      'Acción imposible — puede que la invitación ya no sea válida.';

  @override
  String get mediaStatePreparing => 'Preparando…';

  @override
  String get mediaStateSending => 'Enviando…';

  @override
  String mediaStateSendingPercent(Object percent) {
    return 'Enviando · $percent %';
  }

  @override
  String get mediaStateWaitingNetwork => 'Esperando conexión';

  @override
  String get mediaStateFailed => 'No se pudo enviar';

  @override
  String get mediaStateFileGone => 'El archivo ya no está en este dispositivo';

  @override
  String get channelPrivateLabel => 'Canal privado';

  @override
  String get channelPrivateBody =>
      'No aparece en la búsqueda. Solo quienes reciban el enlace pueden unirse y leer sus publicaciones. Esto no se podrá cambiar después.';

  @override
  String get channelPrivateBadge => 'Privado';

  @override
  String get mahizuConnectTitle => 'Conecta tu cuenta Mahizu';

  @override
  String mahizuConnectBody(String phone) {
    return 'El asistente es un servicio de Mahizu, independiente de Pokou. Para usarlo, vincula tu cuenta Mahizu: se enviará un código al $phone.';
  }

  @override
  String get mahizuSendCode => 'Recibir el código';

  @override
  String get mahizuCodeLabel => 'Código recibido';

  @override
  String get mahizuPinLabel => 'PIN de tu cuenta Mahizu';

  @override
  String get mahizuConfirm => 'Conectar';

  @override
  String get mahizuRestart => 'Empezar de nuevo';

  @override
  String get navHome => 'Inicio';

  @override
  String get navKory => 'Kory';

  @override
  String get navMore => 'Más';

  @override
  String homeGreeting(String name) {
    return 'Hola $name';
  }

  @override
  String get homeSeeAll => 'Ver todo';

  @override
  String get homeNoChats => 'Aún no hay chats';

  @override
  String get homeKoryEmpty => 'Ninguna colecta en curso';

  @override
  String get homeSearchHint => 'Buscar un chat';

  @override
  String get moreCertifiedTitle => 'Pokou certificado';

  @override
  String get moreCertifiedSub =>
      'Nombre verificado y modo prueba · prueba de un mes';

  @override
  String get accountEmailTitle => 'Correo electrónico';

  @override
  String get accountEmailSub => 'Opcional · para contactarte si hace falta';

  @override
  String get accountEmailAdd => 'Añadir';

  @override
  String get accountEmailHint => 'tu.correo@ejemplo.com';

  @override
  String get accountEmailSave => 'Guardar';

  @override
  String get accountEmailRemove => 'Quitar el correo';

  @override
  String get accountEmailSaved => 'Correo guardado.';

  @override
  String get accountEmailRemoved => 'Correo eliminado.';

  @override
  String get moreCertifiedBody =>
      'Identidad verificada y modo prueba: próximamente.';

  @override
  String get moreSectionServices => 'Servicios';

  @override
  String get moreSectionSettings => 'Ajustes';

  @override
  String get moreAccount => 'Cuenta y seguridad';

  @override
  String get moreEdit => 'Editar';

  @override
  String get koryTitle => 'Kory';

  @override
  String get korySubtitle => 'Colectas y tontinas';

  @override
  String get koryMyPots => 'Mis colectas';

  @override
  String get koryMonthTotal => 'Mis contribuciones confirmadas este mes';

  @override
  String get koryNoMoney =>
      'Pokou no toca el dinero: va directamente de tu cuenta Mobile Money a la del recaudador.';

  @override
  String get koryCreate => 'Crear una colecta';

  @override
  String get koryJoin => 'Unirse';

  @override
  String get koryJournalTab => 'Registro';

  @override
  String get koryJoinTitle => 'Unirse con un código';

  @override
  String get koryJoinHint => 'Código de la colecta';

  @override
  String get koryJoinUnknown => 'Código desconocido o colecta cerrada.';

  @override
  String get koryNone => 'Ninguna colecta en curso';

  @override
  String get koryNoneBody =>
      'Crea una colecta para una boda, un bautizo o una cotización, o únete a una con su código.';

  @override
  String get koryUnavailable => 'Kory no está disponible';

  @override
  String get koryKindCagnotte => 'Colecta';

  @override
  String get koryKindCotisation => 'Cotización';

  @override
  String get koryTotalConfirmed => 'Total confirmado';

  @override
  String koryGoal(String amount) {
    return 'Objetivo: $amount';
  }

  @override
  String koryDue(String date) {
    return 'Vencimiento: $date';
  }

  @override
  String koryMyShare(String amount) {
    return 'Mi parte confirmada: $amount';
  }

  @override
  String koryToReview(String count) {
    return 'Por confirmar: $count';
  }

  @override
  String get koryClosed => 'Cerrada';

  @override
  String get koryOpen => 'Abierta';

  @override
  String koryCollector(String name) {
    return 'Recaudador: $name';
  }

  @override
  String koryPayTo(String phone) {
    return 'Envía tu contribución desde tu cuenta Mobile Money al $phone y luego declárala aquí.';
  }

  @override
  String koryPerMember(String amount, String period) {
    return '$amount por miembro, $period';
  }

  @override
  String get koryDeclare => 'He contribuido';

  @override
  String get koryDeclareTitle => 'Declarar una contribución';

  @override
  String get koryAmount => 'Importe (FCFA)';

  @override
  String get koryWalletRef => 'Referencia de la transacción (opcional)';

  @override
  String get koryWalletRefHelp =>
      'Aparece en el SMS de tu operador. Solo tú y el recaudador la veis.';

  @override
  String get koryNote => 'Mensaje (opcional)';

  @override
  String get koryPeriodLabel => 'Periodo cubierto (p. ej. 2026-11)';

  @override
  String get koryJournal => 'Registro de contribuciones';

  @override
  String get koryJournalEmpty => 'Aún no se ha declarado ninguna contribución.';

  @override
  String get koryStatusDeclared => 'Esperando al recaudador';

  @override
  String get koryStatusConfirmed => 'Confirmada';

  @override
  String get koryStatusRejected => 'Impugnada';

  @override
  String get koryConfirm => 'Recibido';

  @override
  String get koryReject => 'No recibido';

  @override
  String get koryCloseAction => 'Cerrar';

  @override
  String get koryCloseConfirm =>
      '¿Cerrar la colecta? Nadie podrá declarar más contribuciones.';

  @override
  String koryShareCode(String code) {
    return 'Código: $code';
  }

  @override
  String koryShareText(String title, String code) {
    return 'Únete a la colecta «$title» en Pokou con el código $code.';
  }

  @override
  String get koryCreateTitle => 'Nueva colecta';

  @override
  String get koryFieldTitle => 'Título';

  @override
  String get koryFieldDescription => 'Descripción (opcional)';

  @override
  String get koryFieldGoal => 'Objetivo en FCFA (opcional)';

  @override
  String get koryFieldPerMember => 'Importe por miembro (FCFA)';

  @override
  String get koryPeriodMonthly => 'cada mes';

  @override
  String get koryPeriodWeekly => 'cada semana';

  @override
  String get koryFieldDue => 'Vencimiento (opcional)';

  @override
  String get koryNeedTitle => 'Pon un título (al menos 3 caracteres).';

  @override
  String get koryNeedAmount => 'Indica un importe de al menos 100 FCFA.';

  @override
  String get koryCollectorIsYou =>
      'Eres el recaudador: las contribuciones llegan a tu cuenta Mobile Money y tú las confirmas.';

  @override
  String get koryYou => 'Tú';

  @override
  String get koryTontinePlus => 'Tontina rotativa: pronto con Kory Plus';

  @override
  String get koryDeclared =>
      'Contribución declarada. El recaudador la confirmará.';

  @override
  String get koryCopyPhone => 'Copiar el número';

  @override
  String get koryCopied => 'Copiado';

  @override
  String get koryActionFailed =>
      'La operación no se completó. Inténtalo de nuevo.';

  @override
  String get welcomePromise => 'Más que una mensajería, una comunidad.';

  @override
  String get welcomeSignature => 'Juntos, más fuertes.';

  @override
  String get welcomeServiceChats => 'Chats, grupos y llamadas';

  @override
  String get welcomeServiceKory => 'Colectas y tontinas';

  @override
  String get legalPrivacy => 'Privacidad';

  @override
  String get legalTerms => 'Condiciones de uso';

  @override
  String get legalSales => 'Condiciones generales de venta';

  @override
  String get legalUnavailable => 'Documento no disponible por ahora.';

  @override
  String onbStep(String step) {
    return 'Paso $step de 3';
  }

  @override
  String get onbProfileTitle => 'Tu perfil';

  @override
  String get onbProfileBody =>
      'Tu nombre o un apodo, 25 caracteres como máximo. La foto es opcional.';

  @override
  String get onbDisplayName => 'Nombre visible';

  @override
  String get onbNameRequired => 'Indica un nombre (al menos 2 caracteres).';

  @override
  String get onbPhotoLater =>
      'Podrás añadir una foto más tarde desde tu perfil.';

  @override
  String get onbContinue => 'Continuar';

  @override
  String get onbTermsTitle => 'Antes de empezar';

  @override
  String get onbAcceptTerms =>
      'He leído y acepto las condiciones de uso y la política de privacidad.';

  @override
  String get onbAge => 'Tengo la edad requerida para usar Pokou.';

  @override
  String get onbOptional =>
      'Opcional, modificable en cualquier momento en los ajustes';

  @override
  String get onbAnalytics => 'Compartir estadísticas de uso para mejorar Pokou';

  @override
  String get onbMarketing => 'Recibir novedades y ofertas de Pokou';

  @override
  String get onbFinish => 'Terminar';

  @override
  String get onbFailed => 'No se pudo guardar. Inténtalo de nuevo.';

  @override
  String get moreConsents => 'Estadísticas y comunicaciones';

  @override
  String get navHonam => 'Honam';

  @override
  String get honamSubtitle => 'Farmacias y entrega';

  @override
  String get honamIntro =>
      'Una farmacia cercana te envía un presupuesto. Págalo desde tu cuenta de Mobile Money y un mensajero te lo entrega.';

  @override
  String get honamSend => 'Enviar una receta';

  @override
  String get honamPhotograph => 'Fotografiar la receta';

  @override
  String get honamFromGallery => 'Elegir una foto';

  @override
  String get honamUrgent => 'Urgencia';

  @override
  String get honamNotEmergency => 'Pokou no es un servicio de urgencias.';

  @override
  String get honamNearby => 'Farmacias cercanas';

  @override
  String get honamOnDuty => 'De guardia';

  @override
  String get honamNoPharmacy => 'Aún no hay farmacias asociadas.';

  @override
  String get honamCurrentOrder => 'Pedido en curso';

  @override
  String get honamMyOrders => 'Mis pedidos';

  @override
  String get honamChoosePharmacy => 'Elegir la farmacia';

  @override
  String get honamAddress => 'Dirección de entrega';

  @override
  String get honamNote => 'Nota para el farmacéutico (opcional)';

  @override
  String get honamSubmit => 'Enviar a la farmacia';

  @override
  String get honamNeedPhoto => 'Añade la foto de la receta.';

  @override
  String get honamNeedAddress => 'Indica la dirección de entrega.';

  @override
  String get honamFailed => 'No se pudo completar. Inténtalo de nuevo.';

  @override
  String honamOrderTitle(String id) {
    return 'Pedido n.º $id';
  }

  @override
  String get honamStSubmitted => 'Enviada, esperando al farmacéutico';

  @override
  String get honamStQuoted => 'Presupuesto recibido';

  @override
  String get honamStAccepted => 'Presupuesto aceptado, por pagar';

  @override
  String get honamStPaid => 'Pagado, en preparación';

  @override
  String get honamStReady => 'Listo, esperando al repartidor';

  @override
  String get honamStInDelivery => 'En camino';

  @override
  String get honamStDelivered => 'Entregado';

  @override
  String get honamStRejected => 'Receta rechazada';

  @override
  String get honamStExpired => 'Presupuesto caducado';

  @override
  String get honamStCancelled => 'Cancelado';

  @override
  String get honamQuote => 'Presupuesto';

  @override
  String get honamUnavailableItem => 'No disponible';

  @override
  String get honamMedicines => 'Medicamentos';

  @override
  String get honamDelivery => 'Entrega';

  @override
  String get honamTotal => 'Total a pagar';

  @override
  String get honamAcceptQuote => 'Aceptar el presupuesto';

  @override
  String honamPayTo(String amount, String phone) {
    return 'Envía $amount desde tu cuenta Mobile Money al $phone (la farmacia) y luego confirma.';
  }

  @override
  String get honamDeclarePaid => 'He pagado a la farmacia';

  @override
  String get honamPaidDeclared => 'Pago indicado: la farmacia lo confirmará.';

  @override
  String get honamPaymentNotReceived =>
      'La farmacia no ha recibido tu pago. Verifica el número y el importe.';

  @override
  String get honamCode => 'Código de entrega';

  @override
  String get honamCodeHelp =>
      'Da este código al repartidor solo cuando tengas el paquete en la mano.';

  @override
  String get honamOriginal => 'El repartidor recogerá la receta original.';

  @override
  String honamRefundDue(String amount, String reason) {
    return 'La farmacia te debe $amount: $reason';
  }

  @override
  String get honamRefundReceived => 'He recibido el reembolso';

  @override
  String get honamCancel => 'Cancelar el pedido';

  @override
  String get honamResend => 'Enviar a otra farmacia';

  @override
  String honamReason(String reason) {
    return 'Motivo: $reason';
  }

  @override
  String get honamTimeline => 'Seguimiento';

  @override
  String get honamOrderMessages => 'Mensajes del pedido';

  @override
  String get honamWriteMessage => 'Escribe un mensaje';

  @override
  String get honamCourierMode => 'Modo repartidor';

  @override
  String get honamCourierJoin => 'Unirme a Win Pokou';

  @override
  String get honamCourierJoinBody =>
      '5 entregas de prueba sin comisión durante un mes. Después: membresía Win Pokou y un paquete prepagado.';

  @override
  String honamRidesLeft(String count) {
    return 'Entregas restantes: $count';
  }

  @override
  String get honamUnlimited => 'Entregas ilimitadas';

  @override
  String honamMembership(String amount) {
    return 'Membresía Win Pokou: $amount sin IVA / mes';
  }

  @override
  String get honamPayMembership => 'Pagar la membresía';

  @override
  String get honamPacks => 'Paquetes de entregas';

  @override
  String honamPackPrice(String amount) {
    return '$amount sin IVA';
  }

  @override
  String get honamAvailableRides => 'Entregas disponibles';

  @override
  String get honamMyRides => 'Mis entregas';

  @override
  String get honamNoRides => 'No hay entregas por ahora.';

  @override
  String get honamAcceptRide => 'Aceptar la entrega';

  @override
  String get honamPickup => 'Paquete recogido';

  @override
  String get honamDeliver => 'Validar la entrega';

  @override
  String get honamEnterCode => 'Código dado por el paciente';

  @override
  String get honamCoursePaid => 'He recibido el pago de la entrega';

  @override
  String get honamPaymentLinkOpened =>
      'Completa el pago en la página que se abre.';

  @override
  String get honamCourierSuspended =>
      'Cuenta suspendida tras 3 fallos de entrega. Contacta con soporte para recurrir.';

  @override
  String get honamPriceNote => 'Precios sin IVA; se añade el IVA del país.';

  @override
  String get certTitle => 'Pokou certificado';

  @override
  String get certPitch =>
      'Tu nombre verificado, y el rastro de lo que te escriben.';

  @override
  String get certHowItWorks =>
      'Tu identidad se verifica con el nombre del titular de la cuenta Mobile Money que paga.';

  @override
  String certStartTrial(String days) {
    String _temp0 = intl.Intl.selectLogic(days, {
      '30': 'Empezar la prueba de un mes',
      'other': 'Empezar la prueba de $days días',
    });
    return '$_temp0';
  }

  @override
  String get certTrialNote =>
      'Durante la prueba, el modo prueba está disponible. La insignia aparece con el primer pago, que verifica tu nombre.';

  @override
  String certPlanPrice(String ht, String ttc) {
    return '$ht sin IVA · $ttc con IVA';
  }

  @override
  String get certSubscribe => 'Elegir';

  @override
  String get certActive => 'Insignia activa';

  @override
  String certTrialUntil(String date) {
    return 'Prueba hasta el $date';
  }

  @override
  String certActiveUntil(String date) {
    return 'Activo hasta el $date';
  }

  @override
  String get certExpired => 'Suscripción caducada';

  @override
  String get certMismatchTitle => 'Los nombres no coinciden';

  @override
  String get certMismatchBody =>
      'El nombre no coincide con el del titular de la cuenta Mobile Money que pagó. Corrígelo tal como figura en su documento.';

  @override
  String get proofModeTitle => 'Modo prueba';

  @override
  String get proofModeOnBanner =>
      'Modo prueba activo. Los mensajes eliminados siguen visibles, tachados, para todos.';

  @override
  String get proofModeEnable => 'Activar el modo prueba';

  @override
  String get proofModeDisable => 'Desactivar el modo prueba';

  @override
  String get proofModeNeedsCert =>
      'El modo prueba requiere Pokou certificado (prueba gratuita disponible).';

  @override
  String get deleteForAll => 'Eliminar para todos';

  @override
  String get deleteProofWarning =>
      'El modo prueba está activo: el mensaje seguirá visible, tachado, para todos los miembros.';

  @override
  String get deletedKept => 'Mensaje borrado, conservado por el modo prueba';

  @override
  String get certCorrectName => 'Nombre completo del titular';

  @override
  String get certRetryName => 'Verificar este nombre';

  @override
  String get certStillMismatch => 'Este nombre sigue sin coincidir.';

  @override
  String get proofExport => 'Exportar la conversación (PDF)';

  @override
  String proofModeOn(String name) {
    return '$name activó el modo prueba';
  }

  @override
  String proofModeOff(String name) {
    return '$name desactivó el modo prueba';
  }

  @override
  String proofOriginal(String text) {
    return 'Versión original: $text';
  }

  @override
  String get proofDisableReserved =>
      'Solo quien lo activó, o un administrador con insignia de pago, puede desactivarlo.';

  @override
  String get marketBoost3 => '3 días · 600 FCFA';

  @override
  String get marketBoost7 => '7 días · 1 300 FCFA';

  @override
  String get marketUseHonam =>
      'Los medicamentos no se venden en Assimé: usa Honam.';

  @override
  String get honamMissingTitle => 'Falta un producto';

  @override
  String honamMissingBody(String amount, String reason) {
    return 'Faltan $amount: $reason. ¿Qué prefieres?';
  }

  @override
  String get honamKeepRest => 'Recibir el resto';

  @override
  String get honamCancelAll => 'Cancelar todo';

  @override
  String get honamRefundDelay =>
      'La farmacia te reembolsa en 2 h, al número que pagó.';

  @override
  String get honamZones => 'Zonas y horarios (p. ej. Bè, Tokoin — tardes)';

  @override
  String get honamWallet =>
      'Número de la cuenta Mobile Money que recibe el pago';

  @override
  String get honamRules =>
      'Acepto las reglas de oro: entrego el paquete solo con el código, no miro las recetas, soy cortés.';

  @override
  String get honamApply => 'Enviar mi candidatura';

  @override
  String get honamPending => 'Candidatura enviada: el equipo Pokou la revisa.';

  @override
  String get honamLaunch =>
      'Ciudad que abre: 2 meses de adhesión regalados y 5 trayectos gratis, después tu paquete.';

  @override
  String get honamQueenLocked =>
      'Queen Pokou se desbloquea tras un mes sin fallos de entrega.';

  @override
  String koryDeclaredTotal(String amount) {
    return 'Total declarado: $amount';
  }

  @override
  String koryRemaining(String amount) {
    return 'Falta por recaudar: $amount';
  }

  @override
  String get onbBabaWelcome =>
      'Soy Baba, el asistente de Pokou. ¿Cómo quieres que te llamemos?';

  @override
  String get onbContactsTitle => 'Encuentra a los tuyos';

  @override
  String get onbContactsBody =>
      'Baba puede encontrar a tus contactos que ya están en Pokou. Puedes negarte: te lo volveremos a pedir.';

  @override
  String get onbContactsAllow => 'Permitir';

  @override
  String get onbLater => 'Más tarde';

  @override
  String get proofModeDirectHint =>
      'Todo lo escrito queda demostrable: un mensaje eliminado queda tachado, una edición conserva el original. Solo tú podrás desactivarlo.';

  @override
  String get proofDisableReservedDirect =>
      'Solo quien activó el modo prueba puede desactivarlo.';

  @override
  String get proofExportMe => 'Yo';

  @override
  String get proofExportTitle => 'Pokou — exportación del modo prueba';

  @override
  String proofExportBetween(String me, String contact) {
    return 'Conversación entre $me y $contact';
  }

  @override
  String proofExportPeriod(String since, String now) {
    return 'Modo prueba activo desde el $since · exportado el $now desde este teléfono';
  }

  @override
  String proofExportFooter(String page, String pages) {
    return 'Página $page de $pages — generado en el dispositivo: el servidor de Pokou no accede a los mensajes cifrados.';
  }

  @override
  String get proofExportAttachment => '[archivo adjunto]';

  @override
  String proofExportEdited(String at) {
    return 'Editado el $at';
  }

  @override
  String proofExportDeleted(String at) {
    return 'Eliminado el $at, conservado por el modo prueba';
  }

  @override
  String get proTitle => 'Pokou certificado Pro';

  @override
  String get proTeaser =>
      'Para una actividad: nombre comercial y «Gestionado por»';

  @override
  String get proPitch =>
      'Tu nombre comercial aparece primero, con «Gestionado por» y tu nombre verificado. El perfil Pro alojará tus anuncios de Assimé.';

  @override
  String proSteps(String hours) {
    return '1. Envías tu justificante. 2. El soporte lo verifica en $hours h. 3. Solo pagas tras la validación.';
  }

  @override
  String proPending(String due) {
    return 'Verificación en curso. Respuesta a más tardar el $due.';
  }

  @override
  String get proApproved =>
      'Justificante validado: puedes activar Pokou certificado Pro.';

  @override
  String get proPay => 'Pagar Pokou certificado Pro';

  @override
  String get proCorrection => 'Justificante por corregir';

  @override
  String get proRejected => 'Solicitud rechazada';

  @override
  String get proActivity => 'Tu actividad';

  @override
  String get proBusinessName => 'Nombre comercial';

  @override
  String get proActivityField => 'Actividad (costura, tienda, transporte…)';

  @override
  String get proDocument => 'Añadir el justificante';

  @override
  String get proDocumentChosen => 'Justificante añadido — toca para cambiar';

  @override
  String get proDocumentNote =>
      'Registro mercantil, tarjeta profesional o licencia. Solo lo ve el soporte, nunca se muestra.';

  @override
  String get proSend => 'Enviar para verificación';

  @override
  String proManagedBy(String name) {
    return 'Gestionado por $name';
  }

  @override
  String get proProfileNote => 'Así ven los demás tu perfil Pro.';

  @override
  String get actionDone => 'Listo';

  @override
  String get badgeProLabel => 'Pokou certificado Pro';

  @override
  String get certAdvantageNameTitle => 'Un nombre verificado';

  @override
  String get certAdvantageNameBody =>
      'Tu insignia muestra que eres tú, gracias a la cuenta Mobile Money que paga.';

  @override
  String get certAdvantageProofTitle => 'El modo prueba';

  @override
  String get certAdvantageProofBody =>
      'En una conversación, los mensajes eliminados siguen visibles, tachados, para todos.';

  @override
  String get certAdvantageExportTitle => 'La exportación fechada';

  @override
  String get certAdvantageExportBody =>
      'Guarda una conversación en PDF, con fechas y horas.';

  @override
  String get certFormulaLabel => 'Plan';

  @override
  String get certMonthlyLabel => 'Mensual';

  @override
  String get certYearlyLabel => 'Anual';

  @override
  String certMonthsOffered(int months) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: '$months meses gratis',
      one: 'Un mes gratis',
    );
    return '$_temp0';
  }

  @override
  String certTtcPerMonth(String amount) {
    return '$amount IVA incl. al mes';
  }

  @override
  String certTtcPerYear(String amount) {
    return '$amount IVA incl. al año';
  }

  @override
  String get certSeeProOffer => '¿Profesional? Ver Pokou certificado Pro';

  @override
  String get certPayNowShowBadge => 'Pagar ahora y mostrar mi insignia';

  @override
  String get certPayTitle => 'Verificar y pagar';

  @override
  String get certNameFieldLabel =>
      'Nombre y apellido, como en tu documento de identidad';

  @override
  String get certNameFieldHelp =>
      'Pokou lo compara con el nombre del titular de la cuenta Mobile Money, ya verificado por tu operador. Este nombre aparecerá con tu insignia.';

  @override
  String get certPayWith => 'Pagar con';

  @override
  String get certOwnWallet => 'La cuenta Mobile Money de este número';

  @override
  String get certOtherWallet => 'Otra cuenta Mobile Money';

  @override
  String get certOtherWalletHint => 'Número de la cuenta Mobile Money';

  @override
  String certVatLabel(String rate) {
    return 'IVA $rate %';
  }

  @override
  String get certTotalLabel => 'Total';

  @override
  String get certPaymentNote =>
      'Pago seguro en pokou.app. Factura disponible en tu cuenta.';

  @override
  String certVerifyAndPay(String amount) {
    return 'Verificar y pagar $amount';
  }

  @override
  String get certMismatchAlertBody =>
      'El nombre del titular de esta cuenta Mobile Money no coincide con el tuyo. Corrige tu nombre o paga desde tu propia cuenta Mobile Money.';

  @override
  String get certNameNeverShown =>
      'El nombre del titular nunca se muestra. Tu prueba y el modo prueba continúan mientras tanto.';

  @override
  String get certBadgeActiveTitle => 'Tu insignia está activa';

  @override
  String get certBadgeActiveBody =>
      'Tus contactos ya ven tu nombre verificado.';

  @override
  String certNameVerifiedBy(String operator) {
    return 'Nombre verificado por $operator';
  }

  @override
  String get certNextPaymentLabel => 'Próximo pago';

  @override
  String get certDownloadInvoice => 'Descargar la factura';

  @override
  String get proofModeActivatesAnywhere =>
      'El modo prueba se activa en cualquiera de tus conversaciones, a dos o en grupo.';

  @override
  String certTrialEndingTitle(String days, String date) {
    return 'Tu prueba termina en $days días, el $date.';
  }

  @override
  String get certIfYouPay => 'Si pagas';

  @override
  String get certIfYouPayBadge =>
      'Tu insignia aparece, tu nombre lo verifica tu cuenta Mobile Money';

  @override
  String get certIfYouPayProof =>
      'El modo prueba y la exportación fechada continúan';

  @override
  String get certWithoutPayment => 'Sin pago';

  @override
  String get certWithoutPaymentActivate =>
      'Ya no puedes activar el modo prueba en una nueva conversación';

  @override
  String get certWithoutPaymentTraces =>
      'Lo ya registrado sigue visible para todos';

  @override
  String get certPayAndShowBadge => 'Pagar y mostrar mi insignia';

  @override
  String get certLater => 'Más tarde';

  @override
  String get certPausedScreenTitle => 'Insignia en pausa';

  @override
  String get proofLearnMore => 'Saber más';

  @override
  String get proofLearnMoreBody =>
      'El modo prueba nunca está oculto: un mensaje del sistema lo anuncia y un aviso permanece arriba. Un mensaje eliminado por su autor sigue visible, tachado, para todos, con la hora; un mensaje editado conserva su versión original. El rastro queda en los demás participantes aunque alguien elimine la conversación, salga del grupo o cambie de teléfono. Puedes exportar la conversación en un PDF fechado.';

  @override
  String get proofDirectHeaderSubtitle =>
      'Conversación a dos · modo prueba activo';

  @override
  String proofGroupHeaderSubtitle(String count) {
    return '$count miembros · modo prueba activo';
  }

  @override
  String get proofActivateTitle => '¿Activar el modo prueba?';

  @override
  String proofActivateGroupBody(String name, String count) {
    return 'En «$name», un mensaje eliminado por su autor seguirá visible, tachado, para los $count miembros, con la hora de eliminación.';
  }

  @override
  String proofActivateGroupBodyAll(String name) {
    return 'En «$name», un mensaje eliminado por su autor seguirá visible, tachado, para todos los miembros, con la hora de eliminación.';
  }

  @override
  String proofActivateDirectBody(String name) {
    return 'En tu conversación con $name, un mensaje eliminado por su autor seguirá visible, tachado, para los dos, con la hora de eliminación.';
  }

  @override
  String get proofActivateBulletGroupNotice =>
      'Todos los miembros son avisados: un mensaje en el grupo y un aviso permanente.';

  @override
  String proofActivateBulletDirectNotice(String name) {
    return '$name es avisado: un mensaje en la conversación y un aviso permanente.';
  }

  @override
  String get proofActivateBulletFromNow =>
      'Solo afecta a los mensajes enviados a partir de ahora.';

  @override
  String get proofActivateBulletCanDisable =>
      'Podrás desactivarlo; los mensajes enviados durante el modo mantienen la regla.';

  @override
  String get proofDeactivateTitle => '¿Desactivar el modo prueba?';

  @override
  String get proofDeactivateBulletNotice =>
      'Los participantes son avisados con un mensaje en la conversación.';

  @override
  String get proofDeactivateBulletKeepsRule =>
      'Los mensajes enviados durante el modo mantienen la regla: su versión original sigue visible.';

  @override
  String get proofDeactivateBulletReenable =>
      'Podrás reactivarlo cuando quieras.';

  @override
  String get proofKeepMode => 'Mantener el modo prueba';

  @override
  String get proofReservedTitle => 'Desactivar el modo prueba';

  @override
  String get proofReservedBody =>
      'En un grupo, lo desactiva quien lo activó o un administrador con insignia de pago, Pokou certificado o Pro. La prueba no basta.';

  @override
  String get proofReservedYourBadge => 'Tu insignia';

  @override
  String get proofReservedLevelRequired => 'Nivel requerido';

  @override
  String get proofReservedPaidBadge => 'Insignia de pago';

  @override
  String get proofReservedTrial => 'Prueba';

  @override
  String get proofReservedNote =>
      'El pago verifica tu nombre y muestra tu insignia; así podrás desactivar el modo prueba. Comerciantes y asociaciones pueden elegir Pokou certificado Pro.';

  @override
  String get proofDeleteTitle => '¿Eliminar este mensaje?';

  @override
  String get proofDeleteWarningTitle => 'El modo prueba está activo.';

  @override
  String get proofDeleteForMeOnly => 'Eliminar solo para mí';

  @override
  String proofBannerBy(String name) {
    return 'Modo prueba activado por $name.';
  }

  @override
  String get proofBannerRule =>
      'Los mensajes eliminados siguen visibles, tachados, para todos.';

  @override
  String get proofChooseDiscussion => 'Elige una conversación';

  @override
  String get proofChooseDiscussionNote =>
      'Con tu insignia, el modo prueba se activa en cualquier conversación: a dos o en grupo, seas administrador o no. Los participantes siempre son avisados.';

  @override
  String get proofSearchDiscussion => 'Buscar una conversación';

  @override
  String get proofDirectSubtitle => 'Conversación a dos';

  @override
  String get proofGroupSubtitle => 'Grupo';

  @override
  String proofActivatedFor(String name) {
    return 'Modo prueba activado en «$name»';
  }

  @override
  String get proofExportOptionsTitle => 'Exportar la conversación';

  @override
  String get proofExportPeriodLabel => 'Periodo';

  @override
  String get proofExportSinceActivation =>
      'Desde la activación del modo prueba';

  @override
  String get proofExportAllDiscussion => 'Toda la conversación';

  @override
  String get proofExportCustomDates => 'Elegir fechas';

  @override
  String get proofIncludeMedia => 'Incluir fotos y documentos';

  @override
  String get proofIncludeMediaNote => 'El PDF será más pesado';

  @override
  String get proofExportContains => 'El PDF contiene';

  @override
  String get proofExportContainsDates => 'Fecha y hora de cada mensaje';

  @override
  String get proofExportContainsDeleted =>
      'Mensajes eliminados o editados, con su versión original';

  @override
  String get proofExportContainsHash =>
      'Huella de integridad del archivo (SHA-256)';

  @override
  String get proofExportLegalNote =>
      'El PDF se crea en tu teléfono; Pokou no guarda ninguna copia. Su valor jurídico lo aprecia el juez.';

  @override
  String get proofCreatePdf => 'Crear el PDF';

  @override
  String get proofReadyTitle => 'PDF listo';

  @override
  String proofReadySubtitle(String name, String size) {
    return '$name · $size KB';
  }

  @override
  String get proofReadyPreviewNote =>
      'El PDF recoge cada mensaje con su fecha y hora, los eliminados tachados y las versiones originales.';

  @override
  String get proofIntegrityHash => 'Huella de integridad (SHA-256)';

  @override
  String get proofIntegrityNote =>
      'Conserva el archivo tal cual: el menor cambio altera la huella.';

  @override
  String get proOfferTitle => 'Para comerciantes y organizaciones';

  @override
  String get proOfferAudience =>
      'Comerciantes, vendedores, empresas, asociaciones';

  @override
  String get proOfferPointName =>
      'Tu nombre comercial verificado, con la insignia Pro';

  @override
  String get proOfferPointProfile =>
      'Un perfil Pro: dirección, horario, actividad';

  @override
  String get proOfferPointBadge =>
      'La insignia Pro en tus estados y luego en tus anuncios Assimé';

  @override
  String get proOfferPointBadgeLot1 =>
      'La insignia Pro en tu perfil y tus estados';

  @override
  String get proOfferPointProof =>
      'El modo prueba y la exportación fechada, como Pokou certificado';

  @override
  String get proPerMonth => 'al mes';

  @override
  String proPriceTtcCancel(String amount) {
    return '$amount IVA incl. · cancelable en cualquier momento';
  }

  @override
  String get proHowItWorks => 'Cómo funciona';

  @override
  String get proStepSendTitle => 'Envía tu justificante';

  @override
  String get proStepSendBody => 'RCCM, NIF o recibo de asociación';

  @override
  String proStepCheckTitle(String hours) {
    return 'Pokou verifica en $hours h';
  }

  @override
  String get proStepCheckBody => 'Te avisamos en cuanto haya decisión';

  @override
  String get proStepPayTitle => 'Pagas y tu insignia aparece';

  @override
  String get proStepPayBody => 'Ningún pago antes de la validación';

  @override
  String get proStart => 'Empezar';

  @override
  String proStepOf(String step) {
    return 'Pokou certificado Pro · paso $step de 3';
  }

  @override
  String get proActivityLabel => 'Actividad';

  @override
  String get proAddressLabel => 'Dirección o referencia';

  @override
  String get proDocumentLabel => 'Justificante';

  @override
  String get proDocRccm => 'RCCM';

  @override
  String get proDocNif => 'NIF';

  @override
  String get proDocRecepisse => 'Recibo';

  @override
  String proDocumentSize(String size) {
    return 'Foto · $size MB';
  }

  @override
  String get proChange => 'Cambiar';

  @override
  String get proDocumentNameNote =>
      'El nombre comercial debe figurar en el justificante. Tu nombre verificado sigue visible bajo el nombre comercial: «Gestionado por…».';

  @override
  String get proPendingTitle => 'Verificación en curso';

  @override
  String proPendingBody(String hours) {
    return 'El soporte de Pokou verifica tu justificante en $hours h. Recibes una notificación en cuanto haya decisión.';
  }

  @override
  String get proStepSent => 'Justificante enviado';

  @override
  String get proStepSupport => 'Verificación por el soporte';

  @override
  String proAtTheLatest(String date) {
    return 'A más tardar el $date';
  }

  @override
  String get proStepPayBadge => 'Pago e insignia Pro';

  @override
  String get proAfterValidation => 'Tras la validación';

  @override
  String get proPendingKeep =>
      'Mientras tanto, conservas tu insignia Pokou certificado, tus conversaciones y el modo prueba.';

  @override
  String get proNameMismatchTitle => 'El nombre no coincide';

  @override
  String get proWhatToDo => '¿Qué quieres hacer?';

  @override
  String proUseDocumentName(String name) {
    return 'Usar «$name»';
  }

  @override
  String proNameOnDocument(String type) {
    String _temp0 = intl.Intl.selectLogic(type, {
      'NIF': 'El nombre que figura en tu NIF',
      'RECEPISSE': 'El nombre que figura en tu recibo',
      'other': 'El nombre que figura en tu RCCM',
    });
    return '$_temp0';
  }

  @override
  String get proSendOtherDocument => 'Enviar otro justificante';

  @override
  String get proNoPaymentTaken =>
      'No se ha cobrado nada. Puedes reenviar tantas veces como haga falta.';

  @override
  String get proCorrectAndResend => 'Corregir y reenviar';

  @override
  String get proContactSupport => 'Contactar con el soporte';

  @override
  String get proSupportHint =>
      'Responde a la notificación de la decisión: llega al soporte.';

  @override
  String proGoodNews(String name) {
    return 'Buenas noticias: $name está verificada.';
  }

  @override
  String proDocumentVerifiedBySupport(String type) {
    String _temp0 = intl.Intl.selectLogic(type, {
      'NIF': 'NIF verificado por el soporte',
      'RECEPISSE': 'Recibo verificado por el soporte',
      'other': 'RCCM verificado por el soporte',
    });
    return '$_temp0';
  }

  @override
  String get proNameShownAfterPayment =>
      'Tu nombre comercial aparece en cuanto pagas';

  @override
  String get proReplacesCertified =>
      'Tu insignia Pokou certificado se detiene: la insignia Pro la sustituye, sin doble pago.';

  @override
  String proPayTtc(String amount) {
    return 'Pagar $amount IVA incl.';
  }

  @override
  String get proProfileTitle => 'Perfil';

  @override
  String proManagedByVerified(String name) {
    return 'Gestionado por $name · nombre verificado';
  }

  @override
  String get proDeclaredAddress => 'Dirección declarada';

  @override
  String proHoursLine(String days, String open, String close) {
    return '$days, de $open a $close';
  }

  @override
  String get proOpenNow => 'Abierto';

  @override
  String get proClosedNow => 'Cerrado';

  @override
  String proSinceDate(String date) {
    return 'Pokou certificado Pro desde $date';
  }

  @override
  String contactReport(String name) {
    return 'Denunciar a $name';
  }

  @override
  String get contactReportReasonHint => 'Qué ocurre';

  @override
  String get contactReportSend => 'Denunciar';

  @override
  String get contactReportSent => 'Denuncia enviada al equipo de Pokou.';

  @override
  String get honamCity => 'Ciudad';

  @override
  String get honamOtherCity => 'Otra ciudad';

  @override
  String get honamYourCity => 'Tu ciudad';

  @override
  String get honamNotServed =>
      'Honam aún no entrega en esta ciudad. Apúntate: te avisaremos cuando abra.';

  @override
  String get honamJoinWaitlist => 'Apuntarme a la lista de espera';

  @override
  String honamWaitlistDone(String city) {
    return 'Apuntado para $city';
  }

  @override
  String get honamWaitlistBody =>
      'Te avisaremos en cuanto Honam entregue en tu ciudad. Nada más.';

  @override
  String get honamReferralCodeField => 'Código de referido (opcional)';

  @override
  String get honamReferralTitle => 'Recomienda a un repartidor';

  @override
  String honamReferralBody(String rides) {
    return '$rides entregas gratis en la primera entrega de tu referido.';
  }

  @override
  String get honamReferralShare => 'Compartir mi código';

  @override
  String honamReferralMessage(String code) {
    return 'Reparte para Honam con Pokou: usa mi código $code en el modo repartidor.';
  }

  @override
  String honamReferralCount(String count) {
    return 'Referidos: $count';
  }

  @override
  String get honamTrialEnded => 'Tu prueba ha terminado';

  @override
  String honamRecommendedPack(String pack) {
    return 'Según tus entregas del mes, te basta el pack $pack.';
  }

  @override
  String get honamNavigate => 'Ruta en mi app de mapas';

  @override
  String get honamLocationShared =>
      'Tu ubicación se comparte cada 15 s durante la entrega, nunca después.';

  @override
  String get honamLocationDenied =>
      'Permite la ubicación para que el paciente siga la entrega.';

  @override
  String get honamCourier => 'el repartidor';

  @override
  String honamTrackingTitle(String name) {
    return '$name está en camino';
  }

  @override
  String get honamTrackingWaiting => 'Ubicación aún no recibida.';

  @override
  String honamTrackingDistance(String km) {
    return 'A $km km de ti';
  }

  @override
  String honamTrackingUpdated(String minutes) {
    return 'Actualizado hace $minutes min';
  }

  @override
  String get honamTrackingStale => 'Ubicación no actualizada';

  @override
  String get honamTrackingShowMap => 'Ver en el mapa';

  @override
  String get honamTrackingMapDataSaver => 'Ver en el mapa (consume datos)';

  @override
  String get assimeFavoritesAlerts => 'Favoritos y alertas';

  @override
  String get assimeFavorites => 'Favoritos';

  @override
  String get assimeAlerts => 'Alertas';

  @override
  String get assimeNoFavorites => 'Ningún favorito';

  @override
  String get assimeFavoritesHint =>
      'Toca el corazón de un anuncio para guardarlo aquí.';

  @override
  String get assimeAddFavorite => 'Añadir a favoritos';

  @override
  String get assimeRemoveFavorite => 'Quitar de favoritos';

  @override
  String get assimeNewAlert => 'Nueva alerta';

  @override
  String get assimeAlertQuery => 'Lo que buscas';

  @override
  String get assimeAlertMaxPrice => 'Precio máximo (opcional)';

  @override
  String get assimeAlertNote =>
      'Te avisamos cuando un anuncio coincida. La alerta solo lee anuncios, nunca tus mensajes.';

  @override
  String get assimeNoAlerts => 'Aún no hay alertas.';

  @override
  String assimeAlertUpTo(String price) {
    return 'hasta $price FCFA';
  }

  @override
  String assimeAlertMatches(String count) {
    return '$count anuncio(s) encontrado(s)';
  }

  @override
  String get assimeSponsored => 'Patrocinado';

  @override
  String get assimeWhyTitle => 'Por qué veo esto';

  @override
  String get assimeWhyNotSponsored => 'Este anuncio ya no está destacado.';

  @override
  String get assimeReportTitle => 'Balance de la promoción';

  @override
  String get assimeReportEmpty => 'Aún no hay promoción para este anuncio.';

  @override
  String assimeReportPeriod(String days, String start, String end) {
    return '$days días · del $start al $end';
  }

  @override
  String assimeReportImpressions(String count) {
    return 'Mostrado arriba en resultados: $count veces';
  }

  @override
  String assimeReportStatusViews(String count) {
    return 'Visto en estados: $count veces';
  }

  @override
  String assimeReportContacts(String count) {
    return 'Personas que te contactaron: $count';
  }

  @override
  String get assimeStatusPending =>
      'Lugar en estados: en revisión por moderación';

  @override
  String get assimeStatusRejected =>
      'Lugar en estados rechazado por moderación';

  @override
  String get koryKindTontine => 'Tontina';

  @override
  String get koryFieldStake => 'Aporte de cada uno por turno (FCFA)';

  @override
  String get koryRotation => 'Orden de los turnos';

  @override
  String get koryRotationHint =>
      'Arrastra para ordenar. El orden se fija al abrir y no cambia.';

  @override
  String get koryRemoveFromRotation => 'Quitar de la tontina';

  @override
  String get koryNeedRotation =>
      'Una tontina necesita al menos dos participantes.';

  @override
  String get koryTontineNote =>
      'En cada turno, cada uno envía su aporte a la cuenta Mobile Money del beneficiario, que confirma lo recibido. Pokou nunca toca el dinero.';

  @override
  String get koryRounds => 'Los turnos';

  @override
  String koryRoundNumber(String number) {
    return 'Turno $number';
  }

  @override
  String koryRoundConfirmed(String confirmed, String expected) {
    return '$confirmed confirmados de $expected';
  }

  @override
  String get koryNextRound => 'Pasar al siguiente turno';

  @override
  String get koryNextRoundBody =>
      'El turno actual termina. Las contribuciones declaradas siguen pendientes de confirmar por su beneficiario.';

  @override
  String get koryLastRoundBody =>
      'Era el último turno: la tontina se cerrará. El registro sigue disponible.';

  @override
  String get welcomeStart => 'Empezar';

  @override
  String get authAcceptAndContinue => 'Aceptar y continuar';

  @override
  String get authAcceptNotice =>
      'Al tocar «Aceptar y continuar», aceptas las condiciones de uso y la política de privacidad, y declaras tener la edad requerida.';

  @override
  String get deleteAccountTitle => 'Eliminar mi cuenta';

  @override
  String get deleteAccountWarning => 'Esta acción es definitiva.';

  @override
  String get deleteAccountRemovedTitle => 'Lo que se elimina';

  @override
  String get deleteAccountRemovedProfile =>
      'Tu perfil, tu foto y tu copia de seguridad';

  @override
  String get deleteAccountRemovedChats => 'Tus conversaciones en este teléfono';

  @override
  String get deleteAccountRemovedBadge =>
      'Tu insignia, sin reembolso del mes en curso';

  @override
  String get deleteAccountKeptTitle => 'Lo que permanece';

  @override
  String get deleteAccountKeptMessages =>
      'Los mensajes ya recibidos por tus contactos';

  @override
  String get deleteAccountKeptProof =>
      'Los registros del modo prueba de los demás participantes';

  @override
  String get deleteAccountKeptKory =>
      'El registro de las colectas Kory, que no se borra';

  @override
  String get deleteAccountConfirmLabel => 'Confirma tu número';

  @override
  String get deleteAccountMismatch => 'Este número no corresponde a tu cuenta.';

  @override
  String get deleteAccountFailed => 'La eliminación falló. Inténtalo de nuevo.';

  @override
  String get helpTitle => 'Ayuda y soporte';

  @override
  String get helpSearchHint => 'Buscar en la ayuda';

  @override
  String get helpAskBaba => 'Preguntar a Baba';

  @override
  String get helpAskBabaSub => 'El asistente de IA responde al instante';

  @override
  String get helpFaqTitle => 'Preguntas frecuentes';

  @override
  String get helpQMoney => '¿Pokou toca mi dinero?';

  @override
  String get helpAMoney =>
      'No. Colectas, farmacias y repartidores se pagan de cuenta Mobile Money a cuenta Mobile Money. Pokou nunca guarda tu dinero.';

  @override
  String get helpQProof => '¿Cómo funciona el modo prueba?';

  @override
  String get helpAProof =>
      'Activado por un titular de Pokou certificado, mantiene visibles, tachados, los mensajes borrados o editados. Siempre se indica al inicio del chat.';

  @override
  String get helpQSms => 'No recibo el código SMS';

  @override
  String get helpASms =>
      'Comprueba el número y la red, y espera a que termine la cuenta atrás para pedir otro código. Pokou nunca te pedirá este código, ni por mensaje ni por llamada.';

  @override
  String get helpQCourier => '¿Cómo unirse a Win Pokou?';

  @override
  String get helpACourier =>
      'En Más, abre la tarjeta Win Pokou: identidad, zonas, cuenta Mobile Money y reglas de oro. Win Pokou abre ciudad por ciudad.';

  @override
  String get helpQScam => '¿Cómo detectar una estafa?';

  @override
  String get helpAScam =>
      'Desconfía de quien pida un código SMS, tu PIN o un pago urgente. Pokou nunca lo hace. Bloquea y denuncia al contacto.';

  @override
  String get helpSupport => 'Escribir al soporte';

  @override
  String get helpSupportSub => 'Respuesta en la aplicación';

  @override
  String get helpReport => 'Informar de un problema';

  @override
  String get supportContactIntro =>
      'Haz tu pregunta: el equipo de Pokou te responde aquí, en la aplicación.';

  @override
  String get supportMessageHint => 'Tu mensaje';

  @override
  String get supportSend => 'Enviar';

  @override
  String get supportSent => 'Mensaje enviado al soporte.';

  @override
  String get supportMyRequests => 'Mis solicitudes';

  @override
  String get supportNoRequests => 'Aún no hay solicitudes.';

  @override
  String get supportStatusOpen => 'Pendiente';

  @override
  String get supportStatusAnswered => 'Respondida';

  @override
  String get supportStatusClosed => 'Cerrada';

  @override
  String get supportKindQuestion => 'Pregunta al soporte';

  @override
  String get supportKindProblem => 'Problema informado';

  @override
  String get supportReplyLabel => 'Respuesta del equipo';

  @override
  String supportSentOn(String date) {
    return 'Enviada el $date';
  }

  @override
  String get supportTooShort => 'Escribe al menos 10 caracteres.';

  @override
  String get supportTooMany =>
      'Ya enviaste varias solicitudes. El equipo las está atendiendo: inténtalo más tarde.';

  @override
  String get supportFailed =>
      'No se pudo enviar. Revisa tu conexión e inténtalo de nuevo.';

  @override
  String get supportLoadFailed => 'No se pudieron cargar tus solicitudes.';

  @override
  String get supportProblemIntro =>
      'Cuéntanos qué no funciona: el equipo de Pokou se encarga.';

  @override
  String get supportCategoryLabel => 'Categoría';

  @override
  String get supportCategoryAccount => 'Cuenta e inicio de sesión';

  @override
  String get supportCategoryMessages => 'Mensajes';

  @override
  String get supportCategoryCalls => 'Llamadas';

  @override
  String get supportCategoryNotifications => 'Notificaciones';

  @override
  String get supportCategoryCrash => 'La aplicación se cierra o se bloquea';

  @override
  String get supportCategoryOther => 'Otro';

  @override
  String get supportDescriptionLabel => 'Descripción';

  @override
  String get supportDescriptionHint => '¿Qué pasó? ¿Qué esperabas?';

  @override
  String get supportScreenshotAdd => 'Añadir una captura de pantalla';

  @override
  String get supportScreenshotOptional => 'Opcional';

  @override
  String get supportScreenshotRemove => 'Quitar';

  @override
  String get supportDiagnosticsNote =>
      'Se adjuntan la versión de la aplicación y el sistema de tu teléfono, nada más. Tus mensajes siguen cifrados: el equipo no los ve.';

  @override
  String get supportProblemSentTitle => 'Gracias, ya está enviado';

  @override
  String get supportProblemSentBody =>
      'El equipo de Pokou revisará tu informe. Puedes seguirlo en «Escribir al soporte».';

  @override
  String get supportDone => 'Listo';

  @override
  String get helpNoResult => 'Ninguna pregunta coincide. Pregunta a Baba.';

  @override
  String get aboutTitle => 'Acerca de Pokou';

  @override
  String aboutVersion(String version) {
    return 'Versión $version';
  }

  @override
  String get aboutTagline => 'La superapp panafricana';

  @override
  String get aboutIntro =>
      'Pokou reúne tus conversaciones, tu comunidad y tus servicios del día a día en una sola aplicación. Puedes chatear, hacer aportaciones en grupo, recibir medicamentos a domicilio y comprar o vender cerca de ti.\n\nPokou nace de nuestras culturas africanas y está hecha para todos los pueblos del mundo. Es para todos.';

  @override
  String get aboutNamesTitle => 'El sentido de nuestros nombres';

  @override
  String get aboutPokou => 'un nombre baulé';

  @override
  String get aboutKory => 'el cauri';

  @override
  String get aboutHonam => '«ayúdame», en ewe';

  @override
  String get aboutAssime => '«en el mercado», en ewe';

  @override
  String get aboutKimia => '«la paz» en lingala';

  @override
  String get aboutKomi => 'designa en ewe a los nacidos en sábado.';

  @override
  String get aboutNanaOhene =>
      'pronunciado «Nana Ohini» en akan (Ghana), significa «el abuelo, el sabio»';

  @override
  String get aboutNanaOhemaa =>
      'significa «la reina madre, la abuela, la antepasada»';

  @override
  String get aboutNana => 'es un título real que significa «su alteza».';

  @override
  String get aboutWetri => '«mes», en ewe';

  @override
  String get aboutEpe => '«año», en ewe';

  @override
  String get aboutNextNames =>
      'Nuestros próximos servicios también llevarán nombres de lenguas africanas.';

  @override
  String get aboutCommitmentTitle => 'Nuestro compromiso';

  @override
  String get aboutCommitmentBody =>
      'Pokou es un ecosistema de servicios digitales operado por P & ASSOCIÉS.\n\nPokou no emite dinero electrónico, no gestiona cuentas de pago ni guarda fondos. Tus pagos salen directamente de tu cuenta de Mobile Money a través de proveedores de servicios de pago autorizados.\n\nHONAM no vende medicamentos. Facilita el envío de tus recetas y organiza la entrega, bajo la responsabilidad de tu farmacéutico.';

  @override
  String get aboutContactTitle => 'Contáctanos';

  @override
  String get aboutContactSupport => 'Atención al cliente';

  @override
  String get aboutContactGeneral => 'Contacto';

  @override
  String get aboutContactPrivacy => 'Protección de datos';

  @override
  String get aboutContactPhone => 'Teléfono y Pokou';

  @override
  String get aboutLicenses => 'Licencias de software libre';

  @override
  String get legalEssentials => 'Lo esencial';

  @override
  String get legalFullText => 'Texto completo';

  @override
  String get termsE1 =>
      'Pokou nunca toca el dinero: colectas, farmacias y repartidores se pagan de cuenta Mobile Money a cuenta Mobile Money.';

  @override
  String get termsE2 =>
      'El modo prueba conserva el rastro de los mensajes borrados, y siempre se indica.';

  @override
  String get termsE3 => 'Honam no es un servicio de urgencias.';

  @override
  String get termsE4 =>
      'Las insignias de pago se cancelan en cualquier momento.';

  @override
  String get privacyE1 =>
      'Tu número nunca se muestra a un vendedor ni a un repartidor.';

  @override
  String get privacyE2 =>
      'Pokou no lee tus mensajes. Una denuncia solo envía los 5 últimos al soporte.';

  @override
  String get privacyE3 =>
      'La ubicación del repartidor no se conserva tras la entrega.';

  @override
  String get privacyE4 =>
      'Los anuncios patrocinados se dirigen por ciudad, nunca a partir de tus mensajes.';

  @override
  String get languageNote =>
      'El idioma de la aplicación no cambia el de tus mensajes. Los nombres Pokou, Kory, Honam y Assimé no cambian en ningún idioma.';

  @override
  String get securityPinWarning =>
      'Pokou nunca te pedirá tu PIN ni el código SMS, ni por mensaje ni por llamada.';

  @override
  String get statusReplyPrivate =>
      'Tu respuesta llega en privado, en vuestro chat a dos.';

  @override
  String get statusViewersNote =>
      'Solo tú ves esta lista. Las respuestas llegan en privado, en tus chats.';

  @override
  String get statusWhoSees => 'Quién ve mis estados';

  @override
  String get attachCompressNote =>
      'Las fotos y vídeos se comprimen antes de enviarse para ahorrar datos.';

  @override
  String get otpTitle => 'Introduce el código';

  @override
  String get pinForgot => '¿Olvidaste tu PIN?';

  @override
  String get pinTitle => 'Tu PIN';

  @override
  String statusReplyHint(String name) {
    return 'Responder a $name…';
  }

  @override
  String get statusReplyQuote => '↩ En respuesta a tu estado';

  @override
  String get statusReplySent => 'Respuesta enviada en privado.';

  @override
  String get changeNumberTitle => 'Cambiar de número';

  @override
  String get changeNumberOld => 'Número anterior';

  @override
  String get changeNumberNew => 'Número nuevo';

  @override
  String get changeNumberNotify => 'Avisar a mis contactos';

  @override
  String get changeNumberNotifyAll => 'Todos mis contactos';

  @override
  String get changeNumberNotifyChatted => 'Con quienes he chateado';

  @override
  String get changeNumberNotifyNone => 'Nadie';

  @override
  String get changeNumberNotifyNoneSub => 'Tus grupos siempre son avisados';

  @override
  String get changeNumberInfo =>
      'Tu cuenta, tus chats, tu insignia Pokou certificado y tus colectas Kory te siguen. Se envía un código al número nuevo.';

  @override
  String get changeNumberKoryWarning =>
      'Si recaudas una colecta, tu número de cobro no cambia solo: cámbialo en Kory, los miembros serán avisados.';

  @override
  String get changeNumberSendCode => 'Enviar el código';

  @override
  String get changeNumberCodeLabel => 'Código recibido por SMS';

  @override
  String get changeNumberConfirm => 'Confirmar el cambio';

  @override
  String get changeNumberDone => 'Tu número ha cambiado.';

  @override
  String get pinForgotIntro => 'Sin tu PIN, recuperas tu cuenta así:';

  @override
  String get pinForgotWait => 'Esperar 7 días';

  @override
  String get pinForgotWaitSub =>
      'Después entras sin PIN con el código SMS, siempre que conserves tu número';

  @override
  String get pinForgotWarning =>
      'El plazo de 7 días impide que quien robe tu tarjeta SIM se quede con tu cuenta de inmediato.';

  @override
  String get pinForgotMeanwhile =>
      'Mientras esperas, tus contactos te siguen viendo y tus mensajes te esperan.';

  @override
  String get pinForgotContinue => 'Continuar';

  @override
  String pinForgotScheduled(String date) {
    return 'Anotado. A partir del $date, bastará el código SMS para entrar.';
  }

  @override
  String get groupDelete => 'Eliminar el grupo';

  @override
  String groupDeleteTitle(String name) {
    return '¿Eliminar «$name»?';
  }

  @override
  String get groupDeleteBody =>
      'El grupo desaparece para todos sus miembros, con sus mensajes. Es definitivo.';

  @override
  String get groupDeleteFailed => 'No se pudo eliminar — inténtalo de nuevo.';

  @override
  String get groupManageTitle => 'Gestionar el grupo';

  @override
  String get groupManageSubtitle =>
      'Permisos, nuevos miembros, mensajes temporales';

  @override
  String get groupPermissions => 'Permisos';

  @override
  String get groupEditInfoSetting => 'Editar nombre y foto';

  @override
  String get groupSendSetting => 'Enviar mensajes';

  @override
  String get groupApproveSetting => 'Aprobar nuevos miembros';

  @override
  String get groupApproveSettingSub =>
      'Un administrador valida cada entrada por enlace';

  @override
  String get groupAllMembers => 'Todos los miembros';

  @override
  String get groupDisappearing => 'Mensajes temporales';

  @override
  String get groupDisappearingOff => 'Desactivados';

  @override
  String get groupDisappearing24h => '24 horas';

  @override
  String get groupDisappearing7d => '7 días';

  @override
  String get groupDisappearing90d => '90 días';

  @override
  String get groupJoinRequests => 'Solicitudes de entrada';

  @override
  String get groupNoJoinRequest => 'No hay solicitudes pendientes.';

  @override
  String get groupApprove => 'Aceptar';

  @override
  String get groupReject => 'Rechazar';

  @override
  String get groupJoinPending =>
      'Solicitud enviada: un administrador debe aprobar tu entrada.';

  @override
  String get groupSettingsSaveFailed =>
      'Ajuste no guardado — inténtalo de nuevo.';

  @override
  String get groupLeaveKoryNote =>
      'Salir del grupo no elimina la colecta en curso: tus aportes quedan en el registro Kory.';

  @override
  String get messageWaiting => 'Esperando este mensaje…';

  @override
  String get messageUnavailable => 'Este mensaje ya no está disponible';

  @override
  String get messageWaitingTitle => 'Esperando este mensaje';

  @override
  String get messageWaitingHelp =>
      'Este mensaje está cifrado de extremo a extremo y tu teléfono no pudo abrirlo, por ejemplo tras una reinstalación. Pokou pidió al remitente que te lo reenvíe: aparecerá en cuanto su teléfono esté conectado.';

  @override
  String get messageUnavailableHelp =>
      'El remitente ya no puede reenviar este mensaje: ya no lo tiene en su teléfono, o aún no estabas en el grupo cuando se escribió. Puedes pedirle que te lo vuelva a escribir.';

  @override
  String get messageWaitingRetry => 'Volver a pedir';

  @override
  String get callWaitingNotice =>
      'Ya estás en una llamada. Rechazar la mantiene; aceptar la termina.';

  @override
  String get callEndAndAccept => 'Terminar y aceptar';

  @override
  String get koryOverline => 'Ahorro solidario';

  @override
  String koryActiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count activas',
      one: '1 activa',
    );
    return '$_temp0';
  }

  @override
  String get searchIntro =>
      'Busca en tus mensajes, canales y anuncios de Assimé.';

  @override
  String get searchRecent => 'Búsquedas recientes';

  @override
  String get homeTagline => 'Todo lo que importa, en un solo lugar.';

  @override
  String get homeWhatToDo => '¿Qué quieres hacer?';

  @override
  String get homeInProgress => 'En curso';

  @override
  String get homeKoryPitch =>
      'Reúne dinero con otros para un proyecto, un evento o una tontina.';

  @override
  String get homeHonamPitch =>
      'Envía tu receta y recibe presupuestos de farmacias cercanas.';

  @override
  String get homeAssimeTitle => 'Assimé';

  @override
  String get homeAssimeSubtitle => 'Anuncios';

  @override
  String get homeAssimePitch => 'Compra y vende cerca de ti, con confianza.';

  @override
  String get homeAssimeCta => 'Ver anuncios';

  @override
  String get koryPledgeTitle => 'Me comprometo';

  @override
  String koryPledgeSubtitleDue(Object date, Object title) {
    return '$title · cierra el $date';
  }

  @override
  String get koryPledgeStart => 'Monto inicial';

  @override
  String get koryPledgeDailyToggle => 'Añadir un monto diario';

  @override
  String get koryPledgeDailyToggleSub =>
      'Se suma cada día a tu compromiso, hasta el cierre';

  @override
  String get koryPledgePerDay => 'Monto por día';

  @override
  String get koryPledgeStartRow => 'Inicio';

  @override
  String koryPledgeDailyRow(Object amount, Object days) {
    return '$amount × $days días';
  }

  @override
  String koryPledgeTotalAt(Object date) {
    return 'Total comprometido al $date';
  }

  @override
  String get koryPledgeEditableNotice =>
      'Puedes modificar tu compromiso durante 8 h. Después se vuelve firme: queda en el registro y el recaudador lo ve.';

  @override
  String get koryPledgeConfirm => 'Confirmar mi compromiso';

  @override
  String get koryPledgeNeedDue => 'Un monto diario requiere una fecha de fin.';

  @override
  String get koryMyPledgeTitle => 'Mi compromiso';

  @override
  String koryEditableFor(Object duration) {
    return 'Modificable durante $duration más';
  }

  @override
  String koryFirmToday(Object time) {
    return 'Se vuelve firme hoy a las $time';
  }

  @override
  String koryFirmOn(Object date, Object time) {
    return 'Se vuelve firme el $date a las $time';
  }

  @override
  String get koryDailyRow => 'Monto diario';

  @override
  String koryPerDay(Object amount) {
    return '$amount por día';
  }

  @override
  String get koryPledgeEdit => 'Modificar mi compromiso';

  @override
  String get koryTimelineSaved => 'Compromiso registrado';

  @override
  String get koryTimelineEditable => 'Modificable durante 8 h';

  @override
  String koryTimelineUntil(Object time) {
    return 'Hasta las $time · el recaudador aún no lo ve';
  }

  @override
  String get koryTimelineFirm => 'Compromiso firme';

  @override
  String get koryTimelineFirmSub =>
      'En el registro, visible para el recaudador';

  @override
  String get koryPayNowOrLater =>
      'Puedes pagar ahora o esperar al cierre: Pokou te recordará lo que falta por pagar.';

  @override
  String get koryPayNow => 'Pagar ahora';

  @override
  String koryFirmSince(Object date) {
    return 'Firme desde el $date';
  }

  @override
  String get koryPaidConfirmed => 'Pagado y confirmado';

  @override
  String get koryRemainingToPay => 'Falta por pagar';

  @override
  String koryNextDailyAdd(Object amount) {
    return 'Próxima suma diaria: mañana, +$amount';
  }

  @override
  String get koryFirmNotice =>
      'Un compromiso firme ya no se modifica. Si surge un imprevisto, escribe al recaudador: solo él puede anularlo, y queda en el registro.';

  @override
  String koryPayAmount(Object amount) {
    return 'Pagar $amount';
  }

  @override
  String koryWriteTo(Object name) {
    return 'Escribir a $name';
  }

  @override
  String koryMyPledgeTotal(Object amount) {
    return 'Comprometido: $amount';
  }

  @override
  String get koryContestedTitle => 'Contribución impugnada';

  @override
  String koryContestedHead(Object name) {
    return '$name no constató tu envío';
  }

  @override
  String koryContestedDeclared(Object amount, Object time) {
    return '$amount declarados a las $time';
  }

  @override
  String koryContestedReason(Object reason) {
    return 'Motivo: «$reason»';
  }

  @override
  String get koryCheckReference => 'Verificar la referencia';

  @override
  String get koryAddSmsCapture => 'Añadir una captura del SMS';

  @override
  String get koryContestedOperatorNotice =>
      'Si lo enviaste a otro número, solo tu operador puede recuperar el dinero: nunca pasa por Pokou.';

  @override
  String get koryResubmitted =>
      'Reenviado al recaudador para una nueva verificación.';

  @override
  String get koryRejectReasonTitle => '¿Por qué no lo recibiste?';

  @override
  String get koryRejectReasonHint =>
      'Ej. No recibí nada en mi cuenta Mobile Money a esa hora.';

  @override
  String get koryFinishTitle => 'Fin de la colecta';

  @override
  String koryFinishSubtitle(Object title) {
    return '$title · vista del recaudador';
  }

  @override
  String get koryFinishDueNotice =>
      'Se alcanzó la fecha de fin: te toca cerrar o prolongar.';

  @override
  String get koryEngaged => 'Comprometido';

  @override
  String koryParticipantsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count participantes',
      one: '1 participante',
    );
    return '$_temp0';
  }

  @override
  String get koryConfirmedLabel => 'Confirmado';

  @override
  String koryOnGoal(Object amount) {
    return 'de $amount';
  }

  @override
  String get koryToConfirmLabel => 'Por confirmar';

  @override
  String koryDeclarationsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count declaraciones',
      one: '1 declaración',
    );
    return '$_temp0';
  }

  @override
  String get koryWhatDoYouDo => '¿Qué haces?';

  @override
  String get koryCloseCollect => 'Cerrar la colecta';

  @override
  String get koryCloseCollectSub =>
      'Cada uno recibe lo que le falta por pagar, y el enlace a su cuenta Mobile Money';

  @override
  String get koryExtend => 'Prolongar';

  @override
  String koryExtendSub(Object date) {
    return 'Nueva fecha de fin: $date · los compromisos siguen firmes';
  }

  @override
  String get koryFinishJournalNote =>
      'Los participantes reciben una notificación. El registro guarda la fecha y tu elección.';

  @override
  String koryCloseAndNotify(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Cerrar y avisar a los $count participantes',
      one: 'Cerrar y avisar al participante',
    );
    return '$_temp0';
  }

  @override
  String koryExtendTo(Object date) {
    return 'Prolongar hasta el $date';
  }

  @override
  String get koryFinishCta => 'Cerrar o prolongar';

  @override
  String get koryClosedTitle => 'Colecta cerrada';

  @override
  String koryClosedSubtitle(Object title) {
    return '$title · vista del participante';
  }

  @override
  String koryClosedBody(Object date, Object name) {
    return '$name cerró la colecta el $date. Te queda por pagar el resto de tu compromiso.';
  }

  @override
  String get koryAlreadyConfirmed => 'Ya confirmado';

  @override
  String get koryToPay => 'Por pagar';

  @override
  String get korySendTo => 'Envía a';

  @override
  String koryReferenceToGive(Object reference) {
    return 'Referencia a indicar $reference';
  }

  @override
  String get koryCopyReference => 'Copiar la referencia';

  @override
  String koryPayFromWallet(Object amount) {
    return 'Pagar $amount desde mi cuenta Mobile Money';
  }

  @override
  String get koryAlreadySent => 'Ya lo envié';

  @override
  String get notifCenterTitle => 'Notificaciones';

  @override
  String get notifReadAll => 'Marcar todo leído';

  @override
  String get notifToday => 'Hoy';

  @override
  String get notifYesterday => 'Ayer';

  @override
  String get notifEarlier => 'Antes';

  @override
  String get notifMessagesElsewhere =>
      'Los mensajes no aparecen aquí: se quedan en Conversaciones.';

  @override
  String get notifEmpty => 'Aún no hay notificaciones.';

  @override
  String get notifServiceCertified => 'Pokou certificado';

  @override
  String get notifSettings => 'Ajustes de notificaciones';

  @override
  String get certPausedTitle => 'Insignia en pausa';

  @override
  String certPausedBody(Object days, Object due, Object since) {
    return 'El pago del $due no se completó. Tu insignia está oculta desde el $since, tras $days días de gracia.';
  }

  @override
  String get certWhatRemains => 'Lo que se mantiene';

  @override
  String get certRemainsChats => 'Tus conversaciones y contactos';

  @override
  String get certRemainsTraces => 'Los rastros ya guardados por el modo prueba';

  @override
  String get certWhatPaused => 'Lo que está en pausa';

  @override
  String get certPausedBadge => 'La insignia y el nombre verificado';

  @override
  String get certPausedProof =>
      'El modo prueba de los nuevos mensajes y la exportación fechada';

  @override
  String get certPausedWallet =>
      'El pago se hace con tu cuenta Mobile Money. Si tu saldo era insuficiente, recárgala y vuelve a intentarlo.';

  @override
  String certPausedPay(Object amount) {
    return 'Pagar $amount y volver a mostrar mi insignia';
  }

  @override
  String get certChangePlan => 'Cambiar de plan';

  @override
  String get annSoldTitle => 'Marcar como vendido';

  @override
  String get annSoldWho =>
      '¿A quién se lo vendiste? Esa persona podrá valorar la transacción.';

  @override
  String annSoldDiscussionOf(Object date) {
    return 'Conversación del $date';
  }

  @override
  String get annSoldOutside => 'Alguien fuera de Pokou';

  @override
  String get annSoldOutsideSub => 'No se podrá valorar esta venta';

  @override
  String get annSoldFinalPrice => 'Precio final';

  @override
  String get annSoldPriceHelp => 'Visible solo para ti y el comprador';

  @override
  String get annSoldConfirm => 'Confirmar la venta';

  @override
  String get annSoldBadge => 'Vendido';

  @override
  String get annSoldDone => 'Venta registrada.';

  @override
  String get annRateTitle => 'Valorar la transacción';

  @override
  String get annRateHow => '¿Cómo fue tu transacción?';

  @override
  String get annRate1 => 'Decepcionante';

  @override
  String get annRate2 => 'Regular';

  @override
  String get annRate3 => 'Correcto';

  @override
  String get annRate4 => 'Muy bien';

  @override
  String get annRate5 => 'Excelente';

  @override
  String annRateStars(Object count) {
    return '$count estrellas de 5';
  }

  @override
  String get annRateWentWell => 'Lo que salió bien';

  @override
  String get annTagAsDescribed => 'Conforme al anuncio';

  @override
  String get annTagPunctual => 'Puntual';

  @override
  String get annTagFairPrice => 'Precio respetado';

  @override
  String get annTagFriendly => 'Amable';

  @override
  String get annTagCommunication => 'Buena comunicación';

  @override
  String get annRateComment => 'Tu opinión (opcional)';

  @override
  String get annRateNotice =>
      'Tu opinión aparece con tu nombre y la inicial de tu apellido. Solo una venta confirmada por el vendedor puede valorarse, una sola vez.';

  @override
  String get annRatePublish => 'Publicar mi opinión';

  @override
  String get annRatePublished => 'Gracias, tu opinión está publicada.';

  @override
  String get annRateAlready => 'Ya valoraste esta venta.';

  @override
  String annRateSubtitle(Object product, Object seller) {
    return '$seller · $product';
  }

  @override
  String get backupTitle => 'Copia de seguridad';

  @override
  String get backupWhere => 'Pokou, cifrada en tu teléfono';

  @override
  String get backupLast => 'Última copia';

  @override
  String get backupContent => 'Contenido';

  @override
  String backupContentValue(num count, Object size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count conversaciones',
      one: '1 conversación',
    );
    return '$_temp0 · $size';
  }

  @override
  String get backupNever => 'Nunca';

  @override
  String get backupExplain =>
      'Tus conversaciones se cifran en este teléfono con tu contraseña antes de enviarse. Sin ella, nadie puede leerlas, ni siquiera Pokou: guárdala bien.';

  @override
  String get backupSetPassword => 'Elegir una contraseña';

  @override
  String get backupChangePassword => 'Cambiar la contraseña';

  @override
  String get backupPasswordLabel => 'Contraseña de la copia';

  @override
  String get backupPasswordConfirm => 'Confirma la contraseña';

  @override
  String get backupPasswordTooShort => 'Al menos 8 caracteres.';

  @override
  String get backupPasswordMismatch => 'Las dos contraseñas no coinciden.';

  @override
  String get backupNow => 'Hacer copia ahora';

  @override
  String get backupDone => 'Copia completada.';

  @override
  String get backupDaily => 'Se hace una copia cada día al abrir Pokou.';

  @override
  String get backupDelete => 'Eliminar la copia';

  @override
  String get backupFailed => 'La copia no se completó. Inténtalo de nuevo.';

  @override
  String welcomeBackBaba(Object name) {
    return '¡Bienvenido de nuevo, $name! Encontré tu cuenta y tu copia. Tus grupos, tus botes Kory y tu insignia te acompañan.';
  }

  @override
  String get welcomeBackOrder =>
      'Primero las conversaciones y el estado del modo prueba; fotos y vídeos después, por Wi-Fi.';

  @override
  String get welcomeBackOldPhone => 'Tu teléfono anterior se desconectará.';

  @override
  String get welcomeBackRestore => 'Restaurar';

  @override
  String get welcomeBackSkip => 'Continuar sin restaurar';

  @override
  String get restoreWrongPassword =>
      'Esta contraseña no corresponde a la copia.';

  @override
  String get restoreCardTitle => 'Restaurando tus conversaciones';

  @override
  String restoreCardBody(Object done, Object total) {
    return '$done de $total conversaciones. Fotos y vídeos después, por Wi‑Fi.';
  }

  @override
  String get restoreDone => 'Tus conversaciones han vuelto.';

  @override
  String get koryParticipantsTitle => 'Participantes';

  @override
  String koryStepOf(Object step, Object title, Object total) {
    return '$title · paso $step de $total';
  }

  @override
  String get koryLastName => 'Apellido';

  @override
  String get koryFirstName => 'Nombre';

  @override
  String get koryPhoneField => 'Número';

  @override
  String get koryAddParticipant => 'Añadir';

  @override
  String koryAddedCount(Object count) {
    return 'Añadidos · $count';
  }

  @override
  String get koryFromContacts => 'Desde mis contactos';

  @override
  String get koryOnPokou => 'En Pokou';

  @override
  String get koryInvitedChip => 'Invitado/a';

  @override
  String get koryCollectorChip => 'Recaudador';

  @override
  String koryRemoveParticipant(Object name) {
    return 'Quitar a $name';
  }

  @override
  String get koryInviteNote =>
      'Sin Pokou, la persona recibe un SMS de invitación. Queda como «Invitada» hasta registrarse y luego se compromete como los demás.';

  @override
  String koryContinueWith(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Continuar con $count participantes',
      one: 'Continuar con 1 participante',
      zero: 'Continuar sin participantes',
    );
    return '$_temp0';
  }

  @override
  String get koryInvalidPhone => 'Este número no es válido.';

  @override
  String get storageManage => 'Gestionar el almacenamiento';

  @override
  String get storageBigFiles => 'Archivos de más de 5 MB';

  @override
  String get storageAutoDownload => 'Descarga automática';

  @override
  String get storageOnWifi => 'Con Wi-Fi';

  @override
  String get autoDownloadNone => 'Nada';

  @override
  String get autoDownloadPhotos => 'Fotos';

  @override
  String get autoDownloadPhotosVideos => 'Fotos y vídeos';

  @override
  String get autoDownloadAll => 'Todo';

  @override
  String get storageCallSaver => 'Ahorrar datos durante las llamadas';

  @override
  String get storageCallSaverSub => 'Menor calidad, llamada más estable';

  @override
  String storagePokouUses(Object size) {
    return 'Pokou · $size';
  }

  @override
  String get storageOtherDiscussion => 'Otros archivos';

  @override
  String get callReconnecting => 'Reconectando…';

  @override
  String get homeSearchEverything =>
      'Buscar un contacto, un servicio, un anuncio';

  @override
  String get homeBabaTitle => '¿Necesitas una mano?';

  @override
  String get homeBabaSub => 'Pregúntale a Baba, él se ocupa del resto.';

  @override
  String homeAlertsActive(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count alertas activas',
      one: '1 alerta activa',
    );
    return '$_temp0';
  }

  @override
  String homeSeeAllUnread(Object count) {
    return 'Ver todo ($count sin leer)';
  }

  @override
  String get homeServicesSub =>
      'Servicios sencillos, pensados para tu día a día.';

  @override
  String get homeKoryOverline => 'BOTES Y TONTINAS';

  @override
  String get homeHonamOverline => '«AYÚDAME»';

  @override
  String get homeAssimeOverline => '«EN EL MERCADO»';

  @override
  String get homeKoryInProgress => 'KORY • BOTE';

  @override
  String get homeHonamInProgress => 'HONAM • SALUD';

  @override
  String get homeKoryNoMoney => 'Pokou no toca el dinero';

  @override
  String get discussionsStatusesNews => 'ESTADOS Y NOVEDADES';

  @override
  String get statusMyStatus => 'Mi estado';

  @override
  String get babaAlwaysThere =>
      'Siempre aquí para traducir, resumir o responder tus preguntas.';

  @override
  String get koryHeadline => 'Kory · El cauri';

  @override
  String get koryWalletChip => 'DE CUENTA MOBILE MONEY A CUENTA MOBILE MONEY';

  @override
  String get koryNeverTouches =>
      'Pokou nunca toca tu dinero. Las contribuciones pasan directamente de cuenta Mobile Money a cuenta Mobile Money, sin intermediarios.';

  @override
  String get koryMonthActivity => 'ACTIVIDAD DEL MES';

  @override
  String get backupDestTitle => 'Dónde guardar';

  @override
  String get backupDestDrive => 'Google Drive';

  @override
  String get backupDestDriveSub =>
      'En tu cuenta de Google, en una carpeta oculta que solo Pokou puede leer';

  @override
  String get backupDestPokou => 'Pokou';

  @override
  String get backupGoogleAccount => 'Cuenta de Google';

  @override
  String get backupChangeAccount => 'Cambiar de cuenta';

  @override
  String get backupNoAccount => 'Ninguna cuenta elegida';

  @override
  String backupWhereDrive(Object email) {
    return 'Google Drive · $email';
  }

  @override
  String get restoreFindDrive => 'Buscar mi copia en Google Drive';

  @override
  String get restoreNoDrive =>
      'No hay copia de Pokou en esta cuenta de Google.';

  @override
  String get restoreWelcomeNoBackup =>
      '¡Bienvenido de nuevo! Si guardaste tus conversaciones en Google Drive, recupéralas aquí.';

  @override
  String get marketPriceInvalid =>
      'Este precio no es válido. Escribe solo el importe, por ejemplo 5000.';

  @override
  String get marketPublishFailed =>
      'No se pudo publicar el anuncio. No se ha perdido nada: revisa tu conexión e inténtalo de nuevo.';

  @override
  String get statusChangeFont => 'Cambiar la fuente';

  @override
  String get statusChangeBackground => 'Cambiar el fondo';

  @override
  String statusBackgroundNumber(String number) {
    return 'Fondo $number';
  }

  @override
  String get statusVisible24h =>
      'Visible 24 h para los contactos que elegiste.';

  @override
  String homeUnreadSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mensajes sin leer',
      one: '1 mensaje sin leer',
    );
    return '$_temp0';
  }

  @override
  String get homeServicesTitle => 'Servicios';

  @override
  String get homeKoryShort => 'Colectas y tontinas en grupo';

  @override
  String get homeHonamShort => 'Tus medicamentos a domicilio';

  @override
  String get homeAssimeShort => 'Compra y vende cerca de ti';

  @override
  String homeDaysLeft(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days días',
      one: '1 día',
      zero: 'Vence hoy',
    );
    return '$_temp0';
  }

  @override
  String get emojiNoRecents => 'Tus emojis recientes aparecerán aquí.';

  @override
  String get emojiSearchHint => 'Buscar un emoji';

  @override
  String get composerBackspace => 'Borrar';

  @override
  String get messageCopy => 'Copiar';

  @override
  String get messageCopied => 'Mensaje copiado';

  @override
  String get messageSelectText => 'Seleccionar texto';

  @override
  String get messageSelectHint =>
      'Mantén pulsada una palabra para seleccionarla y luego amplía la selección.';

  @override
  String get messageCopyAll => 'Copiar todo';

  @override
  String get honamUiFilterToReceive => 'Por recibir';

  @override
  String get honamUiFilterCompleted => 'Completados';

  @override
  String get honamUiFilterCancelled => 'Cancelados';

  @override
  String honamUiInProgressCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pedidos en curso',
      one: '1 pedido en curso',
    );
    return '$_temp0';
  }

  @override
  String honamUiOrderNo(String id) {
    return 'N.º $id';
  }

  @override
  String get honamUiPrescription => 'Receta';

  @override
  String get honamUiQuotePending => 'Presupuesto pendiente';

  @override
  String get honamUiQuotePendingBody =>
      'El farmacéutico aún no ha enviado su presupuesto.';

  @override
  String honamUiItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count artículos',
      one: '1 artículo',
    );
    return '$_temp0';
  }

  @override
  String get honamUiSeeMore => 'Ver más';

  @override
  String get honamUiSeeLess => 'Ver menos';

  @override
  String get honamUiSeeOrder => 'Ver el pedido';

  @override
  String honamUiDateAt(String date, String time) {
    return '$date a las $time';
  }

  @override
  String honamUiSubmittedOn(String date) {
    return 'Enviado el $date';
  }

  @override
  String honamUiQuotedOn(String date) {
    return 'Presupuesto recibido el $date';
  }

  @override
  String honamUiDeliveredOn(String date) {
    return 'Entregado el $date';
  }

  @override
  String honamUiRejectedOn(String date) {
    return 'Rechazado el $date';
  }

  @override
  String honamUiExpiredOn(String date) {
    return 'Presupuesto caducado el $date';
  }

  @override
  String honamUiCancelledOn(String date) {
    return 'Cancelado el $date';
  }

  @override
  String honamUiStepOf(int step, int total) {
    return 'Paso $step de $total';
  }

  @override
  String get honamUiEmptyTitle => 'Ningún pedido en curso';

  @override
  String get honamUiEmptyBody =>
      'Fotografía tu receta: una farmacia cercana te envía su presupuesto.';

  @override
  String get honamUiEmptyCompleted => 'Aún no hay pedidos completados.';

  @override
  String get honamUiEmptyCancelled => 'Ningún pedido cancelado.';

  @override
  String get honamUiOrdersError => 'No se pudieron cargar tus pedidos';

  @override
  String get honamUiPharmaciesError => 'No se pudieron cargar las farmacias';

  @override
  String honamUiKm(String km) {
    return '$km km';
  }

  @override
  String honamUiCall(String name) {
    return 'Llamar a $name';
  }

  @override
  String get honamUiSamu => 'Ambulancia';

  @override
  String get honamUiFire => 'Bomberos';

  @override
  String get honamUiPolice => 'Policía';

  @override
  String get honamUiHeadSubmitted => 'Receta enviada';

  @override
  String get honamUiHelpSubmitted =>
      'El farmacéutico prepara tu presupuesto. Te avisamos en cuanto llegue.';

  @override
  String get honamUiHeadQuoted => 'Tu presupuesto ha llegado';

  @override
  String get honamUiHelpQuoted =>
      'Revisa los artículos y el total, y acepta el presupuesto.';

  @override
  String get honamUiHeadAccepted => 'Paga a la farmacia';

  @override
  String get honamUiHelpAccepted =>
      'Envía el importe desde tu cuenta de Mobile Money y confirma tu pago.';

  @override
  String get honamUiHeadPaid => 'Pedido en preparación';

  @override
  String get honamUiHelpPaid =>
      'La farmacia prepara tu paquete. Ten a mano tu código de entrega.';

  @override
  String get honamUiHeadReady => 'Tu paquete está listo';

  @override
  String get honamUiHelpReady => 'Un repartidor va a recogerlo a la farmacia.';

  @override
  String get honamUiHeadInDelivery => 'Tu pedido está en camino';

  @override
  String get honamUiHelpInDelivery =>
      'Da tu código al repartidor solo cuando tengas el paquete en la mano.';

  @override
  String get honamUiHeadDelivered => '¡Pedido entregado!';

  @override
  String get honamUiHelpDelivered =>
      'Gracias por pedir con Honam. Cuídate mucho.';

  @override
  String get honamUiHeadRejected => 'Receta rechazada';

  @override
  String get honamUiHelpRejected => 'Puedes enviarla a otra farmacia.';

  @override
  String get honamUiHeadExpired => 'Presupuesto caducado';

  @override
  String get honamUiHelpExpired =>
      'El presupuesto no se aceptó a tiempo. Puedes volver a enviar tu receta.';

  @override
  String get honamUiHeadCancelled => 'Pedido cancelado';

  @override
  String get honamUiHelpCancelled => 'Este pedido no seguirá adelante.';

  @override
  String get honamUiDeliveryInfo => 'Seguimiento de la entrega';

  @override
  String get honamUiNoSteps => 'Aún no hay etapas registradas.';

  @override
  String get honamUiItemsTitle => 'Artículos del pedido';

  @override
  String get honamUiOrderId => 'N.º de pedido';

  @override
  String get honamUiCopy => 'Copiar';

  @override
  String get honamUiOrderIdCopied => 'Número de pedido copiado';

  @override
  String get honamUiOrderTime => 'Pedido realizado';

  @override
  String get honamUiQuoteTime => 'Presupuesto recibido';

  @override
  String get honamUiPaymentTime => 'Pago confirmado';

  @override
  String get honamUiShipTime => 'Salida del repartidor';

  @override
  String get honamUiDeliveredTime => 'Entrega del paquete';

  @override
  String get honamUiClosedTime => 'Cierre del pedido';

  @override
  String get honamUiPharmacy => 'Farmacia';

  @override
  String get honamUiCourier => 'Repartidor';

  @override
  String get honamUiNoMessages => 'Aún no hay mensajes.';

  @override
  String get honamUiTrack => 'Seguir mi pedido';

  @override
  String get honamUiRefundTitle => 'Reembolso';

  @override
  String honamUiUnitPrice(String price) {
    return '$price por unidad';
  }

  @override
  String get koryHomeNewPot => 'Nueva colecta';

  @override
  String koryHomeActivePots(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count colectas activas',
      one: '1 colecta activa',
      zero: 'Ninguna colecta activa',
    );
    return '$_temp0';
  }

  @override
  String koryHomeCollected(String amount) {
    return '$amount reunidos';
  }

  @override
  String get koryHomeSearchHint => 'Buscar una colecta';

  @override
  String get koryHomeSearchClear => 'Borrar la búsqueda';

  @override
  String get koryHomeFilterAll => 'Todas';

  @override
  String get koryHomeFilterCagnottes => 'Colectas';

  @override
  String get koryHomeFilterCotisations => 'Cotizaciones';

  @override
  String get koryHomeFilterTontines => 'Tontinas';

  @override
  String get koryHomeFilterOpen => 'En curso';

  @override
  String get koryHomeFilterClosed => 'Cerradas';

  @override
  String get koryHomeFeatured => 'Destacadas';

  @override
  String koryHomeDaysLeft(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Quedan $days días',
      one: 'Queda 1 día',
      zero: 'Último día hoy',
    );
    return '$_temp0';
  }

  @override
  String get koryHomeOverdue => 'Plazo vencido';

  @override
  String get koryHomeContribute => 'Contribuir';

  @override
  String get koryHomeView => 'Consultar';

  @override
  String koryHomeRoundOf(String current, String total) {
    return 'Turno $current de $total';
  }

  @override
  String koryHomeBeneficiary(String name) {
    return 'Beneficiario: $name';
  }

  @override
  String get koryHomeNoMatch => 'Ninguna colecta coincide';

  @override
  String get koryHomeNoMatchBody => 'Prueba con otro nombre o quita el filtro.';

  @override
  String get koryHomeShowAll => 'Mostrar todo';

  @override
  String koryHomePercent(String percent) {
    return '$percent %';
  }

  @override
  String get groupClosedDeleted => 'Este grupo ha sido eliminado.';

  @override
  String get groupClosedRemoved => 'Ya no formas parte de este grupo.';

  @override
  String get statusVideoTooLong =>
      'Vídeo demasiado largo: 60 segundos como máximo para un estado.';

  @override
  String get statusVideoLimitHint => 'Vídeos de hasta 60 segundos';

  @override
  String get homeAdLabel => 'Patrocinado';

  @override
  String get homeAdCta => 'Descubrir';

  @override
  String get homeBabaHello => 'Hola, soy Baba.';

  @override
  String get homeBabaCta => 'Hablar con Baba';

  @override
  String get koryXAcceptInvite => 'Aceptar la invitación';

  @override
  String get koryXAcceptSwap => 'Aceptar el intercambio';

  @override
  String get koryXAccepted => 'Aceptado';

  @override
  String koryXAcceptedOf(String accepted, String total) {
    return 'Han aceptado: $accepted de $total';
  }

  @override
  String get koryXAcceptedToast => 'Anotado: formas parte de la tontina.';

  @override
  String get koryXAddMemberHint =>
      'Añadir un miembro: paga desde el próximo vencimiento';

  @override
  String koryXAdminOnly(String title) {
    return '$title · solo el administrador';
  }

  @override
  String koryXAdminWithDeputy(String admin, String deputy) {
    return '$admin · suplente $deputy';
  }

  @override
  String get koryXAdministrator => 'Administrador';

  @override
  String koryXAllAccepted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Los $count miembros han aceptado. La tontina está abierta.',
      one: 'El miembro ha aceptado. La tontina está abierta.',
    );
    return '$_temp0';
  }

  @override
  String get koryXAllGroupMembers => 'Todos los miembros del chat';

  @override
  String get koryXAllPaid => 'Estás al día: nada pendiente por ahora.';

  @override
  String get koryXAmount => 'Importe';

  @override
  String get koryXAmountHidden => 'un importe oculto';

  @override
  String get koryXAmountLabel => 'Importe';

  @override
  String koryXAmountPer(String amount, String period) {
    return '$amount, $period';
  }

  @override
  String koryXAmountTo(String amount, String name) {
    return '$amount a $name';
  }

  @override
  String get koryXAmountsLabel => 'Importes individuales';

  @override
  String get koryXApproveSwap => 'Validar el intercambio';

  @override
  String get koryXBeneficiary => 'Beneficiario';

  @override
  String get koryXBeneficiaryField => 'Beneficiario (opcional)';

  @override
  String get koryXCalendar => 'Calendario de turnos';

  @override
  String koryXCalendarDay(String day) {
    return 'Calendario de turnos · cobro el día $day';
  }

  @override
  String get koryXCalendarUpdated =>
      'Intercambio validado: el calendario está actualizado.';

  @override
  String get koryXCancelled => 'Cancelado';

  @override
  String get koryXCancelledRounds => 'Turnos cancelados';

  @override
  String get koryXCaptureAdded => 'Captura del SMS añadida';

  @override
  String get koryXChangeAmount => 'Cambiar el importe';

  @override
  String get koryXChangeCollector => 'Cambiar de recaudador';

  @override
  String get koryXChangeCollectorSub =>
      'Un miembro de la cotización; todos reciben aviso';

  @override
  String get koryXCheckAndCreate => 'Revisar y crear';

  @override
  String get koryXCheckWallet =>
      'Verifica en tu aplicación de Mobile Money o en el SMS del operador. Cada respuesta queda registrada con fecha y hora.';

  @override
  String get koryXCheckWalletShort =>
      'Revisa tu cuenta Mobile Money y responde';

  @override
  String get koryXChoose => 'Elegir';

  @override
  String get koryXChooseMembers => 'Elegir miembros';

  @override
  String get koryXChooseMembersSub => 'Por ejemplo, solo los adultos del grupo';

  @override
  String koryXClosesOn(String date) {
    return 'cierra el $date';
  }

  @override
  String get koryXClosing => 'Cierre';

  @override
  String get koryXCoOrganizer => 'Coorganizador · confirma';

  @override
  String get koryXCollectType => 'Tipo de colecta';

  @override
  String get koryXCollectorLabel => 'Recaudador';

  @override
  String koryXCollectorWallet(String wallet) {
    return 'Recaudador · $wallet';
  }

  @override
  String koryXConcernedMembers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Miembros incluidos · $count',
      one: 'Miembro incluido · 1',
    );
    return '$_temp0';
  }

  @override
  String get koryXConfirmReceipts => 'Confirman los cobros';

  @override
  String koryXConfirmedOf(String done, String total) {
    return 'Confirmadas: $done de $total';
  }

  @override
  String koryXConfirmedOnExpected(String expected) {
    return 'confirmados de $expected esperados';
  }

  @override
  String koryXConfirmedOnPlanned(String planned) {
    return 'confirmados de $planned previstos';
  }

  @override
  String koryXContestedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count impugnadas',
      one: '1 impugnada',
    );
    return '$_temp0';
  }

  @override
  String get koryXContestedThenConfirmed => 'impugnada y luego confirmada';

  @override
  String get koryXContinue => 'Continuar';

  @override
  String koryXContinueWithMembers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Continuar con $count miembros',
      one: 'Continuar con 1 miembro',
    );
    return '$_temp0';
  }

  @override
  String koryXContributeAmount(String amount) {
    return 'Aportar $amount';
  }

  @override
  String koryXContributionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count aportaciones',
      one: '1 aportación',
      zero: 'Ninguna aportación',
    );
    return '$_temp0';
  }

  @override
  String get koryXCotisationJournal => 'Registro de la cotización';

  @override
  String get koryXCotisationStopped =>
      'Esta cotización está detenida. El registro sigue disponible.';

  @override
  String get koryXCreateCagnotte => 'Crear la colecta';

  @override
  String get koryXCreateCotisation => 'Crear la cotización';

  @override
  String get koryXCsvAmount => 'Importe (FCFA)';

  @override
  String get koryXCsvDate => 'Fecha';

  @override
  String get koryXCsvEvent => 'Evento';

  @override
  String get koryXCsvPerson => 'Persona';

  @override
  String get koryXCsvReference => 'Referencia';

  @override
  String get koryXCsvStatus => 'Estado';

  @override
  String get koryXDeclared => 'Declarada';

  @override
  String get koryXDeclaredLabel => 'Total declarado';

  @override
  String koryXDeclaredUntil(String name) {
    return 'Tu aportación queda como «Declarada» hasta que $name confirme haberla recibido. Recibirás un aviso en cuanto la confirme o la impugne.';
  }

  @override
  String get koryXDeclineConfirm =>
      'No formarás parte de la tontina. El administrador recibirá un aviso.';

  @override
  String get koryXDeclineInvite => 'Rechazar la invitación';

  @override
  String get koryXDeclinedInvite => 'Rechazó';

  @override
  String get koryXDeputy => 'Suplente';

  @override
  String koryXDeputyIs(String name) {
    return 'Suplente del administrador: $name';
  }

  @override
  String koryXDeputyNotice(String name) {
    return '$name tiene los mismos derechos que tú sobre la tontina: enviar recordatorios, validar un intercambio de mes, pasar al turno siguiente, disolver.';
  }

  @override
  String koryXDialUssd(String operator) {
    return 'Marcar el código USSD de $operator';
  }

  @override
  String get koryXDissolve => 'Disolver la tontina';

  @override
  String get koryXDissolveFinal =>
      'Disolver detiene la tontina para todos. Es definitivo.';

  @override
  String get koryXDissolveNoMoreRounds => 'No se convoca ningún turno más.';

  @override
  String koryXDissolveNotified(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Los $count miembros reciben un aviso con el motivo.',
      one: 'El miembro recibe un aviso con el motivo.',
    );
    return '$_temp0';
  }

  @override
  String get koryXDissolveSettle =>
      'Lo pagado entre miembros se arregla entre ustedes: Pokou nunca tocó el dinero.';

  @override
  String get koryXDissolved => 'Disuelta';

  @override
  String koryXDissolvedReason(String reason) {
    return 'Motivo: «$reason». El registro y el informe siguen disponibles.';
  }

  @override
  String get koryXDissolvedTitle => 'Tontina disuelta';

  @override
  String koryXDrawAt(String date, String time) {
    return 'Sorteo · $date, $time';
  }

  @override
  String get koryXDrawAtStart => 'Sorteo al empezar';

  @override
  String get koryXDrawAtStartSub => 'Hecho por Pokou, registrado, no repetible';

  @override
  String get koryXDrawLogged => 'Sorteo registrado';

  @override
  String koryXDrawnOn(String date) {
    return 'Orden sorteado el $date, registrado.';
  }

  @override
  String get koryXDue => 'Pendiente';

  @override
  String koryXDueOn(String month, String day) {
    return '$month · vence el $day';
  }

  @override
  String koryXEach(String amount) {
    return '$amount cada uno';
  }

  @override
  String get koryXEditCotisation => 'Modificar o detener la cotización';

  @override
  String get koryXEditCotisationTitle => 'Modificar la cotización';

  @override
  String koryXEditNotice(int count, String month) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Lo que se debe de $month sigue debiéndose, y los meses pasados quedan en el registro. Los $count miembros reciben un aviso.',
      one:
          'Lo que se debe de $month sigue debiéndose, y los meses pasados quedan en el registro. El miembro recibe un aviso.',
    );
    return '$_temp0';
  }

  @override
  String koryXEditableRemaining(String amount) {
    return 'Modificable · quedan $amount por pagar';
  }

  @override
  String get koryXEnd => 'Fin';

  @override
  String get koryXEveryFortnight => 'Cada quince días';

  @override
  String get koryXEveryMonth => 'Cada mes';

  @override
  String get koryXEveryQuarter => 'Cada trimestre';

  @override
  String get koryXEveryWeek => 'Cada semana';

  @override
  String get koryXEvtClosed => 'La colecta está cerrada.';

  @override
  String koryXEvtConfirmed(String reviewer, String amount, String who) {
    return '$reviewer confirmó $amount de $who';
  }

  @override
  String koryXEvtContested(String reviewer, String amount, String who) {
    return '$reviewer impugnó $amount de $who';
  }

  @override
  String koryXEvtContestedReason(
    String reviewer,
    String amount,
    String who,
    String reason,
  ) {
    return '$reviewer impugnó $amount de $who: «$reason»';
  }

  @override
  String koryXEvtCreated(String name, String kind) {
    return '$name creó la colecta ($kind)';
  }

  @override
  String koryXEvtDeclared(String who, String amount) {
    return '$who declaró $amount';
  }

  @override
  String koryXEvtDeclaredRef(String who, String amount, String ref) {
    return '$who declaró $amount · ref. $ref';
  }

  @override
  String koryXEvtDissolved(String reason) {
    return 'La tontina está disuelta: «$reason»';
  }

  @override
  String koryXEvtDrawn(String seal) {
    return 'Pokou sorteó el orden de los turnos · huella $seal';
  }

  @override
  String koryXEvtExtended(String date) {
    return 'La colecta se prolonga hasta el $date';
  }

  @override
  String get koryXEvtOrderFixed =>
      'El orden de los turnos queda fijado; la tontina empieza';

  @override
  String koryXEvtSwap(String a, String b) {
    return '$a y $b intercambiaron sus meses';
  }

  @override
  String get koryXExportCsv => 'Exportar en CSV';

  @override
  String get koryXExportPdf => 'Exportar en PDF';

  @override
  String get koryXFilterAll => 'Todo';

  @override
  String get koryXFilterConfirmed => 'Confirmadas';

  @override
  String get koryXFilterContested => 'Impugnadas';

  @override
  String koryXFirmRemaining(String amount) {
    return 'Firme · quedan $amount por pagar';
  }

  @override
  String get koryXFirstDue => 'Primer vencimiento';

  @override
  String get koryXFirstRound => 'Primer turno';

  @override
  String get koryXFixOrder => 'Fijo el orden yo mismo';

  @override
  String get koryXFixOrderSub => 'Cada uno ve su mes desde la apertura';

  @override
  String koryXFixedAt(String date) {
    return 'Orden fijado por el administrador · $date';
  }

  @override
  String koryXFixedOn(String date) {
    return 'Orden fijado por el administrador el $date, registrado.';
  }

  @override
  String get koryXFixedOrder => 'Orden fijado por el administrador';

  @override
  String get koryXFreeNotice =>
      'Sin comisiones. Pokou no toca el dinero: cada uno paga al recaudador desde su cuenta Mobile Money.';

  @override
  String koryXFromDueOf(String date) {
    return 'A partir del vencimiento del $date';
  }

  @override
  String get koryXGoalLabel => 'Objetivo';

  @override
  String koryXGroupPeople(int count, String name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$name · $count personas',
      one: '$name · 1 persona',
    );
    return '$_temp0';
  }

  @override
  String koryXHaveContributed(String done, String total) {
    return 'Han pagado: $done de $total';
  }

  @override
  String koryXHoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'hace $count h',
      one: 'hace 1 h',
    );
    return '$_temp0';
  }

  @override
  String get koryXISent => 'Ya lo envié';

  @override
  String get koryXInProgress => 'en curso';

  @override
  String koryXIncludingYou(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count, contigo',
      one: 'Solo tú',
    );
    return '$_temp0';
  }

  @override
  String get koryXIndividualAmounts => 'Importes individuales';

  @override
  String get koryXInvitation => 'Invitación';

  @override
  String get koryXJoinAndPledge => 'Unirme y comprometerme';

  @override
  String get koryXJoinNotice =>
      'Pokou no toca el dinero. Te comprometes con un importe, pagas al recaudador desde tu cuenta Mobile Money y declaras tu pago.';

  @override
  String get koryXJournalLocked =>
      'Cada acción queda registrada con fecha y hora y no se puede borrar, ni siquiera el organizador.';

  @override
  String get koryXKoryPlus => 'Kory Plus';

  @override
  String get koryXLastDue => 'Último vencimiento';

  @override
  String koryXLastDueOn(String date) {
    return 'Último vencimiento: $date';
  }

  @override
  String get koryXLate => 'Atrasado';

  @override
  String koryXLateCount(String count) {
    return 'Atrasados · $count';
  }

  @override
  String koryXLeveeCaption(int count, String amount) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count miembros × $amount',
      one: '1 miembro × $amount',
    );
    return '$_temp0';
  }

  @override
  String get koryXLeveePerRound => 'Cobro por turno';

  @override
  String koryXLinkFrom(String name) {
    return 'Organizada por $name';
  }

  @override
  String get koryXLinkedChat => 'Chat vinculado';

  @override
  String get koryXMakeCoOrganizer => 'Nombrar coorganizador';

  @override
  String get koryXMakeDeputy => 'Nombrar suplente';

  @override
  String get koryXMembersAndOrder => 'Miembros y orden';

  @override
  String get koryXMembersAndRounds => 'Miembros y turnos';

  @override
  String koryXMembersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Miembros · $count',
      one: 'Miembros · 1',
    );
    return '$_temp0';
  }

  @override
  String get koryXMembersLabel => 'Miembros';

  @override
  String get koryXMembersNoticeAlone =>
      'Tú confirmas los cobros. Quien se una al grupo más tarde no cotiza automáticamente: lo añades desde la cotización y cotiza desde el siguiente vencimiento.';

  @override
  String koryXMembersNoticeWith(String name) {
    return 'Tú y $name confirman los cobros. Quien se una al grupo más tarde no cotiza automáticamente: lo añades desde la cotización y cotiza desde el siguiente vencimiento.';
  }

  @override
  String koryXMembersTimes(int count, String amount, String period) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count miembros × $amount, $period',
      one: '1 miembro × $amount, $period',
    );
    return '$_temp0';
  }

  @override
  String get koryXMembersTitle => 'Miembros';

  @override
  String get koryXMessageOptional => 'Mensaje (opcional)';

  @override
  String koryXMinutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'hace $count min',
      one: 'hace 1 min',
    );
    return '$_temp0';
  }

  @override
  String get koryXMoreActions => 'Más acciones';

  @override
  String get koryXMyDues => 'Mis vencimientos';

  @override
  String get koryXMyLevee => 'Mi cobro';

  @override
  String koryXMyLeveeOf(String month) {
    return 'Tu cobro de $month';
  }

  @override
  String koryXMyPledgeAmount(String amount) {
    return 'Mi compromiso · $amount';
  }

  @override
  String get koryXName => 'Nombre';

  @override
  String get koryXNeedFirstDue => 'Elige la fecha del primer vencimiento.';

  @override
  String get koryXNeedGroup =>
      'Una tontina se abre desde un chat de grupo: elígelo.';

  @override
  String get koryXNewAmountPerMember => 'Nuevo importe por miembro';

  @override
  String get koryXNewCotisation => 'Nueva cotización';

  @override
  String get koryXNewTontine => 'Nueva tontina';

  @override
  String koryXNextDueIn(int days, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Próximo vencimiento · $date, en $days días',
      one: 'Próximo vencimiento · $date, mañana',
      zero: 'Próximo vencimiento · $date, hoy',
    );
    return '$_temp0';
  }

  @override
  String get koryXNextDues => 'Próximos vencimientos';

  @override
  String get koryXNextRounds => 'Próximos turnos';

  @override
  String get koryXNoDeputyNotice =>
      'Sin suplente, solo tú administras la tontina: recordatorios, intercambios de mes, turno siguiente, disolución.';

  @override
  String get koryXNoDueYet =>
      'Aún no hay vencimiento: el calendario empieza en la primera fecha elegida.';

  @override
  String get koryXNoEnd => 'Sin fecha de fin';

  @override
  String get koryXNoGroups => 'Aún no hay chats de grupo.';

  @override
  String get koryXNoLinkedChat => 'Ningún chat';

  @override
  String get koryXNoSwapPossible =>
      'No se puede intercambiar ningún mes próximo.';

  @override
  String get koryXNoTransferNotice =>
      'Pokou no transfiere el dinero. Comprueba el nombre del destinatario que muestra tu operador antes de validar. Se aplican las tarifas de tu operador.';

  @override
  String get koryXNotNow => 'Ahora no';

  @override
  String get koryXNothingToConfirm => 'Nada que confirmar por ahora.';

  @override
  String koryXOfWhichToConfirm(String amount) {
    return 'de los cuales $amount por confirmar';
  }

  @override
  String koryXOnDay(String date) {
    return 'el $date';
  }

  @override
  String koryXOnGoalOf(String amount) {
    return 'de un objetivo de $amount';
  }

  @override
  String get koryXOnlyYouConfirm =>
      'Verifica en tu aplicación de Mobile Money o en el SMS del operador. Solo tú confirmas lo que recibiste; cada respuesta queda registrada con fecha y hora.';

  @override
  String get koryXOnlyYouConfirmShort => 'Es tu cobro: solo tú confirmas';

  @override
  String koryXOpenAndInvite(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Abrir e invitar a $count miembros',
      one: 'Abrir e invitar a 1 miembro',
    );
    return '$_temp0';
  }

  @override
  String get koryXOpenPot => 'Ver la colecta';

  @override
  String get koryXOrganizerCollector => 'Organizador · recaudador';

  @override
  String get koryXOrganizerSide => 'vista del organizador';

  @override
  String koryXOrganizerView(String title) {
    return '$title · vista del organizador';
  }

  @override
  String koryXOutOf(String done, String total) {
    return '$done de $total';
  }

  @override
  String koryXOverdueSince(String date) {
    return 'Vencimiento del $date superado';
  }

  @override
  String koryXPaidOf(String paid, String total) {
    return 'Al día: $paid de $total';
  }

  @override
  String get koryXParticipants => 'Participantes';

  @override
  String get koryXPastRounds => 'Turnos pasados';

  @override
  String get koryXPause => 'Pausar';

  @override
  String koryXPauseSub(String date) {
    return 'Sin vencimiento el $date; se reanuda en el siguiente';
  }

  @override
  String koryXPendingSubtitle(String group) {
    return 'Kory Plus · $group · esperando a los miembros';
  }

  @override
  String koryXPeople(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count personas',
      one: '1 persona',
    );
    return '$_temp0';
  }

  @override
  String get koryXPeriodBiweekly => 'cada quince días';

  @override
  String koryXPeriodCounts(String up, String pending, String late) {
    return 'Al día: $up · por confirmar: $pending · atrasados: $late';
  }

  @override
  String get koryXPeriodQuarterly => 'cada trimestre';

  @override
  String get koryXPeriodicity => 'Periodicidad';

  @override
  String get koryXPickCollector => 'Elige el nuevo recaudador.';

  @override
  String get koryXPlannedPerDue => 'Total previsto por vencimiento';

  @override
  String koryXPlannedTo(String name) {
    return 'Prevista · a pagar a $name';
  }

  @override
  String get koryXPreviousDues => 'Vencimientos anteriores';

  @override
  String get koryXReasonRequired => 'Motivo (obligatorio)';

  @override
  String koryXRecapNotice(int count, String group) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Los $count miembros reciben un aviso de «$group».',
      one: 'El miembro recibe un aviso de «$group».',
    );
    return '$_temp0';
  }

  @override
  String get koryXRecapNoticeAlone =>
      'Después, añade a los miembros por su número o comparte el enlace de la cotización.';

  @override
  String koryXRefShort(String ref) {
    return 'ref. $ref';
  }

  @override
  String get koryXReferenceLabel => 'Referencia a indicar';

  @override
  String get koryXRefuse => 'Rechazar';

  @override
  String get koryXRejectNeedsReason =>
      '«No recibido» requiere un motivo; la aportación pasa a «Impugnada» y la persona recibe un aviso.';

  @override
  String get koryXRemainingLabel => 'Falta por recaudar';

  @override
  String get koryXRemindHint =>
      'Recuérdaselo: cada uno recibe una notificación.';

  @override
  String get koryXRemindLate => 'Recordar a los atrasados';

  @override
  String koryXRemindMembers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Recordar a $count miembros',
      one: 'Recordar a 1 miembro',
      zero: 'Todos han respondido',
    );
    return '$_temp0';
  }

  @override
  String get koryXRemindTooSoon =>
      'Ya se envió un recordatorio hace menos de 12 h.';

  @override
  String koryXReminded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count personas avisadas.',
      one: '1 persona avisada.',
      zero: 'Nadie a quien recordar.',
    );
    return '$_temp0';
  }

  @override
  String koryXRemindedAt(String date, String time) {
    return 'Avisados el $date a las $time; cada uno puede silenciar sus notificaciones.';
  }

  @override
  String get koryXRemoveCapture => 'Quitar la captura';

  @override
  String get koryXReport => 'Informe';

  @override
  String get koryXReportKept =>
      'El informe y el registro siguen disponibles y exportables para todos, aunque la tontina se disuelva.';

  @override
  String get koryXReportMeaning =>
      '«Ha pagado» significa «confirmado por el beneficiario del turno»: Pokou nunca ve el dinero.';

  @override
  String get koryXReportTitle => 'Informe de la tontina';

  @override
  String get koryXRequestSent => 'Solicitud enviada.';

  @override
  String koryXRoundCounts(String confirmed, String declared, String late) {
    return 'Confirmadas: $confirmed · declaradas: $declared · atrasadas: $late';
  }

  @override
  String koryXRoundOfMonth(String number, String total, String month) {
    return 'Turno $number de $total · $month';
  }

  @override
  String koryXRoundsSpan(int count, String from, String to) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count · de $from a $to',
      one: '1 · en $from',
    );
    return '$_temp0';
  }

  @override
  String koryXSaveAndNotify(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Guardar y avisar a los $count miembros',
      one: 'Guardar y avisar al miembro',
    );
    return '$_temp0';
  }

  @override
  String get koryXSavedAndNotified =>
      'Guardado. Los miembros reciben un aviso.';

  @override
  String koryXSeal(String seal) {
    return 'Hecho por Pokou, registrado, no repetible · huella $seal';
  }

  @override
  String get koryXSeeJournal => 'Ver todo el registro';

  @override
  String get koryXSeeReport => 'Ver el informe de la tontina';

  @override
  String get koryXSendRequest => 'Enviar la solicitud';

  @override
  String koryXSendRequestTo(String name) {
    return 'Enviar la solicitud a $name';
  }

  @override
  String get koryXSentAt => 'Enviado';

  @override
  String get koryXShareLink => 'Compartir el enlace';

  @override
  String get koryXSmsCaptureAttached => 'Captura del SMS adjunta';

  @override
  String get koryXSomeoneDeclined =>
      'Alguien rechazó: cuando todos los demás acepten, podrás empezar sin esa persona o disolver.';

  @override
  String koryXStakeDue(String amount, String date) {
    return '$amount por miembro · vence el $date';
  }

  @override
  String get koryXStakeLabel => 'Aporte por miembro';

  @override
  String get koryXStakePerMember => 'Aporte por miembro';

  @override
  String koryXStartWithout(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Empezar sin las $count personas que rechazaron',
      one: 'Empezar sin la persona que rechazó',
    );
    return '$_temp0';
  }

  @override
  String get koryXStartsWhenAllAccept =>
      'La tontina empieza cuando todos los miembros aceptan la invitación. Todos reciben un aviso y entonces se fija el orden de los turnos.';

  @override
  String get koryXStatusAfter => 'Estado tras declarar';

  @override
  String get koryXStepParams => 'Paso 1 de 3 · ajustes';

  @override
  String get koryXStopConfirm =>
      'No habrá más vencimientos después del actual. Lo que se debe sigue debiéndose y el registro sigue disponible.';

  @override
  String get koryXStopCotisation => 'Detener la cotización';

  @override
  String get koryXSwapCalendarNotice =>
      'El calendario cambia para todos; queda anotado en el registro.';

  @override
  String get koryXSwapMyMonth => 'Intercambiar mi mes';

  @override
  String get koryXSwapNotice =>
      'Todos ven este calendario. Un intercambio de mes se hace entre dos miembros, con la aprobación del administrador.';

  @override
  String koryXSwapRequest(String a, String b) {
    return 'Intercambio de mes entre $a y $b';
  }

  @override
  String koryXSwapRounds(String a, String b) {
    return 'Turno $a por turno $b';
  }

  @override
  String get koryXSwapStep1 => 'Envías la solicitud';

  @override
  String koryXSwapStep2(String name) {
    return '$name acepta';
  }

  @override
  String koryXSwapStep3(String name) {
    return '$name, el administrador, valida';
  }

  @override
  String get koryXSwapWaitingAdmin => 'Aceptado · esperando al administrador';

  @override
  String koryXSwapWaitingMember(String name) {
    return 'Esperando la respuesta de $name';
  }

  @override
  String get koryXThisRound => 'Este turno';

  @override
  String koryXToConfirmCount(String count) {
    return 'Por confirmar · $count';
  }

  @override
  String koryXTodayAt(String time) {
    return 'Hoy, $time';
  }

  @override
  String get koryXTontineDone =>
      'La tontina ha terminado: se han celebrado todos los turnos.';

  @override
  String koryXTontineInviteFrom(String name) {
    return 'Tontina Kory Plus · invitación de $name';
  }

  @override
  String get koryXTontinePlus => 'Tontina Plus';

  @override
  String get koryXTontineStarts => 'La tontina empieza';

  @override
  String koryXTontineStep(String step) {
    return 'Kory Plus · paso $step de 3';
  }

  @override
  String koryXTontineStepOf(String title, String step) {
    return '$title · paso $step de 3';
  }

  @override
  String get koryXTransactionRef => 'Referencia de la transacción';

  @override
  String get koryXTransactionRefHelp =>
      'Aparece en el SMS de confirmación de tu operador.';

  @override
  String get koryXUpcoming => 'Próximamente';

  @override
  String get koryXVisibleToAll => 'Visibles para todos';

  @override
  String koryXVisibleToAllMembers(String title) {
    return '$title · visible para todos los miembros';
  }

  @override
  String get koryXVisibleToCollector => 'Visibles solo para el recaudador';

  @override
  String get koryXWaiting => 'En espera';

  @override
  String get koryXWhatHappensNext => 'Lo que pasa después';

  @override
  String get koryXWhatToChange => '¿Qué quieres cambiar?';

  @override
  String get koryXWhichJournal => '¿Qué registro abrir?';

  @override
  String get koryXWithAnotherMember => 'con otro miembro';

  @override
  String get koryXWithWhom => '¿Con quién?';

  @override
  String get koryXWithdrawRequest => 'Retirar mi solicitud';

  @override
  String get koryXYouAccepted =>
      'Has aceptado. La tontina empieza en cuanto todos respondan.';

  @override
  String koryXYouAnd(String name) {
    return 'Tú y $name';
  }

  @override
  String get koryXYouDeclined => 'Rechazaste esta invitación.';

  @override
  String get koryXYouReceive => 'Recibes el cobro de este turno';

  @override
  String get koryXYourContributions => 'Tus aportes';

  @override
  String get koryXYourMonth => 'Tu mes';

  @override
  String get koryXUpToDate => 'Al día';

  @override
  String get koryXPlusFeeTitle => 'Gastos de apertura Kory Plus';

  @override
  String koryXPlusFeeBody(String ht, String ttc) {
    return '$ht sin IVA ($ttc con IVA) por miembro, una sola vez, por dinero móvil o tarjeta.';
  }

  @override
  String koryXPlusFeePaidOf(String paid, String total) {
    return '$paid de $total miembros han pagado';
  }

  @override
  String koryXPayAndJoin(String amount) {
    return 'Pagar $amount y unirme';
  }

  @override
  String koryXPayMyFee(String amount) {
    return 'Pagar mis gastos · $amount';
  }

  @override
  String get koryXFeePaymentPending =>
      'Pago en confirmación. La página se actualiza en cuanto se recibe.';

  @override
  String get koryXFeePaid => 'Pagado';

  @override
  String get koryXFeeYouPaid =>
      'Tus gastos están pagados: formas parte de la tontina.';

  @override
  String get koryXStartsWhenAllPaid =>
      'La tontina empieza en cuanto todos los miembros pagan los gastos de apertura.';

  @override
  String get linkCall => 'Llamar';

  @override
  String get linkWriteOnPokou => 'Escribir en Pokou';

  @override
  String get linkCopy => 'Copiar';

  @override
  String get linkCopied => 'Copiado';

  @override
  String get linkDial => 'Marcar este código';

  @override
  String get linkOpen => 'Abrir el enlace';

  @override
  String get linkSendEmail => 'Enviar un correo';

  @override
  String get linkOpenFailed =>
      'No se puede abrir este enlace en este teléfono.';

  @override
  String get koryFrozenTitle => 'Colecta suspendida por el equipo de Pokou';

  @override
  String koryFrozenBody(String reason) {
    return 'Mientras se verifica, puedes consultarla pero nada cambia. Motivo: $reason';
  }

  @override
  String get courierStatusRejected => 'Solicitud rechazada';

  @override
  String get courierRejectedBody =>
      'El equipo de Pokou no aceptó tu solicitud de repartidor. Puedes escribir al soporte para saber más.';

  @override
  String get welcomeServiceStatus => 'Comparte tus estados, visibles 24 h';

  @override
  String get welcomeServiceProof => 'Guarda la prueba de tus conversaciones';

  @override
  String get authPhoneGenericHint => 'Número de teléfono';

  @override
  String get authContactsNotice =>
      'Las personas que ya tienen tu número en sus contactos podrán encontrarte en Pokou.';

  @override
  String get authAcceptIntro =>
      'Al continuar, confirmas que tienes al menos 13 años y aceptas los ';

  @override
  String get authAcceptAnd => ' y la ';

  @override
  String get authAcceptEnd => '.';

  @override
  String get authVerifyButton => 'Verificar';

  @override
  String get otpDigitsLabel => 'Código de 6 cifras';

  @override
  String get otpAutoFilled => 'Código rellenado automáticamente';

  @override
  String get otpAutoVerifyNote =>
      'En cuanto introduces las 6 cifras, la verificación arranca sola.';

  @override
  String get otpErrorHint =>
      'Revisa el último SMS recibido. Al 5.º fallo, la introducción se bloquea 15 minutos.';

  @override
  String otpWrongAttempts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Código incorrecto. Te quedan $count intentos.',
      one: 'Código incorrecto. Te queda 1 intento.',
    );
    return '$_temp0';
  }

  @override
  String get twoStepPinLabel => 'Código PIN de 6 cifras';

  @override
  String get twoStepRecoveryNote =>
      'Sin tu código PIN, podrás volver a conectarte pasados 7 días. Este plazo frena a quien se haya hecho con tu número.';

  @override
  String get homeKoryCardSubtitle => 'Colectas';

  @override
  String get homeHonamCardSubtitle => 'Farmacias';

  @override
  String get marketSubtitle => 'Anuncios clasificados';

  @override
  String get onbAnalyticsSub => 'Anónimas, para mejorar la aplicación';

  @override
  String get onbMarketingSub => 'Por notificación o por SMS';

  @override
  String get onbStart => '¡Vamos!';

  @override
  String get onbAiTag => 'IA';

  @override
  String get onbBabaRole => 'Asistente de Pokou';

  @override
  String get onbBabaAiNotice =>
      'Baba es una inteligencia artificial: solo los mensajes que le escribes se envían a su servicio de IA, con tu consentimiento. No lee tus otros chats y nunca te pedirá un código recibido por SMS.';

  @override
  String onbBabaReady(String name) {
    return '¡Tu cuenta está lista, $name! Estoy aquí para ayudarte a dar tus primeros pasos en Pokou.';
  }

  @override
  String onbFoundCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '¡Listo! $count de tus contactos ya están en Pokou:',
      one: '¡Listo! 1 de tus contactos ya está en Pokou:',
    );
    return '$_temp0';
  }

  @override
  String onbSeeAllFound(int count) {
    return 'Ver los $count contactos';
  }

  @override
  String get onbWrite => 'Escribir';

  @override
  String get onbInviteOthers =>
      'Para los demás, preparo una invitación para enviar por SMS o WhatsApp, si quieres.';

  @override
  String get onbInviteMine => 'Invitar a mis allegados';

  @override
  String get onbGoToChats => 'Ir a mis conversaciones';

  @override
  String get emptyChatsTitle => 'Tus conversaciones aparecerán aquí';

  @override
  String get emptyChatsBody =>
      'Encuentra a los allegados que ya tienen Pokou, o invita a los demás por SMS.';

  @override
  String get emptyChatsFind => 'Encontrar a mis allegados';

  @override
  String get emptyChatsInviteSms => 'Invitar por SMS';

  @override
  String get emptyKoryTitle => 'Ninguna colecta por ahora';

  @override
  String get emptyKoryBody =>
      'Un cumpleaños, una boda, una tontina entre compañeros: cada uno se compromete y luego aporta desde su cuenta Mobile Money.';

  @override
  String get emptyKoryJoinLink => 'Unirse con un enlace';

  @override
  String get emptyKoryNoMoney =>
      'Pokou nunca toca el dinero y no cobra ninguna comisión sobre las colectas.';

  @override
  String get emptyHonamNotEmergency =>
      'Honam no es un servicio de urgencias. En caso de urgencia, llama a los servicios de emergencia.';

  @override
  String get emptyAssimeTitle => 'Ningún anuncio';

  @override
  String emptyAssimeTitleIn(String city) {
    return 'Ningún anuncio en $city';
  }

  @override
  String emptyAssimeBody(String query) {
    return 'Por ahora nadie vende «$query» cerca de ti.';
  }

  @override
  String get emptyAssimeAlert => 'Crear una alerta';

  @override
  String get emptyAssimeAlertDone =>
      'Alerta creada: te avisaremos en cuanto un anuncio coincida.';

  @override
  String emptyAssimeWholeCountry(String country) {
    return 'Buscar en todo $country';
  }

  @override
  String get emptyAssimeEverywhere => 'Buscar en todas partes';

  @override
  String get emptyAssimeAlertNote =>
      'La alerta te envía como máximo una notificación al día.';

  @override
  String get lot1SoonTitle => 'Próximamente: Kory, Honam, Assimé';

  @override
  String get lot1SoonBody =>
      'Colectas, farmacia y anuncios clasificados llegan ciudad por ciudad.';

  @override
  String get lot1SoonNotify => 'Avisarme';

  @override
  String get lot1SoonNoted =>
      'Anotado: te avisaremos en cuanto abra en tu ciudad.';

  @override
  String welcomeBackBabaLot1(String name) {
    return '¡Bienvenido de nuevo, $name! He encontrado tu cuenta y tu copia de seguridad. Tus grupos, tus conversaciones y tu insignia te acompañan.';
  }

  @override
  String get notifDirect => 'Conversaciones a dos';

  @override
  String get notifPreview => 'Vista previa del mensaje';

  @override
  String get notifPreviewSub => 'El texto no aparece en la pantalla bloqueada';

  @override
  String get notifReactions => 'Reacciones';

  @override
  String get notifRingtone => 'Tono';

  @override
  String get notifVibrate => 'Vibración';

  @override
  String get notifModules => 'Módulos';

  @override
  String get notifModuleKorySub =>
      'Compromisos, recordatorios de aportación, cierres';

  @override
  String get notifModuleHonamSub => 'Presupuestos, entrega, código de entrega';

  @override
  String get notifModuleAssimeSub =>
      'Alertas de búsqueda, como mucho una al día';

  @override
  String get notifRingtoneNote => 'Por ahora solo se ofrece el tono de Pokou.';

  @override
  String get accountSecurityTitle => 'Cuenta y seguridad';

  @override
  String get accountSecurityWarning =>
      'Pokou nunca te pedirá tu código PIN ni el código recibido por SMS, ni por mensaje ni por llamada.';

  @override
  String get accountPinTitle => 'Código PIN';

  @override
  String get accountPinRowSub => 'Se pide en un teléfono nuevo';

  @override
  String get accountPinOn => 'Activado';

  @override
  String get accountPinOff => 'Desactivado';

  @override
  String get accountPinUnknown => 'No disponible';

  @override
  String get accountPinIntro =>
      'Elige un código de 6 cifras. Se pide cuando tu número se conecta en un teléfono nuevo.';

  @override
  String get accountPinCurrent => 'Tu código actual';

  @override
  String get accountPinChoose => 'Elige tu código';

  @override
  String get accountPinConfirm => 'Confirma tu código';

  @override
  String get accountPinMismatch =>
      'Los dos códigos no coinciden. Vuelve a elegirlo.';

  @override
  String get accountPinReminder => 'Pedírmelo de vez en cuando';

  @override
  String get accountPinReminderSub => 'Para no olvidarlo';

  @override
  String get accountPinNote =>
      'Tu código PIN protege tu cuenta si alguien se hace con tu tarjeta SIM. No lo apuntes en tu teléfono.';

  @override
  String get accountPinEnable => 'Activar el código PIN';

  @override
  String get accountPinSave => 'Guardar el código PIN';

  @override
  String get accountPinEnabled => 'Código PIN activado.';

  @override
  String get accountPinChanged => 'Código PIN cambiado.';

  @override
  String get accountPinChange => 'Cambiar el código PIN';

  @override
  String get accountPinDisable => 'Desactivar el código PIN';

  @override
  String get accountPinDisableConfirm => 'Desactivar';

  @override
  String get accountPinDisabled => 'Código PIN desactivado.';

  @override
  String get accountPinReminderTitle => 'Tu código PIN';

  @override
  String get accountPinReminderBody =>
      'Introduce tu código PIN para comprobar que lo recuerdas.';

  @override
  String get accountPinReminderLater => 'Más tarde';

  @override
  String get accountPinReminderOk => 'Ese es tu código.';

  @override
  String get accountExport => 'Descargar mis datos';

  @override
  String get accountExportSub => 'Perfil, contactos y ajustes, en un archivo';

  @override
  String get accountExportFailed => 'No se pudo exportar: revisa tu conexión.';

  @override
  String get privacyWhoCanSee => 'Quién puede ver';

  @override
  String get privacySeenAt => 'Última actividad';

  @override
  String get privacyStatuses => 'Estados';

  @override
  String get privacyReadReceiptsTitle => 'Confirmaciones de lectura';

  @override
  String get privacyReadReceiptsSub =>
      'Si las desactivas, ya no ves las de los demás';

  @override
  String get privacyGroupsAndStrangers => 'Grupos y desconocidos';

  @override
  String get privacyGroupAdd => 'Quién puede añadirme a grupos';

  @override
  String get privacyGroupAddSub => 'Los demás te envían una invitación';

  @override
  String get privacySilenceUnknown => 'Silenciar las llamadas de desconocidos';

  @override
  String get privacySilenceUnknownSub =>
      'Siguen apareciendo en la lista de llamadas';

  @override
  String get privacyBlocked => 'Bloqueados';

  @override
  String get privacyBlockedEmpty => 'No hay nadie bloqueado.';

  @override
  String get privacyBlockedNote =>
      'Una persona bloqueada ya no puede escribirte ni llamarte. No se le avisa.';

  @override
  String get privacyUnblock => 'Desbloquear';

  @override
  String storagePhone(Object size) {
    return 'Teléfono · $size';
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
  String get storageOthers => 'Otros';

  @override
  String get storageFreeLabel => 'Libre';

  @override
  String storageFree(Object size) {
    return 'Liberar $size';
  }

  @override
  String storageFreed(Object size) {
    return '$size liberados.';
  }

  @override
  String get storageFreeBody =>
      'Las fotos, vídeos y documentos de esta conversación se quitan del teléfono. Se volverán a descargar si los abres de nuevo; los mensajes se quedan.';

  @override
  String get languageNoteLot1 =>
      'El idioma de la aplicación no cambia el de tus mensajes. El nombre Pokou es el mismo en todos los idiomas.';

  @override
  String get helpQCertified => '¿Cómo pagar Pokou certificado?';

  @override
  String get helpACertified =>
      'En Ajustes, toca «Pokou certificado» y elige tu plan. El pago se hace desde tu cuenta Mobile Money: tu identidad se verifica con el nombre de su titular. La insignia se puede cancelar en cualquier momento.';

  @override
  String get helpQBlock => '¿Cómo bloquear a un desconocido?';

  @override
  String get helpABlock =>
      'Abre la conversación, toca su nombre arriba y luego «Bloquear». Ya no podrá escribirte ni llamarte, y no se le avisa. En Ajustes › Privacidad, también puedes silenciar las llamadas de desconocidos.';

  @override
  String get aboutNameTitle => 'El sentido de nuestro nombre';

  @override
  String get legalPrivacyPolicy => 'Política de privacidad';

  @override
  String legalUpdatedOn(Object date) {
    return 'Actualizado: $date';
  }

  @override
  String get legalDownloadPdf => 'Descargar en PDF';

  @override
  String get legalPdfFailed => 'No se puede generar el PDF por ahora.';

  @override
  String get termsLot1Messaging =>
      'Pokou es una mensajería: cada uno es responsable de lo que envía.';

  @override
  String get privacyLot1Numbers =>
      'No se muestra ningún número de teléfono en las conversaciones de grupo.';

  @override
  String get privacyLot1Codes =>
      'Se detecta en tu teléfono una petición de código secreto, sin que Pokou lea el mensaje.';

  @override
  String get actionEdit => 'Editar';

  @override
  String statusVisibleBy(Object audience) {
    return 'Visible para: $audience';
  }

  @override
  String get statusFeedSubtitle => 'Visibles 24 h, luego desaparecen';

  @override
  String get statusRecent => 'Recientes';

  @override
  String get statusSeen => 'Vistos';

  @override
  String get statusNoneYet => 'Ningún estado por ahora.';

  @override
  String get statusJustNow => 'Ahora mismo';

  @override
  String statusMinutesAgo(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Hace $count minutos',
      one: 'Hace 1 minuto',
    );
    return '$_temp0';
  }

  @override
  String statusHoursAgo(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Hace $count horas',
      one: 'Hace 1 hora',
    );
    return '$_temp0';
  }

  @override
  String statusYesterdayAt(Object time) {
    return 'Ayer, $time';
  }

  @override
  String get statusLikeAction => 'Me gusta';

  @override
  String statusReportBody(Object name) {
    return '¿Denunciar el estado de $name al equipo de Pokou?';
  }

  @override
  String get statusReportSent => 'Estado denunciado.';

  @override
  String get changeNumberHint => 'Número';

  @override
  String get changeNumberInfoLot1 =>
      'Tu cuenta, tus conversaciones y tu insignia Pokou certificado te acompañan. Se envía un código al nuevo número.';

  @override
  String statusExcludedCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count contactos excluidos',
      one: '1 contacto excluido',
      zero: 'Ningún contacto excluido',
    );
    return '$_temp0';
  }

  @override
  String statusAllowedCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count contactos',
      one: '1 contacto',
      zero: 'Nadie por el momento',
    );
    return '$_temp0';
  }

  @override
  String get statusRule24h => 'Un estado desaparece a las 24 h';

  @override
  String get statusRuleViewers => 'Solo tú ves quién ha visto tus estados';

  @override
  String get statusRuleViewersSub => 'Nadie más ve esa cifra';

  @override
  String get statusRuleReply => 'Las respuestas llegan en privado';

  @override
  String get statusRuleReplySub => 'En vuestra conversación a dos';

  @override
  String get statusRuleReport => 'Cualquier estado se puede denunciar';

  @override
  String get statusProofNote =>
      'Los estados no son mensajes de una conversación: el modo prueba no se aplica a ellos.';

  @override
  String get koryMqVerified => 'verificado';

  @override
  String koryMqCollectorLine(String name, String wallet) {
    return 'Recaudador: $name · $wallet · verificado por código';
  }

  @override
  String koryMqBeneficiaryLine(String name) {
    return 'Beneficiario: $name';
  }

  @override
  String koryMqOpenOperatorApp(String operator) {
    return 'Abrir la aplicación $operator';
  }

  @override
  String get koryMqDialUssd => 'Marcar el código USSD';

  @override
  String get koryMqPrefilled => 'prerrellenado';

  @override
  String koryMqCheckWalletOf(String operator) {
    return 'Compruébalo en tu aplicación $operator o en el SMS del operador. Cada respuesta queda registrada con fecha y hora en el registro.';
  }

  @override
  String koryMqRoundSubtitle(String title, String current, String total) {
    return '$title · turno $current de $total';
  }

  @override
  String koryMqAmountConfirmed(String amount) {
    return '$amount confirmados';
  }

  @override
  String koryMqOnExpected(String amount) {
    return 'de $amount esperados';
  }

  @override
  String koryMqTimesStake(String count, String amount) {
    return '$count × $amount';
  }

  @override
  String koryMqLeveeCounts(String confirmed, String toConfirm, String late) {
    return '$confirmed confirmadas · $toConfirm por confirmar · $late con retraso';
  }

  @override
  String koryMqReminded(String when) {
    return 'recordatorio $when';
  }

  @override
  String get koryMqThisMorning => 'esta mañana';

  @override
  String koryMqTodayAt(String time) {
    return 'hoy a las $time';
  }

  @override
  String get koryMqYesterday => 'ayer';

  @override
  String koryMqOnDay(String day) {
    return 'el $day';
  }

  @override
  String get koryMqLeveeDay => 'Día de la recaudación';

  @override
  String get koryMqDueDay => 'Día del vencimiento';

  @override
  String get koryMqDue => 'Vencimiento';

  @override
  String koryMqEveryWeekday(String weekday) {
    return 'cada $weekday';
  }

  @override
  String koryMqDayOfMonth(String day) {
    return 'el día $day del mes';
  }

  @override
  String get koryMqBeneficiary => 'Beneficiario';

  @override
  String get koryMqGoalOptional => 'Objetivo (opcional)';

  @override
  String get koryMqAmountPerMember => 'Importe por miembro';

  @override
  String get koryMqMembers => 'Miembros';

  @override
  String get koryMqRounds => 'Turnos';

  @override
  String koryMqPlusFeeNotice(String ht, String ttc) {
    return 'Kory Plus · $ht sin IVA ($ttc con IVA) por miembro, una sola vez, al abrir. Las cotizaciones van directamente al beneficiario de cada turno.';
  }

  @override
  String get koryMqFreeNoticeDue =>
      'Sin gastos. Pokou no toca el dinero: en cada vencimiento, cada uno aporta desde su cuenta Mobile Money al recaudador.';

  @override
  String koryMqRoundCounts(String confirmed, String declared, String late) {
    return '$confirmed confirmadas · $declared declaradas · $late con retraso';
  }

  @override
  String get koryMqStake => 'Cotización';

  @override
  String koryMqTtc(String amount) {
    return '$amount con IVA';
  }

  @override
  String koryMqFeeHtOnce(String amount) {
    return '$amount sin IVA, una sola vez, por dinero móvil o tarjeta';
  }

  @override
  String koryMqPayForRemaining(int count, String amount) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Pagar por los $count restantes · $amount con IVA',
      one: 'Pagar por el último · $amount con IVA',
    );
    return '$_temp0';
  }

  @override
  String koryMqPayTtcByCashPay(String amount) {
    return 'Pagar $amount con IVA';
  }

  @override
  String get koryMqStartsWhenAllPaid =>
      'La tontina empieza cuando todos han pagado sus gastos y aceptado. Gastos no reembolsables una vez abierta la tontina.';

  @override
  String get koryMqAdd => 'Añadir';

  @override
  String get koryMqAddMember => 'Añadir un miembro';

  @override
  String get koryMqEveryoneIn =>
      'Todos los miembros de la conversación ya están en la tontina.';

  @override
  String get koryMqOnPokou => 'En Pokou';

  @override
  String get koryMqRemoveDeputy => 'Quitar el rol de suplente';

  @override
  String get koryMqRemoveMember => 'Quitar de la tontina';

  @override
  String koryMqAndOthers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'y $count más',
      one: 'y 1 más',
    );
    return '$_temp0';
  }

  @override
  String get koryMqRemindersTitle => 'Recordatorios de esta cotización';

  @override
  String get koryMqRemindersSub => 'D−2, el día D y recordatorio D+1';

  @override
  String koryMqConfirmedOf(String done, String total) {
    return '$done confirmadas de $total';
  }

  @override
  String get koryMqUpToDate => 'Al día';

  @override
  String koryMqConfirmedDeclared(String confirmed, String declared) {
    return '$confirmed confirmadas · $declared declaradas';
  }

  @override
  String koryMqLateCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count con retraso',
      one: '1 con retraso',
    );
    return '$_temp0';
  }

  @override
  String koryMqHaveContributed(String done, String total) {
    return '$done de $total han cotizado';
  }

  @override
  String get koryMqPlusFeeNotRefunded =>
      'Los gastos de Kory Plus no se reembolsan.';

  @override
  String get koryMqSeeTontine => 'Ver la tontina';

  @override
  String koryMqAllPaid(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Los $count miembros han pagado sus gastos. La tontina está abierta.',
      one: 'El miembro ha pagado sus gastos. La tontina está abierta.',
    );
    return '$_temp0';
  }

  @override
  String get koryMqAmounts => 'Importes';

  @override
  String get koryMqVerifiedByCode => 'verificado por código';

  @override
  String koryMqOnPlanned(String amount) {
    return 'de $amount previstos';
  }

  @override
  String koryMqPeriodCounts(String up, String pending, String late) {
    return '$up al día · $pending por confirmar · $late con retraso';
  }

  @override
  String get koryMqPreviousMonths => 'Meses anteriores';

  @override
  String koryMqAmountMonthlyOn(String amount, String day) {
    return '$amount, el día $day de cada mes';
  }

  @override
  String get koryMqOutsidersAfter => 'Fuera del grupo: después de crearla';

  @override
  String get koryMqAddOutside => 'Añadir fuera del grupo';

  @override
  String get koryMqConfirms => 'Confirma';

  @override
  String koryMqAndOtherMembers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'y $count miembros más',
      one: 'y 1 miembro más',
    );
    return '$_temp0';
  }

  @override
  String koryMqDueFrom(String day, String date) {
    return '$day, a partir del $date';
  }

  @override
  String get koryMqRemindersNotice =>
      'Recordatorios en D−2 y el día D, y otro en D+1 si no se ha declarado nada; cada uno puede desactivarlos para sí.';

  @override
  String get koryMqChangeCollectorSub =>
      'Nuevo número verificado por código; todos avisados';

  @override
  String get offiEntryTitle => 'Espacio farmacia';

  @override
  String offiEntryToDo(String pharmacy, int count) {
    return '$pharmacy · $count por atender';
  }

  @override
  String get offiNotStaffTitle => 'Ninguna farmacia en esta cuenta';

  @override
  String get offiNotStaffBody =>
      'Este número no está vinculado al equipo de ninguna farmacia Honam.';

  @override
  String get offiTabOrders => 'Pedidos';

  @override
  String get offiTabHistory => 'Historial';

  @override
  String get offiTabSubscription => 'Suscripción';

  @override
  String get offiTabAccount => 'Cuenta';

  @override
  String get offiLeave => 'Salir del espacio farmacia';

  @override
  String get offiOpen => 'Abierta';

  @override
  String get offiHidden => 'No visible';

  @override
  String offiSuspended(String reason) {
    return 'Farmacia suspendida: $reason';
  }

  @override
  String get offiWalletNotVerified =>
      'Los pacientes aún no le ven: el equipo de Pokou debe verificar su cuenta Mobile Money.';

  @override
  String get offiRenewToShow =>
      'Los pacientes ya no le ven: debe renovar la suscripción o el crédito.';

  @override
  String get offiPatient => 'Paciente';

  @override
  String get offiAgoNow => 'ahora mismo';

  @override
  String offiAgoMinutes(int minutes) {
    return 'hace $minutes min';
  }

  @override
  String offiAgoHours(int hours) {
    return 'hace $hours h';
  }

  @override
  String get offiStepReceived => 'Recibido';

  @override
  String get offiStepQuote => 'Presupuesto';

  @override
  String get offiStepPaid => 'Pagado';

  @override
  String get offiStepReady => 'Listo';

  @override
  String get offiStepDelivered => 'Entregado';

  @override
  String offiStepSemantics(String step) {
    return 'Etapa en curso: $step';
  }

  @override
  String get offiTimelineQuoted => 'Presupuesto enviado';

  @override
  String get offiTimelineAccepted => 'Presupuesto aceptado';

  @override
  String get offiOrdersTitle => 'Pedidos';

  @override
  String offiSegToDo(int count) {
    return 'Por atender · $count';
  }

  @override
  String offiSegOngoing(int count) {
    return 'En curso · $count';
  }

  @override
  String offiSegDelivered(int count) {
    return 'Entregados · $count';
  }

  @override
  String get offiEmptyToDo => 'Nada por atender';

  @override
  String get offiEmptyOngoing => 'Ningún pedido en curso';

  @override
  String get offiEmptyDelivered => 'Ningún pedido entregado';

  @override
  String get offiEmptyBody =>
      'Las nuevas recetas llegan aquí en cuanto un paciente se las envía.';

  @override
  String get offiTagNew => 'Nueva receta';

  @override
  String get offiTagQuoteSent => 'Presupuesto enviado';

  @override
  String get offiTagPaymentToConfirm => 'Pago por confirmar';

  @override
  String get offiTagPaymentAwaited => 'Pago pendiente';

  @override
  String get offiTagMissingChoice => 'Esperando la elección del paciente';

  @override
  String get offiTagReadyToGo => 'Listo para salir';

  @override
  String get offiTagSearching => 'Buscando repartidor';

  @override
  String get offiTagCourierComing => 'Repartidor en camino';

  @override
  String get offiTagInDelivery => 'En reparto';

  @override
  String get offiTagCourseToPay => 'Carrera por pagar';

  @override
  String get offiTagDelivered => 'Entregado';

  @override
  String get offiTagCancelled => 'Cancelado';

  @override
  String get offiTagRejected => 'Rechazado';

  @override
  String get offiTagExpired => 'Caducado';

  @override
  String get offiTagRefunded => 'Reembolsado';

  @override
  String offiAwaitedOnWallet(String amount) {
    return '$amount esperados en su cuenta Mobile Money';
  }

  @override
  String offiPaidAt(String amount, String time) {
    return 'Pagado $amount a las $time';
  }

  @override
  String get offiNoCourierYet => 'Ningún repartidor por ahora';

  @override
  String offiDeliveredBy(String time, String courier) {
    return 'Entregado a las $time · $courier';
  }

  @override
  String get offiMakeQuote => 'Preparar el presupuesto';

  @override
  String get offiCheckPayment => 'Comprobar el pago';

  @override
  String get offiAskCourier => 'Pedir un repartidor';

  @override
  String offiQuoteTitle(String patient) {
    return 'Presupuesto para $patient';
  }

  @override
  String offiReceivedAt(String time) {
    return 'recibida a las $time';
  }

  @override
  String offiPrescriptionOf(String patient) {
    return 'Receta de $patient';
  }

  @override
  String get offiZoom => 'Ampliar';

  @override
  String get offiOriginalToCollect => 'Receta original por recoger';

  @override
  String offiOriginalNotice(String patient) {
    return 'Se avisará a $patient: «Prepara el original de tu receta para el repartidor». El repartidor lo lleva de vuelta a la farmacia.';
  }

  @override
  String get offiProducts => 'Productos';

  @override
  String get offiAddProduct => 'Añadir un producto';

  @override
  String get offiAddProductTitle => 'Añadir un producto';

  @override
  String get offiEditProduct => 'Modificar el producto';

  @override
  String get offiRemoveProduct => 'Quitar el producto';

  @override
  String get offiProductName => 'Producto';

  @override
  String get offiProductNameHint => 'P. ej. Amoxicilina 500 mg, 12 cápsulas';

  @override
  String get offiProductQuantity => 'Cantidad';

  @override
  String get offiProductUnitPrice => 'Precio unitario';

  @override
  String get offiAvailable => 'Disponible';

  @override
  String get offiUnavailable => 'No disponible';

  @override
  String get offiAvailableHint =>
      'Un producto no disponible sigue visible en el presupuesto, sin contarse.';

  @override
  String offiQuantity(int count) {
    return '× $count';
  }

  @override
  String get offiSave => 'Guardar';

  @override
  String get offiMedicines => 'Medicamentos';

  @override
  String get offiCourseAddedByHonam => 'Carrera, añadida por Honam';

  @override
  String get offiOriginalReturn => 'Devolución del original';

  @override
  String get offiTotalToPay => 'Total a pagar';

  @override
  String get offiCourseNote =>
      'Honam fija el precio de la carrera según el país; usted se lo abona al repartidor después de la entrega.';

  @override
  String offiQuoteSend(String patient) {
    return 'Enviar el presupuesto a $patient';
  }

  @override
  String get offiQuoteUpdate => 'Modificar el presupuesto';

  @override
  String offiQuoteSent(String patient) {
    return 'Presupuesto enviado a $patient';
  }

  @override
  String get offiQuoteNothingAvailable =>
      'Ningún producto disponible: mejor rechace la receta.';

  @override
  String offiQuoteWaiting(String patient, String date) {
    return 'Presupuesto enviado: $patient tiene hasta el $date para aceptarlo.';
  }

  @override
  String get offiRejectPrescription => 'Rechazar la receta';

  @override
  String get offiRejectTitle => 'Rechazar la receta';

  @override
  String offiPatientReceivedAt(String patient, String time) {
    return '$patient · recibida a las $time';
  }

  @override
  String get offiReason => 'Motivo';

  @override
  String get offiReasonUnavailable => 'Productos no disponibles';

  @override
  String offiReasonUnavailableHint(String patient) {
    return '$patient verá otras farmacias cercanas';
  }

  @override
  String get offiReasonIllegible => 'Receta ilegible o incompleta';

  @override
  String get offiReasonIllegibleHint => 'A menudo basta con una foto nueva';

  @override
  String get offiReasonInPerson => 'Dispensación en persona obligatoria';

  @override
  String offiReasonInPersonHint(String patient) {
    return '$patient podrá recogerla en la farmacia';
  }

  @override
  String get offiReasonExpired => 'Receta caducada o dudosa';

  @override
  String get offiReasonExpiredHint =>
      'Debe presentarse en persona a un farmacéutico';

  @override
  String get offiReasonOutOfZone => 'Fuera de su zona de entrega';

  @override
  String offiReasonOutOfZoneHint(String patient) {
    return '$patient verá farmacias más cercanas';
  }

  @override
  String get offiReasonOther => 'Otro motivo';

  @override
  String get offiReasonOtherHint => 'Explíquelo en el mensaje';

  @override
  String offiMessageFor(String patient) {
    return 'Mensaje para $patient';
  }

  @override
  String offiRejectMsgUnavailable(String patient) {
    return 'Hola, $patient: hoy no tenemos todos los productos de su receta. Honam le propone farmacias cercanas que pueden atenderle.';
  }

  @override
  String offiRejectMsgIllegible(String patient) {
    return 'Hola, $patient: su receta sale ilegible o incompleta en la foto. ¿Puede volver a enviarla, bien plana y nítida?';
  }

  @override
  String offiRejectMsgInPerson(String patient) {
    return 'Hola, $patient: este tratamiento debe dispensarse en persona. Puede venir a recogerlo a la farmacia.';
  }

  @override
  String offiRejectMsgExpired(String patient) {
    return 'Hola, $patient: esta receta está caducada o no podemos validarla a distancia. Preséntela en persona a un farmacéutico.';
  }

  @override
  String offiRejectMsgOutOfZone(String patient) {
    return 'Hola, $patient: su dirección está fuera de nuestra zona de entrega. Honam le propone farmacias más cercanas.';
  }

  @override
  String offiRejectMsgOther(String patient) {
    return 'Hola, $patient: no podemos atender esta receta: ';
  }

  @override
  String get offiAskNewPhoto => 'Mejor pedir una foto nueva';

  @override
  String offiAskPhotoMessage(String patient) {
    return 'Hola, $patient: la foto de su receta no se lee bien. ¿Puede enviar una nueva, bien plana y nítida?';
  }

  @override
  String offiMessageSentTo(String patient) {
    return 'Mensaje enviado a $patient';
  }

  @override
  String offiRejectAndNotify(String patient) {
    return 'Rechazar y avisar a $patient';
  }

  @override
  String get offiRejectedTitle => 'Receta rechazada';

  @override
  String get offiExpiredTitle => 'Presupuesto caducado';

  @override
  String get offiExpiredBody =>
      'El presupuesto no se aceptó a tiempo: el pedido queda cerrado, sin nada que reembolsar.';

  @override
  String offiPatientNotifiedAt(String patient, String time) {
    return '$patient · avisado a las $time';
  }

  @override
  String offiRejectedNothingPaid(String patient) {
    return '$patient no ha pagado nada: no hay nada que reembolsar.';
  }

  @override
  String offiMessageSentToTitle(String patient) {
    return 'Mensaje enviado a $patient';
  }

  @override
  String get offiWhatNext => 'Qué pasa después';

  @override
  String offiNext1(String patient) {
    return '$patient recibe su mensaje y el motivo.';
  }

  @override
  String get offiNext2 =>
      'Honam le propone las farmacias abiertas más cercanas: puede reenviarles su receta con un solo gesto.';

  @override
  String get offiNext3 => 'El pedido pasa a su historial, con su motivo.';

  @override
  String offiPaymentTitle(String patient) {
    return 'Pago de $patient';
  }

  @override
  String get offiPaymentPendingTitle => 'Pago pendiente';

  @override
  String offiQuoteSentAt(String time) {
    return 'Presupuesto enviado a las $time';
  }

  @override
  String offiPatientRemindedAt(String patient, String time) {
    return '$patient · recordatorio a las $time';
  }

  @override
  String get offiAmountAwaited => 'Importe esperado';

  @override
  String offiOnYourWallet(String wallet) {
    return 'En su cuenta Mobile Money · $wallet';
  }

  @override
  String get offiPending => 'Pendiente';

  @override
  String offiPatientDeclaredPaid(String patient, String time) {
    return '$patient indicó su pago a las $time';
  }

  @override
  String get offiCheckBeforeValidating =>
      'Compruebe la recepción en su aplicación Mobile Money o en el SMS del operador antes de validar. El dinero no pasa por Pokou.';

  @override
  String get offiFollowUp => 'Seguimiento';

  @override
  String get offiOrder => 'Pedido';

  @override
  String get offiCourse => 'Carrera';

  @override
  String offiOtherNumberNote(String patient) {
    return 'Si $patient pagó a otro número, solo su operador puede recuperar el dinero: nunca pasa por Pokou.';
  }

  @override
  String get offiPaymentReceived => 'Pago recibido, lo preparo';

  @override
  String get offiPaymentFinallyReceived => 'Pago recibido por fin';

  @override
  String get offiNotYetReceived => 'Aún no recibido';

  @override
  String get offiConfirmPaymentTitle => '¿Pago recibido?';

  @override
  String offiConfirmPaymentBody(String amount) {
    return '¿Confirma que recibió $amount en su cuenta Mobile Money? El pedido pasa a preparación y se descuentan 100 FCFA de su crédito.';
  }

  @override
  String get offiConfirmPaymentYes => 'Sí, recibido';

  @override
  String get offiCancelOrder => 'Cancelar el pedido';

  @override
  String get offiCancelOrderTitle => '¿Cancelar el pedido?';

  @override
  String get offiCancelOrderYes => 'Cancelar el pedido';

  @override
  String get offiCancelUnpaidBody =>
      'No se ha recibido nada: el pedido queda cerrado sin reembolso y se avisa al paciente.';

  @override
  String get offiCancelUnpaidReason => 'Pago no recibido por la farmacia';

  @override
  String get offiPaymentMissingTitle => 'Pago no recibido';

  @override
  String offiPatientAwaits(String patient, String amount) {
    return '$patient · $amount esperados';
  }

  @override
  String offiWhatPatientSaid(String patient) {
    return 'Lo que indicó $patient';
  }

  @override
  String get offiTime => 'Hora';

  @override
  String get offiAmount => 'Importe';

  @override
  String get offiWhatYouSee => 'Lo que usted constata';

  @override
  String get offiNothingReceived => 'Nada recibido';

  @override
  String offiNothingReceivedHint(String patient) {
    return '$patient debe comprobar el número y el importe';
  }

  @override
  String get offiDifferentAmount => 'Importe recibido distinto';

  @override
  String offiDifferentAmountHint(String patient) {
    return 'Indíquelo: $patient tendrá que pagar el resto';
  }

  @override
  String get offiAmountReceived => 'Importe recibido';

  @override
  String get offiDontPrepareYet =>
      'No prepare nada mientras el dinero no aparezca en su cuenta. Una captura de pantalla o un SMS reenviado no demuestran un pago.';

  @override
  String offiNotifyPatient(String patient) {
    return 'Avisar a $patient';
  }

  @override
  String get offiWaitMore => 'Esperar más';

  @override
  String offiNotReceivedMessage(String patient, String amount, String wallet) {
    return 'Hola, $patient: la farmacia no ha recibido sus $amount en $wallet. Compruebe el número y el importe y vuelva a enviar la referencia del pago.';
  }

  @override
  String offiDifferentAmountMessage(
    String patient,
    String received,
    String expected,
    String rest,
  ) {
    return 'Hola, $patient: la farmacia ha recibido $received en lugar de $expected. Quedan $rest por pagar para que preparemos su pedido.';
  }

  @override
  String offiPreparationTitle(String patient) {
    return 'Preparación de $patient';
  }

  @override
  String get offiProductsToPrepare => 'Productos por preparar';

  @override
  String get offiMissing => 'Falta';

  @override
  String get offiMissingProduct => 'Producto que falta';

  @override
  String offiMissingReason(String names) {
    return 'Falta: $names';
  }

  @override
  String offiHonamProposes(String patient) {
    return 'Honam propone a $patient';
  }

  @override
  String get offiReceiveRest => 'Recibir el resto';

  @override
  String get offiReceiveRestHint => 'Los demás productos se entregan';

  @override
  String get offiCancelAll => 'Cancelar todo';

  @override
  String get offiCancelAllHint => 'Y pedir en otro sitio';

  @override
  String get offiRefunded => 'reembolsados';

  @override
  String offiWaitingChoice(String patient) {
    return 'Esperando la elección de $patient';
  }

  @override
  String get offiWaitingChoiceShort => 'Elección pendiente';

  @override
  String get offiPatientKeeps => 'Recibe el resto';

  @override
  String offiRefundToDo(String amount, String patient) {
    return 'Reembolsar $amount a $patient';
  }

  @override
  String offiRefundConfirmedShort(String amount) {
    return 'Reembolso de $amount confirmado';
  }

  @override
  String get offiNoCourierYetNote =>
      'Todavía no se ha llamado a ningún repartidor: solo se le llama cuando el pedido está listo. Si falta algo, indíquelo ahora, no después.';

  @override
  String get offiCancelWholeOrder => 'Cancelar todo el pedido';

  @override
  String offiCancelPaidBody(String patient, String amount) {
    return 'Se reembolsarán a $patient los $amount íntegros, en menos de 2 h, únicamente al número que pagó.';
  }

  @override
  String get offiCancelPaidReason =>
      'Pedido cancelado por la farmacia; reembolso completo';

  @override
  String offiRefundTitle(String patient) {
    return 'Reembolsar a $patient';
  }

  @override
  String offiCancelledAt(String time) {
    return 'Pedido cancelado a las $time';
  }

  @override
  String offiRequestedAt(String time) {
    return 'Solicitado a las $time';
  }

  @override
  String offiPatientKeepsRest(String patient) {
    return '$patient recibe el resto';
  }

  @override
  String offiPatientCancelsAll(String patient) {
    return '$patient prefiere cancelarlo todo';
  }

  @override
  String get offiToRefund => 'Por reembolsar';

  @override
  String offiOnTheirNumber(String phone) {
    return 'A su número · $phone';
  }

  @override
  String get offiTheNumberThatPaid => 'El número que le pagó';

  @override
  String get offiCopyNumber => 'Copiar el número';

  @override
  String get offiRefundOnlyThisNumber =>
      'Reembolse únicamente a este número, aunque alguien le dé otro.';

  @override
  String get offiTransferReference => 'Referencia de la transferencia';

  @override
  String get offiTransferReferenceHint => 'Aparece en el SMS de confirmación';

  @override
  String offiRefundBefore(String time, String patient, String amount) {
    return 'Hágalo antes de las $time. $patient debe recibir $amount: si hay comisiones, corren de su cuenta.';
  }

  @override
  String offiIRefunded(String patient) {
    return 'He reembolsado a $patient';
  }

  @override
  String offiWaitingPatientConfirm(String patient) {
    return 'Esperando la confirmación de $patient';
  }

  @override
  String get offiCancelledTitle => 'Pedido cancelado';

  @override
  String offiPatientCancelledAt(String patient, String time) {
    return '$patient · cancelado a las $time';
  }

  @override
  String get offiRefundConfirmed => 'Reembolso confirmado';

  @override
  String offiRefundSentTo(String amount, String patient) {
    return '$amount enviados a $patient';
  }

  @override
  String offiRefundSentToAt(String amount, String patient, String time) {
    return '$amount enviados a $patient a las $time';
  }

  @override
  String offiReference(String reference) {
    return 'Ref. $reference';
  }

  @override
  String offiPatientConfirmedAt(String patient, String time) {
    return '$patient confirmó la recepción a las $time';
  }

  @override
  String get offiCancelledNothingPaid =>
      'Pedido cancelado antes del pago: nada que reembolsar.';

  @override
  String offiCollectedFrom(String patient) {
    return 'Cobrado a $patient';
  }

  @override
  String offiRefundedTo(String patient) {
    return 'Reembolsado a $patient';
  }

  @override
  String get offiCourseNoCourier => 'Carrera, ningún repartidor llamado';

  @override
  String get offiLeftForPharmacy => 'Queda para la farmacia';

  @override
  String get offiWhatHonamKeeps => 'Lo que retiene Honam';

  @override
  String offiKeptInHistory(String reason) {
    return 'El pedido queda en su historial con su motivo: $reason';
  }

  @override
  String get offiAskCourierTitle => 'Pedir un repartidor';

  @override
  String offiOrderOf(String patient, String address) {
    return 'Pedido de $patient · $address';
  }

  @override
  String get offiSearching => 'Buscando…';

  @override
  String offiSince(int minutes, int seconds) {
    return 'Desde hace $minutes min $seconds';
  }

  @override
  String get offiProposedAttached => 'Propuesto a sus repartidores vinculados';

  @override
  String offiProposedAttachedHint(int minutes) {
    return 'Lo ven $minutes min antes que los demás';
  }

  @override
  String get offiProposedZone => 'Propuesto a los repartidores de la zona';

  @override
  String get offiCourierAccepts => 'Un repartidor acepta';

  @override
  String get offiCourierAcceptsHint =>
      'Usted ve su nombre y la pantalla pasa a la entrega';

  @override
  String get offiCoursePaidToCourier => 'Carrera pagada al repartidor';

  @override
  String get offiBy => 'Por';

  @override
  String get offiByYourWallet => 'Su farmacia, desde su cuenta Mobile Money';

  @override
  String offiSealedNote(String patient) {
    return 'El paquete sigue cerrado, a nombre de $patient. El repartidor no ve ni la receta ni los productos.';
  }

  @override
  String get offiNoCourierTitle => 'Ningún repartidor disponible';

  @override
  String offiNoCourierBody(int minutes) {
    return 'Ningún repartidor ha aceptado la carrera desde hace $minutes minutos.';
  }

  @override
  String get offiRetrySearch => 'Actualizar la búsqueda';

  @override
  String get offiProposePickupTitle => 'Proponer la recogida en la farmacia';

  @override
  String offiProposePickupBody(String patient, String amount) {
    return 'Se avisa a $patient. Si acepta venir, usted le reembolsa la carrera de $amount.';
  }

  @override
  String get offiProposePickup => 'Proponer la recogida';

  @override
  String offiPickupMessage(String patient, String amount) {
    return 'Hola, $patient: por el momento no hay ningún repartidor disponible. Puede recoger su pedido en la farmacia: en ese caso le reembolsaremos la carrera de $amount.';
  }

  @override
  String get offiInviteCouriers => 'Invitar a sus repartidores habituales';

  @override
  String get offiBackToOrders => 'Volver a los pedidos';

  @override
  String offiDeliveryTitle(String patient) {
    return 'Entrega de $patient';
  }

  @override
  String get offiVerifiedCourier => 'Repartidor verificado';

  @override
  String offiAcceptedAt(String time) {
    return 'Aceptó la carrera a las $time.';
  }

  @override
  String get offiWrite => 'Escribir';

  @override
  String get offiHandover => 'Entrega del paquete';

  @override
  String offiCheckSealed(String patient) {
    return 'Bolsa cerrada, a nombre de $patient.';
  }

  @override
  String get offiCheckDosage => 'Posología anotada en cada caja';

  @override
  String get offiCheckPhoto => 'La persona en el mostrador es la de la foto';

  @override
  String get offiAfterDelivery => 'Después de la entrega';

  @override
  String offiAfterDeliveryBody(String patient, String courier) {
    return '$patient da su código a $courier, que lo introduce en Honam: el pedido se cierra.';
  }

  @override
  String offiCourseToPay(String courier) {
    return 'Carrera por pagar a $courier';
  }

  @override
  String offiHandedTo(String courier) {
    return 'Paquete entregado a $courier';
  }

  @override
  String get offiFollowDelivery => 'Seguir la entrega';

  @override
  String get offiReportDefault => 'Notificar una incidencia del repartidor';

  @override
  String offiHandedAt(String courier, String time) {
    return 'Paquete entregado a $courier a las $time';
  }

  @override
  String get offiTrackingNote =>
      'Ubicación actualizada cada 15 segundos, visible hasta que se introduce el código. No se conserva después de la entrega.';

  @override
  String offiDeliveredTo(String patient) {
    return 'Entregado a $patient';
  }

  @override
  String offiCodeEnteredBy(String courier, String time) {
    return 'Código introducido por $courier a las $time';
  }

  @override
  String get offiToSettle => 'Por pagar';

  @override
  String offiPayCourierOn(String courier) {
    return 'Pague a $courier en su cuenta Mobile Money:';
  }

  @override
  String get offiNoFeeOnPayment => 'Pokou no cobra nada sobre este pago.';

  @override
  String offiPaidToCourier(String courier) {
    return 'Carrera abonada a $courier';
  }

  @override
  String offiIPaid(String courier) {
    return 'He pagado a $courier';
  }

  @override
  String offiWaitingCourierConfirm(String courier) {
    return 'Esperando la confirmación de $courier';
  }

  @override
  String get offiOriginal => 'Receta original';

  @override
  String get offiOriginalBack => 'Recibida';

  @override
  String offiOriginalCollected(String courier, String time) {
    return 'Recogida por $courier a las $time, la devolverá en su próxima visita.';
  }

  @override
  String offiOriginalWithCourier(String courier) {
    return 'La tiene $courier, la devolverá en su próxima visita.';
  }

  @override
  String offiOriginalReturnedAt(String date) {
    return 'Devuelta a la farmacia el $date.';
  }

  @override
  String get offiOriginalReceived => 'Original recibido';

  @override
  String get offiClosedTitle => 'Pedido cerrado';

  @override
  String offiPatientDeliveredAt(String patient, String time) {
    return '$patient · entregado a las $time';
  }

  @override
  String get offiCourseSettled => 'Carrera pagada';

  @override
  String offiCourseSettledBody(String amount, String courier, String time) {
    return '$amount pagados a $courier; $courier confirmó la recepción a las $time.';
  }

  @override
  String get offiReportDeliveryDefault => 'Notificar una incidencia de entrega';

  @override
  String get offiCouriersTitle => 'Sus repartidores';

  @override
  String get offiInviteYourCouriers => 'Invite a sus repartidores habituales';

  @override
  String offiInviteYourCouriersBody(int minutes) {
    return 'Sus carreras se les proponen primero, durante $minutes min, antes que a los demás repartidores de la zona. Siguen siendo libres de aceptar otras farmacias. Deben ser repartidores Pokou validados.';
  }

  @override
  String get offiNoAttachedCourier => 'Ningún repartidor vinculado por ahora.';

  @override
  String offiDefaults(int count) {
    return '$count incidencia(s)';
  }

  @override
  String offiUnpaidCourses(int count) {
    return '$count carrera(s) por pagar';
  }

  @override
  String offiCoursesCount(int count) {
    return '$count carreras';
  }

  @override
  String get offiAttached => 'Vinculado';

  @override
  String get offiCourierSuspended => 'Suspendido';

  @override
  String get offiShareLink => 'Compartir el enlace';

  @override
  String get offiAttachByNumber => 'Vincular';

  @override
  String get offiAttachHint => 'El número de un repartidor Pokou ya validado.';

  @override
  String get offiCourierNumber => 'Número del repartidor';

  @override
  String get offiAttach => 'Vincular';

  @override
  String get offiCourierAttached => 'Repartidor vinculado';

  @override
  String get offiCouriersNote =>
      'Si no hay ningún repartidor vinculado disponible, la carrera va a los repartidores de la zona, como de costumbre.';

  @override
  String get offiDetachHint => 'Mantenga pulsado un repartidor para quitarlo.';

  @override
  String offiDetachTitle(String name) {
    return '¿Quitar a $name?';
  }

  @override
  String get offiDetachBody => 'Ya no verá sus carreras en primer lugar.';

  @override
  String get offiDetach => 'Quitar';

  @override
  String offiCourierInviteText(String pharmacy) {
    return 'Reparte para $pharmacy con Honam: instala Pokou y hazte repartidor';
  }

  @override
  String offiChatSubtitle(String patient) {
    return 'Repartidor verificado · carrera de $patient';
  }

  @override
  String offiChatNotice(String patient) {
    return 'Conversación entre la farmacia y el repartidor, vinculada a la carrera de $patient. El paciente no la ve. Los números siguen ocultos.';
  }

  @override
  String get offiQuickReady => 'El paquete está listo';

  @override
  String get offiQuickWhere => '¿Dónde está?';

  @override
  String get offiQuickThanks => 'Gracias';

  @override
  String offiWriteTo(String courier) {
    return 'Escribir a $courier…';
  }

  @override
  String get offiSend => 'Enviar';

  @override
  String get offiDefectTitle => 'Notificar una incidencia';

  @override
  String offiCourseOf(String courier, String date) {
    return 'Carrera de $courier · $date';
  }

  @override
  String get offiWhatHappened => '¿Qué ha pasado?';

  @override
  String get offiDefectNoShow => 'El repartidor nunca llegó';

  @override
  String get offiDefectLate => 'Retraso importante, sin avisar';

  @override
  String get offiDefectDamaged => 'Paquete abierto o dañado';

  @override
  String get offiDefectOriginal => 'Original de la receta no devuelto';

  @override
  String get offiDefectBehaviour => 'Comportamiento inapropiado';

  @override
  String get offiDetails => 'Detalles';

  @override
  String offiDefectNoteOngoing(String courier) {
    return 'La incidencia se le cuenta a $courier y el pedido vuelve a «listo» para otro repartidor. A la 3.ª incidencia, la cuenta de repartidor se suspende.';
  }

  @override
  String offiDefectNoteDelivered(String courier) {
    return 'La incidencia se le cuenta a $courier. A la 3.ª incidencia, la cuenta de repartidor se suspende.';
  }

  @override
  String get offiSendReport => 'Enviar el aviso';

  @override
  String get offiDefaultSent => 'Aviso enviado';

  @override
  String get offiHistoryTitle => 'Historial';

  @override
  String get offiPreviousMonth => 'Mes anterior';

  @override
  String get offiNextMonth => 'Mes siguiente';

  @override
  String get offiStatDelivered => 'Entregados';

  @override
  String get offiStatCollected => 'Cobrado';

  @override
  String get offiStatCollectedHint => 'medicamentos y carreras';

  @override
  String get offiStatCancelled => 'Cancelados';

  @override
  String get offiFilterAll => 'Todos';

  @override
  String get offiFilterDelivered => 'Entregados';

  @override
  String get offiFilterCancelled => 'Cancelados';

  @override
  String get offiHistoryEmpty => 'Nada este mes';

  @override
  String get offiHistoryEmptyBody =>
      'Los pedidos entregados, rechazados o cancelados se muestran aquí.';

  @override
  String offiDeliveredAtShort(String time) {
    return 'entregado a las $time';
  }

  @override
  String get offiExportMonth => 'Exportar el mes en CSV';

  @override
  String get offiCsvDate => 'Fecha';

  @override
  String get offiCsvOrder => 'Pedido';

  @override
  String get offiCsvPatient => 'Paciente';

  @override
  String get offiCsvStatus => 'Estado';

  @override
  String get offiCsvMedicines => 'Medicamentos (FCFA)';

  @override
  String get offiCsvCourse => 'Carrera (FCFA)';

  @override
  String get offiCsvTotal => 'Cobrado (FCFA)';

  @override
  String get offiCsvRefunded => 'Reembolsado (FCFA)';

  @override
  String get offiCsvCourier => 'Repartidor';

  @override
  String get offiSubscriptionTitle => 'Suscripción';

  @override
  String get offiPlanWetri => 'Wétri HONAM';

  @override
  String get offiPlanEpe => 'ÉPÉ HONAM';

  @override
  String get offiActive => 'Activo';

  @override
  String offiPerMonthHt(String amount) {
    return '$amount sin IVA al mes';
  }

  @override
  String offiTtcWithVat(String amount, int vat) {
    return 'Es decir, $amount con IVA del $vat %';
  }

  @override
  String offiNextPayment(String date) {
    return 'Próximo pago el $date';
  }

  @override
  String get offiRenewNow => 'Renovar ahora';

  @override
  String get offiChoose => 'Elegir este plan';

  @override
  String get offiPaidByCashPay => 'Pago en pokou.app: mobile money o tarjeta';

  @override
  String offiFreeMonths(int months) {
    return '$months meses gratis';
  }

  @override
  String offiEpePitch(String price, String instead, String ttc) {
    return '$price sin IVA al año en lugar de $instead, es decir, $ttc con IVA';
  }

  @override
  String get offiSwitchToYearly => 'Pasar al plan anual';

  @override
  String get offiCreditTitle => 'Crédito de pedidos';

  @override
  String get offiCreditSubtitle => '100 FCFA por pedido pagado';

  @override
  String get offiCreditBalance => 'Crédito';

  @override
  String offiOrdersLeft(int count) {
    return 'Es decir, $count pedidos pagados';
  }

  @override
  String get offiCreditLow => 'Crédito casi agotado';

  @override
  String offiBuyCredit(String ht, String ttc) {
    return 'Comprar $ht sin IVA · $ttc con IVA';
  }

  @override
  String get offiPricesHt =>
      'Precios sin impuestos, IVA del país aparte. No se concede nada antes de confirmar el pago.';

  @override
  String get offiPaymentPending =>
      'Pago en curso: la suscripción o el crédito aparecerá en cuanto se confirme.';

  @override
  String get offiAccountTitle => 'Cuenta';

  @override
  String get offiOpeningHours => 'Horario';

  @override
  String get offiCounterPhone => 'Teléfono del mostrador';

  @override
  String get offiReceivingWallet => 'Cuenta Mobile Money de recepción';

  @override
  String get offiWalletVerified => 'verificado';

  @override
  String get offiWalletPending => 'verificación pendiente';

  @override
  String offiAttachedCount(int count) {
    return '$count vinculado(s)';
  }

  @override
  String get offiOnDuty => 'Farmacia de guardia';

  @override
  String get offiOnDutyHint =>
      'Los pacientes ven la mención «De guardia» en el directorio.';

  @override
  String get offiTeamNote =>
      'Para cambiar de dirección, de horario o de cuenta Mobile Money, o para añadir a un colaborador, escriba al soporte de Pokou.';

  @override
  String get courierTransportMoto => 'moto';

  @override
  String get courierTransportBike => 'bici';

  @override
  String get courierTransportWalk => 'a pie';

  @override
  String get honamPAddAddress => 'Añadir la dirección de entrega';

  @override
  String get honamPAmountToSend => 'Importe a enviar';

  @override
  String honamPArrivesAround(String name, String time) {
    return '$name llega hacia las $time';
  }

  @override
  String honamPArrivesIn(String name, int minutes) {
    return '$name llega en $minutes min';
  }

  @override
  String honamPAtKm(String km) {
    return 'a $km km';
  }

  @override
  String honamPCallRelayed(String name) {
    return 'Llamar a $name a través de Pokou, número oculto';
  }

  @override
  String honamPCancelAllBody(String amount) {
    return 'No se entrega nada. La farmacia te reembolsa $amount.';
  }

  @override
  String honamPCheckRecipient(String pharmacy) {
    return 'Comprueba que tu operador muestra «$pharmacy» antes de validar. Se aplican las comisiones del operador.';
  }

  @override
  String get honamPCodeLater =>
      'Tu código de entrega aparece cuando el repartidor está en camino. Dáselo solo a él, en el momento en que te entregue el paquete.';

  @override
  String get honamPCopyAmount => 'Copiar el importe';

  @override
  String honamPCurrentLine(String pharmacy, String amount) {
    return '$pharmacy · $amount, carrera incluida';
  }

  @override
  String get honamPCurrentOrder => 'Pedido en curso';

  @override
  String honamPDeliverTo(String address) {
    return 'Entregar en $address';
  }

  @override
  String get honamPDeliveryByHonam => 'Carrera, añadida por Honam';

  @override
  String get honamPDialUssd => 'Marcar el código USSD';

  @override
  String get honamPFollowOrder => 'Seguir mi pedido';

  @override
  String get honamPFollowWithoutMap => 'Seguir sin el mapa';

  @override
  String get honamPGeneric => 'Genérico';

  @override
  String honamPGenericOffered(String names) {
    return 'Se te propone un genérico para: $names. ¿Alguna pregunta? Escribe a la farmacia antes de pagar.';
  }

  @override
  String honamPGiveCodeOnly(String name) {
    return 'Dáselo solo a $name, cuando te entregue el paquete.';
  }

  @override
  String honamPGoingToPharmacy(String name) {
    return '$name va a recoger tu pedido a la farmacia';
  }

  @override
  String get honamPHome => 'Tu casa';

  @override
  String get honamPInDelivery => 'Pedido en reparto';

  @override
  String get honamPInProgress => 'En curso';

  @override
  String honamPKeepRestBody(String amount) {
    return 'Se entrega el resto de tu pedido. La farmacia te reembolsa $amount.';
  }

  @override
  String honamPLandmark(String landmark) {
    return 'Referencia: $landmark';
  }

  @override
  String get honamPLandmarkHint => 'Portón azul frente al quiosco';

  @override
  String get honamPLandmarkLabel => 'Referencia para el repartidor';

  @override
  String get honamPLater => 'Más tarde';

  @override
  String get honamPLightTracking =>
      'Seguimiento ligero, casi sin datos: el mapa solo se carga si lo pides. Es el modo predeterminado con el ahorro de datos.';

  @override
  String get honamPMessageHint => 'Entregar antes de las 13 h, gracias';

  @override
  String get honamPMessageToPharmacy => 'Mensaje para la farmacia';

  @override
  String honamPMissingLead(String pharmacy, String reason) {
    return '$pharmacy ya no tiene este producto: $reason. ¿Qué prefieres?';
  }

  @override
  String get honamPMissingNoAnswer =>
      'Si no respondes en 15 minutos, se cancela y se reembolsa todo.';

  @override
  String get honamPMore => 'Más opciones';

  @override
  String get honamPMyOrder => 'Mi pedido';

  @override
  String honamPNothingPaid(String pharmacy) {
    return '$pharmacy · no se ha pagado nada';
  }

  @override
  String get honamPOnItsWallet => 'En su aplicación Mobile Money';

  @override
  String honamPOrderOf(String pharmacy) {
    return 'Pedido de $pharmacy';
  }

  @override
  String honamPPaidOrderOf(String pharmacy) {
    return '$pharmacy · pedido pagado';
  }

  @override
  String get honamPPast => 'Anteriores';

  @override
  String get honamPPastQuestion =>
      '¿Una pregunta sobre un pedido anterior? Ábrelo: la conversación con la farmacia sigue ahí.';

  @override
  String honamPPayAmount(String amount) {
    return 'Pagar $amount';
  }

  @override
  String get honamPPayDirectly =>
      'Pagas a la farmacia directamente desde tu cuenta Mobile Money. Pokou no toca el dinero y no se queda nada de los medicamentos.';

  @override
  String get honamPPayTitle => 'Pagar a la farmacia';

  @override
  String honamPPharmacyHonam(String pharmacy) {
    return '$pharmacy · Honam';
  }

  @override
  String get honamPPhotoAdded => 'Foto añadida';

  @override
  String get honamPPhotoHelp =>
      'Toda la página es visible, incluido el nombre del médico.';

  @override
  String get honamPPillCancelled => 'Cancelado';

  @override
  String get honamPPillDelivered => 'Entregado';

  @override
  String get honamPPillExpired => 'Caducado';

  @override
  String get honamPPillOnTheWay => 'En camino';

  @override
  String get honamPPillPreparing => 'En preparación';

  @override
  String get honamPPillRefundPending => 'Reembolso pendiente';

  @override
  String get honamPPillRefunded => 'Reembolsado';

  @override
  String get honamPPillRejected => 'Rechazado';

  @override
  String get honamPPillToPay => 'Presupuesto por pagar';

  @override
  String get honamPPillWaitingQuote => 'Presupuesto pendiente';

  @override
  String get honamPPrescriptionSent => 'Receta enviada';

  @override
  String get honamPPrivacyNotice =>
      'Solo la farmacia elegida ve tu foto. El repartidor no ve ni la receta ni los productos.';

  @override
  String honamPProducts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count productos',
      one: '1 producto',
    );
    return '$_temp0';
  }

  @override
  String honamPQuoteFrom(String pharmacy) {
    return 'Presupuesto de $pharmacy';
  }

  @override
  String get honamPReason => 'Motivo';

  @override
  String honamPReceivedAt(String when) {
    return 'Recibido $when';
  }

  @override
  String honamPRef(String reference) {
    return 'ref. $reference';
  }

  @override
  String honamPReferenceHelp(String operator) {
    return 'En el SMS de confirmación de $operator';
  }

  @override
  String honamPRefundDone(String amount) {
    return 'Reembolso de $amount recibido.';
  }

  @override
  String honamPRefundToPayer(String wallet) {
    return 'El reembolso llega en menos de 2 h, únicamente al número que pagó: $wallet.';
  }

  @override
  String get honamPRefuseQuote => 'Rechazar el presupuesto';

  @override
  String get honamPRefusedTitle => 'Receta rechazada';

  @override
  String get honamPRetake => 'Repetir';

  @override
  String get honamPSamePhoto =>
      'Se envía la misma foto: no tienes que repetir nada.';

  @override
  String get honamPSeeQuoteAndPay => 'Ver el presupuesto y pagar';

  @override
  String get honamPSendElsewhere => 'Enviar a otra farmacia';

  @override
  String honamPSendTo(String pharmacy) {
    return 'Enviar a $pharmacy';
  }

  @override
  String honamPSentAt(String pharmacy, String when) {
    return '$pharmacy · enviada $when';
  }

  @override
  String get honamPShowMap => 'Mostrar el mapa';

  @override
  String get honamPStepDelivered => 'Entregado';

  @override
  String get honamPStepOnTheWay => 'En camino';

  @override
  String get honamPStepPaid => 'Pagado';

  @override
  String get honamPStepPaymentReceived => 'La farmacia ha recibido tu pago';

  @override
  String get honamPStepPaymentSignaled => 'Pago indicado';

  @override
  String get honamPStepPharmacyChecks => 'La farmacia comprueba la recepción';

  @override
  String get honamPStepPreparing => 'Preparación y salida del repartidor';

  @override
  String get honamPStepPreparingBody => 'Sigues la entrega y recibes tu código';

  @override
  String get honamPStepQuote => 'Presupuesto';

  @override
  String get honamPStepSent => 'Enviada';

  @override
  String honamPToPharmacy(String pharmacy) {
    return 'A $pharmacy';
  }

  @override
  String honamPTodayAt(String time) {
    return 'hoy, $time';
  }

  @override
  String honamPTomorrowAt(String time) {
    return 'mañana, $time';
  }

  @override
  String get honamPTotalToPay => 'Total a pagar';

  @override
  String honamPUpdatedSecondsAgo(int seconds) {
    return 'actualizado hace $seconds s';
  }

  @override
  String honamPValidUntil(String when) {
    return 'válido hasta $when';
  }

  @override
  String get honamPValidateChoice => 'Confirmar mi elección';

  @override
  String get honamPVerifiedCourier => 'Repartidor verificado';

  @override
  String honamPWaitingQuoteBody(String pharmacy) {
    return '$pharmacy lee tu receta y prepara el presupuesto. Recibirás una notificación en cuanto llegue.';
  }

  @override
  String get honamPWriteToPharmacy => 'Escribir a la farmacia';

  @override
  String honamPYesterdayAt(String time) {
    return 'ayer, $time';
  }

  @override
  String get courierAccept => 'Aceptar';

  @override
  String get courierAcceptConditions => 'Acepto las condiciones de repartidor';

  @override
  String get courierAccident => 'Accidente o avería';

  @override
  String get courierAccidentBody =>
      'Se avisa a la farmacia y la carrera se reasigna';

  @override
  String get courierAddZone => 'Añadir un barrio';

  @override
  String get courierAddressNotFound => 'Dirección no encontrada';

  @override
  String courierAddressNotFoundBody(String name) {
    return 'Se avisa a $name, que puede guiarte por mensaje';
  }

  @override
  String courierAfterHandover(String pharmacy, String amount) {
    return 'Tras la entrega: la carrera se descuenta de tu prueba o de tu pack, y $pharmacy te paga $amount en tu cuenta Mobile Money. Confirmas la recepción en el modo repartidor.';
  }

  @override
  String get courierAfternoon => 'Tarde';

  @override
  String get courierAlreadyValidated => 'Ya validado';

  @override
  String get courierAnswerIn30 => 'Responde en 30 segundos';

  @override
  String get courierApplicationOpen30 =>
      'Tu candidatura sigue abierta 30 días.';

  @override
  String courierAskCode(String name) {
    return 'Pide el código a $name: aparece en su aplicación. Introdúcelo cuando le entregues el paquete.';
  }

  @override
  String courierAtTheLatest(String when) {
    return 'Como muy tarde $when';
  }

  @override
  String get courierAvailable => 'Disponible';

  @override
  String get courierAvailableBody =>
      'Las carreras te llegan, incluso mientras chateas';

  @override
  String get courierAwaitingPayment =>
      'Entregado · pago de la farmacia pendiente';

  @override
  String get courierBack => 'el reverso';

  @override
  String get courierBackToPokou => 'Volver a Pokou';

  @override
  String get courierBackWhereYouWere =>
      'Estabas en otra sección: vuelves a ella después de responder.';

  @override
  String get courierBecome => 'Me uno a Win Pokou';

  @override
  String courierBefore(String when) {
    return 'antes de $when';
  }

  @override
  String get courierBirthDate => 'Fecha de nacimiento';

  @override
  String courierCallAgain(String name) {
    return 'Volver a llamar a $name, número oculto';
  }

  @override
  String courierCallPatient(String name) {
    return 'Llamar a $name';
  }

  @override
  String get courierCallRelayed => 'Llamada a través de Pokou, número oculto';

  @override
  String get courierChooseDate => 'Elegir la fecha';

  @override
  String courierChoosePack(String pack) {
    return 'Elegir $pack';
  }

  @override
  String get courierChooseYourPack => 'Elige tu pack para seguir repartiendo';

  @override
  String get courierCodeRefused => 'El código es rechazado';

  @override
  String courierCodeRefusedBody(String name) {
    return 'Comprueba las cifras con $name y vuelve a intentarlo';
  }

  @override
  String get courierContactSupport => 'Contactar con el soporte';

  @override
  String get courierContest => 'Impugnación';

  @override
  String get courierContestDefault => 'Impugnar esta incidencia';

  @override
  String get courierContestHint => 'Lo que pasó, en pocas palabras';

  @override
  String get courierContestHow =>
      'Si impugnas, el soporte compara la hora de recogida, tu ubicación durante la carrera y las llamadas hechas a través de Pokou.';

  @override
  String get courierContestSent => 'Impugnación enviada al soporte';

  @override
  String get courierContinue => 'Continuar';

  @override
  String get courierCopyLink => 'Copiar mi enlace';

  @override
  String get courierCouldNotVerify =>
      'El soporte no ha podido verificar tu identidad.';

  @override
  String courierCountOf(int count, int total) {
    return '$count de $total';
  }

  @override
  String courierDefaultLead(String pharmacy, String when) {
    return '$pharmacy ha notificado una incidencia en la carrera del $when.';
  }

  @override
  String get courierDefaultTitle => 'Incidencia notificada';

  @override
  String get courierDefaults => 'Incidencias';

  @override
  String get courierDefaultsInProgress => 'Incidencias vigentes';

  @override
  String get courierDelivered =>
      'Paquete entregado: la carrera queda validada.';

  @override
  String get courierDelivery => 'Entrega';

  @override
  String courierDeliveryAt(String address) {
    return 'Entrega: $address';
  }

  @override
  String courierDeliveryTo(String name) {
    return 'Entrega a $name';
  }

  @override
  String get courierDocCni => 'CNI';

  @override
  String get courierDocPassport => 'Pasaporte';

  @override
  String get courierDocVoter => 'Tarjeta de elector';

  @override
  String get courierDone => 'Terminado';

  @override
  String courierEarned(String amount) {
    return '$amount ganados';
  }

  @override
  String courierEarningsNote(String wallet) {
    return 'Cada farmacia te paga la carrera en tu cuenta Mobile Money $wallet. Un pago atrasado se notifica desde la carrera.';
  }

  @override
  String get courierEarningsTitle => 'Mis carreras y ganancias';

  @override
  String get courierEnterCode => 'Introducir el código';

  @override
  String get courierEvening => 'Noche';

  @override
  String get courierFirstDeliveryDone => 'Primera entrega hecha';

  @override
  String get courierFiveAttempts =>
      '5 intentos como máximo. Cada intento queda registrado.';

  @override
  String get courierFree => 'Gratis';

  @override
  String get courierFri => 'Vie.';

  @override
  String get courierFriendActive => 'Repartidor activo';

  @override
  String get courierFriendApplying => 'Inscripción en curso';

  @override
  String get courierFriendDeclined => 'No seleccionado';

  @override
  String courierFriendMessage(String code) {
    return '¡Hola! Reparto para Honam con Pokou: cobro por cada carrera, cerca de casa, cuando quiero. Únete con mi código $code.';
  }

  @override
  String get courierFriendNotice =>
      'Recibes carreras gratis cuando tu amigo termina su primera entrega. La invitación está reservada a mayores de 18 años, en una ciudad donde Honam esté abierto.';

  @override
  String courierFromPerMonth(String amount) {
    return '$amount al mes';
  }

  @override
  String get courierFront => 'el anverso';

  @override
  String get courierGains => 'Ganancias';

  @override
  String courierGiftNotice(int count) {
    return 'Recibes $count carreras gratis cuando tu referido termina su primera entrega.';
  }

  @override
  String get courierGoOffline => 'Ponerme no disponible';

  @override
  String get courierGoOnline => 'Ponerme disponible';

  @override
  String get courierGoToMode => 'Pasar al modo repartidor';

  @override
  String get courierHandoverCode => 'Código de entrega';

  @override
  String get courierHonamOpen => 'Honam abierto';

  @override
  String get courierHowDoYouDeliver => '¿Cómo repartes?';

  @override
  String get courierHowMuch => '¿Cuánto puedo ganar?';

  @override
  String courierHt(String amount) {
    return '$amount sin IVA';
  }

  @override
  String get courierIdDocument => 'Documento de identidad';

  @override
  String get courierIdNameNotice =>
      'El nombre de tu documento debe ser el del titular de tu cuenta Mobile Money.';

  @override
  String get courierIdPrivacy =>
      'Tu documento solo sirve para verificar tu identidad. Se cifra y se elimina 30 días después de la decisión.';

  @override
  String courierInviteMessage(String code, String link) {
    return 'Reparte para Honam conmigo: cobras por cada carrera, cerca de casa. Mi código: $code — $link';
  }

  @override
  String courierInviteSubtitle(int count) {
    return '$count carreras gratis tras su primera entrega';
  }

  @override
  String get courierInviteTitle => 'Invita a un repartidor';

  @override
  String courierInvitedBy(String name) {
    return 'Invitado por $name';
  }

  @override
  String courierInviterCodeApplied(String code) {
    return 'Repartidor verificado · código $code aplicado';
  }

  @override
  String courierInviterGets(String name, int count) {
    return '$name te ha recomendado: recibe $count carreras gratis cuando termines tu primera entrega.';
  }

  @override
  String get courierItemBack => 'Reverso del documento ilegible';

  @override
  String get courierItemFront => 'Anverso del documento ilegible';

  @override
  String get courierItemSelfie => 'Selfie';

  @override
  String get courierItemWallet => 'Cuenta Mobile Money';

  @override
  String get courierItinerary => 'Ruta';

  @override
  String courierKmAfterPickup(String km) {
    return '$km km tras la recogida';
  }

  @override
  String courierKmFromYou(String km) {
    return 'a $km km de ti';
  }

  @override
  String get courierLaunchCaption =>
      '5 trayectos gratis y 2 meses de adhesión regalados: solo pagas tu paquete';

  @override
  String get courierLaunchLine => 'Si Honam acaba de abrir en tu ciudad';

  @override
  String get courierLetGo => 'Dejar pasar esta carrera';

  @override
  String courierMembershipAndPack(String pack) {
    return 'Adhesión y paquete $pack';
  }

  @override
  String courierMembershipAndPackOf(String month) {
    return 'Membresía y pack de $month';
  }

  @override
  String courierMembershipAndPackTtc(String amount) {
    return 'Membresía y pack: $amount con IVA al mes';
  }

  @override
  String get courierMembershipFirst =>
      'Primero se paga la membresía; luego se elige el pack, en la misma pantalla.';

  @override
  String get courierMembershipLine => 'Membresía Win Pokou';

  @override
  String courierMinutesOf(int minutes, int total) {
    return '$minutes min de $total';
  }

  @override
  String get courierMon => 'Lun.';

  @override
  String get courierMonthEarnings => 'Ganancias del mes';

  @override
  String get courierMoreRides => 'Carreras extra este mes';

  @override
  String get courierMorning => 'Mañana';

  @override
  String get courierNeedAge => '18 años o más, un documento de identidad';

  @override
  String get courierNeedPhone => 'Un smartphone y una cuenta Mobile Money';

  @override
  String get courierNeedVehicle =>
      'El carnet A para la moto, B para el coche; si no, una bicicleta o tus pies para los trayectos cercanos';

  @override
  String get courierNetForYou => 'Neto para ti';

  @override
  String get courierNewRide => 'Nueva carrera';

  @override
  String get courierNewRideMode => 'Nueva carrera · modo repartidor';

  @override
  String get courierNewRideNearby => 'Nueva carrera cerca de ti';

  @override
  String courierNoAnswer(String name) {
    return '$name no responde';
  }

  @override
  String get courierNoAnswerBody =>
      'Pokou le llama y le avisa. Espera 10 minutos en el sitio.';

  @override
  String courierNoAnswerReturn(String pharmacy) {
    return 'Si no hay respuesta en 10 min, devuelves el paquete cerrado a $pharmacy. No cuenta como incidencia para ti.';
  }

  @override
  String get courierNoReferrals => 'Nadie todavía: comparte tu enlace.';

  @override
  String get courierNoon => 'Mediodía';

  @override
  String get courierNotNow => 'Ahora no';

  @override
  String courierNotYetBody(String city) {
    return 'Ninguna farmacia de $city se ha unido aún a Honam: no habría carreras para ti. Te avisaremos en cuanto lleguen.';
  }

  @override
  String courierNotYetIn(String city) {
    return 'Honam aún no está en $city';
  }

  @override
  String get courierNotifyMe => 'Avisarme';

  @override
  String courierOfferCityOpen(String city) {
    return '$city · Honam está abierto';
  }

  @override
  String get courierOfferTitle => 'Únete a Win Pokou';

  @override
  String get courierOriginalToReturn => 'Original por devolver';

  @override
  String courierPackDifference(String from, String to) {
    return 'Diferencia $from → $to';
  }

  @override
  String courierPackExhausted(String pack) {
    return 'Tu pack $pack está agotado';
  }

  @override
  String courierPackExhaustedBody(String amount, String pack) {
    return 'Esta carrera te aporta $amount. Pasa a $pack pagando solo la diferencia y acéptala.';
  }

  @override
  String get courierPackExhaustedNoNext =>
      'Tienes el pack más grande: espera al mes que viene o deja pasar esta carrera.';

  @override
  String get courierPackForYou => 'El pack que te conviene';

  @override
  String courierPackLeft(String pack, int left, int total) {
    return '$pack: quedan $left carreras de $total';
  }

  @override
  String courierPackLine(String pack) {
    return 'Pack $pack';
  }

  @override
  String courierPackRides(String pack, int count) {
    return '$pack · $count carreras';
  }

  @override
  String get courierPaid => 'Pagada';

  @override
  String get courierPaidByPharmacy =>
      'abonados por la farmacia en tu cuenta Mobile Money, cuando quieras, cerca de casa';

  @override
  String get courierPaidByPharmacyShort =>
      'pagados por la farmacia en tu cuenta Mobile Money';

  @override
  String get courierPaidOnYourWallet =>
      'Pagada por la farmacia en tu cuenta Mobile Money.';

  @override
  String courierPaidRides(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count carreras pagadas',
      one: '1 carrera pagada',
      zero: 'ninguna carrera pagada',
    );
    return '$_temp0';
  }

  @override
  String courierPayByCashPay(String amount) {
    return 'Pagar $amount';
  }

  @override
  String get courierPending => 'Pendiente';

  @override
  String courierPeopleWaiting(String city) {
    return 'personas esperan Honam en $city, repartidores y pacientes';
  }

  @override
  String courierPerRide(String amount) {
    return '$amount por carrera';
  }

  @override
  String get courierPharmacyWrote => 'Lo que escribió la farmacia';

  @override
  String courierPickedUpAt(String when) {
    return 'Paquete recogido $when';
  }

  @override
  String courierPickupAt(String pharmacy) {
    return 'Recogida: $pharmacy';
  }

  @override
  String courierPlusRides(int count) {
    return '+$count carreras';
  }

  @override
  String courierPositionShared(String name) {
    return 'Tu ubicación se comparte con $name y la farmacia hasta la entrega.';
  }

  @override
  String get courierProblem => '¿Algún problema?';

  @override
  String get courierProblemDuringRide => '¿Algún problema durante la carrera?';

  @override
  String get courierProposeToFriend => 'Proponer a un amigo';

  @override
  String courierProposedFirst(String pharmacy) {
    return 'Propuesta primero a ti: $pharmacy te ha invitado';
  }

  @override
  String get courierQueenUnlocked =>
      'Desbloqueado: ninguna incidencia el mes pasado';

  @override
  String courierQuestionOf(int index, int total) {
    return 'Pregunta $index de $total';
  }

  @override
  String get courierQuiz1 =>
      'El paciente quiere pagarte la carrera en efectivo. ¿Qué haces?';

  @override
  String get courierQuiz1Right => 'Me niego: me paga la farmacia';

  @override
  String get courierQuiz1Wrong => 'Acepto, es más sencillo';

  @override
  String get courierQuiz2 =>
      'El paciente te pide que abras el paquete. ¿Qué haces?';

  @override
  String get courierQuiz2Right =>
      'El paquete sigue cerrado: lo abre después de la entrega';

  @override
  String get courierQuiz2Wrong => 'Lo abro delante de él';

  @override
  String get courierQuiz3 => 'El paciente no encuentra su código. ¿Qué haces?';

  @override
  String get courierQuiz3Right =>
      'No entrego nada sin el código: lo encuentra en su aplicación';

  @override
  String get courierQuiz3Wrong => 'Entrego el paquete de todos modos';

  @override
  String get courierQuizPassed =>
      'Cuestionario superado: conoces las reglas de oro.';

  @override
  String get courierQuizRetry =>
      'No es la respuesta correcta: vuelve a leer las reglas e inténtalo de nuevo.';

  @override
  String get courierRecommended => 'Recomendado';

  @override
  String get courierReminder =>
      'Recuerda: el paquete sigue cerrado, no cobras nada al paciente, y es el paciente quien te da el código de entrega.';

  @override
  String get courierRequestReview => 'Pedir una revisión';

  @override
  String get courierResendCode => 'Reenviar el código';

  @override
  String courierRetake(String item) {
    return 'Repetir: $item';
  }

  @override
  String get courierReturnParcel => 'Devolver el paquete a la farmacia';

  @override
  String get courierReviewNotice =>
      'Puedes pedir una revisión al soporte. Mientras tanto, tus conversaciones, Kory y tus pedidos Honam siguen accesibles.';

  @override
  String get courierReviewRequested => 'Revisión solicitada';

  @override
  String get courierRides => 'Carreras';

  @override
  String courierRidesAndDefaults(int rides, int defaults) {
    return '$rides carreras entregadas · $defaults incidencia(s)';
  }

  @override
  String courierRidesLeftOf(int left, int total) {
    return 'Quedan $left carreras de $total';
  }

  @override
  String courierRidesPerMonth(int count) {
    return '$count carreras al mes';
  }

  @override
  String get courierRule1 => 'El paquete sigue cerrado';

  @override
  String get courierRule1Body => 'No ves ni la receta ni los productos.';

  @override
  String get courierRule2 => 'No cobras nada al paciente';

  @override
  String get courierRule2Body =>
      'La farmacia te paga la carrera en tu cuenta Mobile Money.';

  @override
  String get courierRule3 => 'El código lo da el paciente';

  @override
  String get courierRule3Body =>
      'Aparece en su aplicación, en el momento de la entrega.';

  @override
  String get courierRule4 => '3 incidencias, cuenta suspendida';

  @override
  String get courierRule4Body => 'Con posibilidad de recurso ante el soporte.';

  @override
  String get courierRulesAccepted => 'Reglas de oro aceptadas';

  @override
  String get courierSat => 'Sáb.';

  @override
  String get courierSeeAllPacks => 'Ver todos los packs';

  @override
  String get courierSeeDefault => 'Ver la incidencia';

  @override
  String get courierSelfieDone => 'Selfie hecho';

  @override
  String get courierSendCode => 'Recibir el código por SMS';

  @override
  String get courierSendInvite => 'Enviar la invitación';

  @override
  String get courierSentBody =>
      'El soporte verifica tu identidad en menos de 48 h. Recibirás una notificación en cuanto se active tu modo repartidor.';

  @override
  String get courierSentStep1 => 'Inscripción enviada';

  @override
  String get courierSentStep2 => 'Verificación de la identidad';

  @override
  String get courierSentStep3 => 'Modo repartidor activado';

  @override
  String get courierSentStep3Body => 'Te pones «Disponible» cuando quieras';

  @override
  String get courierShareLink => 'Compartir mi enlace';

  @override
  String courierShoot(String side) {
    return 'Fotografiar $side';
  }

  @override
  String courierShotDone(String side) {
    return '$side · hecha';
  }

  @override
  String get courierShowOrShare => 'Para mostrar, o para compartir como enlace';

  @override
  String get courierSkip => 'Omitir';

  @override
  String get courierSlots => 'Franjas horarias';

  @override
  String get courierSmsCode => 'Código recibido por SMS';

  @override
  String get courierStepBefore => 'Antes de empezar';

  @override
  String get courierStepIdentity => 'Tu identidad';

  @override
  String courierStepOf(int step, int total) {
    return 'Unirme a Win Pokou · paso $step de $total';
  }

  @override
  String get courierStepRules => 'Las reglas de oro';

  @override
  String get courierStepSent => 'Candidatura enviada';

  @override
  String get courierStepWallet => 'Dónde recibir tus ganancias';

  @override
  String get courierStepZones => 'Tus zonas y tus franjas horarias';

  @override
  String get courierSun => 'Dom.';

  @override
  String courierSuspendedLead(int count) {
    return 'Has recibido $count incidencias confirmadas. Ya no recibes carreras.';
  }

  @override
  String get courierSuspendedTitle => 'Cuenta de repartidor suspendida';

  @override
  String get courierSuspensionScope =>
      'La suspensión solo afecta al modo repartidor, no a tu cuenta Pokou.';

  @override
  String courierSwitchTo(String pack, String amount) {
    return 'Pasar a $pack · $amount';
  }

  @override
  String get courierTakeSelfie => 'Hacerse un selfie';

  @override
  String get courierThePatient => 'el paciente';

  @override
  String get courierThenWinPokou => 'Después, la adhesión Win Pokou';

  @override
  String get courierThenWinPokouCaption => 'Más un pack de carreras, a elegir';

  @override
  String get courierThirdDefault =>
      'A la 3.ª incidencia confirmada, tu cuenta de repartidor se suspende.';

  @override
  String get courierThisMonth => 'Este mes con Pokou';

  @override
  String get courierThu => 'Jue.';

  @override
  String get courierToComplete => 'Candidatura por completar';

  @override
  String get courierToPay => 'Por pagar';

  @override
  String get courierToRedo => 'Por repetir';

  @override
  String get courierTooYoung =>
      'El modo repartidor no está disponible para menores de 18 años.';

  @override
  String get courierTransportBikeTitle => 'Bici';

  @override
  String get courierTransportMotoTitle => 'Moto';

  @override
  String get courierTransportNote =>
      'Las carreras propuestas tienen en cuenta tu medio de transporte. El modo repartidor no está disponible para menores de 18 años.';

  @override
  String get courierTransportWalkTitle => 'A pie';

  @override
  String get courierTrial => 'Prueba';

  @override
  String get courierTrialCaption => 'Desde la validación, durante un mes';

  @override
  String get courierTrialEndTitle => 'Tu prueba ha terminado';

  @override
  String courierTrialLeft(int left, int total) {
    return 'Prueba: quedan $left carreras de $total';
  }

  @override
  String courierTrialLeftAfter(int count) {
    return 'Te quedarán $count carreras de prueba.';
  }

  @override
  String courierTrialOffered(int count) {
    return '$count carreras de prueba gratis';
  }

  @override
  String get courierTrialOfferedBody =>
      'Sin membresía ni pack, durante un mes. Tus primeras carreras corresponden a pedidos de menos de 15 000 FCFA.';

  @override
  String courierTrialRides(int count) {
    return '$count carreras gratis';
  }

  @override
  String courierTrialWaiting(int count) {
    return 'En cuanto se active, te esperan $count carreras de prueba, sin membresía ni pack.';
  }

  @override
  String courierTtc(String amount) {
    return '$amount con IVA';
  }

  @override
  String get courierTue => 'Mar.';

  @override
  String get courierUnavailable => 'No disponible';

  @override
  String get courierUnavailableBody =>
      'No recibes carreras. Ponte «Disponible» cuando quieras repartir.';

  @override
  String get courierUnderstood => 'Entendido';

  @override
  String courierUntil(String when) {
    return 'hasta el $when';
  }

  @override
  String courierUpToKm(String km) {
    return 'hasta $km km';
  }

  @override
  String get courierValidateHandover => 'Validar la entrega';

  @override
  String get courierWaitingOnSite => 'Espera en el sitio';

  @override
  String get courierWaitlistHelps =>
      'Estas inscripciones ayudan a Pokou a elegir las próximas ciudades.';

  @override
  String get courierWaitlistJoined => 'Te avisaremos';

  @override
  String get courierWallet => 'Cuenta Mobile Money';

  @override
  String courierWalletLabel(String wallet) {
    return 'Cuenta Mobile Money $wallet';
  }

  @override
  String get courierWalletNotice =>
      'Las farmacias te pagan directamente en esta cuenta Mobile Money después de cada entrega. Pokou nunca toca ese dinero.';

  @override
  String get courierWalletNumber => 'Número de la cuenta Mobile Money';

  @override
  String get courierWalletVerified => 'Número verificado por SMS.';

  @override
  String get courierWed => 'Mié.';

  @override
  String courierWelcomeBody(String name) {
    return 'Tu identidad está verificada, $name. Tu modo repartidor está activado.';
  }

  @override
  String get courierWelcomeTitle => 'Bienvenido al equipo de repartidores';

  @override
  String get courierWhatItCosts => 'Lo que cuesta';

  @override
  String get courierWhenAvailable => '¿Cuándo sueles estar disponible?';

  @override
  String courierWriteToPatient(String name) {
    return 'Escribir a $name';
  }

  @override
  String get courierYouEarn => 'Ganas';

  @override
  String get courierYouNeed => 'Necesitas';

  @override
  String get courierYourCode => 'Tu código';

  @override
  String courierYourCodeIs(String code) {
    return 'Tu código: $code';
  }

  @override
  String get courierYourMessage => 'Tu mensaje, editable';

  @override
  String get courierYourReferrals => 'Tus referidos';

  @override
  String get courierZones => 'Zonas';

  @override
  String get courierZonesAndSlots => 'Zonas y franjas horarias';

  @override
  String get courierZonesNotice =>
      'Estas opciones sirven para proponerte carreras. Sigues siendo libre: solo cuenta el botón «Disponible».';

  @override
  String get courierZonesTitle => 'Barrios donde repartes';

  @override
  String get courierRideReleased =>
      'La carrera se devuelve a la farmacia, que la reasigna. No cuenta como incidencia.';

  @override
  String get courierParcelReturned =>
      'Paquete por devolver cerrado a la farmacia. No cuenta como incidencia.';

  @override
  String get courierBecomeHonam => 'Unirme a Win Pokou';

  @override
  String get courierOfferSubtitle => 'Cobras por cada carrera, cerca de casa';

  @override
  String get courierLaunchShort => 'Lanzamiento · adhesión regalada';

  @override
  String courierTrialRidesLeftShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Quedan $count carreras de prueba',
      one: 'Queda 1 carrera de prueba',
    );
    return '$_temp0';
  }

  @override
  String get courierBannerTitle => 'Gana desde 1 000 FCFA por carrera';

  @override
  String get courierDiscover => 'Descubrir';

  @override
  String courierAfterDelivery(String who) {
    return 'Entregado por $who. Tú también puedes repartir para Honam cuando quieras.';
  }

  @override
  String get courierLearnMore => 'Saber más';

  @override
  String get courierDontPropose => 'No volver a proponérmelo';

  @override
  String courierByAt(String name, String when) {
    return '$name $when';
  }

  @override
  String get forwardTitle => 'Reenviar a…';

  @override
  String get forwardLimit => 'Hasta 5 conversaciones';

  @override
  String get forwardSearch => 'Buscar';

  @override
  String get forwardRecent => 'Recientes';

  @override
  String get forwardContacts => 'Contactos';

  @override
  String get forwardGroup => 'Grupo';

  @override
  String get forwardNote =>
      'El mensaje lleva la mención «Reenviado». Si se envía más de 5 veces, pasa a «Reenviado muchas veces».';

  @override
  String forwardSendTo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Enviar a $count conversaciones',
      one: 'Enviar a 1 conversación',
      zero: 'Elige hasta 5 conversaciones',
    );
    return '$_temp0';
  }

  @override
  String get forwardMaxReached => '5 conversaciones como máximo.';

  @override
  String forwardDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Reenviado a $count conversaciones.',
      one: 'Reenviado a 1 conversación.',
    );
    return '$_temp0';
  }

  @override
  String forwardPartial(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'No se pudo reenviar a $count conversaciones.',
      one: 'No se pudo reenviar a 1 conversación.',
    );
    return '$_temp0';
  }

  @override
  String get forwardedLabel => 'Reenviado';

  @override
  String get forwardedManyLabel => 'Reenviado muchas veces';

  @override
  String get contactAvailable => 'Disponible';

  @override
  String reportTitle(String name) {
    return 'Denunciar a $name';
  }

  @override
  String get reportGroup => 'Denunciar el grupo';

  @override
  String get reportReasonScam => 'Estafa o petición de dinero';

  @override
  String get reportReasonImpersonation => 'Se hace pasar por otra persona';

  @override
  String get reportReasonSpam => 'Spam o publicidad';

  @override
  String get reportReasonShocking => 'Contenido inapropiado';

  @override
  String get reportReasonOther => 'Otro';

  @override
  String get reportNote =>
      'Tu denuncia llega al soporte de Pokou con el motivo elegido. Los mensajes solo se adjuntan si marcas la casilla de abajo.';

  @override
  String get reportAttachConsent =>
      'Adjuntar los 5 últimos mensajes de esta conversación para ayudar al soporte a verificar (se descifrarán en tu teléfono y se transmitirán al soporte de forma cifrada)';

  @override
  String get reportAlsoBlock => 'Bloquear también este número';

  @override
  String get reportSend => 'Enviar la denuncia';

  @override
  String get reportSent => 'Denuncia enviada. Gracias.';

  @override
  String get reportSentBlocked => 'Denuncia enviada, número bloqueado.';

  @override
  String get reportFailed => 'Denuncia no enviada: revisa tu conexión.';

  @override
  String get blockedTitle => 'Contactos bloqueados';

  @override
  String blockedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count personas',
      one: '1 persona',
      zero: 'Ninguna persona',
    );
    return '$_temp0';
  }

  @override
  String get blockedEmpty => 'No has bloqueado a nadie.';

  @override
  String get blockedInfo =>
      'Una persona bloqueada no puede llamarte ni escribirte. Ya no ve tu foto, tu «Última actividad» ni tus estados. No se le avisa.';

  @override
  String get blockedGroupsNote =>
      'El bloqueo también vale en los grupos en común: ya no recibes sus llamadas de grupo.';

  @override
  String get blockedAdd => 'Bloquear un contacto';

  @override
  String get blockedUnblock => 'Desbloquear';

  @override
  String blockedUnblocked(String name) {
    return '$name está desbloqueado.';
  }

  @override
  String blockedOn(String date) {
    return 'Bloqueado el $date';
  }

  @override
  String blockedOnAfterReport(String date) {
    return 'Bloqueado el $date · tras una denuncia';
  }

  @override
  String get unknownSenderTitle => 'Este número no está en tus contactos';

  @override
  String get unknownSenderBody =>
      'El nombre que aparece lo elige el remitente: no está verificado. Pokou nunca te pedirá tu código secreto ni dinero.';

  @override
  String get unknownSenderSubtitle => 'No está en tus contactos';

  @override
  String get unknownSenderBlock => 'Bloquear';

  @override
  String get unknownSenderReport => 'Denunciar';

  @override
  String get unknownSenderAdd => 'Añadir';

  @override
  String get secretCodeAlertTitle => 'Este mensaje pide un código secreto.';

  @override
  String get secretCodeAlertBody => 'No lo des nunca, ni siquiera a un agente.';

  @override
  String convEditWindow(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Durante $minutes minutos tras el envío',
      one: 'Durante 1 minuto tras el envío',
    );
    return '$_temp0';
  }

  @override
  String get messageInfoTitle => 'Info. del mensaje';

  @override
  String messageInfoSentAt(String time) {
    return 'Enviado $time';
  }

  @override
  String messageInfoDeliveredAt(String time) {
    return 'Entregado $time';
  }

  @override
  String messageInfoReadAt(String time) {
    return 'Leído $time';
  }

  @override
  String get messageInfoSentOnly => 'Enviado';

  @override
  String attachTo(String name) {
    return 'Adjuntar a $name';
  }

  @override
  String get attachGallery => 'Galería';

  @override
  String get attachCamera => 'Cámara';

  @override
  String get attachPoll => 'Encuesta';

  @override
  String get attachKory => 'Colecta Kory';

  @override
  String get attachKoryGroupsOnly => 'La colecta solo se crea en un grupo.';

  @override
  String get chatsMenuDirectChat => 'Conversación a dos';

  @override
  String get chatsMenuGroupChat => 'Grupo';

  @override
  String get chatsPinHint => 'Tres conversaciones fijadas como máximo';

  @override
  String get chatsAddFavorite => 'Añadir a favoritos';

  @override
  String get chatsRemoveFavorite => 'Quitar de favoritos';

  @override
  String get chatsFavoriteHint => 'La encontrarás en el filtro «Favoritos»';

  @override
  String get chatsArchiveHint => 'Sale de la lista sin eliminarse';

  @override
  String get archivedScreenTitle => 'Archivadas';

  @override
  String archivedScreenCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count conversaciones',
      one: '1 conversación',
      zero: 'Ninguna conversación',
    );
    return '$_temp0';
  }

  @override
  String get archivedScreenNote =>
      'Una conversación archivada se queda aquí cuando llega un mensaje. Su contenido y el modo prueba no cambian.';

  @override
  String get archivedScreenHelpTitle => 'Mantén pulsada una conversación';

  @override
  String get archivedScreenUnarchive => 'Desarchivar';

  @override
  String get archivedScreenAddFavorite => 'Añadir a favoritos';

  @override
  String get archivedScreenEmpty => 'Ninguna conversación archivada.';

  @override
  String get callGroupTitle => 'Llamada de grupo';

  @override
  String callParticipants(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count participantes',
      one: '1 participante',
    );
    return '$_temp0';
  }

  @override
  String callSpeaking(String name) {
    return '$name está hablando';
  }

  @override
  String get callPoorNetwork => 'Red débil. La llamada continúa.';

  @override
  String callPoorNetworkVideoPaused(String name) {
    return 'Red débil. El vídeo de $name está en pausa, la llamada continúa en audio.';
  }

  @override
  String get callMinimize => 'Minimizar';

  @override
  String get callFlipShort => 'Girar';

  @override
  String get callVideoShort => 'Vídeo';

  @override
  String get callQuit => 'Salir';

  @override
  String get callHangUpShort => 'Colgar';

  @override
  String get callIncomingAudioTitle => 'Llamada de voz entrante';

  @override
  String get callIncomingVideoTitle => 'Videollamada entrante';

  @override
  String get callIncomingPokouAudio => 'Pokou · llamada de voz';

  @override
  String get callIncomingPokouVideo => 'Pokou · videollamada';

  @override
  String get callReplyWithMessage => 'Responder con un mensaje';

  @override
  String get callReplyCallBack => 'Te llamo luego';

  @override
  String get callReplyCantTalk => 'No puedo hablar';

  @override
  String get callReplyWriteMe => 'Escríbeme';

  @override
  String get callReplyFailed =>
      'Mensaje no enviado: la llamada se ha rechazado.';

  @override
  String get callDecline => 'Rechazar';

  @override
  String get callAccept => 'Aceptar';

  @override
  String get callsSearchHint => 'Buscar un nombre';

  @override
  String get callsIncoming => 'Entrante';

  @override
  String get callsOutgoing => 'Saliente';

  @override
  String get callsGroupAudio => 'Voz en grupo';

  @override
  String get callsGroupVideo => 'Vídeo en grupo';

  @override
  String callsPeople(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count personas',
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
      'Sin conexión. Tus mensajes saldrán en cuanto vuelva la red.';

  @override
  String get groupInfoTitle => 'Info. del grupo';

  @override
  String groupInfoSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Grupo · $count miembros',
      one: 'Grupo · 1 miembro',
    );
    return '$_temp0';
  }

  @override
  String get groupInfoAudio => 'Audio';

  @override
  String get groupInfoVideo => 'Vídeo';

  @override
  String get groupInfoAdd => 'Añadir';

  @override
  String get groupInfoProofOn => 'Modo prueba: activado';

  @override
  String get groupInfoProofOff => 'Modo prueba: desactivado';

  @override
  String get groupInfoProofHint =>
      'Cualquier miembro con la insignia puede activarlo';

  @override
  String get groupInfoProofEnable => 'Activar';

  @override
  String get groupInfoProofDisable => 'Desactivar';

  @override
  String get groupInfoInviteHint =>
      'Revocable en cualquier momento, reservado a los administradores';

  @override
  String groupInfoMessage(String name) {
    return 'Escribir a $name';
  }

  @override
  String get groupSettingsMembers => 'Miembros';

  @override
  String get groupSettingsAdmins => 'Administradores';

  @override
  String get groupSettingsMe => 'tú';

  @override
  String get groupSettingsProof => 'Modo prueba';

  @override
  String get groupSettingsProofOn => 'Activado';

  @override
  String get groupSettingsProofOff => 'Desactivado';

  @override
  String groupKoryOngoing(String title) {
    return 'Colecta en curso · $title';
  }

  @override
  String groupKoryProgress(String collected, String goal) {
    return '$collected de $goal FCFA';
  }

  @override
  String groupKoryCollected(String collected) {
    return '$collected FCFA confirmados';
  }

  @override
  String groupKoryCloses(String date) {
    return 'cierra el $date';
  }

  @override
  String get contactNotifications => 'Notificaciones';

  @override
  String get contactNotificationsOn => 'Activadas';

  @override
  String get contactNotificationsMuted => 'Silenciadas';

  @override
  String get contactInfoTitle => 'Info. del contacto';

  @override
  String get composerWriteHint => 'Escribe un mensaje…';

  @override
  String newChatOnPokouCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count contactos en Pokou',
      one: '1 contacto en Pokou',
      zero: 'Ningún contacto en Pokou',
    );
    return '$_temp0';
  }

  @override
  String get newChatNewGroupHint => 'Reúne a tus allegados en una conversación';

  @override
  String get newChatInviteRow => 'Invitar a Pokou';

  @override
  String get newChatInviteRowHint => 'Compartir un enlace de invitación';

  @override
  String get newChatOnPokouSection => 'Contactos en Pokou';

  @override
  String get mentionPickerTitle => 'Mencionar';

  @override
  String statusReplyCardTitle(String name) {
    return '$name · Estado';
  }

  @override
  String get statusReplyCardMine => 'Tu estado';

  @override
  String get statusReplyUnavailable =>
      'Este estado ha caducado o se ha eliminado.';

  @override
  String statusReplyNotice(String name) {
    return 'Tu respuesta al estado de $name ha llegado aquí, en privado. Los demás contactos no la ven.';
  }

  @override
  String get proofEditNote =>
      'El modo prueba está activo. La versión original de tu mensaje seguirá visible para los dos, con la hora de la modificación.';

  @override
  String get pollKindSingle => 'Encuesta · una sola opción';

  @override
  String get pollKindMultiple => 'Encuesta · varias opciones';

  @override
  String pollVotes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count votos',
      one: '1 voto',
      zero: 'Ningún voto',
    );
    return '$_temp0';
  }

  @override
  String get pollSeeVotes => 'Ver los votos';

  @override
  String get pollVoterUnknown => 'Un miembro';

  @override
  String get searchScopeAll => 'Todo';

  @override
  String get searchScopeChats => 'Conversaciones';

  @override
  String get searchScopeMessages => 'Mensajes';

  @override
  String get searchScopePhotos => 'Fotos';

  @override
  String get searchScopeLinks => 'Enlaces';

  @override
  String get searchChatsSection => 'Conversaciones';

  @override
  String searchMessagesSection(int count) {
    return 'Mensajes · $count';
  }

  @override
  String searchPhotosSection(int count) {
    return 'Fotos · $count';
  }

  @override
  String searchLinksSection(int count) {
    return 'Enlaces · $count';
  }

  @override
  String searchLastMessage(String text) {
    return 'Último mensaje: $text';
  }

  @override
  String get viewerReply => 'Responder';

  @override
  String get viewerForward => 'Reenviar';

  @override
  String get viewerSave => 'Guardar';

  @override
  String get viewerReact => 'Reaccionar';

  @override
  String viewerSubtitle(String place, String when) {
    return '$place · $when';
  }

  @override
  String composerSendTo(String name) {
    return 'Enviar a $name';
  }

  @override
  String get composerCompressedNote =>
      'Fotos comprimidas para ahorrar tus datos.';

  @override
  String groupMembersChosen(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count miembros elegidos',
      one: '1 miembro elegido',
      zero: 'Ningún miembro elegido',
    );
    return '$_temp0';
  }

  @override
  String groupMembersSection(int count) {
    return 'Miembros · $count';
  }

  @override
  String get groupNewAdminsOnly =>
      'Solo los administradores modifican el grupo';

  @override
  String get groupNewAdminsOnlyHint => 'Nombre, foto y descripción';

  @override
  String get groupNewInviteHint => 'Revocable en cualquier momento';

  @override
  String get groupNewFootnote =>
      'Gestionas el grupo y puedes nombrar a otros administradores. Se avisa a cada miembro cuando se le añade.';

  @override
  String get groupNewCreate => 'Crear el grupo';

  @override
  String get groupNoPokouContacts =>
      'Ninguno de tus contactos está aún en Pokou. Invítalos para crear un grupo.';

  @override
  String get groupCreateSettingsFailed =>
      'Grupo creado. No se pudo aplicar la foto o un ajuste: inténtalo de nuevo desde Info. del grupo.';

  @override
  String get newChatNotOnPokou => 'Aún no está en Pokou';

  @override
  String reportGroupNamed(String name) {
    return 'Denunciar «$name»';
  }

  @override
  String get groupLeaveLot1Note =>
      'Al salir del grupo, tus mensajes se quedan con los demás miembros. Se avisa a los administradores.';

  @override
  String get offiChatPatientSubtitle => 'Paciente · conversación del pedido';

  @override
  String offiChatPatientNotice(String patient) {
    return 'Conversación entre la farmacia y $patient. El repartidor no la ve. Los números siguen ocultos.';
  }

  @override
  String offiChatWithPatient(String patient) {
    return 'Escribir a $patient';
  }

  @override
  String offiPatientWriteToCourier(String courier) {
    return 'Escribir a $courier';
  }

  @override
  String get assimeFilters => 'Filtros';

  @override
  String assimeFiltersCount(int count) {
    return 'Filtros · $count';
  }

  @override
  String get assimeFiltersClear => 'Borrar';

  @override
  String get assimeFilterCategory => 'Categoría';

  @override
  String get assimeFilterPrice => 'Precio';

  @override
  String get assimeFilterMin => 'Mínimo';

  @override
  String get assimeFilterMax => 'Máximo';

  @override
  String get assimeFilterCondition => 'Estado';

  @override
  String get assimeConditionNew => 'Nuevo';

  @override
  String get assimeConditionVeryGood => 'Muy buen estado';

  @override
  String get assimeConditionGood => 'Buen estado';

  @override
  String get assimeConditionToRepair => 'Para reparar';

  @override
  String get assimeFilterPublished => 'Publicado';

  @override
  String get assimeFilterPublishedAny => 'Da igual';

  @override
  String assimeFilterPublishedDays(int days) {
    return 'Menos de $days días';
  }

  @override
  String get assimeFilterCertified => 'Solo vendedores certificados';

  @override
  String get assimeFilterCertifiedSub => 'Insignia Pokou certificado o Pro';

  @override
  String get assimeFilterApply => 'Ver los anuncios';

  @override
  String assimeResultsCount(int count) {
    return '$count anuncios';
  }

  @override
  String get assimeSortRecent => 'Más recientes';

  @override
  String get assimeSortPriceAsc => 'Precio ascendente';

  @override
  String get assimeSortPriceDesc => 'Precio descendente';

  @override
  String get assimeReportListing => 'Denunciar el anuncio';

  @override
  String get assimeReportScam => 'Estafa o pago por adelantado';

  @override
  String get assimeReportForbidden => 'Producto prohibido';

  @override
  String get assimeReportForbiddenSub => 'Medicamento, arma, animal protegido…';

  @override
  String get assimeReportCounterfeit => 'Falsificación';

  @override
  String get assimeReportMisleading => 'Anuncio engañoso o ya vendido';

  @override
  String get assimeReportOther => 'Otro';

  @override
  String get assimeReportNote =>
      'No se avisa al vendedor de tu denuncia. Un anuncio denunciado varias veces se oculta a la espera de revisión.';

  @override
  String get assimeReportSend => 'Enviar la denuncia';

  @override
  String get assimeReportSent =>
      'Gracias, tu denuncia se ha transmitido al equipo de Pokou.';

  @override
  String get assimeShareTitle => 'Compartir el anuncio';

  @override
  String get assimeShareChat => 'Una conversación';

  @override
  String get assimeShareCopy => 'Copiar el enlace';

  @override
  String get assimeShareOther => 'Otras apps';

  @override
  String get assimeShareCopied => 'Copiado';

  @override
  String assimeShareSent(String name) {
    return 'Anuncio enviado a $name';
  }

  @override
  String get assimeShareNote =>
      'Fuera de Pokou, el enlace abre una vista previa limitada: foto, título, precio y barrio. Para escribir al vendedor, hace falta Pokou.';

  @override
  String assimeShareText(String name, String price, String link) {
    return '$name · $price en Assimé, los anuncios clasificados de Pokou: $link';
  }

  @override
  String get assimeShareNoContact => 'Ningún contacto en Pokou por ahora.';

  @override
  String get assimePreviewTitle => 'Vista previa';

  @override
  String assimePublishStep(int step) {
    return 'Publicar un anuncio · paso $step de 3';
  }

  @override
  String get assimePreviewWhat => 'Lo que verán los compradores.';

  @override
  String get assimePreviewExpiry =>
      'En línea 30 días, luego el anuncio caduca; puedes renovarlo.';

  @override
  String get assimePreviewPledge =>
      'Mi anuncio no contiene medicamentos, armas, falsificaciones ni animales protegidos.';

  @override
  String get assimePreviewBoost => 'Destacar';

  @override
  String get assimePreviewBoostSub =>
      'Desde 600 FCFA por 3 días, en cabeza de los resultados. Lo eliges después de publicar.';

  @override
  String get assimePublishListing => 'Publicar el anuncio';

  @override
  String get assimeSeePreview => 'Ver la vista previa';

  @override
  String get assimeNegotiable => 'Precio negociable';

  @override
  String get assimeNegotiableSub => 'El precio aparece con «negociable»';

  @override
  String get assimeNegotiableTag => 'negociable';

  @override
  String get assimeForbiddenTitle => 'Los medicamentos no se venden en Assimé';

  @override
  String get assimeForbiddenBody =>
      'Para un medicamento, pasa por Honam: una farmacia te hace un presupuesto y un repartidor te lo entrega.';

  @override
  String get assimeGoHonam => 'Ir a Honam';

  @override
  String get assimeAlsoForbidden => 'También prohibidos en Assimé';

  @override
  String get assimeForbiddenWeapons => 'Armas y munición';

  @override
  String get assimeForbiddenCounterfeit => 'Falsificaciones';

  @override
  String get assimeForbiddenAnimals => 'Animales protegidos';

  @override
  String get assimeChangeItem => 'Cambiar de artículo';

  @override
  String assimeReviewsTitle(String name) {
    return 'Opiniones sobre $name';
  }

  @override
  String assimeReviewsCount(int count) {
    return '$count ventas valoradas';
  }

  @override
  String assimeReviewReplyFrom(String name) {
    return 'Respuesta de $name: ';
  }

  @override
  String get assimeReportReview => 'Denunciar una opinión';

  @override
  String get assimeReviewReported => 'Opinión denunciada al equipo de Pokou.';

  @override
  String get assimeSeeReviews => 'Ver las opiniones';

  @override
  String get assimeNoReviews =>
      'Aún no hay opiniones. Solo el comprador de una venta confirmada por el vendedor puede valorar.';

  @override
  String get assimeReplyAction => 'Responder';

  @override
  String get assimeReplyHint => 'Tu respuesta, visible para todos';

  @override
  String get assimeContactSeller => 'Contactar con el vendedor';

  @override
  String get assimeNoPaymentNotice =>
      'Pokou no cobra ningún pago en Assimé. Mira el artículo antes de pagar, en un lugar público.';

  @override
  String assimeSellerListings(int count) {
    return '$count anuncios';
  }

  @override
  String assimeRateInvite(String seller, String price) {
    return '$seller ha indicado que compraste este artículo por $price.';
  }

  @override
  String get assimeMyListings => 'Mis anuncios';

  @override
  String assimeMyListingsSub(String name, int count) {
    return '$name · $count anuncios';
  }

  @override
  String assimeTabOnline(int count) {
    return 'En línea · $count';
  }

  @override
  String assimeTabSold(int count) {
    return 'Vendidos · $count';
  }

  @override
  String assimeTabExpired(int count) {
    return 'Caducados · $count';
  }

  @override
  String assimeBadgeSponsored(int days) {
    return 'Patrocinado · $days d';
  }

  @override
  String assimeBadgeExpiresIn(int days) {
    return 'Caduca en $days días';
  }

  @override
  String get assimeBadgeOnline => 'En línea';

  @override
  String get assimeBadgeExpired => 'Caducado';

  @override
  String get assimeBadgeSold => 'Vendido';

  @override
  String assimeStatsLine(int views, int favorites, int messages) {
    return '$views vistas · $favorites favoritos · $messages mensajes';
  }

  @override
  String get assimeMarkSold => 'Marcar como vendido';

  @override
  String get assimeRenew => 'Renovar';

  @override
  String get assimeRenewed => 'Anuncio renovado por 30 días.';

  @override
  String get assimePromote => 'Destacar';

  @override
  String get assimeStatsPrivate =>
      'Las vistas y los favoritos solo los ves tú.';

  @override
  String get assimePublishCta => 'Publicar un anuncio';

  @override
  String get assimeNoneInTab => 'Nada por aquí por ahora.';

  @override
  String get assimeDeleteTitle => '¿Eliminar el anuncio?';

  @override
  String get assimeDeleteNotSelling => 'Ya no lo vendo';

  @override
  String get assimeDeleteSoldPokou => 'Vendido en Pokou';

  @override
  String get assimeDeleteSoldPokouSub =>
      'Elige al comprador para que pueda valorar';

  @override
  String get assimeDeleteSoldElsewhere => 'Vendido en otro sitio';

  @override
  String get assimeDeleteNote =>
      'Las conversaciones vinculadas se quedan en tus Conversaciones. Esta acción es definitiva.';

  @override
  String get assimeDeleteAction => 'Eliminar el anuncio';

  @override
  String get assimeEditTitle => 'Modificar el anuncio';

  @override
  String get assimeSaveChanges => 'Guardar los cambios';

  @override
  String get assimeTitleLabel => 'Título';

  @override
  String get assimeAreaLabel => 'Ciudad y barrio';

  @override
  String get assimeSavedSearches => 'Búsquedas guardadas';

  @override
  String get assimeFavoriteListings => 'Anuncios favoritos';

  @override
  String assimeAlertFound(int count) {
    return '$count anuncios encontrados';
  }

  @override
  String get assimeAlertPaused => 'Alerta desactivada';

  @override
  String get assimeWhyPrivacy =>
      'Pokou nunca lee tus mensajes ni tus estados para elegir los anuncios. Como mucho, un estado patrocinado cada 5 estados.';

  @override
  String get assimeHideListing => 'Ocultar este anuncio';

  @override
  String get assimeHideSeller => 'No ver más anuncios de este vendedor';

  @override
  String get assimeHidden => 'Anuncio oculto.';

  @override
  String get assimeSellerHidden => 'Ya no verás los anuncios de este vendedor.';

  @override
  String get assimeProfileTitle => 'Perfil';

  @override
  String assimePrivateSince(String date) {
    return 'Particular · en Pokou desde $date';
  }

  @override
  String assimeProSince(String date) {
    return 'Vendedor Pro · en Pokou desde $date';
  }

  @override
  String assimeRatedSales(int count) {
    return '$count ventas valoradas';
  }

  @override
  String get assimeMessage => 'Mensaje';

  @override
  String get assimeReport => 'Denunciar';

  @override
  String assimeListingsOf(String name, int count) {
    return 'Anuncios de $name · $count';
  }

  @override
  String get assimeBadgeNote =>
      'La insignia muestra un nombre verificado por Pokou certificado. Un particular no tiene insignia Pro.';

  @override
  String get assimeBoostRunning => 'Destacado en curso';

  @override
  String get assimeBoostEnded => 'Destacado terminado';

  @override
  String assimeBoostSub(String name, int days) {
    return '$name · $days días';
  }

  @override
  String assimeBoostDayOf(int day, int total) {
    return 'Día $day de $total';
  }

  @override
  String assimeBoostEnds(String date) {
    return 'hasta el $date';
  }

  @override
  String get assimeViewsResults => 'Vistas en los resultados';

  @override
  String get assimeViewsStatus => 'Vistas en estados';

  @override
  String get assimeOpens => '«Ver el anuncio»';

  @override
  String get assimeMessagesReceived => 'Mensajes recibidos';

  @override
  String assimeMessagesBefore(int count) {
    return 'frente a $count antes';
  }

  @override
  String get assimeViewsPerDay => 'Vistas por día';

  @override
  String get assimeLegendResults => 'Resultados';

  @override
  String get assimeLegendStatus => 'Estados';

  @override
  String get assimeBoostNote =>
      'Estas cifras solo las ves tú. Sin renovación automática: elegirás al final.';

  @override
  String get assimeSeeListing => 'Ver el anuncio';

  @override
  String get assimeBeforeBuying => 'Antes de comprar';

  @override
  String get assimeTipPublicPlace =>
      'Queda con el vendedor en un lugar público, de día.';

  @override
  String get assimeTipNoAdvance =>
      'No pagues nunca por adelantado: mira primero el artículo.';

  @override
  String get assimeTipNoCode =>
      'Pokou no cobra ningún pago y nunca te pedirá tu código secreto.';

  @override
  String get assimeNumberHidden => 'Tu número no se muestra al vendedor.';

  @override
  String get assimeQuickPhotos => '¿Más fotos?';

  @override
  String get assimeQuickAvailable => '¿Sigue disponible?';

  @override
  String get assimeQuickNegotiable => '¿Precio negociable?';

  @override
  String get assimeSee => 'Ver';

  @override
  String assimePromoteDays(int days) {
    return '$days días';
  }

  @override
  String get assimePromoteTop =>
      'En cabeza de los resultados de su categoría, en su ciudad';

  @override
  String get assimePromoteStatus =>
      'Un hueco entre los estados de los compradores de su ciudad';

  @override
  String get assimePromoteCheaper =>
      'Más barato por día · se necesita insignia de pago para los estados';

  @override
  String get assimePromoteTtc =>
      'Precio con IVA. Tu anuncio lleva la mención «Patrocinado». Sin renovación automática.';

  @override
  String get assimePromoteStart => 'Inicio';

  @override
  String get assimePromoteStartNow => 'En cuanto se valide';

  @override
  String get assimePromoteEnd => 'Fin';

  @override
  String get assimePromotePayment => 'Pago';

  @override
  String get assimePromotePaymentMm => 'Mobile Money';

  @override
  String get assimePromoteModeration =>
      'La moderación revisa el hueco en estados antes de su difusión. Una categoría prohibida nunca se puede destacar.';

  @override
  String assimePromotePay(String amount) {
    return 'Pagar $amount FCFA';
  }

  @override
  String get assimeAdAssime => 'anuncio de Assimé';

  @override
  String get assimeWrite => 'Escribir';

  @override
  String get assimeNextHint => 'Pasa al estado siguiente tocando a la derecha.';

  @override
  String get assimeCover => 'Portada';

  @override
  String get assimeAddPhotoShort => 'Añadir';

  @override
  String assimePhotosHint(int count) {
    return '$count fotos de 5. La primera sirve de portada. Podrás enviar más fotos en la conversación con el comprador.';
  }

  @override
  String get assimeNumberNeverShown =>
      'Tu número nunca se muestra: los compradores te escriben en Pokou.';

  @override
  String get assimeContinue => 'Continuar';

  @override
  String get assimeStep1Title => 'Fotos y categoría';

  @override
  String get assimeStep2Title => 'Precio, estado y lugar';

  @override
  String get assimeToday => 'hoy';

  @override
  String get assimeYesterday => 'ayer';

  @override
  String get assimeNearYou => 'Cerca de ti';

  @override
  String get assimeSoldBadge => 'Vendido';

  @override
  String get courierInviteCardLabel => 'Invitación de repartidor Honam';

  @override
  String courierInviteCardTitle(String name) {
    return '$name te invita a repartir para Honam';
  }

  @override
  String courierInviteCardTitleMine(String name) {
    return 'Invitas a $name a repartir para Honam';
  }

  @override
  String courierInviteCardCode(String code) {
    return 'código $code';
  }

  @override
  String get courierInviteSeeOffer => 'Ver la oferta';

  @override
  String courierInviteHello(String name) {
    return '¡Hola, $name!';
  }

  @override
  String get courierInviteHelloAll => '¡Hola!';

  @override
  String courierInviteBody(String amount, String code) {
    return 'Reparto para Honam con Pokou: $amount por carrera, cerca de casa, cuando quieras. Únete con mi código $code.';
  }

  @override
  String courierInviteBodyNoPrice(String code) {
    return 'Reparto para Honam con Pokou: cobras cada carrera, cerca de casa, cuando quieras. Únete con mi código $code.';
  }

  @override
  String courierInviteFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count invitaciones no se enviaron. Inténtalo de nuevo.',
      one: 'Una invitación no se envió. Inténtalo de nuevo.',
    );
    return '$_temp0';
  }

  @override
  String courierInviteSent(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count invitaciones enviadas',
      one: 'Invitación enviada',
    );
    return '$_temp0';
  }

  @override
  String courierInviteSendTo(String name) {
    return 'Enviar a $name';
  }

  @override
  String courierInviteSendToCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Enviar a $count contactos',
      one: 'Enviar a 1 contacto',
    );
    return '$_temp0';
  }

  @override
  String get courierInviteSearch => 'Buscar un contacto';

  @override
  String get courierInviteOnPokou => 'En Pokou';

  @override
  String get courierInviteBySms => 'Aún no está en Pokou · invitación por SMS';

  @override
  String get courierInviteNoContact =>
      'No se encontró ningún contacto. Sin contactos marcados, tu mensaje se envía con el menú compartir del teléfono.';

  @override
  String get courierInviteCardAdded =>
      'La tarjeta «Unirme a Win Pokou» se añade al mensaje.';

  @override
  String courierInviteFriendNotice(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Recibes $count carreras gratis cuando tu amigo termina su primera entrega. La invitación solo llega a mayores de 18 años, en una ciudad donde Honam está abierto.',
      one:
          'Recibes 1 carrera gratis cuando tu amigo termina su primera entrega. La invitación solo llega a mayores de 18 años, en una ciudad donde Honam está abierto.',
    );
    return '$_temp0';
  }

  @override
  String courierInviteCodeApplied(String code) {
    return 'Código $code aplicado';
  }

  @override
  String get courierInviteNeeds =>
      'Necesitas tener 18 años o más, un documento de identidad, un smartphone y una cuenta Mobile Money. Una moto, una bici, o tus pies para las carreras cercanas.';

  @override
  String get courierInviteTrialCaption =>
      'En cuanto se valide tu inscripción, sin cuota ni paquete';

  @override
  String get courierInviteSimpleRides => 'Primeras carreras sencillas';

  @override
  String get courierInviteSimpleRidesCaption =>
      'Pedidos de menos de 15 000 FCFA, mientras te orientas';

  @override
  String courierInviteRecommended(String name) {
    return '$name te ha recomendado';
  }

  @override
  String courierInviteRecommendedCaption(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Recibe $count carreras gratis cuando terminas tu primera entrega',
      one: 'Recibe 1 carrera gratis cuando terminas tu primera entrega',
    );
    return '$_temp0';
  }

  @override
  String get officineRegEntryTitle => 'Registrar mi farmacia';

  @override
  String get officineRegEntrySubtitle =>
      'Reciba las recetas de los pacientes cercanos';

  @override
  String get officineRegEntryPending => 'Solicitud en verificación';

  @override
  String get officineRegEntryRejected =>
      'Solicitud no aceptada: corríjala y reenvíela';

  @override
  String officineRegStep(int step) {
    return 'Paso $step de 3';
  }

  @override
  String get officineRegInfoTitle => 'Registre su farmacia';

  @override
  String get officineRegName => 'Nombre de la farmacia';

  @override
  String get officineRegAddress => 'Dirección';

  @override
  String get officineRegLicense => 'N.º de autorización de ejercicio';

  @override
  String get officineRegLicenseHint => 'Tal como figura en la resolución';

  @override
  String get officineRegWallet => 'Cuenta Mobile Money de cobro';

  @override
  String get officineRegWalletHint => 'Número de mobile money';

  @override
  String get officineRegWalletHelp =>
      'Los pacientes le pagan en este número. Debe estar a nombre de la farmacia.';

  @override
  String get officineRegAuthorization => 'Autorización de apertura';

  @override
  String get officineRegAuthorizationHint => 'Foto o PDF';

  @override
  String get officineRegAuthorizationAdded => 'Añadida';

  @override
  String get officineRegMobilePaymentNote =>
      'Honam está reservado a las farmacias que aceptan el pago móvil.';

  @override
  String get officineRegContinue => 'Continuar';

  @override
  String officineRegRejected(String reason) {
    return 'Solicitud no aceptada: $reason';
  }

  @override
  String get officineRegPlanTitle => 'Elija su plan';

  @override
  String get officineRegPerMonth => 'al mes';

  @override
  String officineRegAmountHt(String amount) {
    return '$amount sin IVA';
  }

  @override
  String officineRegWetriCaption(String ttc, int vat) {
    return '$ttc con IVA al mes, IVA del $vat %';
  }

  @override
  String officineRegEpeCaption(String instead, String ttc) {
    return 'en lugar de $instead, es decir $ttc con IVA al año';
  }

  @override
  String get officineRegBenefitVisible =>
      'Su farmacia visible para los pacientes cercanos';

  @override
  String get officineRegBenefitPrescriptions =>
      'Recetas y presupuestos en el teléfono';

  @override
  String get officineRegBenefitCouriers => 'Los repartidores Honam de su zona';

  @override
  String get officineRegBenefitInvoices => 'Facturas para su contabilidad';

  @override
  String get officineRegNoPaymentYet =>
      'Ningún pago antes de la verificación de su farmacia. Después paga en pokou.app: mobile money o tarjeta.';

  @override
  String get officineRegSend => 'Enviar para verificación';

  @override
  String get officineRegPendingTitle => 'Verificación en curso';

  @override
  String officineRegPendingText(int hours) {
    return 'El soporte de Pokou verifica su autorización y su cuenta Mobile Money en $hours h. Recibirá una notificación en cuanto se decida.';
  }

  @override
  String get officineRegStepSent => 'Solicitud enviada';

  @override
  String officineRegToday(String time) {
    return 'Hoy, $time';
  }

  @override
  String officineRegOn(String date, String time) {
    return 'El $date a las $time';
  }

  @override
  String get officineRegStepReview => 'Verificación por el soporte';

  @override
  String officineRegDueBy(String date, String time) {
    return 'A más tardar el $date a las $time';
  }

  @override
  String officineRegStepPayment(String plan) {
    return 'Pago $plan, luego apertura';
  }

  @override
  String officineRegPaymentAmount(String amount) {
    return '$amount con IVA';
  }

  @override
  String get officineRegPrepareNote =>
      'Mientras tanto, prepare su mostrador: el cartel QR y la lista de sus repartidores habituales.';

  @override
  String get officineRegDone => 'Listo';

  @override
  String get officineRegPickPhoto => 'Elegir una foto';

  @override
  String get officineRegPickPdf => 'Elegir un PDF';

  @override
  String get groupPollSendFailed => 'Encuesta no enviada: inténtalo de nuevo.';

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
    return 'Pedido de $patient · $address · $distance km';
  }

  @override
  String officineDispatchNoAnswer(String name, int minutes) {
    return '$name no respondió en $minutes min';
  }

  @override
  String officineDispatchNoAnswerMany(int count, int minutes) {
    return '$count repartidores habituales no respondieron en $minutes min';
  }

  @override
  String officineDispatchAvailableAround(int count, String area) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count disponibles cerca de $area',
      one: '1 disponible cerca de $area',
      zero: 'Ninguno disponible cerca de $area',
    );
    return '$_temp0';
  }

  @override
  String officineDispatchAvailable(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count disponibles en la zona',
      one: '1 disponible en la zona',
      zero: 'Ninguno disponible en la zona',
    );
    return '$_temp0';
  }

  @override
  String get officineDispatchCancel => 'Cancelar la solicitud';

  @override
  String get officineDispatchCancelTitle =>
      '¿Cancelar la solicitud de repartidor?';

  @override
  String get officineDispatchCancelBody =>
      'La entrega ya no se ofrecerá a los repartidores. Podrá relanzar la búsqueda o proponer la recogida en la farmacia.';

  @override
  String get officineDispatchKeep => 'Seguir buscando';

  @override
  String get officineDispatchCancelledTitle => 'Solicitud cancelada';

  @override
  String get officineDispatchCancelledBody =>
      'La entrega ya no se ofrece a los repartidores.';

  @override
  String get officineDispatchRelaunch => 'Relanzar la búsqueda';

  @override
  String get officineDispatchRelaunched => 'Búsqueda relanzada';

  @override
  String officineDispatchWiden(String km) {
    return 'Ampliar la zona a $km km';
  }

  @override
  String officineDispatchWidened(String km) {
    return 'Zona ampliada a $km km';
  }

  @override
  String officineDispatchPickupProposed(String patient) {
    return 'Recogida propuesta a $patient. La búsqueda de repartidor queda en pausa hasta su respuesta.';
  }

  @override
  String officineDispatchPickupAccepted(String patient) {
    return '$patient aceptó';
  }

  @override
  String get officineDispatchPickupTitle => 'Recogida en la farmacia';

  @override
  String officineDispatchPickupBody(String patient) {
    return '$patient viene a recoger su pedido en el mostrador. Pida su código de entrega de 6 cifras.';
  }

  @override
  String get officineDispatchPickupCode => 'Código de entrega';

  @override
  String get officineDispatchPickupHandOver => 'Entregar el pedido';

  @override
  String get officineDispatchPickupDone => 'Pedido entregado en el mostrador';

  @override
  String officineDispatchPickupRefund(String amount) {
    return 'Reembolse la entrega de $amount al número que pagó, en 2 h.';
  }

  @override
  String get officineDispatchPickupRefundAction => 'Reembolsar la entrega';

  @override
  String officineDispatchChatNotice(String patient) {
    return 'Conversación vinculada a la entrega de $patient. Se cierra 24 h después de la entrega. Los números siguen ocultos.';
  }

  @override
  String get officineDispatchChatClosed =>
      'La conversación se cerró 24 h después de la entrega.';

  @override
  String get officineDispatchChatRead => 'Leído';

  @override
  String officineDispatchCall(String name) {
    return 'Llamar a $name';
  }

  @override
  String officineDispatchDefectNoteDelivered(String courier) {
    return '$courier recibe un aviso y puede impugnarlo en 48 h. Al 3.er fallo confirmado, su cuenta de repartidor se suspende.';
  }

  @override
  String officineDispatchDefectNoteOngoing(String courier) {
    return '$courier recibe un aviso y puede impugnarlo en 48 h. El pedido vuelve a «listo» para otro repartidor. Al 3.er fallo confirmado, su cuenta de repartidor se suspende.';
  }

  @override
  String get officineAccountNextDuty => 'Próxima guardia';

  @override
  String get officineAccountNextDutyNone => 'Por definir';

  @override
  String get officineAccountChooseDate => 'Elegir la fecha';

  @override
  String get officineAccountClearDuty => 'Borrar la fecha';

  @override
  String get officineAccountCounterPhones => 'Teléfonos del mostrador';

  @override
  String get officineAccountRing => 'Sonido con cada receta';

  @override
  String get officineAccountRingHint => 'En este teléfono';

  @override
  String get officineAccountClose => 'Cerrar temporalmente';

  @override
  String get officineAccountCloseHint => 'Los pacientes ya no le ven';

  @override
  String get officineAccountCloseTitle => '¿Cerrar temporalmente la farmacia?';

  @override
  String get officineAccountCloseBody =>
      'Su farmacia desaparece del directorio y no recibe recetas hasta que la reabra. Los pedidos en curso continúan.';

  @override
  String get officineAccountCloseYes => 'Cerrar';

  @override
  String get officineAccountLogout => 'Cerrar sesión en este teléfono';

  @override
  String get officineAccountLogoutTitle => '¿Cerrar sesión en este teléfono?';

  @override
  String get officineAccountLogoutBody =>
      'Este teléfono ya no tendrá acceso al espacio de farmacia. El titular podrá añadirlo de nuevo.';

  @override
  String get officineAccountInfoTitle => 'Datos de la farmacia';

  @override
  String get officineAccountAddress => 'Dirección';

  @override
  String get officineAccountPhone => 'Teléfono de la farmacia';

  @override
  String get officineAccountNameNote =>
      'El nombre de la farmacia se cambia con el equipo de Pokou.';

  @override
  String get officineAccountSave => 'Guardar';

  @override
  String get officineAccountSaved => 'Guardado';

  @override
  String get officineAccountHoursHint => 'Lun.–sáb., 8–21 h';

  @override
  String get officineAccountWalletTitle =>
      'Cambiar la cuenta Mobile Money de cobro';

  @override
  String get officineAccountWalletBody =>
      'El nuevo número debe estar a nombre de la farmacia. El equipo de Pokou lo verifica; mientras tanto, los pacientes pagan a la cuenta Mobile Money actual.';

  @override
  String officineAccountWalletPending(String phone) {
    return 'Nueva cuenta Mobile Money en verificación: $phone';
  }

  @override
  String officineAccountWalletName(String phone) {
    return '$phone · a nombre de la farmacia';
  }

  @override
  String get officineAccountTitulaireOnly =>
      'Solo el farmacéutico titular puede hacer este cambio.';

  @override
  String get officineAccountPhonesNote =>
      'Cada teléfono del mostrador recibe las recetas y gestiona los pedidos. Los números siguen ocultos.';

  @override
  String get officineAccountAddPhone => 'Añadir un teléfono';

  @override
  String get officineAccountAddPhoneHint => 'El número de una cuenta Pokou';

  @override
  String get officineAccountAdd => 'Añadir';

  @override
  String get officineAccountRemovePhone => 'Quitar este teléfono';

  @override
  String get officineAccountThisPhone => 'Este teléfono';

  @override
  String get officineAccountTitulaire => 'Titular';

  @override
  String get officineAccountCollaborator => 'Colaborador';

  @override
  String get messageReadMore => 'Ver más';

  @override
  String get callsOngoingSection => 'EN CURSO';

  @override
  String callsInCallCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count personas en la llamada',
      one: 'Una persona en la llamada',
    );
    return '$_temp0';
  }

  @override
  String get callsYouAreIn => 'Estás en esta llamada';

  @override
  String get tagBusiness => 'Negocios';

  @override
  String get tagSupplier => 'Proveedor';

  @override
  String get tagClient => 'Cliente';

  @override
  String get tagBoss => 'Jefe';

  @override
  String get tagFriend => 'Amigo';

  @override
  String get msgPinAction => 'Fijar';

  @override
  String get msgPinUnpin => 'Dejar de fijar';

  @override
  String get msgPinDurationTitle =>
      '¿Durante cuánto tiempo fijar este mensaje?';

  @override
  String get msgPinDurationHint =>
      'Todos en el chat lo verán arriba. Puedes dejar de fijarlo en cualquier momento.';

  @override
  String get msgPin24h => '24 horas';

  @override
  String get msgPin7d => '7 días';

  @override
  String get msgPin30d => '30 días';

  @override
  String get msgPinReplaceNote =>
      'Ya hay tres mensajes fijados: se reemplazará el más antiguo.';

  @override
  String get msgPinDone => 'Mensaje fijado';

  @override
  String get msgPinRemoved => 'Mensaje desfijado';

  @override
  String get msgPinFailed =>
      'No se pudo cambiar el mensaje fijado. Comprueba tu conexión e inténtalo de nuevo.';

  @override
  String get msgPinForbidden =>
      'En este grupo, solo los administradores pueden fijar mensajes.';

  @override
  String get msgPinBannerLabel => 'Mensaje fijado';

  @override
  String msgPinCounter(int current, int total) {
    return '$current/$total';
  }

  @override
  String get msgStarAction => 'Destacar';

  @override
  String get msgStarRemove => 'Quitar de destacados';

  @override
  String get msgStarTitle => 'Mensajes destacados';

  @override
  String get msgStarEmpty =>
      'Aún no hay mensajes destacados. Mantén pulsado un mensaje y elige «Destacar» para encontrarlo aquí.';

  @override
  String get msgStarOnlyHere => 'Solo visible en este teléfono.';

  @override
  String get msgStarA11y => 'Destacado';

  @override
  String msgStarFrom(String author, String conversation) {
    return '$author · $conversation';
  }

  @override
  String get locOffTitle => 'Activar la ubicación';

  @override
  String get locOffBody =>
      'La ubicación del teléfono está desactivada. Actívala para indicar tu barrio automáticamente.';

  @override
  String get locDeniedTitle => 'Permitir la ubicación';

  @override
  String get locDeniedBody =>
      'Pokou necesita tu ubicación para encontrar lo que está cerca. Permítela en los ajustes del teléfono.';

  @override
  String get locOpenSettings => 'Abrir ajustes';

  @override
  String get locNear => 'Cerca de ti';

  @override
  String locSaved(String place) {
    return 'Ubicación guardada: $place';
  }

  @override
  String get wallpaperTitle => 'Fondo de los chats';

  @override
  String get wallpaperMenu => 'Fondo de pantalla';

  @override
  String wallpaperOnlyFor(String name) {
    return 'Solo para «$name»';
  }

  @override
  String get wallpaperAllChatsHint =>
      'Se aplica a los chats que no tienen su propio fondo. Esta elección se queda en este teléfono.';

  @override
  String get wallpaperFamilyUnis => 'Lisos';

  @override
  String get wallpaperFamilyMotifs => 'Motivos';

  @override
  String get wallpaperFamilyPaysages => 'Paisajes';

  @override
  String get wallpaperFamilyFetes => 'Fiestas';

  @override
  String get wallpaperIntensity => 'Intensidad';

  @override
  String get wallpaperUseDefault => 'Usar el fondo predeterminado';

  @override
  String get wallpaperUseDefaultHint =>
      'El elegido en Ajustes para todos los chats';

  @override
  String get wallpaperDefaultBadge => 'predeterminado';

  @override
  String get wallpaperSelected => 'seleccionado';

  @override
  String get wallpaperPreviewReceived => '¿Has visto el nuevo fondo?';

  @override
  String get wallpaperPreviewSent => '¡Sí, es precioso!';

  @override
  String get wallpaperFeastsEmpty =>
      'Los fondos de fiesta aparecen aquí unos días antes de cada fiesta.';

  @override
  String get koryTSearch => 'Buscar';

  @override
  String get koryTSearchHint => 'Buscar una colecta';

  @override
  String get koryTSearchPrompt =>
      'Escribe el nombre de una colecta, una cuota o una tontina.';

  @override
  String get koryTSearchInArchives => 'En los archivos';

  @override
  String get koryTArchives => 'Archivos';

  @override
  String get koryTArchivesHint => 'Las colectas terminadas que guardaste';

  @override
  String get koryTArchivesEmptyTitle => 'Ningún archivo';

  @override
  String get koryTArchivesEmptyBody =>
      'Una colecta terminada o vencida puede guardarse aquí desde tu lista. Sigue disponible y puedes sacarla cuando quieras.';

  @override
  String get koryTArchive => 'Archivar';

  @override
  String get koryTUnarchive => 'Desarchivar';

  @override
  String get koryTArchivedToast => 'Colecta guardada en tus archivos';

  @override
  String get koryTUnarchivedToast => 'Colecta devuelta a tu lista';

  @override
  String get koryTUndo => 'Deshacer';

  @override
  String get koryTSectionAll => 'Mis colectas';

  @override
  String get koryTSectionCotisations => 'Mis cuotas';

  @override
  String get koryTSectionTontines => 'Mis tontinas';

  @override
  String get koryTSectionOpen => 'Mis colectas en curso';

  @override
  String get koryTSectionClosed => 'Mis colectas cerradas';

  @override
  String get koryTDescCagnotte =>
      'Crea una colecta rápida para organizar eventos entre allegados. Es gratis. Pokou no toca el dinero. Cada uno envía libre y directamente su aporte a la cuenta Mobile Money del recaudador.';

  @override
  String get koryTDescCotisation =>
      'Crea una recaudación con un importe fijo, un vencimiento y una periodicidad. Es gratis. Pokou no toca el dinero. En cada vencimiento cada uno envía directamente su aporte a la cuenta Mobile Money del recaudador.';

  @override
  String get koryTDescTontine =>
      'Crea una verdadera tontina con importes fijos, turnos de recaudación y una periodicidad. Se aplican tarifas Kory Plus a cada participante.';

  @override
  String get koryTPickContacts => 'Elegir de mis contactos';

  @override
  String get koryTPickGroupMembers => 'Miembros del grupo';

  @override
  String get koryTPickSearch => 'Buscar un nombre o un número';

  @override
  String get koryTPickOnPokou => 'En Pokou';

  @override
  String get koryTPickBySms => 'Aún no está en Pokou · invitación por SMS';

  @override
  String get koryTPickAlready => 'Ya está en la colecta';

  @override
  String koryTPickConfirm(String count) {
    return 'Añadir · $count';
  }

  @override
  String get koryTPickNoMatch => 'Ningún contacto coincide con tu búsqueda.';

  @override
  String get koryTPickEmpty => 'Nadie que añadir por ahora.';

  @override
  String get koryTAddGroupMembers => 'Añadir miembros del grupo';

  @override
  String get koryTAddGroupMembersHint =>
      'Invitados como los demás: la tontina empieza cuando todos aceptan.';

  @override
  String get koryTActSomeone => 'Un miembro';

  @override
  String koryTActCreatedCagnotte(String name, String title) {
    return '$name abrió la colecta «$title»';
  }

  @override
  String koryTActCreatedCotisation(String name, String title) {
    return '$name abrió la cuota «$title»';
  }

  @override
  String koryTActCreatedTontine(String name, String title) {
    return '$name abrió la tontina «$title»';
  }

  @override
  String koryTActContribution(String name) {
    return 'Aporte de $name confirmado';
  }

  @override
  String koryTActContributionAmount(String name, String amount) {
    return 'Aporte de $name confirmado: $amount';
  }

  @override
  String koryTActTotal(String total) {
    return 'Total confirmado: $total';
  }

  @override
  String koryTActStarted(String name) {
    return 'La tontina empieza. Turno 1: recibe $name.';
  }

  @override
  String koryTActRound(String round, String rounds, String name) {
    return 'Turno $round de $rounds: recibe $name.';
  }

  @override
  String koryTActClosed(String title) {
    return '«$title» está cerrada';
  }

  @override
  String koryTActDissolved(String title) {
    return 'La tontina «$title» está disuelta';
  }

  @override
  String koryTActReminder(String name, String title) {
    return '$name envió un recordatorio para «$title»';
  }

  @override
  String get koryTActOpen => 'Ver en Kory';

  @override
  String get koryTActNoMoney =>
      'De cuenta Mobile Money a cuenta Mobile Money · Pokou no toca el dinero';

  @override
  String get msgFixViewOncePhoto => 'Foto';

  @override
  String get msgFixViewOnceVideo => 'Vídeo';

  @override
  String get msgFixViewOnceOpened => 'Abierto';

  @override
  String get msgFixViewOnceUnavailable =>
      'No se pudo abrir esta vista única. Inténtalo de nuevo con conexión.';

  @override
  String get msgFixViewOnceLabel => 'Vista única';

  @override
  String get msgFixMediaRetry => 'Toca para reintentar';

  @override
  String msgFixPollEditableFor(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Puedes cambiarla $count min más',
      one: 'Puedes cambiarla 1 min más',
    );
    return '$_temp0';
  }

  @override
  String get msgFixPollFinal => 'Respuesta definitiva';

  @override
  String get msgFixPollSingleChoice => 'Una sola respuesta';

  @override
  String get msgFixPollMultipleChoice => 'Varias respuestas';

  @override
  String get msgFixPollChoiceRule =>
      'Los votantes podrán cambiar de opinión durante 15 minutos.';

  @override
  String get msgFixPollVoteRefused => 'No se pudo registrar tu voto.';

  @override
  String get hnxEmergencyGendarmerie => 'Gendarmería';

  @override
  String get hnxEmergencyUnique => 'Número único';

  @override
  String get hnxEmergencyOthers => 'Otros servicios de emergencia';

  @override
  String hnxEmergencyAlternatives(String numbers) {
    return 'También: $numbers';
  }

  @override
  String get hnxEmergencyLowReliability =>
      'Fiabilidad baja: no todos estos números están confirmados. Guarda también los números locales.';

  @override
  String get hnxEmergencyNone =>
      'No se conoce ningún número de emergencia para tu país.';

  @override
  String hnxEmergencyCall(String number) {
    return 'Llamar al $number';
  }

  @override
  String get hnxCourierRestart => 'Empezar de nuevo';

  @override
  String get hnxCourierRestartTitle => '¿Empezar de nuevo la solicitud?';

  @override
  String get hnxCourierRestartBody =>
      'Se borrarán todos los pasos introducidos, así como la solicitud ya enviada si aún espera validación. Volverás al paso 1.';

  @override
  String get hnxCourierRestartConfirm => 'Borrar todo';

  @override
  String get hnxCourierRestarted => 'Solicitud borrada: vuelves al paso 1.';

  @override
  String get hnxTestPaymentDone =>
      'Modo de prueba: pago simulado, sin cargo. Ya está activado.';

  @override
  String get hnxTestPaymentNote =>
      'País de prueba: el pago es simulado, sin Mobile Money ni cargo.';

  @override
  String get hnxPriceUnset => 'Tarifa aún no fijada para este país';

  @override
  String get homeXSearchContacts => 'Contactos';

  @override
  String get homeXSearchGroups => 'Grupos';

  @override
  String get homeXSearchKory => 'Botes Kory';

  @override
  String get homeXSearchPharmacies => 'Farmacias Honam';

  @override
  String get homeXSearchAds => 'Anuncios Assimé';

  @override
  String get homeXOnDuty => 'De guardia';

  @override
  String get homeXDiscoverTitle => 'Descubrir Pokou';

  @override
  String get homeXDiscoverSubtitle => 'El vídeo de presentación';

  @override
  String get homeXCertUnavailable =>
      'Pokou certificado aún no está disponible en tu país.';

  @override
  String get assXInPersonTitle => 'Venta en mano';

  @override
  String get assXInPersonInfo =>
      'En Assimé, comprador y vendedor se encuentran: el artículo se entrega en mano. Delante del comprador, el vendedor toca «Pedido validado y entregado»; el comprador recibe un código y se lo da para cerrar la venta.';

  @override
  String get assXDelivered => 'Pedido validado y entregado';

  @override
  String get assXCodeLabel => 'Código dado por el comprador';

  @override
  String get assXCloseSale => 'Cerrar la venta';

  @override
  String assXAskCode(String buyer, String minutes) {
    return 'Pide a $buyer el código que acaba de recibir en Pokou. Es válido durante $minutes minutos.';
  }

  @override
  String assXWrongCode(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Código incorrecto: quedan $count intentos.',
      one: 'Código incorrecto: queda 1 intento.',
      zero: 'Código incorrecto.',
    );
    return '$_temp0';
  }

  @override
  String get assXNewCode => 'Generar un código nuevo';

  @override
  String get assXCancelHandover => 'Cancelar la entrega';

  @override
  String assXSaleClosed(String buyer) {
    return 'Venta cerrada. $buyer está invitado a valorarte.';
  }

  @override
  String get assXOutsideNoCode =>
      'Comprador fuera de Pokou: el anuncio solo se marca como vendido, sin código.';

  @override
  String get assXCodeTitle => 'Tu código de entrega';

  @override
  String assXCodeBody(String seller) {
    return 'Da este código a $seller cuando tengas el artículo en la mano. No antes.';
  }

  @override
  String assXCodeUntil(String time) {
    return 'Válido hasta las $time';
  }

  @override
  String get assXCodeExpired =>
      'Este código ya no es válido: pide al vendedor que genere otro.';

  @override
  String get assXCodeDone => 'Venta cerrada. ¿Qué tal fue la transacción?';

  @override
  String get assXNoHandover =>
      'No hay ninguna entrega en curso para este artículo.';

  @override
  String get assXShowCode => 'Ver mi código';

  @override
  String assXCodeReady(String seller) {
    return '$seller validó la entrega: tu código está listo.';
  }

  @override
  String get chatXAttachLocation => 'Ubicación';

  @override
  String get chatXAttachContact => 'Contacto';

  @override
  String get chatXChangePhoto => 'Cambiar la foto';

  @override
  String get chatXDeleteDiscussion => 'Eliminar el chat';

  @override
  String get chatXDeleteDiscussionAction => 'Eliminar';

  @override
  String chatXDeleteDiscussionTitle(String name) {
    return '¿Eliminar el chat con $name?';
  }

  @override
  String get chatXDeleteDiscussionBody =>
      'El chat y sus mensajes desaparecen de tu teléfono. La otra persona conserva los suyos.';

  @override
  String get chatXDeleteDiscussionDone => 'Chat eliminado';

  @override
  String get chatXDeleteDiscussionOffline =>
      'Sin conexión: el chat no se ha eliminado.';

  @override
  String get chatXDeleteDiscussionFailed => 'No se pudo eliminar el chat.';

  @override
  String get chatXLearnMore => 'Más información';

  @override
  String get chatXLocationCurrent => 'Mi ubicación actual';

  @override
  String get chatXLocationNearYou => 'Cerca de ti';

  @override
  String get chatXLocationEncrypted =>
      'Tu ubicación viaja cifrada de extremo a extremo: solo la ven los destinatarios.';

  @override
  String get chatXLocationSend => 'Enviar mi ubicación';

  @override
  String get chatXLocationFailed =>
      'No se pudo obtener tu ubicación por ahora. Inténtalo de nuevo.';

  @override
  String get chatXMediaEmpty => 'Aún no hay nada compartido aquí.';

  @override
  String get chatXMediaTabMedia => 'Multimedia';

  @override
  String get chatXMediaTabDocs => 'Documentos';

  @override
  String get chatXMediaTabLinks => 'Enlaces';

  @override
  String get chatXMore => 'Más';

  @override
  String get chatXOnPokou => 'En Pokou';

  @override
  String get chatXPhoneHidden => 'Número oculto';

  @override
  String get chatXPrivacyPhone => 'Mi número de teléfono';

  @override
  String get chatXPrivacyPhoneSub => 'Nunca visible en los grupos';

  @override
  String get chatXPrivacyPhoneBody =>
      'Quién puede ver tu número en tu perfil. Los miembros de un grupo nunca lo ven: te contactan a través del grupo.';

  @override
  String get chatXPrivacyPhoneContacts => 'Visible para mis contactos';

  @override
  String get chatXPrivacyPhoneHidden => 'Oculto';

  @override
  String get chatXPrivacyPhoneHiddenSub =>
      'Salvo para los contactos que autorices';

  @override
  String get chatXPrivacyPhoneAllowed => 'Contactos autorizados';

  @override
  String get chatXSeeMedia => 'Ver multimedia';

  @override
  String get chatXShareAction => 'Compartir';

  @override
  String get chatXShareContactTitle => '¿Compartir este contacto?';

  @override
  String get chatXShareContactBody =>
      'Vas a compartir el número de otra persona. Asegúrate de que esté de acuerdo antes de enviarlo. Eres responsable de la información que compartes en Pokou.';

  @override
  String get chatXShareContactPick => 'Compartir un contacto';

  @override
  String get chatXShareContactSearch => 'Buscar un nombre o número';

  @override
  String get chatXShareContactEmpty => 'Ningún contacto';

  @override
  String get chatXShareFromPhoneBook => 'Toda la agenda del teléfono';

  @override
  String get chatXShareFromPhoneBookRefused =>
      'Acceso a la agenda denegado: permítelo en los ajustes del teléfono.';

  @override
  String get pokoumojiTab => 'Pokoumoji';

  @override
  String get pokoumojiTooMany =>
      'Mensaje demasiado largo: 50 Pokoumoji y 4000 caracteres como máximo.';

  @override
  String get pokoumojiSearchHint => 'Buscar un Pokoumoji';

  @override
  String pokoumojiNoResults(String query) {
    return 'Ningún Pokoumoji para «$query»';
  }

  @override
  String get pokoumojiRecents => 'Recientes';

  @override
  String get pokoumojiRecentsEmpty =>
      'Tus Pokoumoji recientes aparecerán aquí.';

  @override
  String pokoumojiSkinTone(String tone) {
    return 'Tono de piel $tone';
  }

  @override
  String get pokoumojiBubbles => 'Burbujas';

  @override
  String get pokoumojiVariantsHint => 'Mantén pulsado: otras variantes';

  @override
  String get statusAudioMute => 'Silenciar';

  @override
  String get statusAudioUnmute => 'Activar sonido';

  @override
  String get statusFilters => 'Filtros';

  @override
  String get statusFilterNone => 'Ninguno';

  @override
  String get statusFilterWarm => 'Cálido';

  @override
  String get statusFilterCool => 'Frío';

  @override
  String get statusFilterMono => 'Blanco y negro';

  @override
  String get statusFilterSepia => 'Sepia';

  @override
  String get statusGif => 'GIF';

  @override
  String get statusGifTooLarge =>
      'Este GIF es demasiado pesado para un estado (15 MB como máximo).';

  @override
  String get statusMusic => 'Música';

  @override
  String get statusMusicRemove => 'Quitar la música';

  @override
  String statusMusicStart(String time) {
    return 'Inicio del fragmento: $time';
  }

  @override
  String get statusMusicClipNote =>
      'Se reproducen 30 segundos como máximo durante el estado.';

  @override
  String get statusMusicTooLarge =>
      'Este archivo de audio es demasiado pesado (15 MB como máximo).';

  @override
  String get statusMusicUnreadable =>
      'Este archivo de audio no se puede reproducir.';

  @override
  String get statusOverlayTextHint => 'Escribe sobre el contenido…';

  @override
  String get statusColorFilter => 'Color';

  @override
  String get statusOriginalColor => 'Original';

  @override
  String get babaSemanticLabel => 'BABA, la IA de Pokou';

  @override
  String get babaStateAsleep => 'en reposo';

  @override
  String get babaStateWaking => 'se despierta';

  @override
  String get babaStateListening => 'escuchando';

  @override
  String get babaStateThinking => 'pensando';

  @override
  String get babaStateFallingAsleep => 'se duerme';

  @override
  String get searchScopeAds => 'Anuncios';

  @override
  String get searchScopePots => 'Botes';

  @override
  String get searchScopePharmacies => 'Farmacias';

  @override
  String get searchScopeChannels => 'Canales';

  @override
  String get koryTestPaymentNotice =>
      'Pago de prueba: sin cargo, el efecto es inmediato.';

  @override
  String get koryXTransactionRefRequired =>
      'Referencia de la transacción (obligatoria)';

  @override
  String koryXTransactionRefError(int min, int max) {
    return 'Introduce la referencia de la transacción ($min a $max caracteres): el recaudador la verifica antes de confirmar.';
  }

  @override
  String koryWeroSendVia(String id) {
    return 'Envía tu aportación por Wero a $id';
  }

  @override
  String get koryWeroHint =>
      'Desde la app de tu banco. Kory no gestiona el dinero.';

  @override
  String get koryWeroCopy => 'Copiar el identificador Wero';

  @override
  String get koryWeroSetupTitle => 'Recibir también por Wero';

  @override
  String get koryWeroSetupNone => 'Sin indicar: solo dinero móvil';

  @override
  String get koryWeroIdLabel => 'Número de móvil o correo de Wero';

  @override
  String get koryWeroIdHelp =>
      'El de tu cuenta Wero (+33… o correo). Los participantes lo verán para enviarte su aportación.';

  @override
  String get koryWeroRemove => 'Quitar';

  @override
  String get koryWeroSave => 'Guardar';

  @override
  String get koryWeroSaved => 'Medio de recepción guardado';

  @override
  String get koryWeroInvalid =>
      'Identificador Wero no válido: un número (+33…) o un correo.';

  @override
  String get paymentConfirmedOnReturn => 'Pago confirmado.';

  @override
  String get assimeThreadsTitle => 'Mensajes Assimé';

  @override
  String get assimeThreadsEmpty =>
      'Aún no hay conversaciones. Contacta a un vendedor desde un anuncio: vuestros mensajes sobre ese anuncio aparecerán aquí.';

  @override
  String get assimeThreadYouSell => 'Vendes';

  @override
  String get assimeThreadYouBuy => 'Compras';

  @override
  String get assimeThreadSoldBadge => 'Vendido';

  @override
  String get assimeThreadUnavailable => 'Anuncio retirado';

  @override
  String get assimeThreadCodeUsed => 'Código usado: la venta está cerrada.';

  @override
  String get assimeThreadSaleClosed => 'Venta cerrada';

  @override
  String assimeThreadSoldSeller(String buyer, String price) {
    return 'Venta cerrada con $buyer por $price. $buyer está invitado a valorarte.';
  }

  @override
  String get assimeThreadSoldElsewhere => 'Este anuncio se ha vendido.';

  @override
  String get assimeThreadPickListing => '¿Sobre qué anuncio?';

  @override
  String get assimeThreadNoListing =>
      'Este vendedor no tiene ningún anuncio publicado por ahora.';

  @override
  String get assimeThreadOpenFailed =>
      'No se pudo abrir la conversación por ahora.';

  @override
  String get attachEvent => 'Evento';

  @override
  String get mediaEvent => '📅 Evento';

  @override
  String get eventComposerTitle => 'Nuevo evento';

  @override
  String get eventTitleLabel => 'Título';

  @override
  String get eventTitleHint => 'Cumpleaños de Awa';

  @override
  String get eventTitleRequired => 'Ponle un título al evento.';

  @override
  String get eventStartsLabel => 'Inicio';

  @override
  String get eventEndsLabel => 'Fin';

  @override
  String get eventAddEnd => 'Añadir hora de fin';

  @override
  String get eventRemoveEnd => 'Quitar hora de fin';

  @override
  String get eventEndBeforeStart => 'El fin debe ser posterior al inicio.';

  @override
  String get eventOnline => 'En línea';

  @override
  String get eventPlaceLabel => 'Lugar';

  @override
  String get eventPlaceHint => 'Le Baobab, Lomé';

  @override
  String get eventDescriptionLabel => 'Descripción (opcional)';

  @override
  String get eventSend => 'Enviar evento';

  @override
  String get eventRsvpYes => 'Voy';

  @override
  String get eventRsvpMaybe => 'Quizás';

  @override
  String get eventRsvpNo => 'No';

  @override
  String get eventRsvpFailed => 'Respuesta no enviada. Inténtalo de nuevo.';

  @override
  String get eventAddToCalendar => 'Añadir a mi agenda';

  @override
  String get eventRemindMe => 'Recordármelo';

  @override
  String get eventReminderOn => 'Recordatorio activado';

  @override
  String get eventReminderSet => 'Recordatorio una hora antes.';

  @override
  String get eventReminderCancelled => 'Recordatorio cancelado.';

  @override
  String get eventReminderFailed => 'No se pudo programar el recordatorio.';

  @override
  String get eventReminderChannel => 'Recordatorios de eventos';

  @override
  String eventReminderTitle(String title) {
    return 'Pronto: $title';
  }

  @override
  String get eventPast => 'Evento pasado';

  @override
  String get eventCalendarFailed => 'No se pudo abrir la agenda.';

  @override
  String get eventNeedsEncryption =>
      'Los eventos solo se envían cifrados: este contacto debe actualizar Pokou.';

  @override
  String get channelToolsMenu => 'Herramientas del canal';

  @override
  String get channelStatsTitle => 'Estadísticas';

  @override
  String get channelStatsFollowers => 'Seguidores';

  @override
  String get channelStats7d => 'Últimos 7 días';

  @override
  String get channelStats30d => 'Últimos 30 días';

  @override
  String channelStatsChange(int gained, int lost) {
    return '+$gained altas · −$lost bajas';
  }

  @override
  String get channelStatsViews => 'Vistas';

  @override
  String get channelStatsAverageViews => 'Vistas por publicación';

  @override
  String get channelStatsReactions => 'Reacciones';

  @override
  String get channelStatsPosts => 'Publicaciones';

  @override
  String get channelStatsTopPosts => 'Publicaciones más vistas';

  @override
  String get channelStatsRecentPosts => 'Vistas de publicaciones recientes';

  @override
  String get channelStatsNoPosts => 'Aún no hay publicaciones.';

  @override
  String get channelStatsAttachment => 'Archivo adjunto';

  @override
  String get channelStatsLoadFailed => 'Estadísticas no disponibles.';

  @override
  String get channelFollowersTitle => 'Seguidores y admins';

  @override
  String get channelFollowersSearch => 'Buscar seguidor';

  @override
  String get channelFollowersEmpty => 'Nadie sigue el canal todavía.';

  @override
  String get channelRoleAdmin => 'Admin';

  @override
  String get channelMakeAdmin => 'Nombrar admin';

  @override
  String get channelRemoveAdmin => 'Quitar como admin';

  @override
  String get channelInviteAdmin => 'Invitar a un contacto como admin';

  @override
  String get channelInviteAdminSent => 'Invitación enviada.';

  @override
  String get channelActionFailed => 'No funcionó. Inténtalo de nuevo.';

  @override
  String get channelTransfer => 'Ceder el canal';

  @override
  String get channelTransferHint =>
      'Elige un admin. Para cederlo a otra persona, nómbrala admin primero.';

  @override
  String get channelTransferNoAdmin =>
      'Aún no hay admins: nombra primero a un seguidor.';

  @override
  String channelTransferTitle(String name) {
    return '¿Ceder el canal a $name?';
  }

  @override
  String channelTransferBody(String name) {
    return '$name será el creador. Seguirás como admin, pero ya no podrás gestionar admins ni ceder el canal.';
  }

  @override
  String get channelTransferConfirm => 'Ceder';

  @override
  String get channelTransferDone => 'El canal ha sido cedido.';

  @override
  String get channelAdminInvitationsTitle => 'Invitaciones para administrar';

  @override
  String channelAdminInvitationBody(String channel) {
    return 'Te invitan a administrar «$channel».';
  }

  @override
  String get channelAdminAccept => 'Aceptar';

  @override
  String get channelAdminDecline => 'Rechazar';

  @override
  String get channelTranslate => 'Traducir';

  @override
  String get channelShowOriginal => 'Ver original';

  @override
  String get channelTranslateFailed => 'Traducción no disponible por ahora.';

  @override
  String get comFilter => 'Comunidades';

  @override
  String get comNewCommunityHint =>
      'Reúne varios grupos en torno a un mismo tema';

  @override
  String get comAnnouncements => 'Anuncios';

  @override
  String comMembersAndGroups(int members, int groups) {
    String _temp0 = intl.Intl.pluralLogic(
      members,
      locale: localeName,
      other: '$members miembros',
      one: '1 miembro',
    );
    String _temp1 = intl.Intl.pluralLogic(
      groups,
      locale: localeName,
      other: '$groups grupos',
      one: '1 grupo',
      zero: 'ningún grupo',
    );
    return '$_temp0 · Anuncios y $_temp1';
  }

  @override
  String comSeeAllGroups(int count) {
    return 'Ver los $count grupos';
  }

  @override
  String get comNoMessageYet => 'Aún no hay mensajes';

  @override
  String get comYesterday => 'Ayer';

  @override
  String get comEmptyTitle => 'Aún no hay comunidades';

  @override
  String get comEmptyBody =>
      'Una comunidad reúne varios grupos en torno a un mismo tema: tu escuela, tu barrio, tu asociación.';

  @override
  String get comCreateCta => 'Crear una comunidad';

  @override
  String get comEmptyLinkHint =>
      '¿Recibiste un enlace? Ábrelo en el chat donde te lo enviaron.';

  @override
  String get comIntroTitle => 'Reúne tus grupos en una comunidad';

  @override
  String get comIntroBody =>
      'Para una escuela, un barrio, una asociación: un solo lugar para todos y grupos por tema.';

  @override
  String get comIntroAnnounceTitle => 'Un anuncio para todos';

  @override
  String get comIntroAnnounceBody =>
      'El grupo Anuncios envía tus mensajes a todos los miembros de una vez.';

  @override
  String get comIntroGroupsTitle => 'Grupos por tema';

  @override
  String get comIntroGroupsBody =>
      'Clases, salidas, coche compartido: cada uno se une a los que le interesan.';

  @override
  String get comIntroNumbersTitle => 'Números protegidos';

  @override
  String get comIntroNumbersBody =>
      'Un miembro solo ve los números en sus propios grupos. En otros lugares, ve el nombre de perfil.';

  @override
  String get comIntroControlTitle => 'Tú tienes el control';

  @override
  String get comIntroControlBody =>
      'Los administradores validan a los nuevos miembros y los grupos propuestos.';

  @override
  String get comStart => 'Empezar';

  @override
  String get comStepName => 'Nombre';

  @override
  String get comStepGroups => 'Grupos';

  @override
  String get comStepCheck => 'Revisar';

  @override
  String get comStepSubtitleName => 'nombre y descripción';

  @override
  String get comStepSubtitleGroups => 'grupos';

  @override
  String get comStepSubtitleCheck => 'revisar';

  @override
  String comStepOf(int step, int total, String label) {
    return 'Paso $step de $total · $label';
  }

  @override
  String get comContinue => 'Continuar';

  @override
  String comContinueWithGroups(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count grupos',
      one: '1 grupo',
    );
    return 'Continuar con $_temp0';
  }

  @override
  String get comCreateCommunity => 'Crear la comunidad';

  @override
  String get comPhotoTitle => 'Foto de la comunidad';

  @override
  String get comPhotoHint =>
      'Opcional. Se muestra cuadrada, para distinguirla de un grupo.';

  @override
  String comNameCounter(int count, int max) {
    return '$count de $max caracteres';
  }

  @override
  String get comDescriptionLabel => 'Descripción';

  @override
  String get comPublicInfoNote =>
      'El nombre, la foto y la descripción son visibles para cualquiera que reciba el enlace de invitación.';

  @override
  String get comNewGroupHint => 'Nace directamente en la comunidad';

  @override
  String get comYourGroups => 'Tus grupos';

  @override
  String get comYourGroupsShort => 'Tus grupos';

  @override
  String get comOnlyAdminGroups =>
      'Solo se pueden añadir los grupos que administras.';

  @override
  String comMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count miembros',
      one: '1 miembro',
    );
    return '$_temp0';
  }

  @override
  String get comAnnouncementsCreatedNote =>
      'El grupo Anuncios se crea automáticamente: todos los miembros de los grupos añadidos lo reciben.';

  @override
  String get comCreatedByYou => 'Comunidad · creada por ti';

  @override
  String get comCheckGroups => 'Grupos';

  @override
  String get comCheckMembers => 'Miembros';

  @override
  String get comCheckAdmin => 'Administración';

  @override
  String get comCheckWhoAddsGroups => 'Quién añade grupos';

  @override
  String get comCheckNewMembers => 'Nuevos miembros';

  @override
  String comAnnouncementsPlus(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count grupos',
      one: '1 grupo',
      zero: 'ningún grupo',
    );
    return 'Anuncios + $_temp0';
  }

  @override
  String comAnnouncementsPlusShort(int count) {
    return 'Anuncios + $count';
  }

  @override
  String comPeople(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count personas',
      one: '1 persona',
    );
    return '$_temp0';
  }

  @override
  String get comYou => 'Tú';

  @override
  String get comTheAdmins => 'Los administradores';

  @override
  String get comAdminsShort => 'Admins';

  @override
  String get comValidatedByAdmin => 'Validados por un admin';

  @override
  String comMembersWarned(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Los $count miembros reciben un aviso',
      one: 'El miembro recibe un aviso',
    );
    return '$_temp0 en su grupo. Ahora reciben los anuncios y pueden salir de la comunidad cuando quieran.';
  }

  @override
  String get comReadyTitle => 'Tu comunidad está lista';

  @override
  String comReadyBody(String name, int groups, int members) {
    String _temp0 = intl.Intl.pluralLogic(
      groups,
      locale: localeName,
      other: '$groups grupos',
      one: '1 grupo',
      zero: 'ningún grupo',
    );
    String _temp1 = intl.Intl.pluralLogic(
      members,
      locale: localeName,
      other: 'Los $members miembros han recibido un aviso',
      one: '1 miembro',
    );
    return '$name: Anuncios y $_temp0. $_temp1.';
  }

  @override
  String get comInviteOthers => 'Invitar a otras personas';

  @override
  String get comInviteOthersBody =>
      'Comparte el enlace: cada persona ve una vista previa y luego un administrador valida su entrada.';

  @override
  String get comCopy => 'Copiar';

  @override
  String get comShare => 'Compartir';

  @override
  String get comSave => 'Guardar';

  @override
  String get comQrCode => 'Código QR';

  @override
  String get comLinkCopied => 'Enlace copiado';

  @override
  String get comOpenCommunity => 'Abrir la comunidad';

  @override
  String get comWriteFirstAnnouncement => 'Escribir el primer anuncio';

  @override
  String get comQrSaved => 'Código QR guardado en tus fotos';

  @override
  String get comResetLink => 'Restablecer el enlace';

  @override
  String get comResetLinkHint =>
      'El enlace y el código anteriores dejan de funcionar';

  @override
  String get comResetLinkConfirm => 'Restablecer';

  @override
  String get comInviteLinkTitle => 'Enlace de invitación';

  @override
  String get comNoLink => 'No hay ningún enlace activo por ahora.';

  @override
  String get comApproveMembers => 'Aprobar a los nuevos miembros';

  @override
  String get comApproveMembersHint => 'Un administrador valida cada entrada';

  @override
  String get comApproveMembersLinkHint =>
      'Recomendado para una escuela o una asociación';

  @override
  String get comLinkOutsideNote =>
      'Fuera de Pokou, el enlace abre una página de vista previa que invita a instalar la aplicación.';

  @override
  String get comNoLongerMember => 'Ya no formas parte de esta comunidad.';

  @override
  String comHeaderSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count miembros',
      one: '1 miembro',
    );
    return 'Comunidad · $_temp0';
  }

  @override
  String get comManageTitle => 'Gestionar la comunidad';

  @override
  String get comInfoTitle => 'Información de la comunidad';

  @override
  String get comDeactivatedNote =>
      'Esta comunidad se ha desactivado. Sus grupos siguen sin ella; Anuncios sigue legible, solo lectura.';

  @override
  String get comWelcomeMember =>
      '¡Bienvenido! Recibes los anuncios de la comunidad. Únete a los grupos que te interesen.';

  @override
  String get comOtherGroups => 'Otros grupos';

  @override
  String get comGroupsToJoin => 'Grupos a los que puedes unirte';

  @override
  String comMembersOnRequest(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count miembros',
      one: '1 miembro',
    );
    return '$_temp0 · bajo solicitud';
  }

  @override
  String get comRequested => 'Solicitado';

  @override
  String get comAsk => 'Pedir';

  @override
  String get comJoin => 'Unirse';

  @override
  String get comOnRequestNote =>
      'Los grupos «bajo solicitud» se abren tras el visto bueno de un administrador del grupo.';

  @override
  String get comInvite => 'Invitar';

  @override
  String get comGroup => 'Grupo';

  @override
  String get comMembers => 'Miembros';

  @override
  String get comRequests => 'Solicitudes';

  @override
  String get comGroupRequestSent =>
      'Solicitud enviada a los administradores del grupo.';

  @override
  String get comCommunityGroup => 'Grupo de la comunidad';

  @override
  String comMembersCreatedBy(int count, String name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count miembros',
      one: '1 miembro',
    );
    return '$_temp0 · creado por $name';
  }

  @override
  String comContactsInGroup(String names, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count contactos tuyos más',
      one: '1 contacto tuyo más',
    );
    return '$names y $_temp0';
  }

  @override
  String comGroupVisibilityNote(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count miembros',
      one: '1 miembro',
    );
    return 'En este grupo, tu nombre y tu número serán visibles para sus $_temp0.';
  }

  @override
  String get comAskToJoin => 'Pedir unirse';

  @override
  String get comJoinGroup => 'Unirse al grupo';

  @override
  String get comNotNow => 'Ahora no';

  @override
  String get comPermissions => 'Permisos';

  @override
  String get comWhoAddsGroups => 'Quién añade grupos';

  @override
  String get comEveryone => 'Todos';

  @override
  String get comEveryoneShort => 'todos';

  @override
  String get comMembersProposeHint => 'Los miembros proponen, un admin valida';

  @override
  String get comOnlyAdminsAddGroups => 'Solo los administradores añaden grupos';

  @override
  String get comPrivateReplies => 'Respuestas privadas a los anuncios';

  @override
  String get comPrivateRepliesHint => 'Los miembros responden solo al autor';

  @override
  String get comNamePhotoDescription => 'Nombre, foto y descripción';

  @override
  String get comAdminsOnly => 'Solo administradores';

  @override
  String get comGroupsTitle => 'Grupos';

  @override
  String get comMembersAndAdmins => 'Miembros y administradores';

  @override
  String get comPendingRequests => 'Solicitudes pendientes';

  @override
  String get comLinkActive => 'Activo';

  @override
  String get comLinkInactive => 'Inactivo';

  @override
  String get comDeactivate => 'Desactivar la comunidad';

  @override
  String get comGroupsKeepSettings =>
      'Cada grupo conserva sus propios administradores y ajustes, modo prueba incluido.';

  @override
  String comNameAndMembers(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count miembros',
      one: '1 miembro',
    );
    return '$name · $_temp0';
  }

  @override
  String get comAddOneOfYourGroups => 'Añadir uno de tus grupos';

  @override
  String comInCommunity(String groups) {
    return 'En la comunidad · $groups';
  }

  @override
  String get comFixed => 'Fijo';

  @override
  String get comRemove => 'Quitar';

  @override
  String get comRemoveGroupNote =>
      'Quitar un grupo no lo elimina: vuelve a ser un grupo independiente.';

  @override
  String comAddGroups(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count grupos',
      one: '1 grupo',
    );
    return 'Añadir $_temp0';
  }

  @override
  String comAgoMinutes(int count) {
    return 'hace $count min';
  }

  @override
  String comAgoHours(int count) {
    return 'hace $count h';
  }

  @override
  String comAgoDays(int count) {
    return 'hace $count d';
  }

  @override
  String comProposedBy(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count miembros',
      one: '1 miembro',
    );
    return 'Propuesto por $name · $_temp0';
  }

  @override
  String comByCommunityLink(String ago) {
    return 'Por el enlace de la comunidad · $ago';
  }

  @override
  String get comRefuse => 'Rechazar';

  @override
  String get comAccept => 'Aceptar';

  @override
  String get comNoRequests => 'No hay solicitudes pendientes.';

  @override
  String get comNewMembers => 'Nuevos miembros';

  @override
  String get comProposedGroups => 'Grupos propuestos';

  @override
  String get comRefusedNote =>
      'Quienes ven su solicitud rechazada no reciben detalles: ven «Solicitud no aceptada».';

  @override
  String get comRequestNotAccepted => 'Solicitud no aceptada';

  @override
  String comMemberSince(String date) {
    return 'Miembro desde el $date';
  }

  @override
  String comWriteTo(String name) {
    return 'Escribir a $name';
  }

  @override
  String get comSeeProfile => 'Ver el perfil';

  @override
  String get comMakeAdmin => 'Nombrar administrador de la comunidad';

  @override
  String get comMakeAdminHint =>
      'Podrá gestionar los grupos, los miembros y los anuncios';

  @override
  String get comDismissAdmin => 'Quitar el rol de administrador';

  @override
  String get comRemoveFromCommunity => 'Quitar de la comunidad';

  @override
  String comRemoveFromCommunityHint(String name) {
    return '$name también sale de sus grupos de la comunidad';
  }

  @override
  String get comMemberMenuNote =>
      'Solo los administradores ven este menú. La persona quitada ve «Ya no formas parte de esta comunidad».';

  @override
  String get comCreator => 'Creador';

  @override
  String get comAdmin => 'Admin';

  @override
  String get comAdmins => 'Administradores';

  @override
  String get comSearchMember => 'Buscar un miembro';

  @override
  String get comNumbersVisibleNote =>
      'Ves los números porque eres administrador. Un miembro solo los ve en sus propios grupos.';

  @override
  String get comDeactivated => 'Comunidad desactivada.';

  @override
  String comDeactivateTitle(String name) {
    return '¿Desactivar $name?';
  }

  @override
  String get comDeactivateBody =>
      'Los grupos no desaparecen: solo se detiene la comunidad que los une.';

  @override
  String get comWhatChanges => 'Qué cambia';

  @override
  String comDeactivateGroupsStay(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Los $count grupos se quedan',
      one: 'El grupo se queda',
      zero: 'Los grupos se quedan',
    );
    return '$_temp0, con sus miembros y mensajes: vuelven a ser grupos independientes.';
  }

  @override
  String get comDeactivateReadOnly =>
      'Anuncios pasa a solo lectura: cada uno conserva el historial.';

  @override
  String get comDeactivateLinkStops =>
      'El enlace de invitación y el código QR dejan de funcionar.';

  @override
  String comDeactivateMembersWarned(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Los $count miembros reciben un aviso.',
      one: 'El miembro recibe un aviso.',
    );
    return '$_temp0';
  }

  @override
  String get comDefinitive => 'Entiendo que es definitivo.';

  @override
  String comCreatedByOn(String name, String date) {
    return 'creada por $name el $date';
  }

  @override
  String comCreatedBy(String name) {
    return 'creada por $name';
  }

  @override
  String get comAnnouncementNotifications => 'Notificaciones de anuncios';

  @override
  String get comNumberPrivacy =>
      'Tu número es visible para los administradores y los miembros de tus grupos. En el resto de la comunidad, se ve tu nombre de perfil.';

  @override
  String comLeaveBody(String name, String groups) {
    return 'Sales de $name y de los grupos en los que estás: $groups.';
  }

  @override
  String get comLeaveNote =>
      'Solo se avisa a los administradores. Conservas el historial de tus chats.';

  @override
  String get comStay => 'Quedarme';

  @override
  String get comReport => 'Denunciar la comunidad';

  @override
  String get comReportBody =>
      'El equipo de Pokou revisará esta comunidad. Los administradores no sabrán quién la denunció.';

  @override
  String get comReportConfirm => 'Denunciar';

  @override
  String get comReported => 'Gracias, la comunidad ha sido denunciada.';

  @override
  String get comJoinCommunity => 'Unirse a la comunidad';

  @override
  String get comJoinRequestSent =>
      'Solicitud enviada: un administrador debe validar tu entrada.';

  @override
  String get comOnRequest => 'bajo solicitud';

  @override
  String get comInviteNumberNote =>
      'Tu número solo se muestra a los administradores y a los miembros de los grupos a los que te unas.';

  @override
  String get comAnnouncementsAdminsOnly =>
      'Solo los administradores envían anuncios.';

  @override
  String get comAnnouncementsLongPress =>
      'Mantén pulsado un anuncio para reaccionar o responder en privado a su autor.';

  @override
  String get forwardContactNotToGroup =>
      'Una ficha de contacto no se reenvía a un grupo: todos los miembros verían el número.';

  @override
  String proofLowerTierTitle(String name) {
    return '$name tiene el control';
  }

  @override
  String proofLowerTierBody(String name) {
    return '$name tiene un plan Pokou certificado superior al tuyo: en vuestra conversación, ese plan decide el modo prueba. Pásate al mismo plan para tener el control.';
  }

  @override
  String proofUpgradeDifference(String plan, String amount) {
    return '$plan: solo la diferencia, $amount IVA incl.';
  }

  @override
  String get proofUpgradeAction => 'Pasar al plan superior';

  @override
  String get proofUpgradeDecline => 'Dejarle el control';

  @override
  String proofLeaveHand(String name) {
    return 'De acuerdo: $name mantiene el control del modo prueba.';
  }

  @override
  String get proofProForcedTitle => 'Modo prueba automático';

  @override
  String get proofProForcedBody =>
      'Conversación con un Pokou certificado Pro: el modo prueba se activa automáticamente y no puede desactivarse mientras uno de vosotros sea Pro.';

  @override
  String get proofProForcedNotice =>
      'Modo prueba activado automáticamente: conversación con un Pokou certificado Pro';

  @override
  String get dmDisappearingTitle => 'Mensajes temporales';

  @override
  String get dmDisappearingHint =>
      'Tus nuevos mensajes en esta conversación desaparecerán tras el tiempo elegido.';

  @override
  String dmDisappearingCertifiedWarning(String name) {
    return '$name es Pokou certificado: $name seguirá viendo estos mensajes después de que desaparezcan para ti.';
  }

  @override
  String get dmDisappearingFailed =>
      'No se pudieron cambiar los mensajes temporales.';

  @override
  String get presenceOnlineNow => 'en línea';

  @override
  String presenceLastSeenToday(String time) {
    return 'visto hoy a las $time';
  }

  @override
  String presenceLastSeenOn(String date) {
    return 'visto el $date';
  }

  @override
  String get groupReceiptsReadBy => 'Leído por';

  @override
  String get groupReceiptsDeliveredTo => 'Entregado a';

  @override
  String get groupReceiptsRemaining => 'Aún sin entregar';

  @override
  String get groupReceiptsLoadFailed =>
      'No se pudo cargar la información del mensaje.';

  @override
  String get storageSaveToGallery => 'Guardar en la galería';

  @override
  String get storageSaveToGallerySub => 'Fotos recibidas, automáticamente';

  @override
  String get privacyScreenshots => 'Capturas de pantalla';

  @override
  String get privacyScreenshotsSub =>
      'Bloqueadas en tu foto de perfil y tus estados';

  @override
  String get aboutCopyright =>
      '© 2026 P & ASSOCIÉS. Todos los derechos reservados.';

  @override
  String get babaConsentTitle => 'Hablar con Baba';

  @override
  String get babaConsentBody =>
      'Baba es una inteligencia artificial. Los mensajes que le escribes se envían a su servicio de IA para que te responda. No lee tus otros chats. ¿Estás de acuerdo?';

  @override
  String get babaConsentAccept => 'Acepto';

  @override
  String get babaConsentDecline => 'Ahora no';

  @override
  String get notifLockedPhone => 'Teléfono bloqueado';

  @override
  String get notifLockedPhoneSub =>
      'Suena y vibra hasta que respondas o rechaces';

  @override
  String get dossierCardCourier => 'Tu solicitud de Win Pokou';

  @override
  String dossierCardPharmacy(String name) {
    return '$name en Honam';
  }

  @override
  String dossierCardPoints(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count puntos',
      one: '1 punto',
    );
    return 'Expediente por retomar · $_temp0';
  }

  @override
  String get dossierTitleCourier => 'Tu expediente por retomar';

  @override
  String get dossierTitlePharmacy => 'Su expediente por retomar';

  @override
  String get dossierSubCourier => 'Solicitud de Win Pokou';

  @override
  String dossierSubPharmacy(String name) {
    return 'Alta de $name';
  }

  @override
  String dossierIntroCourier(String reviewed, String due, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'estos $count puntos',
      one: 'este punto',
    );
    return 'El soporte revisó tu solicitud el $reviewed. Retoma $_temp0 antes del $due para activar tu modo repartidor.';
  }

  @override
  String dossierIntroPharmacy(String reviewed, String due, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'estos $count puntos',
      one: 'este punto',
    );
    return 'El soporte revisó su expediente el $reviewed. Retome $_temp0 antes del $due para abrir su farmacia en Honam.';
  }

  @override
  String get dossierPieceId => 'Documento de identidad';

  @override
  String get dossierPieceSelfie => 'Selfie';

  @override
  String get dossierPieceLicense => 'Permiso de conducir';

  @override
  String get dossierPieceAuthorization => 'Autorización de apertura';

  @override
  String get dossierPieceOrder => 'Inscripción en el Colegio';

  @override
  String get dossierRefusedF => 'Rechazada';

  @override
  String get dossierRefusedM => 'Rechazado';

  @override
  String get dossierRequested => 'Solicitado';

  @override
  String get dossierReplace => 'Reemplazar';

  @override
  String get dossierAdd => 'Añadir';

  @override
  String dossierSupportFrom(String date) {
    return 'Soporte Honam · $date';
  }

  @override
  String get dossierAlreadyValidated => 'Ya validado';

  @override
  String get dossierStart => 'Empezar';

  @override
  String dossierOkNameAddress(String name, String address) {
    return '$name · $address';
  }

  @override
  String get dossierOkLicense => 'N.º de autorización de ejercicio';

  @override
  String dossierOkWallet(String wallet) {
    return 'Cuenta Mobile Money $wallet';
  }

  @override
  String dossierOkPlan(String plan) {
    return 'Fórmula $plan';
  }

  @override
  String dossierStepOf(int index, int total) {
    return 'Expediente por retomar · $index de $total';
  }

  @override
  String get dossierReplaceTitleCourier => 'Reemplaza tu documento';

  @override
  String get dossierSelfieTitle => 'Vuelve a hacerte el selfie';

  @override
  String get dossierLicenseTitle => 'Tu permiso de conducir';

  @override
  String dossierBannerRefusedF(String reason) {
    return 'Documento rechazado: $reason';
  }

  @override
  String dossierBannerRefusedM(String reason) {
    return 'Documento rechazado: $reason';
  }

  @override
  String get dossierReasonIllegible => 'ilegible';

  @override
  String get dossierReasonExpiredF => 'caducada';

  @override
  String get dossierReasonExpiredM => 'caducado';

  @override
  String get dossierReasonNameMismatch =>
      'nombre distinto del titular de la cuenta Mobile Money';

  @override
  String get dossierReasonIncompleteF => 'incompleta';

  @override
  String get dossierReasonIncompleteM => 'incompleto';

  @override
  String get dossierReasonOther => 'otro motivo';

  @override
  String get dossierSentenceCourierIllegible =>
      'Tu documento es ilegible. Envía una foto nítida.';

  @override
  String get dossierSentenceCourierExpired =>
      'Tu documento ha caducado. Envía uno en vigor.';

  @override
  String get dossierSentenceCourierNameMismatch =>
      'El nombre no coincide con el titular de tu cuenta Mobile Money.';

  @override
  String get dossierSentenceCourierIncomplete =>
      'El documento está incompleto: deben verse las cuatro esquinas.';

  @override
  String get dossierSentenceCourierOther =>
      'El soporte te explica el motivo más abajo.';

  @override
  String get dossierSentencePharmacyIllegible =>
      'Documento ilegible: envíe una foto nítida o el PDF.';

  @override
  String get dossierSentencePharmacyExpired =>
      'Documento caducado: envíe uno en vigor.';

  @override
  String get dossierSentencePharmacyNameMismatch =>
      'El nombre no coincide con el titular de la cuenta Mobile Money de la farmacia.';

  @override
  String get dossierSentencePharmacyIncomplete =>
      'Documento incompleto: debe verse el documento entero, con sello y firma.';

  @override
  String get dossierSentencePharmacyOther =>
      'El soporte le explica el motivo más abajo.';

  @override
  String get dossierIdTip1 => 'Documento en vigor';

  @override
  String get dossierIdTip2 => 'Las cuatro esquinas visibles, sin reflejos';

  @override
  String get dossierIdTip3 =>
      'El mismo nombre que el titular de tu cuenta Mobile Money';

  @override
  String get dossierCourierDeleteNote =>
      'El documento rechazado se elimina. El nuevo se cifra y se elimina 30 días después de la decisión.';

  @override
  String get dossierTakePhoto => 'Hacer una foto';

  @override
  String get dossierReadable => 'Legible';

  @override
  String dossierCapturedReadable(String piece) {
    return '$piece · legible';
  }

  @override
  String get dossierSelfieTip1 => 'Tu cara entera, de frente';

  @override
  String get dossierSelfieTip2 => 'Buena luz, sin gafas ni casco';

  @override
  String get dossierWhyTitle => '¿Por qué este documento?';

  @override
  String get dossierPhotoFront => 'Fotografiar el anverso';

  @override
  String get dossierPhotoBack => 'Fotografiar el reverso';

  @override
  String get dossierFrontReadable => 'Anverso · legible';

  @override
  String get dossierBackReadable => 'Reverso · legible';

  @override
  String get dossierValidUntil => 'Válido hasta';

  @override
  String get dossierValidUntilHint => 'La fecha que figura en tu permiso';

  @override
  String get dossierLicenseTip1 => 'Permiso a tu nombre y en vigor';

  @override
  String get dossierLicenseTip2 => 'Categoría A visible';

  @override
  String get dossierNoLicense => '¿Sin permiso? Reparte en bici o a pie';

  @override
  String get dossierTransportTitle => '¿Repartir en bici o a pie?';

  @override
  String get dossierTransportBody =>
      'Elige tu medio de transporte. Se retira la solicitud del permiso y los pedidos se adaptan.';

  @override
  String get dossierPhotograph => 'Fotografiar';

  @override
  String get dossierChoosePdf => 'Elegir un PDF';

  @override
  String dossierFileAdded(String name) {
    return '$name · añadido hoy';
  }

  @override
  String get dossierAuthTip1 =>
      'El documento entero, con sello y firma visibles';

  @override
  String get dossierAuthTip2 =>
      'El número del decreto idéntico al de su expediente';

  @override
  String get dossierAuthTip3 =>
      'Una foto plana, sin reflejos, o el PDF recibido del ministerio';

  @override
  String get dossierPharmacyDeleteNote =>
      'El documento rechazado se elimina. El nuevo solo sirve para verificar su farmacia.';

  @override
  String get dossierHolder => 'Farmacéutico titular';

  @override
  String get dossierHolderHint => 'Tal como figura en el certificado';

  @override
  String get dossierOrderAccepted =>
      'Documento aceptado: el certificado de inscripción en el Colegio del año en curso, o el carné profesional.';

  @override
  String get dossierReviewTitle => 'Revisar y reenviar';

  @override
  String get dossierReviewIntroCourier =>
      'Revisa tus cambios antes de reenviar tu expediente al soporte.';

  @override
  String get dossierReviewIntroPharmacy =>
      'Revise sus cambios antes de reenviar el expediente al soporte.';

  @override
  String dossierToReverify(int count) {
    return 'Por revisar · $count';
  }

  @override
  String get dossierNew => 'Nuevo';

  @override
  String get dossierToProvide => 'Por aportar';

  @override
  String get dossierModify => 'Modificar';

  @override
  String get dossierValidatedUnchanged => 'Ya validado, sin cambios';

  @override
  String get dossierCertifyCourier =>
      'Certifico que estos documentos son míos y están en vigor';

  @override
  String get dossierCertifyPharmacy =>
      'Certifico que estos documentos son auténticos y están al día';

  @override
  String get dossierResendCourier => 'Reenviar mi expediente';

  @override
  String get dossierResendPharmacy => 'Reenviar el expediente';

  @override
  String dossierLineLicense(String year) {
    return 'Categoría A · válido hasta $year';
  }

  @override
  String get dossierSentTitle => 'Expediente reenviado';

  @override
  String dossierSentIntroCourier(int count, int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'El soporte vuelve a revisar solo los $count documentos que cambiaste, en $hours h.',
      one:
          'El soporte vuelve a revisar solo el documento que cambiaste, en $hours h.',
    );
    return '$_temp0';
  }

  @override
  String dossierSentIntroPharmacy(int count, int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'El soporte vuelve a revisar solo los $count documentos que cambió, en $hours h.',
      one:
          'El soporte vuelve a revisar solo el documento que cambió, en $hours h.',
    );
    return '$_temp0';
  }

  @override
  String get dossierTlSentCourier => 'Solicitud enviada';

  @override
  String get dossierTlSentPharmacy => 'Expediente enviado';

  @override
  String get dossierTlResume => 'Expediente por retomar';

  @override
  String dossierTlResumeSub(String date, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count puntos',
      one: '1 punto',
    );
    return '$date · $_temp0';
  }

  @override
  String dossierTodayAt(String time) {
    return 'Hoy, $time';
  }

  @override
  String get dossierTlRecheck => 'Nueva verificación';

  @override
  String dossierTlRecheckSub(String date) {
    return 'A más tardar el $date';
  }

  @override
  String get dossierTlCourierEnd => 'Modo repartidor activado';

  @override
  String get dossierTlCourierEndSub => 'Pasas a «Disponible» cuando quieras';

  @override
  String get dossierTlPharmacyEnd => 'Factura de la fórmula y apertura';

  @override
  String get dossierTlPharmacyEndSub =>
      'La envía su comercial, tras la validación';

  @override
  String get dossierSentNoteCourier =>
      'Recibes una notificación con la decisión. Si un documento vuelve a ser rechazado, lo verás aquí, con el motivo.';

  @override
  String get dossierSentNotePharmacy =>
      'Recibe una notificación con la decisión. Si un documento vuelve a ser rechazado, lo verá aquí, con el motivo.';

  @override
  String koryXLinkReceivedFrom(String name) {
    return 'Enlace recibido de $name';
  }

  @override
  String koryXJoinChatNote(String group) {
    return 'Al unirte, entras también en la conversación «$group».';
  }

  @override
  String koryFinishJournalNoteGroup(String group) {
    return 'Los participantes reciben el aviso en la conversación $group. El diario guarda la fecha y tu elección.';
  }

  @override
  String koryTActExtended(String title, String date) {
    return '«$title» se prolonga hasta el $date';
  }

  @override
  String get koryXNoChatMembersNote =>
      'Sin conversación vinculada, añades tú a cada miembro, desde tus contactos o por su número. Quienes no están en Pokou reciben un SMS de invitación.';

  @override
  String get koryXPickContactsTitle => 'Elegir en mis contactos';

  @override
  String get koryXPickContactsSub =>
      'Marca a las personas de tu teléfono. Las que están en Pokou aparecen señaladas.';

  @override
  String get koryXNotInContacts =>
      '¿No está en tus contactos? Escribe su número';

  @override
  String get koryXPlusActivatedBy => 'Kory Plus, activado por cada miembro';

  @override
  String get koryXPlusOnceOpen => 'Una sola vez, para abrir la tontina.';

  @override
  String get koryXPlusToActivate => 'Por activar para unirte';

  @override
  String get koryXPlusOncePerMember => 'una sola vez, por cada miembro';

  @override
  String koryXPlusActivatedOf(String count, String total) {
    return '$count de $total miembros lo han activado';
  }

  @override
  String get koryXPlusActivateTest => 'Activar Kory Plus (prueba)';

  @override
  String get koryXPlusActive => 'Activado';

  @override
  String koryXPlusStartsWhenAll(String total) {
    return 'La tontina empieza cuando los $total han activado Kory Plus. Si no, la activación sigue vigente para otra tontina.';
  }

  @override
  String koryXPlusRemindMembers(String count) {
    return 'Recordar a los $count miembros';
  }

  @override
  String koryCurYourCurrency(String prefix) {
    return 'Tu moneda · según tu número $prefix';
  }

  @override
  String get koryCurChange => 'Cambiar';

  @override
  String get koryCurTitle => 'Tu moneda';

  @override
  String get koryCurIntro =>
      'Pokou te propone la moneda de tu número. Cámbiala si pagas desde otro país: los medios de pago se adaptan.';

  @override
  String koryCurFromNumber(String prefix) {
    return 'Según tu número $prefix';
  }

  @override
  String get koryCurOthers => 'Otras monedas';

  @override
  String get koryCurEur => 'Euro';

  @override
  String get koryCurEurSub =>
      'Tarjeta, Wero o transferencia · relevo en Europa';

  @override
  String get koryCurXof => 'Franco CFA (XOF)';

  @override
  String get koryCurXofSub => 'Togo, Costa de Marfil, Benín… · Mobile Money';

  @override
  String get koryCurXaf => 'Franco CFA (XAF)';

  @override
  String get koryCurXafSub => 'Camerún, Gabón, Congo… · Mobile Money';

  @override
  String get koryCurUsd => 'Dólar estadounidense';

  @override
  String get koryCurGbp => 'Libra esterlina';

  @override
  String get koryCurCardOrTransfer => 'Tarjeta o servicio de transferencia';

  @override
  String get koryCurNote =>
      'La colecta cuenta en francos CFA. Entre el euro y el franco CFA la tasa es fija; para otras monedas, la equivalencia es indicativa.';

  @override
  String get koryCurValidate => 'Confirmar';

  @override
  String koryCurAmountToReceive(String name) {
    return 'Importe que recibe $name';
  }

  @override
  String koryCurEquivalent(String amount) {
    return '≈ $amount · tasa fija: 1 € = 655,957 FCFA · sin comisiones';
  }

  @override
  String get koryCurEquivalentOther =>
      'La equivalencia en tu moneda es indicativa: depende de tu servicio de transferencia o de tu banco.';

  @override
  String get koryAccSimplest => 'Lo más simple: paga al relevo';

  @override
  String get koryAccOneTransfer => 'una sola transferencia';

  @override
  String koryAccRelayEurope(String details) {
    return 'Relevo en Europa · $details';
  }

  @override
  String koryAccOrIban(String iban) {
    return 'o transferencia a su IBAN · $iban';
  }

  @override
  String koryAccRelayExplain(String relay, String collector) {
    return '$relay agrupa los pagos de Europa y envía una sola transferencia a $collector: las comisiones se pagan una sola vez.';
  }

  @override
  String koryAccDirectlyTo(String name) {
    return 'O directamente a $name';
  }

  @override
  String koryAccDirectOnlyTo(String name) {
    return 'Directamente a $name';
  }

  @override
  String koryAccDirectIntl(String operator, String amount) {
    return 'Con un servicio de transferencia internacional que entrega en $operator. Indica $amount a recibir y la referencia.';
  }

  @override
  String get koryAccAcceptsAllZone =>
      'Acepta todos los operadores de la zona UEMOA';

  @override
  String koryAccNoticeIntl(String name) {
    return 'Pokou no transfiere dinero. Solo cuenta el importe recibido, en FCFA: $name lo confirma al recibirlo. Las comisiones de tu servicio o banco corren por tu cuenta.';
  }

  @override
  String get koryAccTitle => 'Cuentas de recepción';

  @override
  String get koryAccOnePerZone => 'uno por zona';

  @override
  String get koryAccWestAfrica => 'África Occidental · Mobile Money';

  @override
  String get koryAccRelayOptional => 'Relevo en Europa · opcional';

  @override
  String get koryAccEuropeDirect => 'Europa · cuenta del colector';

  @override
  String get koryAccVerified => 'verificado';

  @override
  String get koryAccAccepted => 'aceptó';

  @override
  String get koryAccPending => 'pendiente';

  @override
  String get koryAccAdd => 'Añadir una cuenta o un relevo';

  @override
  String get koryAccSingleTransfer =>
      'Una sola transferencia agrupada hacia ti';

  @override
  String get koryAccAddTitle => 'Cuenta de recepción en Europa';

  @override
  String get koryAccMethod => 'Medio';

  @override
  String get koryAccIdWero => 'Número o correo de Wero';

  @override
  String get koryAccIdIban => 'IBAN';

  @override
  String get koryAccViaRelay => 'A través de un relevo';

  @override
  String get koryAccRelayHint =>
      'Un relevo agrupa los pagos de Europa y te envía una sola transferencia. Debe aceptar.';

  @override
  String get koryAccChooseRelay => 'Elegir el relevo';

  @override
  String get koryAccSave => 'Añadir';

  @override
  String get koryAccRemove => 'Quitar esta cuenta';

  @override
  String get koryAccInvalid =>
      'Cuenta no válida: revisa el identificador introducido.';

  @override
  String koryAccRelayInvite(String name) {
    return '$name te propone ser relevo en Europa: agrupas los pagos y envías una sola transferencia al colector.';
  }

  @override
  String get koryAccAccept => 'Aceptar';

  @override
  String get koryAccDecline => 'Rechazar';

  @override
  String get koryAccRelayRole => 'Relevo';

  @override
  String get koryAccCopyIban => 'Copiar el IBAN';

  @override
  String get koryHomeReassure =>
      'Pokou nunca toca el dinero: cada uno paga desde su Mobile Money.';

  @override
  String get koryHomeCreateSection => 'Crear';

  @override
  String get koryTileCagnotteHint => 'Cada uno da lo que quiere';

  @override
  String get koryTileCotisationHint => 'El mismo importe en cada vencimiento';

  @override
  String get koryTileTontineHint => 'Cada uno recibe a su turno';

  @override
  String get koryTileNoFees => 'Sin comisiones';

  @override
  String get koryTilePlusTag => 'Kory Plus';

  @override
  String get callsNewCall => 'Nueva llamada';

  @override
  String get callsNewCallAudio => 'Audio';

  @override
  String get callsNewCallHint =>
      'Elige a una persona, o a varias para una llamada de grupo.';

  @override
  String get callsNewCallStart => 'Llamar';

  @override
  String callsNewCallStartGroup(int count) {
    return 'Llamar a $count personas';
  }

  @override
  String get callsUnknownCut => 'Desconocido, llamada silenciada';

  @override
  String get callsUnknownNote =>
      'Las llamadas silenciadas de desconocidos siguen en la lista. Puedes devolverlas o bloquearlas.';

  @override
  String get callsVideoIncoming => 'Videollamada entrante';

  @override
  String get callsVideoOutgoing => 'Videollamada saliente';

  @override
  String get composerAddText => 'Añadir texto';

  @override
  String get composerTextHint => 'Escribe tu texto';

  @override
  String get composerTextDone => 'Aceptar';

  @override
  String get composerAddPhoto => 'Añadir una foto';

  @override
  String get composerRemovePhoto => 'Quitar esta foto';

  @override
  String composerPhotoN(int number) {
    return 'Foto $number';
  }

  @override
  String get composerHd => 'HD';

  @override
  String get composerHdNote =>
      'Las fotos se comprimen para ahorrar datos. «HD» envía la calidad original.';

  @override
  String get composerHdOnNote =>
      'Calidad original: las fotos pesarán más al enviarlas.';

  @override
  String composerSendPhotos(int count) {
    return 'Enviar $count fotos';
  }

  @override
  String get proofCardActive => 'Modo prueba activo';

  @override
  String proofCardBody(String who, String date) {
    return 'Activado por $who el $date. En un chat de dos, solo quien lo activó puede desactivarlo.';
  }

  @override
  String get proofExportSubtitle =>
      'Con fecha, con los mensajes eliminados señalados';

  @override
  String get proofChip => 'Modo prueba';

  @override
  String get securityCodeTitle => 'Verificar el código de seguridad';

  @override
  String get securityCodeUnavailable =>
      'No se puede calcular el código ahora. Revisa tu conexión.';

  @override
  String securityCodeNoKeys(String name) {
    return '$name aún no tiene clave de cifrado: no hay código que comparar.';
  }

  @override
  String securityCodeBody(String name) {
    return 'Compara este código con el de $name, en persona o por otro medio. Si coinciden, vuestro chat está cifrado de extremo a extremo, sin nadie en medio.';
  }

  @override
  String get securityCodeCopied => 'Código copiado';

  @override
  String get securityCodeCopy => 'Copiar el código';

  @override
  String get securityCodeEncryption => 'Cifrado';

  @override
  String get securityCodeEncryptionSub =>
      'Mensajes y llamadas cifrados de extremo a extremo. Verificar el código de seguridad.';

  @override
  String get voiceSpeedLabel => 'Velocidad de reproducción';

  @override
  String get messageDeletedGeneric => 'Este mensaje fue eliminado';

  @override
  String get messageDeletedByYou => 'Eliminaste este mensaje';

  @override
  String get statusForwardUnavailable => 'Este estado no se puede reenviar.';

  @override
  String get statusSearchTooltip => 'Buscar un estado';

  @override
  String get statusSearchNone => 'Ningún estado coincide con tu búsqueda.';

  @override
  String get actionClear => 'Borrar';

  @override
  String comAnnouncementsHeader(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count miembros',
      one: '1 miembro',
    );
    return '$name · $_temp0';
  }

  @override
  String comAnnouncementReach(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'los $count miembros',
      one: '1 miembro',
    );
    return 'Tu anuncio llega a $_temp0';
  }

  @override
  String get comAnnouncementsSystemNote =>
      'Solo los administradores escriben aquí. Los miembros reaccionan o responden en privado al autor del anuncio.';

  @override
  String get comJoinedGroupNote => 'Te uniste al grupo desde la comunidad.';

  @override
  String get comReplyPrivately => 'Responder en privado';

  @override
  String get comAdminTag => 'admin';

  @override
  String get captureBlockedTitle => 'Captura de pantalla bloqueada';

  @override
  String get captureBlockedNote =>
      'Los estados están protegidos para respetar la privacidad de su autor. La captura da una imagen negra.';

  @override
  String get captureBlockedProfile =>
      'Las fotos de perfil están protegidas. La captura de pantalla da una imagen negra.';

  @override
  String get statusMediaToolsHint =>
      'Lápiz: cambia el color de la foto o del vídeo. Texto: escribe encima. Música: elige un fragmento.';

  @override
  String annSoldDiscussionExcerpt(String date, String extrait) {
    return 'Conversación del $date · «$extrait»';
  }

  @override
  String assimeReviewsSubPro(int count) {
    return 'Vendedora Pro · $count ventas valoradas';
  }

  @override
  String assimeReviewsSubPrivate(int count) {
    return 'Particular · $count ventas valoradas';
  }

  @override
  String get assimeNegotiableCheck => 'Precio negociable';

  @override
  String get assimeAlertsDaily =>
      'Una alerta te envía como máximo una notificación al día.';

  @override
  String get honamPPhotoSharp => 'Foto nítida';

  @override
  String get honamPPhotoBlurry => 'Foto borrosa';

  @override
  String get honamPPhotoBlurryHelp =>
      'Es posible que la farmacia no pueda leer el texto. Vuelve a hacer la foto, bien plana y con buena luz.';

  @override
  String offiProposedAttachedHintSec(int seconds) {
    return 'La ven $seconds s antes que los demás';
  }

  @override
  String officineDispatchNoAnswerSec(String name, int seconds) {
    return '$name no respondió en $seconds s';
  }

  @override
  String officineDispatchNoAnswerManySec(int count, int seconds) {
    return '$count repartidores habituales no respondieron en $seconds s';
  }

  @override
  String offiInviteYourCouriersBodySec(int seconds) {
    return 'Tus carreras se les ofrecen primero, durante $seconds s, antes que a los demás repartidores de la zona. Siguen siendo libres de aceptar otras farmacias. Deben ser repartidores Pokou validados.';
  }

  @override
  String get courierPacksOutside =>
      'La membresía y los packs se pagan fuera de la aplicación. Aquí ves tu membresía, tu pack y tus carreras restantes.';

  @override
  String get courierMembershipOn => 'Activa';

  @override
  String get courierMembershipOff => 'Aún no activa';

  @override
  String get courierCurrentPackLine => 'Pack actual';

  @override
  String get courierNoPack => 'Ninguno';

  @override
  String get courierRidesLeftLine => 'Carreras restantes';

  @override
  String get courierPacksTitle => 'Los packs';

  @override
  String get courierCurrentPack => 'Actual';

  @override
  String courierPackExhaustedOutside(String gain) {
    return 'Esta carrera te da $gain. Cuando renueves tu pack fuera de la aplicación, podrás aceptar nuevas carreras.';
  }

  @override
  String get offiInvoiceBySales =>
      'Su suscripción y su crédito los factura su comercial de Pokou: usted recibe una factura. No se paga nada en la aplicación.';

  @override
  String get officineRegPerYear => 'al año';

  @override
  String get offiInvoiceBySalesShort =>
      'Factura enviada por su comercial de Pokou';

  @override
  String get courierLicenceQuestion => '¿Tienes carnet de conducir?';

  @override
  String get courierLicenceA => 'Carnet A · moto';

  @override
  String get courierLicenceB => 'Carnet B · coche';

  @override
  String get courierNoLicence => 'No tengo carnet';

  @override
  String get courierTransportCarTitle => 'Coche';

  @override
  String get courierLicenceARequired => 'carnet A requerido';

  @override
  String get courierLicenceBRequired => 'carnet B requerido';

  @override
  String get courierTransportNote2 =>
      'Tu carnet se verifica en el paso siguiente, junto con tu documento de identidad. Las entregas propuestas dependen de tu medio de transporte. El modo repartidor no está disponible antes de los 18 años.';

  @override
  String courierLicenceShot(String licence) {
    return 'Fotografía tu carnet $licence';
  }

  @override
  String courierLicenceShotHint(String licence) {
    return 'Anverso, categoría $licence visible';
  }

  @override
  String get courierNoLicenceTitle => 'Sin carnet';

  @override
  String get courierNoLicenceLead =>
      'Para repartir en moto o en coche hace falta el carnet correspondiente: A para la moto, B para el coche. Estas son las razones por las que no hay excepciones.';

  @override
  String get courierNoLicenceLawTitle => 'Es la ley';

  @override
  String get courierNoLicenceLawBody =>
      'Tanto en Togo como en Costa de Marfil, conducir una moto o un coche sin carnet está prohibido. Pueden confiscarte la moto.';

  @override
  String get courierNoLicenceInsTitle => 'Tu seguro';

  @override
  String get courierNoLicenceInsBody =>
      'Sin carnet, la aseguradora puede reclamarte tras un accidente: podrías tener que pagar los daños tú mismo.';

  @override
  String get courierNoLicenceWaitTitle => 'Quienes te esperan';

  @override
  String get courierNoLicenceWaitBody =>
      'Hay pacientes que esperan sus medicamentos y clientes que esperan sus paquetes. Cada entrega debe llegar sin peligro, para ellos y para ti.';

  @override
  String get courierNoLicenceNow => 'Puedes repartir desde ya';

  @override
  String get courierNoLicenceLater =>
      'El día que tengas tu carnet, añádelo a tu perfil de repartidor: tras la verificación, también recibirás entregas en moto o en coche.';

  @override
  String get courierNoLicenceGo => 'Repartir en bici o a pie';

  @override
  String get courierHaveLicence => 'Tengo carnet';

  @override
  String courierPackOffered(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count entregas gratis',
      one: '1 entrega gratis',
    );
    return '$_temp0';
  }

  @override
  String get courierPackExactTen => 'El precio exacto del 10 % de las entregas';

  @override
  String get courierCarryNote =>
      'Si Honam no te propone suficientes entregas, tu crédito restante pasa al mes siguiente y Honam te regala un mes de Win Pokou. Si rechazas 3 entregas propuestas, tu crédito sigue aplazado pero la membresía del mes es debida.';

  @override
  String courierPackSpentSubtitle(String month) {
    return 'Win Pokou · $month';
  }

  @override
  String courierPackSpentBody(int done, String amount) {
    return '$done entregas hechas de $done este mes, $amount ganados. Recibirás nuevas entregas en cuanto haya un pack activo.';
  }

  @override
  String courierPackSpentNote(String month) {
    return 'Tu membresía Win Pokou de $month está activa. Una entrega en curso nunca se corta.';
  }

  @override
  String get courierPackSpentCardSub =>
      'Recibirás nuevas entregas en cuanto haya un pack activo';

  @override
  String get honamMyPosition => 'Mi ubicación';

  @override
  String get honamAnotherAddress => 'Otra dirección';

  @override
  String get honamSortedFromPosition =>
      'Ordenadas por distancia desde tu ubicación';

  @override
  String get honamNearAddress => 'Farmacias cerca de esta dirección';

  @override
  String get honamSearchAction => 'Buscar';

  @override
  String get honamRelativeHint =>
      'Para un familiar en otra ciudad u otro país.';

  @override
  String get honamPlaceTitle => 'Dirección o barrio de tu familiar';

  @override
  String get honamPlaceHint => 'Barrio, ciudad o país';

  @override
  String get honamPlaceNone => 'Ningún lugar encontrado';

  @override
  String get honamChange => 'Cambiar';

  @override
  String get honamSearchTitle => 'Buscar una farmacia';

  @override
  String get honamSearchSub => 'Búsqueda manual, si falta un producto';

  @override
  String get honamSearchHint => 'Una farmacia o un barrio';

  @override
  String get honamFilterNearest => 'Las más cercanas';

  @override
  String get honamFilterOnDuty => 'De guardia';

  @override
  String honamSearchAround(String place) {
    return 'Alrededor de $place, de la más cercana a la más lejana';
  }

  @override
  String get honamSearchStockNote =>
      'Honam no conoce las existencias: la farmacia confirma la disponibilidad en su presupuesto. Se envía la misma foto de la receta.';

  @override
  String get honamSearchNone => 'Ninguna farmacia encontrada';

  @override
  String get honamPMissingElse => 'Buscar el producto en otra parte';

  @override
  String honamPMissingElseBody(String amount) {
    return 'Recibes el resto y la farmacia te reembolsa $amount. Honam te abre la búsqueda de farmacias cercanas que lo tengan.';
  }

  @override
  String get hnxEmergencyScreenTitle => 'Urgencias';

  @override
  String get hnxEmergencyScreenSub => 'Números de emergencia del país';

  @override
  String get hnxEmergencyFootnote =>
      'Los números dependen del país donde te encuentres. En Costa de Marfil, por ejemplo: policía 170, bomberos 180, SAMU 185.';

  @override
  String get honamAbroadLink => '¿Pagas desde el extranjero?';

  @override
  String get honamAbroadLinkSub =>
      'Con un servicio de transferencia a Mobile Money';

  @override
  String get honamAbroadTitle => 'Pagar desde el extranjero';

  @override
  String honamAbroadCurrency(String dial) {
    return 'Tu moneda · según tu número $dial';
  }

  @override
  String get honamAbroadAmount => 'Importe que debe recibir la farmacia';

  @override
  String honamAbroadRate(String amount) {
    return '≈ $amount · tipo fijo: 1 € = 655,957 FCFA · sin comisiones';
  }

  @override
  String get honamAbroadStep1 => 'Abre tu app de transferencia';

  @override
  String get honamAbroadStep1Sub =>
      'Un servicio que envía a Mobile Money en Togo, o la app de tu Mobile Money';

  @override
  String get honamAbroadStep2 => 'Envía a la farmacia';

  @override
  String honamAbroadStep2Sub(String wallet, String amount) {
    return '$wallet, $amount a recibir';
  }

  @override
  String get honamAbroadStep3 => 'Indica la referencia';

  @override
  String honamAbroadStep3Sub(String reference) {
    return '$reference, y vuelve aquí';
  }

  @override
  String get honamAbroadStep3Empty =>
      'La del SMS de confirmación, y vuelve aquí';

  @override
  String get honamAbroadNote =>
      'Pokou no transfiere el dinero. La farmacia confirma al recibir el importe en FCFA y luego prepara el pedido. Las comisiones de tu servicio corren por tu cuenta.';

  @override
  String get honamAbroadSent => 'He enviado el pago';

  @override
  String get courierPackSpentTitle => 'Pack agotado';

  @override
  String get assimeMessagesSubtitle => 'Tus conversaciones sobre los anuncios';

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
      'Los mensajes sobre un anuncio se quedan aquí, en Assimé: no se mezclan con tus conversaciones de Pokou. Tu número nunca se muestra.';

  @override
  String get assimeMessagesSearchHint => 'Artículo o persona';

  @override
  String get assimeMessagesNoMatch =>
      'Ninguna conversación coincide con tu búsqueda.';

  @override
  String assimeCodeIntro(String seller) {
    return '$seller validó la entrega del artículo. Este es tu código de validación:';
  }

  @override
  String assimeCodeGive(String seller) {
    return 'Dáselo al vendedor solo cuando tengas el artículo en la mano. Cierra la venta y luego podrás valorar a $seller.';
  }

  @override
  String assimeRateInviteCode(String price, String seller) {
    return 'Venta cerrada con tu código: compraste este artículo por $price. Valora a $seller.';
  }

  @override
  String get assimeHandoverPick =>
      '¿Estás frente al comprador? Elígelo: recibe un código de validación que te dará para cerrar la venta.';

  @override
  String assimeCloseWith(String product, String buyer) {
    return '$product · con $buyer';
  }

  @override
  String assimeCloseDelivered(String time) {
    return 'Pedido validado y entregado · $time';
  }

  @override
  String assimeCloseSent(String buyer) {
    return '$buyer acaba de recibir un código de validación en vuestra conversación de Assimé.';
  }

  @override
  String assimeCloseAsk(int digits, String buyer) {
    return 'Pídele el código de $digits cifras e introdúcelo: la venta se cierra y $buyer recibe una invitación para valorarte.';
  }

  @override
  String assimeCloseFinalPrice(String price) {
    return 'Precio final: $price, visible solo para ti y el comprador.';
  }

  @override
  String get assimeCloseSafety =>
      'Entrega el artículo en mano, en un lugar público. Pokou no cobra ningún pago y nunca te pedirá tu código secreto de Mobile Money.';

  @override
  String assimeCloseNoCode(String buyer) {
    return '¿$buyer no ha recibido el código?';
  }

  @override
  String onbStepOf(String step, String total) {
    return 'Paso $step de $total';
  }

  @override
  String get ageBirthTitle => 'Tu fecha de nacimiento';

  @override
  String get ageBirthLabel => 'Tu fecha de nacimiento';

  @override
  String get ageBirthHint => 'dd / mm / aaaa';

  @override
  String get ageBirthWhy =>
      'Pokou te pide tu fecha de nacimiento para adaptar la aplicación a tu edad.';

  @override
  String get ageBirthPrivacy =>
      'Nadie verá tu fecha de nacimiento. Solo podrás corregirla una vez.';

  @override
  String get ageBirthInvalid => 'Esta fecha de nacimiento no es válida.';

  @override
  String get ageBirthRequired =>
      'Indica tu fecha de nacimiento para continuar.';

  @override
  String get ageBirthLocked =>
      'La fecha de nacimiento solo se corrige una vez. Escribe a soporte: la corregirán al ver tu documento de identidad.';

  @override
  String parTeenNoticeTitle(int age) {
    return 'Tienes $age años';
  }

  @override
  String get parTeenNoticeBody =>
      'Hasta los 18 años, un padre o una madre te acompaña en Pokou. Define contigo quién puede escribirte y qué compartes. Nunca lee tus mensajes.';

  @override
  String get parContinueWithParent => 'Continuar con un padre o madre';

  @override
  String ageReservedTitle(String module) {
    return '$module se abre a los 18 años';
  }

  @override
  String get ageReservedKoryIntro =>
      'Las huchas, cuotas y tontinas mueven dinero: están reservadas a mayores de 18 años, como Assimé, Honam y Pokou certificado.';

  @override
  String ageReservedOtherIntro(String module) {
    return '$module está reservado a mayores de 18 años.';
  }

  @override
  String get ageReservedCanTeen =>
      'Ya puedes chatear, llamar, compartir tus estados y ver Griot.';

  @override
  String get ageReservedCanChild =>
      'Ya puedes chatear y llamar a las personas que tu padre o madre ha elegido.';

  @override
  String get ageReservedBack => 'Volver a los chats';

  @override
  String get ageReservedNote =>
      'Tu fecha de nacimiento nunca se muestra. ¿Un error? Escribe a soporte: la corregirán al ver tu documento de identidad.';

  @override
  String get griotTitle => 'Griot';

  @override
  String get griotSubtitle => 'Nuestras historias en vídeo';

  @override
  String get griotHeroKicker => 'Las series de Pokou';

  @override
  String get griotHeroTitle =>
      'Nuestras historias, nuestros códigos, contados en vídeo';

  @override
  String get griotHeroBody => 'Para todas las edades.';

  @override
  String get griotAll => 'Todo';

  @override
  String griotEpisodeOf(String series, int number) {
    return '$series · episodio $number';
  }

  @override
  String griotMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String get griotEmpty => 'Aún no hay episodios.';

  @override
  String get griotLoadFailed =>
      'No se pudo cargar Griot. Inténtalo de nuevo en un momento.';

  @override
  String get griotHomeTitle => 'Griot · Las series de Pokou';

  @override
  String griotNewEpisode(String series) {
    return 'Nuevo episodio · $series';
  }

  @override
  String get griotPlayError => 'No se puede reproducir este vídeo.';

  @override
  String get griotWatchYoutube => 'Ver en YouTube';

  @override
  String get parPairingTitle => 'Con tu padre o madre';

  @override
  String get parPairingStep => 'Registro · paso 4 de 4';

  @override
  String get parPairingIntro =>
      'Muestra este código a tu padre o madre. Lo escanea con su propio teléfono.';

  @override
  String get parPairingValid => 'Válido durante 10 minutos';

  @override
  String get parPairingExpired => 'Este código ya no es válido';

  @override
  String get parPairingStep1 => 'Tu padre o madre abre Pokou';

  @override
  String get parPairingStep1Sub =>
      'Más, luego Control parental, luego Acompañar a un menor';

  @override
  String get parPairingStep2 => 'Escanea este código';

  @override
  String get parPairingStep2Sub =>
      'Confirma ser tu padre o madre y mayor de edad';

  @override
  String get parPairingStep3 => 'Elige un código PIN';

  @override
  String get parPairingStep3Sub => 'Este código protege tus ajustes';

  @override
  String get parPairingScanned => 'Mi padre o madre ya escaneó';

  @override
  String get parPairingNotYet =>
      'Tu padre o madre aún no ha confirmado. Pídele que escanee este código.';

  @override
  String get parPairingNewCode => 'Mostrar un código nuevo';

  @override
  String get parPairingInvite =>
      'Mi padre o madre no tiene Pokou: invitarlo por SMS';

  @override
  String get parInviteSms =>
      'Me estoy registrando en Pokou y necesito que actives mi control parental. Descarga Pokou: https://pokou.app';

  @override
  String get parMoreRow => 'Control parental';

  @override
  String get parMoreRowSub => 'Acompañar a un menor';

  @override
  String get parHubTitle => 'Control parental';

  @override
  String parHubSubtitle(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count menores acompañados',
      one: '1 menor acompañado',
    );
    return '$name · $_temp0';
  }

  @override
  String get parHubSubtitleNone => 'Ningún menor acompañado';

  @override
  String get parHubEmpty =>
      'Acompaña a un menor de 18 años: decides quién puede escribirle y qué ve, y recibes alertas. Nunca lees sus mensajes.';

  @override
  String get parHubAdd => 'Acompañar a un menor';

  @override
  String get parHubPrivacy =>
      'Ves lo que cambia en su cuenta, nunca sus mensajes ni llamadas: siguen cifrados de extremo a extremo.';

  @override
  String parChildTitle(String name, int age) {
    return '$name · $age años';
  }

  @override
  String parChildSince(String date) {
    return 'Control activo desde el $date · hasta que cumpla 18 años';
  }

  @override
  String parRequestTitle(String name) {
    return '$name pide tu autorización';
  }

  @override
  String parRequestBody(String other) {
    return 'Recibir mensajes de $other, que no está en sus contactos.';
  }

  @override
  String get parRequestRefuse => 'Rechazar';

  @override
  String get parRequestAccept => 'Aceptar con mi PIN';

  @override
  String get parAlerts => 'Alertas';

  @override
  String get parAlertsNone => 'Nada que señalar por ahora.';

  @override
  String parAlertContact(String name, String detail) {
    return '$name añadió a $detail';
  }

  @override
  String parAlertGroup(String name, String detail) {
    return '$name se unió a «$detail»';
  }

  @override
  String parAlertName(String name, String detail) {
    return '$name cambió su nombre: $detail';
  }

  @override
  String parAlertPhoto(String name) {
    return '$name cambió su foto';
  }

  @override
  String get parAlertKindContact => 'nuevo contacto';

  @override
  String get parAlertKindGroup => 'nuevo grupo';

  @override
  String get parAlertKindProfile => 'perfil';

  @override
  String get parScanTitle => 'Acompañar a un menor';

  @override
  String get parScanSubtitle => 'Control parental';

  @override
  String get parScanIntro =>
      'Escanea el código que aparece en el teléfono de tu hijo o hija.';

  @override
  String get parScanManual => '¿No se lee el código?';

  @override
  String get parScanManualHint => 'Escribe el código';

  @override
  String get parScanNoCamera =>
      'La cámara no está disponible. Escribe el código que aparece en el teléfono de tu hijo o hija.';

  @override
  String parConfirmTitle(String name) {
    return 'Acompañar a $name';
  }

  @override
  String parConfirmAsks(int age) {
    return '$age años · pide que lo acompañes';
  }

  @override
  String get parConfirmParent => 'Soy su padre, madre o representante legal';

  @override
  String get parConfirmAdult => 'Tengo más de 18 años';

  @override
  String get parConfirmChecks =>
      'Confirma que eres su padre, madre (o representante legal) y mayor de edad.';

  @override
  String get parConfirmPinTitle => 'Tu código PIN parental';

  @override
  String get parPinLabel => 'Código PIN (6 dígitos)';

  @override
  String get parPinAgain => 'Confirma tu código PIN';

  @override
  String parConfirmPinHelp(String name) {
    return 'Protege los ajustes de $name. Para relajar un ajuste hará falta este código; $name siempre puede reforzar uno por sí solo.';
  }

  @override
  String get parPinSix => 'El código PIN tiene 6 dígitos.';

  @override
  String get parPinMismatch => 'Los dos códigos PIN no coinciden.';

  @override
  String get parPinWrong => 'Código PIN parental incorrecto.';

  @override
  String get parPinLocked =>
      'Demasiados intentos. Inténtalo de nuevo en unos minutos.';

  @override
  String get parParentMustBeAdult =>
      'Un padre o madre debe tener 18 años o más.';

  @override
  String parSettingsTitle(String name) {
    return 'Ajustes de $name';
  }

  @override
  String get parSettingsProtected => 'Protegidos por tu código PIN';

  @override
  String get parWho => 'Quién puede escribir y llamar';

  @override
  String get parWhoContacts => 'Sus contactos';

  @override
  String get parWhoContactsSub => 'Los demás esperan tu autorización';

  @override
  String get parWhoApproved => 'Solo los contactos que yo apruebe';

  @override
  String get parPrivacy => 'Privacidad';

  @override
  String get parGroups => 'Grupos';

  @override
  String get parGroupsSub => 'Solo sus contactos pueden añadirlo';

  @override
  String get parProfile => 'Foto, estados y «visto por última vez»';

  @override
  String get parProfileSub => 'Visibles para sus contactos';

  @override
  String get parServices => 'Servicios';

  @override
  String get parStatuses => 'Estados';

  @override
  String get parGriot => 'Griot, nuestras historias en vídeo';

  @override
  String get parBaba => 'Baba, contenido adaptado a jóvenes';

  @override
  String get parClosedNote =>
      'Kory, Assimé, Honam y Pokou certificado siguen cerrados hasta que cumpla 18 años.';

  @override
  String get parChildRule =>
      'Antes de los 13 años, la cuenta la gestiona el padre o la madre: solo mensajes y llamadas, con los contactos que apruebes. Kory, Assimé, Honam y Pokou certificado siguen cerrados hasta los 18 años.';

  @override
  String get parActivate => 'Activar el control parental';

  @override
  String get parUnlinkTitle => 'Dejar de acompañar';

  @override
  String get parUnlinkBody =>
      'La cuenta de tu hijo o hija seguirá cerrada hasta que un padre o madre retome el control (o hasta los 18 años).';

  @override
  String get parUnlinkConfirm => 'Dejar';

  @override
  String parPlusBanner(String parent) {
    return 'Control parental · con $parent';
  }

  @override
  String get parPlusBannerSub => 'Tus mensajes siguen siendo privados';

  @override
  String get parPlusBannerNone => 'Control parental';

  @override
  String get parPlusBannerNoneSub =>
      'Un padre o madre debe acompañarte: muestra tu código';

  @override
  String get parServicesOpenAt18 =>
      'Kory, Honam, Assimé y los demás servicios se abren a los 18 años.';

  @override
  String get parNoParentTitle => 'Un padre o madre debe acompañarte';

  @override
  String get parNoParentBody =>
      'Muestra tu código: tus mensajes y llamadas se abren cuando lo escanee.';

  @override
  String parManagedBy(String parent) {
    return 'Cuenta gestionada por $parent';
  }

  @override
  String get parManagedBody =>
      'Solo los contactos elegidos por tu padre o madre pueden escribirte y llamarte.';

  @override
  String get parManagedFooter =>
      'Sin estados ni otros servicios antes de los 13 años. Griot está en tu inicio si tu padre o madre lo autoriza. ¿Alguien nuevo quiere escribirte? La solicitud llega a tu padre o madre: acepta o rechaza.';

  @override
  String get parPendingTitle => 'Mensaje en espera';

  @override
  String parPendingTile(String other) {
    return '$other intentó escribirte';
  }

  @override
  String get parPendingBody =>
      'Esta persona intentó escribirte. Tú y tu padre o madre habéis elegido quién puede hacerlo: podrá escribirte si tu padre o madre acepta.';

  @override
  String get parRequestScreenTitle => 'Solicitud de mensaje';

  @override
  String get parRequestUnknown => 'Número desconocido';

  @override
  String get parRequestNotContact => 'no está en tus contactos';

  @override
  String get parAskParent => 'Preguntar a mi padre o madre';

  @override
  String get parAskParentSent =>
      'La solicitud se ha enviado a tu padre o madre.';

  @override
  String get parBlockReport => 'Bloquear y denunciar';

  @override
  String get parRequestAdvice =>
      'Si alguien te incomoda, bloquéalo y habla con tu padre, madre o un adulto de confianza.';

  @override
  String get parMineTitle => 'Mi control parental';

  @override
  String get parMineIntro =>
      'Tu padre o madre configura tu cuenta. Ve lo que cambia (nuevo contacto, grupo, nombre, foto), nunca tus mensajes.';

  @override
  String get parMineLoosen =>
      'Puedes cerrar un ajuste por tu cuenta. Para reabrir uno, tu padre o madre debe hacerlo con su código PIN.';

  @override
  String get proofKeptLead => 'Mensaje borrado, sigue visible:';

  @override
  String proofDeletedByAuthorAt(String time) {
    return 'Borrado por su autor a las $time';
  }

  @override
  String proofReadySubtitlePages(String name, String pages, String size) {
    return '$name · $pages páginas · $size KB';
  }

  @override
  String get proRecentStatus => 'Estado reciente';

  @override
  String welcomeBackBadgeActive(String badge) {
    return 'insignia $badge activa';
  }

  @override
  String get badgeCertifiedLabel => 'Pokou certificado';

  @override
  String get certPitchIdentity =>
      'Tu identidad verificada y el registro de lo que te escriben.';

  @override
  String get certAdvIdentityTitle => 'Una identidad verificada';

  @override
  String get certAdvIdentityBody =>
      'Pokou verifica tu documento de identidad. Luego muestras tu nombre verificado, o tu apodo con la insignia.';

  @override
  String get certOfferFooter =>
      'La prueba empieza con la verificación de tu documento de identidad. La insignia aparece cuando tu suscripción está activa.';

  @override
  String get certOfferFooterIos =>
      'Tras verificar tu documento, confirmas la prueba con la App Store. Cancelable en los ajustes del iPhone, al menos 24 h antes del fin del periodo.';

  @override
  String get certAfterTrial => 'Tras la prueba de un mes';

  @override
  String certPricePerMonth(String price) {
    return '$price al mes';
  }

  @override
  String certPricePerYear(String price) {
    return '$price al año';
  }

  @override
  String certSubscribeIos(String price) {
    return 'Suscribirse · $price';
  }

  @override
  String get certRestorePurchases => 'Restaurar mis compras';

  @override
  String get certPurchaseFailed => 'La compra no se completó.';

  @override
  String get certPurchasePending => 'Compra pendiente de aprobación.';

  @override
  String get certStoreUnavailable => 'La App Store no está disponible ahora.';

  @override
  String get certIdTitle => 'Verificar tu identidad';

  @override
  String get certIdSubtitle => 'Pokou certificado · antes de la prueba';

  @override
  String get certIdIntro =>
      'Elige tu documento y fotografíalo. Sin selfie: el documento basta.';

  @override
  String get certIdCni => 'DNI';

  @override
  String get certIdPassport => 'Pasaporte';

  @override
  String get certIdVoter => 'Tarjeta de elector';

  @override
  String get certIdFrontAdd => 'Fotografiar el anverso';

  @override
  String get certIdFrontDone => 'Anverso · legible';

  @override
  String get certIdBackAdd => 'Fotografiar el reverso';

  @override
  String get certIdBackDone => 'Reverso · legible';

  @override
  String get certIdNameLabel => 'Nombre leído en tu documento';

  @override
  String get certIdNameHint =>
      '¿Un error de lectura? Repite la foto del anverso.';

  @override
  String get certIdConsent =>
      'Acepto que Pokou verifique mi documento para certificar mi identidad.';

  @override
  String get certIdPrivacy =>
      'Tu documento solo sirve para esta verificación. Se cifra y se elimina 30 días después de la decisión; Pokou solo conserva tu nombre verificado y la fecha.';

  @override
  String get certIdSend => 'Enviar mi documento';

  @override
  String get certIdPendingTitle => 'Verificación en curso';

  @override
  String certIdPendingBody(String hours) {
    return 'El soporte verifica tu documento en $hours h. Recibes una notificación al decidirse, y entonces empieza tu prueba de un mes.';
  }

  @override
  String get certIdRejectedTitle => 'Documento por reenviar';

  @override
  String certIdRejectedBody(String note) {
    return 'No se pudo verificar tu documento: «$note».';
  }

  @override
  String get certIdResend => 'Enviar otro documento';

  @override
  String get certIdChoose => 'Hacer una foto';

  @override
  String get certIdFromGallery => 'Elegir de la galería';

  @override
  String get certDisplayTitle => 'Nombre verificado o apodo';

  @override
  String get certDisplaySubtitle => 'Pokou certificado · lo que ven los demás';

  @override
  String certIdVerifiedLine(String name) {
    return 'Identidad verificada: $name';
  }

  @override
  String get certDisplayWho => 'Lo que ven tus contactos y grupos';

  @override
  String get certDisplayName => 'Mi nombre verificado';

  @override
  String get certDisplayNameSub => 'Tu nombre, tal como figura en tu documento';

  @override
  String get certDisplayPseudo => 'Mi apodo';

  @override
  String certDisplayPseudoSub(String name) {
    return '$name · editable en tu perfil';
  }

  @override
  String get certDisplayNote =>
      'Con tu apodo, todos saben que tu identidad está verificada sin ver tu nombre. La exportación fechada del modo prueba siempre lleva tu nombre verificado. Con Pro, el nombre comercial y «Gestionado por» siguen visibles.';

  @override
  String get certDisplayShownLabel => 'Mostrado';

  @override
  String get certDisplayShownName => 'Nombre verificado';

  @override
  String get certDisplayShownPseudo => 'Identidad verificada';

  @override
  String get certDisplayRow => 'Nombre verificado o apodo';

  @override
  String get certDisplayRowSub => 'Elige lo que ven los demás';

  @override
  String get certBadgeActiveBodyId =>
      'Tus contactos ven tu insignia de identidad verificada.';

  @override
  String get certIdentityVerifiedSub => 'Identidad verificada · documento';

  @override
  String get certActiveUntilLabel => 'Activo hasta el';

  @override
  String get certPauseRow => 'Poner mi certificación en pausa';

  @override
  String certPauseRowSub(String date) {
    return 'Reactivable hasta el $date';
  }

  @override
  String get certPauseAppbar => 'Poner en pausa';

  @override
  String get certPauseHeading => '¿Poner tu certificación en pausa?';

  @override
  String get certPauseSub =>
      'La reactivas cuando quieras, hasta el fin de tu suscripción.';

  @override
  String get certPauseDuring => 'Durante la pausa, se oculta';

  @override
  String get certPauseHideBadge => 'Tu insignia de identidad verificada';

  @override
  String get certPauseHideProof =>
      'El modo prueba de los nuevos mensajes y la exportación fechada';

  @override
  String certPauseWarn(String date) {
    return 'La pausa no prolonga tu suscripción: termina el $date, en pausa o no.';
  }

  @override
  String get certPauseAction => 'Poner en pausa';

  @override
  String get certHeldAppbarSub => 'En pausa';

  @override
  String get certHeldTitle => 'Tu certificación está en pausa';

  @override
  String certHeldSince(String date) {
    return 'Desde el $date. Tus contactos ya no ven tu insignia.';
  }

  @override
  String get certHeldUntil => 'Suscripción hasta el';

  @override
  String get certHeldReactivable => 'Reactivable aún';

  @override
  String certHeldDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days días',
      one: '1 día',
      zero: 'menos de un día',
    );
    return '$_temp0';
  }

  @override
  String get certHeldPausedLabel => 'En pausa';

  @override
  String certHeldNote(String date) {
    return 'Después del $date, la pausa termina con tu suscripción. Pokou certificado Pro se pone en pausa igual: insignia Pro y perfil Pro ocultos.';
  }

  @override
  String get certHeldResume => 'Reactivar mi certificación';

  @override
  String get certStoppedTitle => 'Insignia detenida';

  @override
  String certStoppedBody(String due, String since, String days) {
    return 'Tu suscripción no se renovó el $due. Tu insignia está oculta desde el $since, tras $days días de gracia.';
  }

  @override
  String get certStoppedStopped => 'Lo que se detiene';

  @override
  String get certStoppedBadge => 'La insignia de identidad verificada';

  @override
  String get certStoppedNote =>
      'Tu insignia vuelve a mostrarse en cuanto se renueva tu suscripción.';

  @override
  String get certUnderstood => 'Entendido';

  @override
  String get certWithBadge => 'Con tu insignia';

  @override
  String get certWithoutBadge => 'Sin insignia';

  @override
  String get certWithBadgeShown =>
      'Tu insignia se muestra, con tu nombre verificado por tu documento de identidad';

  @override
  String get certNoPurchaseHere =>
      'Tu suscripción se gestiona fuera de la aplicación.';

  @override
  String get proStepActivateTitle =>
      'Tu suscripción se activa y tu insignia se muestra';

  @override
  String get proStepActivateBody => 'Nada que pagar antes de la validación';

  @override
  String get proStepActivateBadge => 'Activación e insignia Pro';

  @override
  String get proNameShownAfterActivation =>
      'Tu nombre comercial se muestra al activarse';

  @override
  String get proReplacesCertifiedNoDouble =>
      'Tu insignia Pokou certificado termina: la insignia Pro la reemplaza, sin doble suscripción.';

  @override
  String get proPendingKeepShort =>
      'Mientras tanto conservas tu insignia Pokou certificado, tus chats y el modo prueba.';

  @override
  String get proofEphemeralStops =>
      'Los mensajes temporales se detienen en esta conversación.';

  @override
  String get proofEphemeralStopsGroup =>
      'Los mensajes temporales se detienen en este grupo.';

  @override
  String get certIdCniLong => 'Documento de identidad';

  @override
  String certIdVerifiedOn(String document, String date) {
    return '$document · el $date';
  }

  @override
  String get hnxEmergencyMore => 'Otros números del país';

  @override
  String get hnxEmergencyWarning =>
      'Pokou no es un servicio de emergencias: llama directamente a los servicios de socorro. La llamada sale de tu teléfono, sin pasar por Pokou.';

  @override
  String get hnxEmergencyByPhone => 'Según tu número';

  @override
  String hnxEmergencyByPosition(String place) {
    return 'Detectado por tu ubicación · $place';
  }

  @override
  String get hnxEmergencyChosen => 'Elegido por ti';

  @override
  String get hnxEmergencyPickCountry => 'Elige el país';

  @override
  String get honamCurrencyEur => 'Euro';

  @override
  String get honamCurrencyXof => 'Franco CFA';

  @override
  String get honamPlaceSearching => 'Buscando el lugar…';

  @override
  String courierEarnRange(String min, String max) {
    return '$min a $max';
  }

  @override
  String get courierEarnCaption =>
      'por trayecto según la distancia, pagados en tu cuenta Mobile Money, cuando quieras, cerca de ti';

  @override
  String get courierOffered => 'Regalado';

  @override
  String offiPricePerMonth(String amount) {
    return '$amount al mes';
  }

  @override
  String offiPriceLaunchPerMonth(String amount) {
    return '$amount al mes · oferta de lanzamiento';
  }

  @override
  String offiPriceWetriThen(int months, String amount) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: 'Durante $months meses',
      one: 'Durante 1 mes',
    );
    return '$_temp0, luego $amount al mes';
  }

  @override
  String offiPriceWetriThenFrom(int months, String amount, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: 'Durante $months meses',
      one: 'Durante 1 mes',
    );
    return '$_temp0, luego $amount al mes a partir del $date';
  }

  @override
  String offiPriceWetriThenShort(int months, String amount) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: 'durante $months meses',
      one: 'durante 1 mes',
    );
    return '$_temp0, luego $amount al mes';
  }

  @override
  String offiPricePerYear(String amount) {
    return '$amount al año';
  }

  @override
  String offiPriceEpeThen(String amount, String after) {
    return '$amount los 12 primeros meses, luego $after al año en la renovación';
  }

  @override
  String offiPriceFirstYear(String amount) {
    return '$amount el primer año';
  }

  @override
  String offiPriceEpeThenShort(String after) {
    return 'los 12 primeros meses, luego $after al año en la renovación';
  }

  @override
  String get offiPriceLaunchNote =>
      'Oferta de lanzamiento reservada a las farmacias legalmente autorizadas a ejercer, para una primera suscripción en los 90 días siguientes al lanzamiento oficial de Honam. Ningún pago en la aplicación: tras la verificación, su comercial le envía la factura.';

  @override
  String get deskNavCommunities => 'Comunidades';

  @override
  String get deskNavMedia => 'Multimedia';

  @override
  String get deskNavStarred => 'Destacados';

  @override
  String get deskYourCommunities => 'Tus comunidades';

  @override
  String get deskYouMenu => 'Opciones de la cuenta';

  @override
  String get deskMenuTheme => 'Tema';

  @override
  String get deskThemeSystem => 'Como el ordenador';

  @override
  String get deskThemeLight => 'Claro';

  @override
  String get deskThemeDark => 'Oscuro';

  @override
  String get deskMenuShortcuts => 'Atajos de teclado';

  @override
  String get deskMenuLogout => 'Cerrar sesión en este ordenador';

  @override
  String get deskCollapseSidebar => 'Contraer la barra lateral';

  @override
  String get deskExpandSidebar => 'Expandir la barra lateral';

  @override
  String get deskNewChat => 'Nuevo chat';

  @override
  String get deskChatsMenu => 'Más opciones';

  @override
  String get deskSearchHint => 'Pregunta a Baba o busca';

  @override
  String deskAskBaba(Object query) {
    return 'Preguntar a Baba: «$query»';
  }

  @override
  String get deskFilterAll => 'Todos';

  @override
  String get deskFilterUnread => 'No leídos';

  @override
  String get deskFilterFavorites => 'Favoritos';

  @override
  String get deskFilterGroups => 'Grupos';

  @override
  String deskNoResults(Object query) {
    return 'Ningún chat coincide con «$query».';
  }

  @override
  String get deskChatsEmpty => 'Todavía no hay chats.';

  @override
  String get deskChatsError => 'No se pudieron cargar los chats.';

  @override
  String get deskMissedVoiceCall => 'Llamada de voz perdida';

  @override
  String get deskPinned => 'Fijado';

  @override
  String get deskMuted => 'Silenciado';

  @override
  String get deskChatOptions => 'Opciones del chat';

  @override
  String get deskActionOpen => 'Abrir';

  @override
  String get deskActionPin => 'Fijar';

  @override
  String get deskActionUnpin => 'Desfijar';

  @override
  String get deskActionMarkRead => 'Marcar como leído';

  @override
  String get deskActionMarkUnread => 'Marcar como no leído';

  @override
  String get deskActionMute => 'Silenciar';

  @override
  String get deskActionUnmute => 'Activar sonido';

  @override
  String get deskActionFavorite => 'Añadir a favoritos';

  @override
  String get deskActionUnfavorite => 'Quitar de favoritos';

  @override
  String get deskActionArchive => 'Archivar';

  @override
  String get deskEmptyTitle => 'Pokou para ordenador';

  @override
  String get deskEmptyBody =>
      'Envía y recibe mensajes sin sacar el teléfono. Elige un chat a la izquierda para empezar.';

  @override
  String get deskEncrypted =>
      'Tus mensajes personales están cifrados de extremo a extremo';

  @override
  String get deskVoiceCall => 'Llamada de voz';

  @override
  String get deskVideoCall => 'Videollamada';

  @override
  String get deskSearchInChat => 'Buscar en el chat';

  @override
  String get deskChatMenu => 'Menú del chat';

  @override
  String get deskCloseChat => 'Cerrar chat';

  @override
  String get deskComposerHint => 'Escribe un mensaje';

  @override
  String get deskAttach => 'Adjuntar';

  @override
  String get deskEmoji => 'Emoji';

  @override
  String get deskVoiceNote => 'Mensaje de voz';

  @override
  String get deskSend => 'Enviar';

  @override
  String get deskAttachPhoto => 'Fotos y vídeos';

  @override
  String get deskAttachDocument => 'Documento';

  @override
  String get deskAttachContact => 'Contacto';

  @override
  String get deskAttachPoll => 'Encuesta';

  @override
  String get deskMsgReply => 'Responder';

  @override
  String get deskMsgCopy => 'Copiar';

  @override
  String get deskMsgReact => 'Reaccionar';

  @override
  String get deskMsgForward => 'Reenviar';

  @override
  String get deskMsgStar => 'Destacar';

  @override
  String get deskMsgMenu => 'Opciones del mensaje';

  @override
  String get deskCopied => 'Copiado';

  @override
  String deskReplyingTo(Object name) {
    return 'Respondiendo a $name';
  }

  @override
  String get deskYouLabel => 'Tú';

  @override
  String get deskDemoBadge => 'DEMO';

  @override
  String get deskDemoBanner => 'Modo demo: datos ficticios, no se envía nada.';

  @override
  String get deskNotInDemo => 'No disponible en modo demo.';

  @override
  String get deskComingSoon => 'Pronto en el ordenador.';

  @override
  String get deskSelectItem => 'Elige un elemento de la lista.';

  @override
  String get deskMyStatus => 'Mi estado';

  @override
  String get deskStatusAdd => 'Haz clic para añadir un estado';

  @override
  String get deskStatusRecent => 'Recientes';

  @override
  String get deskStatusViewed => 'Vistos';

  @override
  String get deskStatusOpen => 'Elige un estado para verlo aquí.';

  @override
  String get deskCallsRecent => 'Recientes';

  @override
  String get deskCallIncoming => 'Entrante';

  @override
  String get deskCallOutgoing => 'Saliente';

  @override
  String get deskCallMissed => 'Perdida';

  @override
  String get deskCallsHint =>
      'Las llamadas desde el ordenador usan su micrófono y su cámara.';

  @override
  String get deskMediaPhotos => 'Fotos y vídeos';

  @override
  String get deskMediaDocs => 'Documentos';

  @override
  String get deskMediaLinks => 'Enlaces';

  @override
  String deskCommunityGroups(int count) {
    return 'Grupos: $count';
  }

  @override
  String get deskBabaIntro =>
      'Haz una pregunta a Baba: resumir un chat, traducir, redactar un mensaje…';

  @override
  String get deskBabaHint => 'Pregunta a Baba';

  @override
  String deskBabaDemoAnswer(Object query) {
    return 'Respuesta de demostración: en realidad, Baba respondería aquí a «$query».';
  }

  @override
  String get deskNewChatSearch => 'Buscar un contacto';

  @override
  String get deskShortcutSend => 'Enviar el mensaje';

  @override
  String get deskShortcutNewline => 'Nueva línea';

  @override
  String get deskShortcutSearch => 'Buscar';

  @override
  String get deskShortcutNewChat => 'Nuevo chat';

  @override
  String get deskShortcutClose => 'Cerrar';

  @override
  String get deskKeyEnter => 'Intro';

  @override
  String get deskKeyShift => 'Mayús';

  @override
  String get deskKeyEscape => 'Esc';

  @override
  String get deskLinkTitle => 'Usa Pokou en tu ordenador';

  @override
  String get deskLinkStep1 => 'Abre Pokou en tu teléfono';

  @override
  String get deskLinkStep2 => 'Ve a Ajustes > Dispositivos vinculados';

  @override
  String get deskLinkStep3 => 'Toca «Vincular un dispositivo»';

  @override
  String get deskLinkStep4 => 'Escanea este código con tu teléfono';

  @override
  String get deskLinkStayConnected => 'Mantener la sesión iniciada';

  @override
  String get deskLinkStayConnectedHint =>
      'Este ordenador sigue vinculado después de cerrarlo.';

  @override
  String get deskLinkHelp => '¿Necesitas ayuda para iniciar sesión?';

  @override
  String get deskLinkHelpBody =>
      'El código cambia con regularidad. Tu teléfono debe estar conectado a internet. Puedes cerrar la sesión de este ordenador en cualquier momento desde tu teléfono, en Ajustes > Dispositivos vinculados.';

  @override
  String deskLinkRefreshIn(int seconds) {
    return 'Nuevo código en $seconds s';
  }

  @override
  String get deskLinkScanned => 'Código escaneado';

  @override
  String get deskLinkAwaiting =>
      'Confirma en tu teléfono para vincular este ordenador.';

  @override
  String get deskLinkLinked => 'Vinculado';

  @override
  String get deskLinkExpired => 'El código ha caducado.';

  @override
  String get deskLinkReload => 'Haz clic para recargar el código';

  @override
  String get deskLinkUnavailableTitle => 'Próximamente';

  @override
  String get deskLinkUnavailableBody =>
      'Todavía no se puede vincular un ordenador a tu cuenta. Para proteger tus mensajes cifrados, Pokou no inicia sesión aquí por SMS: tu teléfono ya no podría leerlos.';

  @override
  String get deskLinkRejected => 'La vinculación se rechazó en el teléfono.';

  @override
  String get deskLinkNetwork =>
      'No se pudo conectar. Comprueba tu conexión a internet.';

  @override
  String get deskLinkFailed => 'La vinculación ha fallado.';

  @override
  String get deskLinkSimulateScan => 'Simular un escaneo (desarrollo)';

  @override
  String get deskLinkOpenDemo => 'Abrir la demo';

  @override
  String get deskLinkQrLabel => 'Código QR para vincular este ordenador';

  @override
  String get linkedDevicesConnect => 'Vincular un dispositivo';

  @override
  String get linkedDevicesIntro =>
      'Usa Pokou en tu ordenador: abre Pokou en el ordenador y escanea el código que aparece.';

  @override
  String get linkedDevicesComputers => 'Ordenadores vinculados';

  @override
  String get linkedDevicesNone => 'No hay ordenadores vinculados.';

  @override
  String get linkedDevicesNotReadyTitle => 'Todavía no disponible';

  @override
  String get linkedDevicesNotReadyBody =>
      'La vinculación de un ordenador llegará pronto. Mientras tanto, tus mensajes siguen cifrados y legibles en este teléfono.';

  @override
  String get linkedDevicesPushRow => 'Dispositivos que reciben notificaciones';

  @override
  String linkedDevicesLastActive(Object date) {
    return 'Activo el $date';
  }

  @override
  String get linkedDevicesUnlink => 'Cerrar sesión';

  @override
  String get linkedDevicesUnlinkTitle => '¿Cerrar sesión en este dispositivo?';

  @override
  String linkedDevicesUnlinkBody(Object device) {
    return 'Pokou se cerrará en «$device». Podrás volver a vincularlo escaneando un código nuevo.';
  }

  @override
  String get linkedDevicesUnlinkFailed =>
      'No se pudo cerrar la sesión en este dispositivo.';

  @override
  String get linkedDevicesScanTitle => 'Escanear el código';

  @override
  String get linkedDevicesScanIntro =>
      'Apunta al código que aparece en la pantalla de tu ordenador.';

  @override
  String get linkedDevicesScanNoCamera =>
      'Cámara no disponible. Permite el acceso a la cámara en los ajustes del teléfono.';

  @override
  String get linkedDevicesNotAPokouCode =>
      'Este no es un código de vinculación de Pokou.';

  @override
  String get linkedDevicesConfirmTitle => '¿Vincular este dispositivo?';

  @override
  String linkedDevicesConfirmBody(Object device) {
    return '«$device» podrá leer y enviar mensajes en tu nombre. Escanea solo un código que aparezca en TU ordenador.';
  }

  @override
  String get linkedDevicesConfirm => 'Vincular';

  @override
  String get linkedDevicesLinked => 'Dispositivo vinculado.';

  @override
  String get linkedDevicesExpired =>
      'Este código ha caducado. Recárgalo en el ordenador.';

  @override
  String get linkedDevicesFailed =>
      'La vinculación ha fallado. Inténtalo de nuevo.';

  @override
  String get linkedDevicesDevNote =>
      'Servicio de vinculación ficticio (desarrollo): no se envía nada al servidor.';

  @override
  String get deskLinkProvisioning => 'Vinculando este ordenador…';

  @override
  String deskLinkSyncing(int count) {
    return 'Recuperando tus mensajes: $count';
  }

  @override
  String get deskLinkPhoneTooOld =>
      'Actualiza Pokou en tu teléfono para vincular este ordenador.';

  @override
  String get deskLinkTooManyDevices =>
      'Demasiados dispositivos vinculados. Cierra la sesión de uno desde tu teléfono.';

  @override
  String get deskLinkUnlinkedRevoked =>
      'Se cerró la sesión de este ordenador desde tu teléfono.';

  @override
  String get deskLinkUnlinkedInactive =>
      'Se cerró la sesión de este ordenador tras un largo periodo de inactividad.';

  @override
  String get linkedDevicesNotPrimary =>
      'Solo tu teléfono principal puede vincular un dispositivo.';

  @override
  String get linkedDevicesTooMany =>
      'Demasiados dispositivos vinculados. Cierra la sesión de uno primero.';

  @override
  String get linkedDevicesMain => 'Teléfono principal';

  @override
  String get foldEmptyTitle => 'Elige un chat';

  @override
  String get foldEmptyBody => 'Se abrirá aquí, junto a la lista.';

  @override
  String get griotRewind => 'Retroceder 10 segundos';

  @override
  String get griotForward => 'Avanzar 10 segundos';

  @override
  String get griotPlay => 'Reproducir';

  @override
  String get griotPause => 'Pausar';

  @override
  String get watchTitle => 'Reloj';

  @override
  String get watchConnected => 'Pokou está instalado en tu reloj';

  @override
  String get watchNotInstalled => 'Instala Pokou en tu reloj para usarlo';

  @override
  String get watchSectionContent => 'Contenido';

  @override
  String get watchShowContent => 'Mostrar el contenido en el reloj';

  @override
  String get watchShowContentNote =>
      'Si lo desactivas, el reloj solo muestra nombres, horas y mensajes sin leer. Puedes seguir respondiendo.';

  @override
  String get watchSectionReplies => 'Respuestas rápidas';

  @override
  String get watchRepliesNote =>
      'Se ofrecen en el reloj y en «Responder» de las notificaciones.';

  @override
  String get watchReplyAdd => 'Añadir una respuesta';

  @override
  String get watchReplyEdit => 'Editar la respuesta';

  @override
  String get watchReplyHint => 'Tu respuesta';

  @override
  String get watchRepliesReset => 'Restablecer las respuestas de Pokou';

  @override
  String get watchSectionData => 'Datos en el reloj';

  @override
  String get watchPurge => 'Borrar los datos del reloj';

  @override
  String get watchPurgeConfirm =>
      'Se borrarán los chats que muestra el reloj. Volverán en la próxima sincronización.';

  @override
  String get watchPurgeDone => 'Datos del reloj borrados';

  @override
  String get watchPrivacyNote =>
      'El reloj no tiene claves: tu teléfono le envía los mensajes ya descifrados por el enlace seguro del reloj. Solo funciona con tu teléfono cerca. Los mensajes quedan en el reloj, protegidos por su bloqueo, hasta que los borres.';

  @override
  String get watchReplyOnMyWay => 'Ya voy';

  @override
  String get watchReplyYes => 'Sí';

  @override
  String get watchReplyNo => 'No';

  @override
  String get watchReplyLater => 'Te respondo más tarde';

  @override
  String get watchReplyThanks => '¡Gracias!';

  @override
  String get watchReplyCallMe => 'Llámame';

  @override
  String get watchMessageLocked => '🔒 Abre este mensaje en el teléfono';

  @override
  String get watchViewOnce => '👁 Visualización única';

  @override
  String watchRepliesMax(int count) {
    return '$count respuestas como máximo';
  }

  @override
  String get shareInTitle => 'Enviar a…';

  @override
  String get shareInMyStatus => 'Mi estado';

  @override
  String get shareInMyStatusSubtitle => 'Publicar como estado durante 24 h';

  @override
  String get shareInGroups => 'Grupos';

  @override
  String get shareInGroupsBlockedByParent =>
      'Tu padre o tu madre ha desactivado los grupos.';

  @override
  String get shareInContactNotToGroup =>
      'Una ficha de contacto no se envía a un grupo: todos los miembros verían el número.';

  @override
  String get shareInChooseHint => 'Elige hasta 5 conversaciones';

  @override
  String shareInSendTo(String names) {
    return 'Enviar a $names';
  }

  @override
  String shareInSentCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Enviado a $count conversaciones.',
      one: 'Enviado a 1 conversación.',
    );
    return '$_temp0';
  }

  @override
  String shareInPartial(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'No se pudo enviar a $count conversaciones.',
      one: 'No se pudo enviar a 1 conversación.',
    );
    return '$_temp0';
  }

  @override
  String shareInTooLarge(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count archivos superan los 25 MB y no se enviarán.',
      one: '1 archivo supera los 25 MB y no se enviará.',
    );
    return '$_temp0';
  }

  @override
  String shareInTooMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '30 archivos como máximo: se han dejado fuera $count archivos.',
      one: '30 archivos como máximo: se ha dejado fuera 1 archivo.',
    );
    return '$_temp0';
  }

  @override
  String get shareInTextTruncated =>
      'El texto superaba los 4000 caracteres y se ha acortado.';

  @override
  String get shareInNothingToSend =>
      'Nada que enviar: todos los archivos superan los 25 MB.';

  @override
  String get shareInCaptionHint => 'Añade un pie de foto…';

  @override
  String get shareInMessageHint => 'Escribe tu mensaje…';

  @override
  String get shareInEncryptionBlocked =>
      'No se pudo garantizar el cifrado de extremo a extremo en una conversación: no se ha enviado nada allí.';

  @override
  String shareInFilesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count archivos',
      one: '1 archivo',
    );
    return '$_temp0';
  }

  @override
  String shareInContactCards(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fichas de contacto',
      one: '1 ficha de contacto',
    );
    return '$_temp0';
  }

  @override
  String get shareInNoContactInCard =>
      'Esta ficha no tiene ningún número: nada que enviar.';

  @override
  String get shareInNoResults => 'Ninguna conversación coincide.';

  @override
  String get griotSearchHint => 'Título, serie, idioma…';

  @override
  String get griotResumeKicker => 'Seguir viendo';

  @override
  String griotRemainingMinSec(int minutes, int seconds) {
    return 'Quedan $minutes min $seconds';
  }

  @override
  String griotRemainingMin(int minutes) {
    return 'Quedan $minutes min';
  }

  @override
  String get griotUpNext => 'A continuación';

  @override
  String get griotNewest => 'Novedades';

  @override
  String get griotMyList => 'Mi lista';

  @override
  String get griotSend => 'Enviar';

  @override
  String get griotShare => 'Compartir';

  @override
  String get griotNextEpisode => 'Siguiente episodio';

  @override
  String griotNextIn(int seconds) {
    return 'En $seconds s';
  }

  @override
  String get griotCancel => 'Cancelar';

  @override
  String get griotSameSeries => 'En la misma serie';

  @override
  String get griotSeeSeries => 'Ver la serie';

  @override
  String get griotSeen => 'Visto';

  @override
  String griotEpisodeInProgress(String series, int number) {
    return '$series · episodio $number · en curso';
  }

  @override
  String griotEpisodesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count episodios',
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
    return 'Seguir con el episodio $number';
  }

  @override
  String griotStartEpisode(int number) {
    return 'Ver el episodio $number';
  }

  @override
  String get griotSeriesNote =>
      'En el orden de los episodios, la reproducción pasa al siguiente. «Visto» y dónde te quedaste siguen a tu cuenta.';

  @override
  String get griotSortFilterTitle => 'Ordenar y filtrar';

  @override
  String get griotClear => 'Borrar';

  @override
  String get griotSortBy => 'Ordenar por';

  @override
  String get griotSortOrder => 'Orden de los episodios';

  @override
  String get griotSortRecent => 'Más recientes';

  @override
  String get griotSortPopular => 'Más vistos';

  @override
  String get griotSortShortest => 'Más cortos';

  @override
  String get griotLanguage => 'Idioma';

  @override
  String get griotAllLanguagesShort => 'Todos';

  @override
  String get griotAllLanguages => 'Todos los idiomas';

  @override
  String get griotDuration => 'Duración';

  @override
  String get griotDurationShort => 'Menos de 3 min';

  @override
  String get griotDurationMedium => 'De 3 a 10 min';

  @override
  String get griotDurationLong => 'Más de 10 min';

  @override
  String griotShowEpisodes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ver $count episodios',
      one: 'Ver 1 episodio',
      zero: 'Ningún episodio',
    );
    return '$_temp0';
  }

  @override
  String get griotFilter => 'Filtrar';

  @override
  String griotSearchSeries(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count series',
      one: '1 serie',
      zero: 'Ninguna serie',
    );
    return '$_temp0';
  }

  @override
  String griotSearchSummary(String series, String episodes) {
    return '$series y $episodes';
  }

  @override
  String get griotSearchNote =>
      'La búsqueda cubre los títulos, las series, los idiomas y las palabras clave de cada episodio.';

  @override
  String get griotSearchEmpty => 'Sin resultados.';

  @override
  String get griotSearchClear => 'Borrar la búsqueda';

  @override
  String get griotAddedToList => 'Añadido a Mi lista';

  @override
  String get griotRemovedFromList => 'Quitado de Mi lista';

  @override
  String griotShareText(String title, String series) {
    return '«$title» · $series, en Griot, las series de Pokou';
  }

  @override
  String get griotActionFailed =>
      'No se puede hacer ahora. Inténtalo de nuevo.';

  @override
  String griotEpisodeNumber(int number) {
    return 'Episodio $number';
  }

  @override
  String get griotOpenMyList => 'Abrir Mi lista';

  @override
  String get griotMyListEmpty =>
      'Tu lista está vacía. Toca «Mi lista» mientras ves un episodio para añadirlo.';

  @override
  String get medecinServiceName => 'Honam Médico';

  @override
  String get medecinHonamDoctors => 'Honam · médicos';

  @override
  String get medecinHomeTitle => 'Honam · Médicos';

  @override
  String get medecinBookTitle => 'Pedir cita';

  @override
  String get medecinPrescription => 'Receta';

  @override
  String medecinHomeNext(String day, String time) {
    return 'Cita $day · $time';
  }

  @override
  String get medecinSearchHint => 'Médico, especialidad o barrio';

  @override
  String get medecinAroundMe => 'Cerca de mí';

  @override
  String get medecinTapSlot => 'Toca una franja para reservarla.';

  @override
  String get medecinNoDoctor => 'Todavía no hay médicos aquí.';

  @override
  String get medecinNoSlotSoon =>
      'No hay franjas libres en los próximos 14 días.';

  @override
  String get medecinNoSlotThatDay => 'No hay franjas libres ese día.';

  @override
  String medecinSlotsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count libres',
      one: '1 libre',
      zero: 'ningún hueco libre',
    );
    return '$_temp0';
  }

  @override
  String medecinDistanceKm(String km) {
    return '$km km';
  }

  @override
  String get medecinLoadFailed => 'No se pudo cargar. Revisa tu conexión.';

  @override
  String get medecinActionFailed => 'No funcionó. Inténtalo de nuevo.';

  @override
  String get medecinSlotTaken => 'Esta franja ya no está libre. Elige otra.';

  @override
  String get medecinTooLate =>
      'A menos de 2 h de la cita, llama a la consulta.';

  @override
  String medecinConsultationPaid(String price) {
    return 'Consulta: $price, pagada en la consulta';
  }

  @override
  String get medecinOnlineClosed =>
      'Esta consulta no acepta citas en línea por ahora. Llama directamente.';

  @override
  String get medecinMoveChoose => 'Elige otra franja';

  @override
  String get medecinMoveTitle => '¿Cambiar la cita?';

  @override
  String medecinMoveBody(String when) {
    return 'Nueva cita: $when. Se avisará al médico.';
  }

  @override
  String get medecinMoved => 'Cita cambiada. Se ha avisado al médico.';

  @override
  String get medecinConfirmTitle => 'Confirmar';

  @override
  String get medecinConfirmButton => 'Confirmar la cita';

  @override
  String get medecinForWhom => '¿Para quién?';

  @override
  String get medecinForMe => 'Yo';

  @override
  String get medecinForRelative => 'Un familiar';

  @override
  String get medecinRelativeName => 'Nombre de tu familiar';

  @override
  String get medecinRelativeNameNeeded => 'Escribe el nombre de tu familiar.';

  @override
  String get medecinCabinetSees =>
      'La consulta solo ve tu nombre y tu número. Recordatorio la víspera y 2 h antes. Ningún pago en Pokou: la consulta se paga allí.';

  @override
  String get medecinConsentTitle => 'Tu consentimiento antes de reservar';

  @override
  String get medecinConsentBody =>
      'Una cita médica puede revelar información sobre tu salud. Pokou solo transmite a la consulta lo necesario para la cita: tu nombre (o el de tu familiar), tu número, el día y la hora. Ningún motivo, ningún historial médico. Las citas se borran tras el plazo previsto en la política de privacidad. Puedes retirar tu consentimiento cuando quieras; las citas ya reservadas se mantienen.';

  @override
  String get medecinConsentAccept => 'Acepto y reservo';

  @override
  String get medecinAppointmentTitle => 'Cita';

  @override
  String get medecinBooked => 'Está reservado';

  @override
  String get medecinReminders => 'Recordatorios';

  @override
  String get medecinRemindersWhen => 'La víspera y 2 h antes';

  @override
  String get medecinDirections => 'Cómo llegar';

  @override
  String get medecinChangeRule =>
      'Puedes cambiar o cancelar hasta 2 h antes, desde «Mis citas».';

  @override
  String get medecinAddToCalendar => 'Añadir a mi calendario';

  @override
  String get medecinSeeMyAppointments => 'Ver mis citas';

  @override
  String medecinCalendarTitle(String doctor) {
    return 'Cita · $doctor';
  }

  @override
  String get medecinMyAppointments => 'Mis citas';

  @override
  String get medecinUpcoming => 'Próximas';

  @override
  String get medecinPast => 'Pasadas';

  @override
  String get medecinNoUpcoming => 'No tienes citas próximas.';

  @override
  String get medecinStatusBooked => 'Reservada';

  @override
  String get medecinStatusCancelledByYou => 'Cancelada por ti';

  @override
  String get medecinStatusCancelledByPatient => 'Cancelada por el paciente';

  @override
  String get medecinStatusCancelledByCabinet => 'Cancelada por la consulta';

  @override
  String get medecinStatusNoShow => 'No se presentó';

  @override
  String medecinForName(String name) {
    return 'para $name';
  }

  @override
  String get medecinMove => 'Cambiar';

  @override
  String get medecinCancelAction => 'Cancelar';

  @override
  String get medecinKeep => 'Mantener';

  @override
  String get medecinCancelTitle => '¿Cancelar la cita?';

  @override
  String get medecinCancelBody =>
      'La franja vuelve a quedar libre y se avisa al médico.';

  @override
  String get medecinCancelled => 'Cita cancelada.';

  @override
  String get medecinBookAgain => 'Volver a pedir';

  @override
  String medecinInProgressTitle(String doctor) {
    return 'Médico · $doctor';
  }

  @override
  String get medecinTilePharmacy => 'Farmacia';

  @override
  String get medecinTilePharmacySub => 'Enviar una receta';

  @override
  String get medecinTileDoctor => 'Médico';

  @override
  String get medecinTileDoctorSub => 'Pedir una cita';

  @override
  String get medecinTileDelivery => 'Envío';

  @override
  String get medecinTileDeliverySub => 'Enviar un paquete';

  @override
  String get medecinAgendaToday => 'Mi agenda · hoy';

  @override
  String get medecinOpen => 'Abrir';

  @override
  String get medecinNoNextToday => 'No hay más citas hoy';

  @override
  String medecinNextAt(String time, String name) {
    return 'Próxima: $time · $name';
  }

  @override
  String get medecinPatient => 'Paciente';

  @override
  String get medecinLoading => 'Cargando…';

  @override
  String medecinAppointmentsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count citas',
      one: '1 cita',
      zero: 'ninguna cita',
    );
    return '$_temp0';
  }

  @override
  String medecinFreeSlotsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count franjas libres',
      one: '1 franja libre',
      zero: 'ninguna franja libre',
    );
    return '$_temp0';
  }

  @override
  String medecinNewOnlineCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nuevas en Pokou',
      one: '1 nueva en Pokou',
    );
    return '$_temp0';
  }

  @override
  String get medecinSpaceTitle => 'Espacio del médico';

  @override
  String get medecinSpaceSub => 'Pokou certificado Pro · Salud · tu agenda';

  @override
  String get medecinMyAgenda => 'Mi agenda';

  @override
  String medecinSubOffered(String date) {
    return 'Tu agenda es gratis hasta el $date.';
  }

  @override
  String medecinSubActive(String date) {
    return 'Suscripción activa hasta el $date.';
  }

  @override
  String get medecinSubLate =>
      'Tu suscripción está atrasada: tu comercial de Pokou te enviará el enlace de pago.';

  @override
  String get medecinOpenAgendaTitle => 'Abrir mi agenda';

  @override
  String medecinWithCommercial(String name) {
    return 'Con $name, tu comercial de Pokou';
  }

  @override
  String get medecinOpenAgendaIntro =>
      'Tu comercial de Pokou abre tu agenda contigo, en la consulta. El espacio del médico solo aparece en cuentas verificadas.';

  @override
  String get medecinOrdreNumber => 'Número de colegiado';

  @override
  String medecinOrdreSeen(String name) {
    return 'Carné de colegiado visto por $name · Pokou certificado Pro · Salud';
  }

  @override
  String get medecinSpecialtyLabel => 'Especialidad';

  @override
  String get medecinCabinetAddress => 'Dirección de la consulta';

  @override
  String get medecinConsultationPrice => 'Precio de la consulta';

  @override
  String get medecinPriceHelp =>
      'Se muestra a los pacientes y se paga en la consulta.';

  @override
  String get medecinHoursTitle => 'Mi horario';

  @override
  String get medecinDaysAndHours => 'Días y horas';

  @override
  String get medecinClosed => 'Cerrado';

  @override
  String get medecinAddRange => 'Añadir una franja';

  @override
  String get medecinOnlineBooking => 'Reserva en línea';

  @override
  String get medecinSlotDuration => 'Duración de una consulta';

  @override
  String medecinMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String get medecinBookUntil => 'Reservar hasta';

  @override
  String get medecinCutoffNone => 'Hasta la hora misma';

  @override
  String medecinCutoffHours(int hours) {
    return '$hours h antes';
  }

  @override
  String medecinCutoffMinutes(int minutes) {
    return '$minutes min antes';
  }

  @override
  String get medecinHoursSaved => 'Horario guardado.';

  @override
  String get medecinHoursInvalid =>
      'Revisa tu horario: hay franjas que se solapan o están vacías.';

  @override
  String get medecinMonday => 'Lunes';

  @override
  String get medecinTuesday => 'Martes';

  @override
  String get medecinWednesday => 'Miércoles';

  @override
  String get medecinThursday => 'Jueves';

  @override
  String get medecinFriday => 'Viernes';

  @override
  String get medecinSaturday => 'Sábado';

  @override
  String get medecinSunday => 'Domingo';

  @override
  String get medecinAddAbsence => 'Añadir una ausencia';

  @override
  String get medecinAbsenceHelp =>
      'Vacaciones, formación: las franjas se cierran y se avisa a los pacientes ya citados.';

  @override
  String get medecinAbsenceLabel => 'Motivo de la ausencia (solo para ti)';

  @override
  String medecinAbsenceCancelled(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ausencia guardada: $count pacientes avisados.',
      one: 'Ausencia guardada: 1 paciente avisado.',
    );
    return '$_temp0';
  }

  @override
  String get medecinBlockMoment => 'Bloquear un momento';

  @override
  String get medecinBlockHelp =>
      'Visita a domicilio, reunión: este momento ya no se puede reservar en línea.';

  @override
  String get medecinBlockLabel => 'Lo que quieres ver en tu agenda';

  @override
  String get medecinBlockSaved => 'Momento bloqueado.';

  @override
  String get medecinBlockConflict =>
      'Hay una cita en ese momento: cámbiala o cancélala primero.';

  @override
  String get medecinFrom => 'Desde';

  @override
  String get medecinTo => 'Hasta';

  @override
  String get medecinUnblockTitle => '¿Liberar este momento?';

  @override
  String get medecinUnblock => 'Liberar';

  @override
  String get medecinAddAppointment => 'Añadir una cita';

  @override
  String get medecinAppointmentAdded => 'Cita añadida.';

  @override
  String get medecinPatientName => 'Nombre del paciente';

  @override
  String get medecinPatientPhoneOptional => 'Número (opcional)';

  @override
  String get medecinPickDate => 'Elegir un día';

  @override
  String get medecinPreviousWeek => 'Semana anterior';

  @override
  String get medecinNextWeek => 'Semana siguiente';

  @override
  String get medecinClosedDay => 'Consulta cerrada ese día.';

  @override
  String get medecinFree => 'Libre';

  @override
  String get medecinBookableOnline => 'Reservable en línea';

  @override
  String get medecinNotBookable => 'Ya no se puede reservar en línea';

  @override
  String get medecinBlocked => 'Bloqueado';

  @override
  String get medecinBlockedSub => 'Momento bloqueado';

  @override
  String get medecinTakenByPhone => 'Pedida por teléfono';

  @override
  String get medecinBookedOnPokou => 'Reservada en Pokou';

  @override
  String get medecinBookedOnPokouNew => 'Reservada en Pokou · nueva';

  @override
  String get medecinBookedFirstVisit => 'Reservada en Pokou · primera visita';

  @override
  String get medecinWrite => 'Escribir';

  @override
  String get medecinWriteSub => 'En una conversación de Pokou';

  @override
  String get medecinCall => 'Llamar';

  @override
  String get medecinCallSub => 'Por Pokou, sin ver su número';

  @override
  String medecinMoveSub(String name) {
    return 'Se avisa a $name del nuevo horario';
  }

  @override
  String medecinCancelSub(String name) {
    return 'Se avisa a $name enseguida';
  }

  @override
  String get medecinDoctorCancelBody =>
      'Se avisa al paciente enseguida y puede pedir otra franja.';

  @override
  String get medecinAbsent => 'Ausente';

  @override
  String get medecinAbsentSub => 'A marcar después de la hora de la cita';

  @override
  String get medecinEachChangeSent =>
      'Cada cambio se envía al paciente por Pokou. Ningún dato médico en Pokou.';

  @override
  String get medecinPatientWarned => 'Hecho: se ha avisado al paciente.';

  @override
  String medecinWeekOf(String date) {
    return 'Semana del $date';
  }

  @override
  String get medecinPickAppointment => 'Toca una cita para verla aquí.';

  @override
  String get medecinMenuAgenda => 'Agenda';

  @override
  String get medecinMenuAppointments => 'Citas';

  @override
  String get medecinMenuAccount => 'Cuenta';

  @override
  String get medecinOnlineOpen => 'Reserva en línea abierta';

  @override
  String get medecinOnlineClosedShort => 'Reserva en línea cerrada';

  @override
  String medecinUntilCutoff(int hours) {
    return 'Hasta $hours h antes de la franja';
  }

  @override
  String get medecinLegendPokou => 'Pokou';

  @override
  String get medecinLegendPhone => 'Teléfono';

  @override
  String get medecinSpecGeneralist => 'Médico general';

  @override
  String get medecinSpecPediatrician => 'Pediatra';

  @override
  String get medecinSpecGynecologist => 'Ginecólogo';

  @override
  String get medecinSpecDentist => 'Dentista';

  @override
  String get medecinSpecOphthalmologist => 'Oftalmólogo';

  @override
  String get medecinSpecCardiologist => 'Cardiólogo';

  @override
  String get medecinSpecDermatologist => 'Dermatólogo';

  @override
  String get medecinSpecEnt => 'Otorrino';

  @override
  String get medecinSpecOther => 'Otra especialidad';

  @override
  String get tindaAcceptParcel => 'Acepto este paquete';

  @override
  String get tindaAccepted =>
      'Paquete aceptado: el remitente paga el peso exacto.';

  @override
  String get tindaActionFailed => 'No ha funcionado. Inténtalo de nuevo.';

  @override
  String get tindaAddTicket => 'Añadir mi billete de avión';

  @override
  String get tindaAirlineAllows => 'Mi aerolínea me permite este equipaje';

  @override
  String get tindaAlertCreated =>
      'Alerta creada: te avisaremos en cuanto un viajero publique este trayecto.';

  @override
  String get tindaAlertPrompt => '¿No hay vuelo en tu fecha? Crea una alerta';

  @override
  String get tindaAlertPromptSub =>
      'Te avisamos en cuanto un viajero publique este trayecto';

  @override
  String get tindaAll => 'Todos';

  @override
  String tindaAllCount(int n) {
    return 'Todos · $n';
  }

  @override
  String get tindaAlreadyCertified => 'Ya eres Pokou certificado';

  @override
  String get tindaArrivalHandover => 'Entrega a la llegada';

  @override
  String get tindaArrivalHandoverHint => 'Lomé, Bè · 20 dic.';

  @override
  String get tindaArriveBefore => 'Llegada deseada antes del';

  @override
  String tindaArriveBeforeShort(String a) {
    return 'Llegada antes del $a';
  }

  @override
  String get tindaAtHandover => 'En la entrega';

  @override
  String tindaAvailableKg(String a) {
    return 'De $a disponibles.';
  }

  @override
  String get tindaBackToOffer => 'Volver a mi oferta';

  @override
  String get tindaBadgeActive =>
      'Tu insignia Viajero está activa el mes de tu viaje.';

  @override
  String get tindaBadgeActiveFlight =>
      'Pokou certifié Viajero · activo · vuelo verificado';

  @override
  String get tindaBadgeAwaitingPayment =>
      'Tu billete está verificado. Tu insignia se activa en cuanto se pague el mes del viaje.';

  @override
  String get tindaBadgeInactive => 'Pokou certifié Viajero · no activo';

  @override
  String get tindaBadgeInactiveSub => 'Se activa el mes de tu viaje';

  @override
  String get tindaBadgeName => 'Pokou certifié Viajero';

  @override
  String get tindaBadgeSubtitle => 'Tinda · venta de kilos';

  @override
  String get tindaBadgeTitle => 'Insignia Viajero';

  @override
  String get tindaBeforePublish => 'Antes de publicar';

  @override
  String get tindaBoat => 'Barco';

  @override
  String get tindaBoatDelay => '45 a 60 días';

  @override
  String get tindaBoatPerM3 => 'Barco · precio por m³';

  @override
  String get tindaBook => 'Reservar';

  @override
  String tindaBookAbout(String a) {
    return 'Reservar · unos $a';
  }

  @override
  String tindaBookKilosCta(String a, String b) {
    return 'Reservar $a · $b';
  }

  @override
  String get tindaBookKilosSubtitle => 'Con un viajero de vuelo verificado';

  @override
  String get tindaBookKilosTitle => 'Reservar kilos';

  @override
  String get tindaBookTitle => 'Reservar';

  @override
  String get tindaBooked => 'Está reservado';

  @override
  String tindaBookedAt(String a) {
    return 'Reservado con $a';
  }

  @override
  String tindaBookedBanner(String a, String b) {
    return 'Reservado · $a con $b';
  }

  @override
  String tindaBookedWith(String a) {
    return 'Reservado con $a';
  }

  @override
  String get tindaC1 => 'Eres responsable de lo que transportas';

  @override
  String get tindaC1Sub =>
      'Ante tu aerolínea y las aduanas, a la salida y a la llegada';

  @override
  String get tindaC2 => 'Abres y revisas cada paquete';

  @override
  String get tindaC2Sub => 'Rechaza todo paquete cerrado, sellado o dudoso';

  @override
  String get tindaC3 => 'Ningún objeto prohibido';

  @override
  String get tindaC3Sub =>
      'Dinero en efectivo, armas, drogas, productos inflamables, falsificaciones';

  @override
  String get tindaC4 => 'Tus kilos quedan dentro de tu franquicia';

  @override
  String get tindaC4Sub => 'El exceso de equipaje corre de tu cuenta';

  @override
  String get tindaC5 => 'Declaras la mercancía en la aduana';

  @override
  String get tindaC5Sub =>
      'Los paquetes para la venta se declaran a la llegada';

  @override
  String get tindaC6 => 'Entregas cada paquete al destinatario correcto';

  @override
  String get tindaC6Sub => 'A cambio de su código, nunca a otra persona';

  @override
  String get tindaC7 => 'Si no viajas, avisas enseguida';

  @override
  String get tindaC7Sub =>
      'Tus clientes son reembolsados y tú pagas las tarifas Pokou';

  @override
  String get tindaCancelTrip => 'Mi viaje no se hace';

  @override
  String get tindaCancelTripBody =>
      'Cada cliente es reembolsado por completo. Pagas las comisiones de pago de los reembolsos antes de tu próximo viaje; si se repite, tu insignia se suspende.';

  @override
  String get tindaCard => 'Tarjeta bancaria';

  @override
  String get tindaCardSub => 'Visa, Mastercard';

  @override
  String get tindaCarriers => 'Transportistas';

  @override
  String get tindaCatClothing => 'Ropa';

  @override
  String get tindaCatCosmetics => 'Cosméticos';

  @override
  String get tindaCatElectronics => 'Electrónica';

  @override
  String get tindaCatFood => 'Alimentación';

  @override
  String get tindaCatOther => 'Otro';

  @override
  String get tindaCatShoes => 'Calzado';

  @override
  String get tindaCertifiedActive =>
      'Tu insignia Pokou certificado está activa';

  @override
  String get tindaCertifiedActiveCanBook =>
      'Tu insignia Pokou certificado está activa: puedes reservar';

  @override
  String get tindaCertifiedContinues =>
      'Tu insignia Pokou certificado sigue como antes (nombre verificado, modo prueba).';

  @override
  String get tindaCertifiedIdentityOk =>
      'Pokou certificado · activo · identidad verificada';

  @override
  String get tindaCertifiedInactive => 'Pokou certificado · no activo';

  @override
  String get tindaCertifiedInactiveSub => 'Tu cuenta aún no tiene la insignia';

  @override
  String get tindaChecksRequired =>
      'Marca las dos casillas antes de continuar.';

  @override
  String get tindaChipPaid => 'Pagado';

  @override
  String get tindaChipToDeposit => 'Por entregar';

  @override
  String get tindaChipToPay => 'Por pagar';

  @override
  String get tindaClearFilters => 'Borrar filtros';

  @override
  String get tindaCodeScanned => 'Código escaneado';

  @override
  String get tindaCodeValidated => 'Código de entrega validado';

  @override
  String get tindaCommission12 => 'Comisión Pokou 12 % sin IVA';

  @override
  String get tindaCommissionVat => 'IVA sobre la comisión';

  @override
  String get tindaCommitmentsAccept =>
      'He leído estos compromisos y los cumplo. Un incumplimiento puede suspender mi insignia Viajero.';

  @override
  String get tindaCommitmentsIntro =>
      'Estos paquetes viajan a tu nombre. Lee tus compromisos antes de publicar.';

  @override
  String get tindaCommitmentsSubtitle => 'Tus compromisos de viajero';

  @override
  String get tindaContentAndValue => 'Contenido y valor';

  @override
  String get tindaContentHint => 'Ropa, calzado';

  @override
  String get tindaContentPhoto =>
      'Foto del contenido, paquete abierto (modo prueba)';

  @override
  String get tindaContentPhotoOk => 'Foto tomada, guardada en modo prueba';

  @override
  String get tindaContest => 'Impugnar el pesaje';

  @override
  String get tindaContestHint => 'Qué falla';

  @override
  String get tindaContestSent =>
      'Impugnación enviada: el soporte decide con la foto fechada.';

  @override
  String get tindaContinue => 'Continuar';

  @override
  String get tindaCustomsProvision => 'Provisión de aduana';

  @override
  String tindaCustomsProvisionBuyer(String a) {
    return '$a la activó en su oferta. Estimada por categoría, se le paga con el recibo de aduana; la diferencia se te reembolsa o se te pide.';
  }

  @override
  String tindaCustomsProvisionTraveler(String a) {
    return 'Activada en tu oferta: pagada por $a, se te entrega con el recibo.';
  }

  @override
  String get tindaCustomsReceipt => 'Recibo de aduana';

  @override
  String get tindaCustomsSwitchSub =>
      'Para mercancía a la venta, el remitente la paga; se te entrega con el recibo.';

  @override
  String tindaDeclared(String a, String b) {
    return '$a · declarado $b';
  }

  @override
  String tindaDeliveryAt(String a) {
    return 'Entrega en $a';
  }

  @override
  String tindaDepositBefore(String a, String b) {
    return 'Entrega antes del $a · $b';
  }

  @override
  String tindaDepositInfo(String a) {
    return 'En la entrega, $a pesa y fotografía tu paquete. Luego recibes el importe exacto a pagar en Pokou.';
  }

  @override
  String tindaDepositLine(String a, String b) {
    return 'Entregas hasta el $a · llegada hacia el $b';
  }

  @override
  String tindaDropBefore(String a) {
    return 'Entrega tu paquete antes del $a.';
  }

  @override
  String get tindaEnterRecipientCode => 'Código del destinatario';

  @override
  String tindaEscrowCarrier(String a) {
    return 'El proveedor de pago guarda el dinero y lo entrega a $a a la salida. Si el paquete no sale, se te reembolsa.';
  }

  @override
  String tindaEscrowTraveler(String a) {
    return 'El proveedor de pago guarda el dinero hasta el código dado en $a y luego paga al viajero.';
  }

  @override
  String get tindaEstimatedWeight => 'Peso estimado';

  @override
  String get tindaFillForm => 'Rellena los campos solicitados.';

  @override
  String get tindaFiltersSubtitle => 'Fecha, peso, transportista';

  @override
  String get tindaFiltersTitle => 'Buscar un transporte';

  @override
  String get tindaFinalPriceHint =>
      'El precio final depende del pesaje en la entrega.';

  @override
  String get tindaFlightDate => 'Fecha del vuelo';

  @override
  String tindaFlightLine(String a, String b) {
    return 'Vuelo del $a · $b disponibles';
  }

  @override
  String get tindaFlightNumber => 'Número de vuelo';

  @override
  String get tindaFrom => 'Salida';

  @override
  String get tindaGoodsCategory => 'Categoría de la mercancía';

  @override
  String get tindaGoodsDeclare =>
      'Mercancía a la venta: la declaro a la llegada';

  @override
  String get tindaGoodsForSale =>
      'Mercancía a la venta: se declarará en aduana';

  @override
  String get tindaHandOver => 'Entregar';

  @override
  String tindaHandedTo(String a) {
    return 'Paquete entregado a $a';
  }

  @override
  String tindaHandoverAt(String a) {
    return 'Entrega en $a';
  }

  @override
  String get tindaHandoverPlace => 'Entrega de paquetes';

  @override
  String get tindaHandoverPlaceHint => 'Massy (91)';

  @override
  String get tindaHandoverUntil => 'Hasta el…';

  @override
  String tindaHandoverUntilDate(String a) {
    return 'Hasta el $a';
  }

  @override
  String tindaHeldUntilHandover(String a, String b) {
    return '$a · guardado por el proveedor de pago hasta la entrega · pagado por $b';
  }

  @override
  String get tindaHonamDelivery => 'Entrega Honam a domicilio';

  @override
  String get tindaHonamDeliverySub => 'Pagada a la llegada, según la distancia';

  @override
  String get tindaHowItWorks => 'Cómo funciona';

  @override
  String get tindaK1Body =>
      'Para confiar un paquete a un viajero, tu identidad debe estar verificada.';

  @override
  String get tindaK1R1 => 'El viajero sabe quién eres';

  @override
  String get tindaK1R1Sub => 'Nombre verificado por Pokou, como el suyo';

  @override
  String get tindaK1R2 => 'Tu paquete se revisa delante de ti';

  @override
  String get tindaK1R2Sub => 'Abierto, pesado y fotografiado en la entrega';

  @override
  String get tindaK1R3 => 'Tu dinero está protegido';

  @override
  String get tindaK1R3Sub =>
      'Se paga al viajero solo en la entrega a la llegada';

  @override
  String get tindaK1Title => 'Reservado a cuentas certificadas';

  @override
  String tindaK2bStep1(String a) {
    return '$a escanea tu código';
  }

  @override
  String get tindaK2bStep1Sub => 'Tu reserva se abre en su teléfono';

  @override
  String get tindaK2bStep2 => 'Abre y pesa tu paquete delante de ti';

  @override
  String get tindaK2bStep2Sub => 'Foto del contenido, guardada en modo prueba';

  @override
  String get tindaK2bStep3 => 'Pagas el peso exacto en Pokou';

  @override
  String tindaK2bStep3Sub(String a) {
    return 'El proveedor de pago guarda el dinero hasta $a';
  }

  @override
  String tindaK2bStep4(String a, String b) {
    return '$a da su código a $b';
  }

  @override
  String tindaK2bStep4Sub(String a) {
    return '$a cobra en ese momento';
  }

  @override
  String get tindaK3Body =>
      'Para transportar paquetes a cambio de pago, necesitas la insignia Pokou certificado Viajero.';

  @override
  String get tindaK3R1 => 'Tus clientes saben quién eres';

  @override
  String get tindaK3R1Sub => 'Nombre y vuelo verificados en tu oferta';

  @override
  String get tindaK3R2 => 'Ves cada paquete';

  @override
  String get tindaK3R2Sub =>
      'Abierto y pesado delante de ti antes de aceptarlo';

  @override
  String get tindaK3R3 => 'Cobras en la entrega';

  @override
  String get tindaK3R3Sub =>
      'Menos 12 % de comisión sin IVA y las comisiones de pago';

  @override
  String get tindaK3Title => 'Vender tus kilos';

  @override
  String get tindaK3bBody =>
      'Para vender tus kilos el mes de tu viaje. Sin compromiso, sin documentos de empresa.';

  @override
  String get tindaK3bR1 => 'Nombre y vuelo verificados';

  @override
  String get tindaK3bR1Sub => 'Visibles en tu oferta de kilos';

  @override
  String get tindaK3bR2 => 'Tus kilos en Tinda';

  @override
  String get tindaK3bR2Sub => 'Visibles para compradores certificados';

  @override
  String get tindaK3bR3 => 'Pago protegido';

  @override
  String get tindaK3bR3Sub => 'Se paga en la entrega, con el código';

  @override
  String get tindaK3cBody =>
      'Se añade a tu Pokou certificado el mes de tu viaje y luego se detiene solo.';

  @override
  String get tindaK3cTitle => 'Añade la insignia Viajero';

  @override
  String get tindaK4Info =>
      'Cobras cuando el destinatario te da su código, menos 12 % de comisión sin IVA (2,10 € mínimo por paquete), su IVA y las comisiones de pago. Si no viajas, tus clientes son reembolsados y pagas las tarifas Pokou antes de tu próximo viaje.';

  @override
  String get tindaK7AdTitle => 'Título del anuncio';

  @override
  String get tindaK7Body =>
      'Assimé no acepta anuncios de kilos ni de espacio en el equipaje. En Tinda, cada paquete se abre y se pesa delante de ti, y cobras en la entrega.';

  @override
  String get tindaK7Cta => 'Vender mis kilos en Tinda';

  @override
  String get tindaK7Edit => 'Modificar mi anuncio';

  @override
  String get tindaK7NewAd => 'Nuevo anuncio';

  @override
  String get tindaK7Subtitle => 'Assimé · anuncios';

  @override
  String get tindaK7Title => 'Los kilos se venden en Tinda';

  @override
  String get tindaKgHint => 'kg';

  @override
  String get tindaKilosBetweenTravelers => 'Venta de kilos entre viajeros';

  @override
  String get tindaKilosSold => 'Tinda · tus kilos vendidos';

  @override
  String tindaKilosSummary(String a, String b, String c) {
    return '$a reservados de $b · $c el kg';
  }

  @override
  String get tindaKilosToBook => 'Kilos a reservar';

  @override
  String get tindaKilosToSell => 'Kilos a vender';

  @override
  String get tindaLater => 'Más tarde';

  @override
  String get tindaLoadFailed => 'No se pudo cargar. Revisa tu conexión.';

  @override
  String get tindaMobileMoney => 'Cuenta Mobile Money';

  @override
  String get tindaMobileMoneySub => 'T-Money, Flooz, Orange Money, Wave…';

  @override
  String get tindaMyKilos => 'Mis kilos';

  @override
  String get tindaMyParcels => 'Mis paquetes';

  @override
  String get tindaNoForbidden => 'Ningún objeto prohibido';

  @override
  String get tindaNoOffers => 'Aún no hay ofertas en este trayecto.';

  @override
  String get tindaNoParcels => 'Aún no hay paquetes.';

  @override
  String get tindaNotCarrier => 'Pokou pone en contacto: no es transportista.';

  @override
  String get tindaOnArrival => 'A la llegada';

  @override
  String get tindaOpenEach => 'Abro y reviso cada paquete antes de aceptarlo';

  @override
  String tindaPaidBy(String a) {
    return 'Pagado por $a';
  }

  @override
  String get tindaPaidToYou => 'Pagado a ti';

  @override
  String tindaParcelFor(String a) {
    return 'Paquete para $a';
  }

  @override
  String tindaParcelForName(String a) {
    return 'Paquete para $a';
  }

  @override
  String tindaParcelOf(String a) {
    return 'Paquete de $a';
  }

  @override
  String get tindaParcelWeight => 'Peso de tu paquete';

  @override
  String get tindaPassengerName => 'Nombre en el billete';

  @override
  String get tindaPassengerNameHint => 'Como en tu documento de identidad';

  @override
  String tindaPayCta(String a) {
    return 'Pagar $a';
  }

  @override
  String get tindaPayFailed => 'No se pudo abrir el pago. Inténtalo de nuevo.';

  @override
  String get tindaPayTitle => 'Pagar el transporte';

  @override
  String get tindaPayWith => 'Pagar con';

  @override
  String tindaPayWithAppStore(String a) {
    return 'Pagarlo con el App Store · $a';
  }

  @override
  String get tindaPaymentFees => 'Comisiones de pago';

  @override
  String tindaPayoutInfo(String a) {
    return 'Las comisiones de pago dependen del medio elegido por $a. El proveedor de pago te abona el importe.';
  }

  @override
  String get tindaPerKg => 'por kg';

  @override
  String get tindaPerM3 => 'por m³';

  @override
  String tindaPhotoTaken(String a) {
    return 'Foto tomada el $a';
  }

  @override
  String tindaPickupAgency(String a) {
    return 'Recogida en la agencia de $a';
  }

  @override
  String get tindaPickupShort => 'Recogida en agencia';

  @override
  String get tindaPlane => 'Avión';

  @override
  String get tindaPlaneDelay => '7 a 12 días';

  @override
  String get tindaPlanePerKg => 'Avión · precio por kg';

  @override
  String get tindaPledgeNoForbidden =>
      'Mi paquete no contiene objetos prohibidos';

  @override
  String tindaPledgeOpen(String a) {
    return 'El paquete queda abierto hasta la entrega a $a';
  }

  @override
  String get tindaPlusSub => 'Paquetes al país';

  @override
  String get tindaPrice => 'Precio';

  @override
  String tindaPricePerKgHint(String a) {
    return '$a por kg';
  }

  @override
  String tindaPricePerM3Hint(String a) {
    return '$a por m³';
  }

  @override
  String get tindaProAddLine => 'Añadir';

  @override
  String get tindaProAmountSent => 'Importe enviado al cliente.';

  @override
  String get tindaProArrivalAbout => 'Llegada hacia';

  @override
  String get tindaProArrivalAgency => 'Agencia de llegada';

  @override
  String get tindaProCapacity => 'Capacidad';

  @override
  String tindaProCardSub(String a) {
    return 'Pokou certificado Pro · Transporte · $a';
  }

  @override
  String get tindaProClientMessage => 'Mensaje a los clientes (opcional)';

  @override
  String get tindaProClientMessageHint =>
      'Vuelo salido a las 23:40, llegada el 29.';

  @override
  String get tindaProCommission => 'Comisión Pokou · 8 % por paquete pagado';

  @override
  String get tindaProCommissionSub =>
      'Sin comisiones de pago · se cobra cuando sale el paquete';

  @override
  String get tindaProDeparture => 'Salida';

  @override
  String tindaProDepartureOf(String a) {
    return 'Salida del $a';
  }

  @override
  String get tindaProDepositEnd => 'Fin de entregas';

  @override
  String get tindaProDepositPoint => 'Punto de entrega';

  @override
  String tindaProDepositedOf(int n, int m) {
    return '$n paquetes · $m entregados';
  }

  @override
  String get tindaProLine => 'Línea';

  @override
  String get tindaProLines => 'Líneas servidas';

  @override
  String get tindaProNewDeparture => 'Nueva salida';

  @override
  String get tindaProNoBooking => 'Sin reservas.';

  @override
  String get tindaProNoDeparture => 'Ninguna salida publicada.';

  @override
  String get tindaProNoMoreCalls =>
      'Se acabaron las llamadas para saber dónde está el paquete: cada uno ve la etapa en Pokou.';

  @override
  String tindaProNotified(int n) {
    return '$n clientes avisados.';
  }

  @override
  String get tindaProOpenIntro =>
      'Tinda Pro solo se abre con un comercial de Pokou, para empresas de transporte declaradas. El espacio solo aparece en tu cuenta.';

  @override
  String get tindaProOpenTitle => 'Abrir Tinda Pro';

  @override
  String get tindaProOpenedVerified => 'Paquete abierto y contenido revisado';

  @override
  String tindaProPaidInPokou(String a) {
    return 'Pagado por $a en Pokou';
  }

  @override
  String tindaProParcelCode(String a) {
    return 'Paquete $a';
  }

  @override
  String get tindaProParcelPhoto => 'Foto del paquete (enviada al cliente)';

  @override
  String get tindaProParcelPhotoOk => 'Foto del paquete · enviada al cliente';

  @override
  String tindaProParcelsCount(int n) {
    return '$n paquetes';
  }

  @override
  String get tindaProPickParcel => 'Escanea o elige un paquete para pesar.';

  @override
  String get tindaProPublish => 'Publicar la salida';

  @override
  String tindaProReservedOf(String a, String b) {
    return '$a reservados de $b';
  }

  @override
  String get tindaProScan => 'Escanear un paquete';

  @override
  String tindaProScannedAt(String a) {
    return 'Escaneado en el punto de $a';
  }

  @override
  String tindaProSendAmount(String a) {
    return 'Enviar el importe a $a';
  }

  @override
  String get tindaProSpace => 'Espacio Tinda Pro';

  @override
  String tindaProStageArrived(String a) {
    return 'Llegado a $a';
  }

  @override
  String tindaProStageDeparted(String a) {
    return 'Salido de $a';
  }

  @override
  String tindaProStageDepartedSub(String a) {
    return 'El pago de los paquetes se entrega a $a';
  }

  @override
  String get tindaProStageIntro =>
      'Elige la etapa alcanzada por la salida. Todos los clientes y destinatarios son avisados a la vez.';

  @override
  String get tindaProStageReady => 'Listo para recoger en la agencia';

  @override
  String get tindaProStageReadySub => 'Los destinatarios reciben su código';

  @override
  String get tindaProUpdateDeparture => 'Actualizar la salida';

  @override
  String get tindaProUpdateStatus => 'Actualizar el estado';

  @override
  String get tindaProValidateOpening => 'Validar la apertura';

  @override
  String get tindaProVolume => 'Volumen';

  @override
  String get tindaProVolumeHint =>
      'Precio por m³ del volumen medido en la entrega.';

  @override
  String get tindaProVolumetric => 'Peso volumétrico (kg, opcional)';

  @override
  String tindaProWarnClients(int n) {
    return 'Avisar a los $n clientes';
  }

  @override
  String get tindaProWeighingNow => 'Pesaje en curso';

  @override
  String get tindaProWeightHint =>
      'Peso real o volumétrico, el mayor de los dos.';

  @override
  String get tindaProWithRep => 'Con tu comercial de Pokou';

  @override
  String tindaProWithRepName(String a) {
    return 'Con $a, tu comercial de Pokou';
  }

  @override
  String get tindaPublishKilos => 'Publicar mis kilos';

  @override
  String get tindaPublished => 'Tus kilos están publicados.';

  @override
  String tindaRate(String a) {
    return 'Valorar a $a';
  }

  @override
  String tindaReceiptAmount(String a) {
    return 'Importe del recibo ($a)';
  }

  @override
  String get tindaReceiptSent =>
      'Recibo enviado: la provisión se te entrega tras la verificación.';

  @override
  String get tindaReceived => 'Para ti';

  @override
  String get tindaRecipient => 'Destinatario';

  @override
  String tindaRecipientAt(String a) {
    return 'Destinatario en $a';
  }

  @override
  String tindaRecipientCode(String a) {
    return 'Código de entrega: $a';
  }

  @override
  String get tindaRecipientCodeHint =>
      'Dalo solo cuando tengas el paquete en la mano.';

  @override
  String tindaRecipientCodeSender(String a) {
    return 'Pásaselo a $a: lo da en la entrega, y solo entonces.';
  }

  @override
  String get tindaRecipientFollows =>
      'El destinatario sigue el paquete en Pokou si tiene cuenta.';

  @override
  String get tindaRecipientName => 'Nombre del destinatario';

  @override
  String get tindaRecipientPhone => 'Su número (opcional)';

  @override
  String get tindaRefuseParcel => 'Rechazar el paquete';

  @override
  String get tindaRefusedAtDeposit => 'Rechazado en la entrega';

  @override
  String get tindaRefusedAtHandover => 'Rechazado en la entrega';

  @override
  String tindaReservedKg(String a) {
    return 'Reservado: $a';
  }

  @override
  String tindaReviews(int n) {
    return '$n opiniones';
  }

  @override
  String get tindaScanManual => 'O escribe el código';

  @override
  String get tindaScanNoCamera => 'Cámara no disponible: escribe el código.';

  @override
  String get tindaScanParcel => 'Escanear un paquete';

  @override
  String get tindaScanSubtitle => 'El código TND o TNK del cliente';

  @override
  String get tindaScanTitle => 'Escanear el código';

  @override
  String get tindaSeeBadge => 'Ver la insignia Viajero';

  @override
  String get tindaSeeCertified => 'Ver Pokou certificado';

  @override
  String get tindaSeeMyParcels => 'Ver mis paquetes';

  @override
  String get tindaSeeOffers => 'Ver ofertas';

  @override
  String get tindaSeePayout => 'Ver';

  @override
  String get tindaSeeTravelers => 'Ver viajeros';

  @override
  String get tindaSeenAll => 'He visto todo el contenido';

  @override
  String get tindaSellMyKilos => 'Vender mis kilos';

  @override
  String get tindaSellPrompt => '¿Viajas? Vende tus kilos';

  @override
  String get tindaSellPromptSub => 'Con la insignia Pokou certificado Viajero';

  @override
  String get tindaSend => 'Enviar';

  @override
  String get tindaSendTicket => 'Enviar mi billete';

  @override
  String get tindaSent => 'Enviados';

  @override
  String get tindaShowCodeDeposit => 'Muestra este código en la entrega';

  @override
  String tindaShowCodeTraveler(String a) {
    return 'Muestra este código a $a en la entrega';
  }

  @override
  String get tindaSortBy => 'Ordenar por';

  @override
  String get tindaSortDate => 'Fecha del vuelo';

  @override
  String get tindaSortPrice => 'Precio por kilo';

  @override
  String get tindaSortRating => 'Valoración';

  @override
  String get tindaStArrived => 'Llegado';

  @override
  String get tindaStCancelled => 'Cancelado';

  @override
  String get tindaStCleared => 'Despachado en aduana';

  @override
  String get tindaStContested => 'Pesaje impugnado';

  @override
  String get tindaStDelivered => 'Entregado con el código';

  @override
  String get tindaStDeparted => 'Salido';

  @override
  String get tindaStPaid => 'Pagado';

  @override
  String get tindaStReady => 'Listo para recoger';

  @override
  String get tindaStRefunded => 'Reembolsado';

  @override
  String get tindaStRefused => 'Rechazado';

  @override
  String get tindaStReserved => 'Reservado';

  @override
  String get tindaStWeighed => 'Entregado y pesado';

  @override
  String get tindaStartVerification => 'Empezar la verificación';

  @override
  String get tindaStepActive => 'Tu insignia se activa';

  @override
  String get tindaStepActiveSub =>
      'Para el mes del viaje · nada que pagar antes de la validación';

  @override
  String get tindaStepActiveSubCertified =>
      'Para el mes del viaje, además de Pokou certificado';

  @override
  String get tindaStepId => 'Tu documento de identidad';

  @override
  String get tindaStepIdDone => 'Ya verificado: nada que repetir';

  @override
  String get tindaStepIdSub => 'Verificado por Pokou, sin selfie';

  @override
  String get tindaStepTicket => 'Tu billete de avión';

  @override
  String get tindaStepTicketSub => 'Nombre y fecha del vuelo verificados';

  @override
  String get tindaSubtitle => 'Enviar un paquete al país';

  @override
  String get tindaSuspended =>
      'Tu insignia Viajero está suspendida. Escribe al soporte.';

  @override
  String get tindaSwap => 'Invertir';

  @override
  String get tindaTagTraveler => 'Viajero';

  @override
  String get tindaTagVerified => 'Verificado';

  @override
  String get tindaThanks => '¡Gracias!';

  @override
  String get tindaTicketHint =>
      'El nombre del billete debe coincidir con tu documento. La insignia vale para el mes del vuelo.';

  @override
  String get tindaTicketPending =>
      'Tu billete está en verificación. Te avisamos en cuanto esté listo.';

  @override
  String get tindaTicketPhoto => 'Foto o captura de tu billete';

  @override
  String get tindaTicketPhotoOk => 'Billete añadido';

  @override
  String tindaTicketRejected(String a) {
    return 'No se pudo verificar tu billete: $a';
  }

  @override
  String get tindaTicketSent =>
      'Billete enviado: te avisamos en cuanto se verifique.';

  @override
  String get tindaTo => 'Llegada';

  @override
  String tindaToDepositCount(int n) {
    return 'Por entregar · $n';
  }

  @override
  String get tindaToPay => 'A pagar';

  @override
  String tindaToPayCount(int n) {
    return 'Por pagar · $n';
  }

  @override
  String tindaTrackInfo(String a) {
    return '$a también sigue el paquete y recibe el código de entrega. Cada etapa se te notifica en Pokou.';
  }

  @override
  String get tindaTravelerSubtitle => 'Tinda · viajero';

  @override
  String get tindaTravelers => 'Viajeros';

  @override
  String tindaTravelersTitle(String a, String b) {
    return 'Viajeros · $a → $b';
  }

  @override
  String tindaTrips(int n) {
    return '$n viajes';
  }

  @override
  String get tindaUnknownCode => 'Código desconocido para tus salidas.';

  @override
  String get tindaUploadFailed =>
      'No se pudo enviar la foto. Inténtalo de nuevo.';

  @override
  String get tindaValidate => 'Validar';

  @override
  String get tindaValueCap =>
      '500 € como máximo por paquete confiado a un viajero.';

  @override
  String get tindaValueCapError =>
      'Más de 500 €: usa un transportista Tinda Pro.';

  @override
  String tindaValueHint(String a) {
    return 'Valor declarado ($a)';
  }

  @override
  String get tindaWarned =>
      'Aviso: se canceló un viaje. Si se repite, tu insignia Viajero se suspende.';

  @override
  String get tindaWeighedAtDeposit => 'Pesado en la entrega';

  @override
  String get tindaWeighedAtHandover =>
      'Basta una estimación; el paquete se pesa en la entrega.';

  @override
  String get tindaWeighedAtHandoverShort => 'Pesado en la entrega';

  @override
  String get tindaWeight => 'Peso';

  @override
  String get tindaWhatsLeft => 'Lo que queda por hacer';

  @override
  String get tindaWhoCarries => '¿Quién transporta?';

  @override
  String get tindaWithCode => 'Con el código de entrega';

  @override
  String get tindaWrite => 'Escribir';

  @override
  String tindaWriteTo(String a) {
    return 'Escribir a $a';
  }

  @override
  String get tindaWrongCode => 'Código incorrecto.';

  @override
  String get tindaYourFlight => 'Tu vuelo';

  @override
  String livraisonAbsentInfo(String name) {
    return '¿Ausente? $name espera 10 minutos y te llama dos veces, luego devuelve el artículo. La ida y la vuelta corren de tu cuenta.';
  }

  @override
  String livraisonAbsentRuleAssime(String shop, String buyer) {
    return 'Tras 10 minutos y dos llamadas, puedes irte. Cobras la ida y la vuelta, el artículo vuelve a $shop y a $buyer se le reembolsa el resto.';
  }

  @override
  String get livraisonAbsentRuleColis =>
      'Tras 10 minutos y dos llamadas, puedes irte y devolver el paquete: cobras el trayecto.';

  @override
  String get livraisonAccept => 'Aceptar';

  @override
  String get livraisonAck =>
      'Mi paquete no contiene nada prohibido y lo embalo antes de que llegue el repartidor.';

  @override
  String livraisonAfterPickup(String km) {
    return '$km km tras la recogida';
  }

  @override
  String get livraisonAgreedOnce =>
      'Una sola vez por conversación: la compradora elige luego quedar o hacerlo entregar.';

  @override
  String livraisonAgreedPrice(String price) {
    return 'Precio acordado: $price';
  }

  @override
  String get livraisonAgreedSellerBoth =>
      'La compradora puede quedar contigo o hacerlo entregar.';

  @override
  String get livraisonAgreedSellerHand =>
      'Entrega en mano: activa Honam Entrega en tu anuncio para ofrecer el envío.';

  @override
  String get livraisonAllGood => 'Todo está conforme';

  @override
  String get livraisonAllRidesCount => 'Todos los trayectos';

  @override
  String livraisonAlreadyPaid(String payer, String recipient) {
    return 'Ya pagado por $payer: el importe queda bloqueado y se te abona cuando $recipient te da su código.';
  }

  @override
  String get livraisonAnswerIn30 => 'Responde en 30 segundos';

  @override
  String get livraisonArrivedTitle => 'Tu artículo ha llegado';

  @override
  String livraisonArrivesIn(String name, int minutes) {
    return '$name llega en unos $minutes min';
  }

  @override
  String livraisonAskCode(String name) {
    return 'Código de entrega dado por $name';
  }

  @override
  String get livraisonAskPickupCode =>
      'Código de recogida dado por la vendedora';

  @override
  String get livraisonAssimeOrderTitle => 'Hacer entregar el artículo';

  @override
  String get livraisonAssimeRefuseInfo =>
      '¿Artículo distinto del anuncio? Recházalo delante del repartidor: se te reembolsa y la tienda paga el trayecto.';

  @override
  String livraisonAssimeSecure(String shop) {
    return 'Pago seguro: el dinero queda bloqueado en nuestro proveedor de pago autorizado. $shop y el repartidor cobran cuando das tu código, tras verificar el artículo.';
  }

  @override
  String get livraisonAtHome => 'tu casa';

  @override
  String livraisonAtPickup(String name, String address) {
    return 'Estás en casa de $name, en $address. Verifica antes de salir: una vez recogido, el paquete queda bajo tu responsabilidad.';
  }

  @override
  String get livraisonBeforeLeaving => 'Antes de salir';

  @override
  String get livraisonCall => 'Llamar';

  @override
  String get livraisonCallDone => 'sin respuesta';

  @override
  String livraisonCallN(int n) {
    return 'Llamada $n';
  }

  @override
  String livraisonCallName(String name) {
    return 'Llamar a $name';
  }

  @override
  String get livraisonCallToDo => 'por hacer';

  @override
  String get livraisonCancel => 'Cancelar el envío';

  @override
  String get livraisonCancelRequest => 'Cancelar la solicitud';

  @override
  String livraisonCardAssime(String title) {
    return 'Entrega · compra Assimé, $title';
  }

  @override
  String livraisonCardFor(String name) {
    return 'Entrega · paquete para $name';
  }

  @override
  String livraisonCardFrom(String name) {
    return 'Entrega · paquete de $name';
  }

  @override
  String get livraisonCheckCourier =>
      'Verifico el nombre y la foto del repartidor en Pokou.';

  @override
  String get livraisonChipAssime => 'Honam Entrega · compra Assimé';

  @override
  String livraisonChipColis(String size) {
    return 'Honam Entrega · paquete $size';
  }

  @override
  String get livraisonChoose => 'Validar';

  @override
  String get livraisonChosen => 'Elegido';

  @override
  String get livraisonCodeOnlyInHand =>
      'Pide el código solo cuando el paquete esté entregado en mano.';

  @override
  String get livraisonConfirmPosition => 'Confirmar mi ubicación';

  @override
  String get livraisonConfirmPositionBody =>
      'Confirma dónde estás para que el repartidor te encuentre. Solo él verá tu ubicación, hasta la entrega.';

  @override
  String get livraisonContentHint => 'Ropa, libros…';

  @override
  String get livraisonContinue => 'Continuar';

  @override
  String livraisonCourierAtDoor(String name) {
    return '$name está en tu puerta';
  }

  @override
  String get livraisonCourierMayCheck =>
      'El repartidor puede pedir ver el contenido.';

  @override
  String get livraisonCourierMyRides => 'Mis paquetes y compras en curso';

  @override
  String livraisonCourierPaidOnCode(String amount) {
    return 'Trayecto terminado: se te deben $amount, abonados por el proveedor de pago.';
  }

  @override
  String livraisonCourierTypesSummary(int colis, int assime, String total) {
    return 'Recetas, paquetes, compras · este mes: $colis paquetes, $assime compras, $total';
  }

  @override
  String get livraisonCourierTypesTitle => 'Trayectos que aceptas';

  @override
  String get livraisonCourierVerified => 'repartidor verificado';

  @override
  String livraisonCourseHeld(String amount, String name) {
    return 'Trayecto ya pagado: $amount bloqueados para ti, abonados cuando $name te dé su código.';
  }

  @override
  String get livraisonCourseLabel => 'Trayecto';

  @override
  String livraisonCourseTier(int from, int to) {
    return 'Trayecto · tramo de $from a $to km';
  }

  @override
  String get livraisonCreditRule =>
      '1 crédito por trayecto, 2 más allá de 10 km.';

  @override
  String livraisonCredits(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count créditos',
      one: '1 crédito',
    );
    return '$_temp0';
  }

  @override
  String get livraisonDeclareAbsent => 'Declarar la ausencia';

  @override
  String livraisonDeclareAbsentIn(String time) {
    return 'Declarar la ausencia · en $time';
  }

  @override
  String get livraisonDeliverIt => 'Hacer entregar';

  @override
  String get livraisonDeliveredTitle => 'Paquete entregado';

  @override
  String livraisonDeliveredTo(String name) {
    return 'Paquete entregado a $name';
  }

  @override
  String livraisonDeliveryTo(String name) {
    return 'Entrega a $name';
  }

  @override
  String livraisonDropoffLine(String name) {
    return 'Entrega: $name';
  }

  @override
  String livraisonEarningsByType(int pharmacy, int colis, int assime) {
    return '$pharmacy recetas · $colis paquetes · $assime compras';
  }

  @override
  String get livraisonEndCancelled =>
      'Envío cancelado. Si habías pagado, se te reembolsa.';

  @override
  String get livraisonEndRefusedDelivery =>
      'El artículo fue rechazado: vuelve a la tienda y la compradora recibe el reembolso.';

  @override
  String get livraisonEndRefusedPickup =>
      'El repartidor rechazó el paquete en la recogida. El dinero bloqueado se te reembolsa.';

  @override
  String get livraisonEndReturned =>
      'El destinatario estaba ausente: el artículo vuelve al punto de recogida y el resto se reembolsa.';

  @override
  String livraisonEtaMinutes(int minutes) {
    return 'llega en $minutes min';
  }

  @override
  String get livraisonForYouTitle => 'Un paquete para ti';

  @override
  String get livraisonForbiddenIntro =>
      'El repartidor puede pedir ver el contenido y rechazar un paquete. Un rechazo por contenido prohibido cuenta como una denuncia.';

  @override
  String get livraisonForbiddenTitle => 'Lo que no entregamos';

  @override
  String livraisonFromYou(String km) {
    return 'a $km km de ti';
  }

  @override
  String get livraisonGiveCodeNow => 'Da ahora tu código al repartidor.';

  @override
  String get livraisonGiveCodeOnlyInHand =>
      'Da este código solo cuando tengas el paquete en tus manos.';

  @override
  String get livraisonGivesCodeInHand =>
      'Lo da al repartidor con el paquete en mano';

  @override
  String get livraisonHandOnly => 'Solo en mano';

  @override
  String get livraisonHandOnlySub => 'Encuentro en un lugar público';

  @override
  String get livraisonHandOrDelivery => 'En mano o por Honam Entrega';

  @override
  String get livraisonHandOrDeliverySub =>
      'El comprador puede hacerlo entregar, a su cargo';

  @override
  String get livraisonHowWasIt => '¿Qué tal el trayecto?';

  @override
  String get livraisonIncidentBehaviour => 'Comportamiento del repartidor';

  @override
  String get livraisonIncidentDamaged => 'Paquete dañado';

  @override
  String get livraisonIncidentLate => 'Gran retraso';

  @override
  String get livraisonIncidentNotDelivered => 'Paquete no entregado';

  @override
  String get livraisonIncidentOther => 'Otro';

  @override
  String get livraisonIncidentSent =>
      'Gracias: el soporte de Pokou se encarga.';

  @override
  String livraisonItemLine(String shop) {
    return 'Artículo, $shop';
  }

  @override
  String get livraisonItemReady => 'Artículo listo';

  @override
  String get livraisonKindAssime => 'Compra Assimé';

  @override
  String livraisonKindColis(String size) {
    return 'Paquete $size';
  }

  @override
  String livraisonKm(String km) {
    return '$km km';
  }

  @override
  String get livraisonLandmarkHint =>
      'Referencia: portón azul frente al quiosco';

  @override
  String get livraisonLargeLine => 'Paquete grande';

  @override
  String get livraisonLocating => 'Buscando tu ubicación…';

  @override
  String get livraisonMedicineTitle => 'Sin medicamentos';

  @override
  String get livraisonMedicineWarning =>
      'Medicamentos: pasa por Honam Farmacia. Honam Entrega no transporta medicamentos.';

  @override
  String get livraisonMeet => 'Quedar';

  @override
  String get livraisonMeetInfo =>
      'En mano, nada cambia: quedáis, sin comisión.';

  @override
  String get livraisonMonthEarnings => 'Ganancias del mes';

  @override
  String get livraisonMyPosition => 'Mi ubicación';

  @override
  String get livraisonName => 'Honam Entrega';

  @override
  String get livraisonNewAssimeRide => 'Nuevo trayecto · compra Assimé';

  @override
  String get livraisonNewColisRide => 'Nuevo trayecto · paquete';

  @override
  String get livraisonNewRide => 'Nuevo trayecto';

  @override
  String get livraisonNoAnimals => 'Animales vivos';

  @override
  String livraisonNoAnswerTitle(String name) {
    return '$name no responde';
  }

  @override
  String get livraisonNoCourier =>
      'Nadie aceptó en 10 minutos. Reintenta o cancela sin gastos: se te reembolsa.';

  @override
  String get livraisonNoFood => 'Platos y productos frescos';

  @override
  String get livraisonNoFoodSub => 'No en esta primera versión';

  @override
  String get livraisonNoGas => 'Gas y productos inflamables';

  @override
  String get livraisonNoGasSub => 'Bombonas de gas, combustible';

  @override
  String get livraisonNoIllegal => 'Todo lo que prohíbe la ley';

  @override
  String get livraisonNoIllegalSub =>
      'Objetos robados, falsificaciones, contenido para adultos';

  @override
  String get livraisonNoMedicines => 'Medicamentos';

  @override
  String get livraisonNoMedicinesSub => 'Solo por Honam Farmacia, con receta';

  @override
  String get livraisonNoPosition =>
      'Ubicación no disponible: permite la localización';

  @override
  String get livraisonNoValuables =>
      'Dinero en efectivo, joyas, documentos oficiales';

  @override
  String get livraisonNoValuablesSub =>
      'Pokou no asegura el contenido de los paquetes';

  @override
  String get livraisonNoWeapons => 'Armas, drogas, productos peligrosos';

  @override
  String get livraisonNoWeaponsSub => 'Gas, combustible, productos inflamables';

  @override
  String get livraisonNothingForbidden =>
      'Nada prohibido. En caso de duda, pide ver el contenido.';

  @override
  String livraisonOfferTier(int from, int to, int credits) {
    String _temp0 = intl.Intl.pluralLogic(
      credits,
      locale: localeName,
      other: '$credits créditos',
      one: '1 crédito',
    );
    return 'Tramo de $from a $to km · $_temp0 de tu pack';
  }

  @override
  String get livraisonOpenAndCheck =>
      'Abre el paquete delante de él y verifica el artículo.';

  @override
  String get livraisonOpenMaps => 'Abrir en mapas';

  @override
  String get livraisonOtherAddress => 'Elegir otra dirección';

  @override
  String get livraisonOtherAddressHelp =>
      'El repartidor viene a tu ubicación actual; precisa la dirección aquí.';

  @override
  String livraisonPackLine(String pack, int left, int total) {
    return 'Pack $pack: $left créditos de $total';
  }

  @override
  String livraisonPackedWithName(String name) {
    return 'Lo he embalado, con el nombre de $name encima.';
  }

  @override
  String get livraisonPaidChip => 'Entrega pagada · ver';

  @override
  String get livraisonPaidHeld =>
      'Pagado: el dinero queda bloqueado hasta el código';

  @override
  String get livraisonPaidTitle => 'Entrega pagada';

  @override
  String livraisonPaidTo(String name) {
    return 'Pagada a $name al dar el código';
  }

  @override
  String get livraisonPaidToCourierOnCode =>
      'Pagado al repartidor al dar el código';

  @override
  String livraisonParcelFor(String name) {
    return 'Paquete para $name';
  }

  @override
  String get livraisonParcelTitle => 'Tu paquete';

  @override
  String get livraisonPass => 'Pasar';

  @override
  String livraisonPayAmount(String amount) {
    return 'Pagar $amount';
  }

  @override
  String get livraisonPayCard => 'Tarjeta bancaria';

  @override
  String get livraisonPayMobileMoney => 'Cuenta Mobile Money';

  @override
  String get livraisonPayMobileMoneySub => 'Flooz, T-Money, Moov Africa…';

  @override
  String get livraisonPayerMe => 'Yo, ahora';

  @override
  String livraisonPayerRecipient(String name) {
    return '$name, antes de que salga el repartidor';
  }

  @override
  String get livraisonPayerRecipientSub => 'Recibe una solicitud de pago';

  @override
  String get livraisonPickedUp => 'Paquete recogido';

  @override
  String livraisonPickupAt(String name) {
    return 'Recogida en casa de $name';
  }

  @override
  String get livraisonPickupCode =>
      'Código de recogida, para dar al repartidor';

  @override
  String get livraisonPickupCodeSub =>
      'Lo introduce al recoger el artículo: tienes la prueba de que lo recibió.';

  @override
  String get livraisonPickupLandmark => 'Referencia de recogida';

  @override
  String get livraisonPickupLandmarkSub => 'Visible solo para el repartidor';

  @override
  String livraisonPickupLine(String name) {
    return 'Recogida: $name';
  }

  @override
  String get livraisonPokouContact => 'Otro contacto Pokou';

  @override
  String get livraisonPositionConfirmed =>
      'Confirmaste la dirección de entrega. Solo el repartidor ve tu ubicación, hasta la entrega.';

  @override
  String get livraisonPositionRecorded =>
      'Estás en su puerta; tu ubicación queda registrada.';

  @override
  String get livraisonProblem => '¿Un problema con este paquete?';

  @override
  String livraisonRatingNote(String name) {
    return 'La nota es anónima para $name. Tres fallos de entrega suspenden a un repartidor, como en Honam Farmacia.';
  }

  @override
  String livraisonReceives(String name) {
    return '$name recibe';
  }

  @override
  String get livraisonRecipientConfirms => 'Confirma su ubicación';

  @override
  String livraisonRecipientHasCode(String name) {
    return '$name tiene el código de entrega';
  }

  @override
  String livraisonRecipientInfo(String name) {
    return '$name recibe un mensaje: confirma dónde está y guarda el código de entrega. Sin Pokou, recibe un SMS.';
  }

  @override
  String get livraisonRecipientName => 'Nombre del destinatario';

  @override
  String livraisonRecipientNoAnswer(String name) {
    return '$name no responde';
  }

  @override
  String get livraisonRecipientPhone => 'Número del destinatario';

  @override
  String get livraisonRefuseForbidden => 'Contenido prohibido';

  @override
  String get livraisonRefuseItem => 'Rechazar el artículo';

  @override
  String get livraisonRefuseItemBody =>
      'El artículo vuelve a la tienda con el repartidor. Se te reembolsa y la tienda paga el trayecto.';

  @override
  String get livraisonRefuseNotShown => 'Se negó a mostrar el contenido';

  @override
  String get livraisonRefusePackaging => 'Mal embalado';

  @override
  String get livraisonRefuseParcel => 'Rechazar el paquete';

  @override
  String get livraisonRefuseParcelBody =>
      'Demasiado grande, mal embalado, contenido prohibido o negativa a mostrarlo. El rechazo no cuenta como fallo para ti.';

  @override
  String get livraisonRefuseTooBig => 'Demasiado grande para la moto';

  @override
  String get livraisonRefuseWithReason => 'Rechazar con un motivo';

  @override
  String get livraisonRelayedCallNote =>
      'Llamada transmitida por Pokou: tu número queda oculto. Tu ubicación ya no se comparte desde la recogida.';

  @override
  String get livraisonRemiseHandNote =>
      'En mano, nada cambia: sin comisión, y el comprador paga al ver el artículo.';

  @override
  String get livraisonRemiseSaved => 'Entrega guardada';

  @override
  String get livraisonRemiseSecure =>
      'Con Honam Entrega, el comprador paga al pedir. El dinero queda bloqueado en nuestro proveedor de pago autorizado y se te abona en cuanto da su código, menos un 10 % de comisión de Pokou y los gastos de pago.';

  @override
  String get livraisonRemiseSub => 'En mano, o también por Honam Entrega';

  @override
  String get livraisonRemiseTitle => 'Entrega del artículo';

  @override
  String get livraisonReportProblem => 'Informar de un problema';

  @override
  String get livraisonRetry => 'Reintentar';

  @override
  String livraisonReturnBody(String name) {
    return 'Devuelve el artículo a $name. Cobras la ida y la vuelta.';
  }

  @override
  String get livraisonReturnTitle => 'Devolución del artículo';

  @override
  String get livraisonReturnedButton => 'Artículo devuelto';

  @override
  String get livraisonRidesYouAccept => 'Trayectos que aceptas';

  @override
  String get livraisonSave => 'Guardar';

  @override
  String get livraisonSearchingBody =>
      'El trayecto se propone primero al más cercano, que tiene 30 segundos para responder.';

  @override
  String get livraisonSearchingHead => 'Buscamos un repartidor';

  @override
  String get livraisonSearchingTitle => 'Búsqueda en curso';

  @override
  String livraisonSecureNotice(String name) {
    return 'Pago seguro: el dinero queda bloqueado en nuestro proveedor de pago autorizado. El repartidor cobra cuando $name da su código; si no, se te reembolsa.';
  }

  @override
  String get livraisonSecurePayment => 'Pago seguro';

  @override
  String get livraisonSeeDelivery => 'Ver la entrega';

  @override
  String livraisonSellerHeld(
    String buyer,
    String held,
    String receives,
    String commission,
    String fees,
  ) {
    return '$buyer ha pagado. $held quedan bloqueados para ti: recibes $receives en cuanto dé su código (el precio menos el 10 % de comisión, $commission, y $fees de gastos de pago).';
  }

  @override
  String get livraisonSendRating => 'Enviar la nota';

  @override
  String get livraisonSendTitle => 'Enviar un paquete';

  @override
  String livraisonSendsYou(String name, String size) {
    return '$name te envía un paquete $size';
  }

  @override
  String get livraisonServiceFee => 'Gastos de servicio';

  @override
  String get livraisonSetAgreedPrice => 'Fijar el precio acordado';

  @override
  String get livraisonSizeLarge => 'grande';

  @override
  String get livraisonSizeLargeSub => 'Caja que cabe en la moto';

  @override
  String get livraisonSizeLargeTitle => 'Grande';

  @override
  String livraisonSizeMatches(String size) {
    return 'El tamaño corresponde: paquete $size, cabe en la moto.';
  }

  @override
  String get livraisonSizeMedium => 'mediano';

  @override
  String get livraisonSizeMediumSub => 'Bolsa o caja de zapatos';

  @override
  String get livraisonSizeMediumTitle => 'Mediano';

  @override
  String get livraisonSizeSmall => 'pequeño';

  @override
  String get livraisonSizeSmallSub =>
      'Cabe en una mano: sobre, teléfono, llaves';

  @override
  String get livraisonSizeSmallTitle => 'Pequeño';

  @override
  String get livraisonStAssigned => 'Repartidor en camino';

  @override
  String get livraisonStAwaitingPayment => 'Por pagar';

  @override
  String get livraisonStAwaitingRecipient => 'Ubicación del destinatario';

  @override
  String get livraisonStCancelled => 'Cancelado';

  @override
  String get livraisonStDelivered => 'Entregado';

  @override
  String get livraisonStPickedUp => 'En camino';

  @override
  String get livraisonStRefusedDelivery => 'Artículo rechazado';

  @override
  String get livraisonStRefusedPickup => 'Rechazado en la recogida';

  @override
  String get livraisonStReturned => 'Devuelto a la recogida';

  @override
  String get livraisonStReturning => 'Devolución en curso';

  @override
  String get livraisonStSearching => 'Buscando repartidor';

  @override
  String livraisonStepOf(int step, int total) {
    return 'Honam Entrega · paso $step de $total';
  }

  @override
  String get livraisonStepParcel => 'Paquete';

  @override
  String get livraisonStepPayment => 'Pago';

  @override
  String get livraisonStepRoute => 'Trayecto';

  @override
  String get livraisonSummaryTitle => 'Resumen';

  @override
  String get livraisonTenMinutes =>
      'Si nadie acepta en 10 min, te proponemos reintentar o cancelar, sin gastos.';

  @override
  String get livraisonTileDelivery => 'Entrega';

  @override
  String get livraisonTileDeliverySub => 'Enviar un paquete';

  @override
  String get livraisonTilePharmacy => 'Farmacia';

  @override
  String get livraisonTilePharmacySub => 'Enviar una receta';

  @override
  String get livraisonTotal => 'Total';

  @override
  String get livraisonTrackDelivered => 'Entregado';

  @override
  String get livraisonTrackOnTheWay => 'En camino';

  @override
  String get livraisonTrackPaid => 'Pagado';

  @override
  String get livraisonTrackPicked => 'Recogido';

  @override
  String get livraisonTypeAssime => 'Honam Entrega · compras Assimé';

  @override
  String get livraisonTypeAssimeSub =>
      'Pagados por adelantado, abonados al dar el código';

  @override
  String get livraisonTypeColis => 'Honam Entrega · paquetes';

  @override
  String get livraisonTypeColisSub => 'Entre dos personas, en tu ciudad';

  @override
  String get livraisonTypeNumber => 'Introducir un número';

  @override
  String get livraisonTypePharmacy => 'Honam Farmacia';

  @override
  String get livraisonTypePharmacySub => 'Recetas, siempre propuestas primero';

  @override
  String get livraisonUnderstood => 'Entendido';

  @override
  String get livraisonValidateCode => 'Validar el código';

  @override
  String get livraisonValuablesNote =>
      'Para un objeto de valor, entrégalo tú mismo: Pokou organiza el transporte pero no asegura el contenido.';

  @override
  String livraisonWaitingPositionPokou(String name) {
    return '$name recibió un mensaje: el precio se fija en cuanto confirme dónde está.';
  }

  @override
  String livraisonWaitingPositionSms(String name) {
    return '$name recibió un SMS con un enlace: el precio se fija en cuanto confirme dónde está.';
  }

  @override
  String get livraisonWhatInside => 'Qué contiene';

  @override
  String get livraisonWherePickup => '¿Dónde recoger el paquete?';

  @override
  String get livraisonWhichSize => '¿Qué tamaño?';

  @override
  String get livraisonWhoPays => '¿Quién paga?';

  @override
  String get livraisonWhoReceives => '¿A quién entregarlo?';

  @override
  String get livraisonYourCodeIfOk =>
      'Tu código, para dar si todo está conforme';

  @override
  String get djembeTitle => 'Djembé';

  @override
  String get djembeSubtitle => 'Espectáculos, conciertos, festivales';

  @override
  String get djembeFromPosition => 'Según tu ubicación';

  @override
  String get djembeChange => 'Cambiar';

  @override
  String get djembeAllCities => 'Todas las ciudades';

  @override
  String get djembeSearchHint => 'Un artista, un lugar, un espectáculo';

  @override
  String get djembeThisWeek => 'Esta semana';

  @override
  String get djembeCatConcert => 'Conciertos';

  @override
  String get djembeCatHumour => 'Humor';

  @override
  String get djembeCatTheatre => 'Teatro';

  @override
  String get djembeCatFestival => 'Festivales';

  @override
  String get djembeCatOther => 'Otros';

  @override
  String djembeFrom(String amount) {
    return 'Desde $amount';
  }

  @override
  String get djembeFreeBooking => 'Gratis, con reserva';

  @override
  String get djembeOrganizersCertified =>
      'Cada organizador es una cuenta Pokou certificado Pro.';

  @override
  String get djembeEmpty => 'Ningún espectáculo por ahora';

  @override
  String get djembeEmptyBody =>
      'Los espectáculos de tu ciudad aparecerán aquí.';

  @override
  String get djembeMyTickets => 'Mis entradas';

  @override
  String get djembeYourTickets => 'Tus entradas';

  @override
  String get djembeCertifiedPro => 'Pokou certificado Pro';

  @override
  String get djembeTicketCount => 'Número de entradas';

  @override
  String get djembePriceIsPaid =>
      'El precio mostrado es el precio pagado, sin gastos adicionales.';

  @override
  String djembeBuyCta(int count, String amount) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count entradas',
      one: '1 entrada',
    );
    return '$_temp0 · $amount';
  }

  @override
  String get djembeSoldOut => 'Agotado';

  @override
  String get djembeSalesClosed => 'Venta cerrada';

  @override
  String djembePostponed(String date) {
    return 'Aplazado al $date';
  }

  @override
  String get djembeCancelled => 'Espectáculo cancelado';

  @override
  String djembeRemaining(int count) {
    return '$count plazas';
  }

  @override
  String get djembePayTitle => 'Pagar tus entradas';

  @override
  String get djembeToPay => 'A pagar';

  @override
  String get djembeForWhom => '¿Para quién?';

  @override
  String get djembeForMe => 'Para mí';

  @override
  String get djembeForMeHint => 'Las entradas llegan a Mis entradas';

  @override
  String get djembeGift => 'Regalar a un allegado';

  @override
  String get djembeGiftHint => 'Recibe las entradas en Pokou, a su nombre';

  @override
  String get djembeChooseContact => 'Elegir al allegado';

  @override
  String get djembePayWith => 'Pagar con';

  @override
  String get djembeMobileMoney => 'Cuenta Mobile Money';

  @override
  String get djembeMobileMoneyHint => 'La cuenta vinculada a tu perfil';

  @override
  String get djembeCard => 'Tarjeta bancaria';

  @override
  String get djembeCardHint => 'También desde el extranjero';

  @override
  String get djembeEscrowNote =>
      'El proveedor de pago guarda el dinero hasta el espectáculo. Si se cancela, se te reembolsa todo.';

  @override
  String djembePayCta(String amount) {
    return 'Pagar $amount';
  }

  @override
  String get djembeBookCta => 'Reservar';

  @override
  String get djembeBooked => 'Entradas reservadas: están en Mis entradas.';

  @override
  String get djembePaymentPending =>
      'Pago en curso. Tus entradas llegan en cuanto se confirme.';

  @override
  String djembeTicketOf(int seq, int count, String category) {
    return 'Entrada $seq de $count · $category';
  }

  @override
  String get djembeCodeChanges => 'El código cambia cada 30 segundos';

  @override
  String djembeDoors(String date, String time) {
    return '$date · puertas a las $time';
  }

  @override
  String get djembeScreenshotNote =>
      'Una captura de pantalla no sirve en la entrada: el código solo es válido en Pokou.';

  @override
  String get djembeGiveTicket => 'Dar esta entrada a un contacto';

  @override
  String get djembeGiveHint =>
      'La recibe a su nombre, gratis; la reventa fuera de Pokou está prohibida';

  @override
  String get djembeGiven => 'Entrada entregada.';

  @override
  String get djembeReceivedFrom => 'Recibida como regalo';

  @override
  String get djembeTicketUsed => 'Entrada usada';

  @override
  String get djembeTicketCancelled => 'Entrada cancelada: se te reembolsa';

  @override
  String get djembeNoTickets => 'Ninguna entrada';

  @override
  String get djembeNoTicketsBody =>
      'Tus entradas aparecerán aquí, incluso sin conexión.';

  @override
  String get djembeRequestRefund => 'Pedir el reembolso';

  @override
  String get djembeRefundRequested => 'Reembolso solicitado.';

  @override
  String get djembeOrganizerSpace => 'Espacio organizador · Djembé';

  @override
  String get djembeOrganizerOpened =>
      'Pokou certificado Pro · espacio abierto por tu comercial';

  @override
  String djembeSold(int count) {
    return '$count entradas vendidas';
  }

  @override
  String djembeOutOf(int count) {
    return 'de $count';
  }

  @override
  String get djembeSales => 'Ventas';

  @override
  String get djembeCommission => 'Comisión Pokou 8 %';

  @override
  String get djembePaymentFees => 'Gastos de pago';

  @override
  String get djembePaidAfter => 'Pagado tras el espectáculo';

  @override
  String get djembePayoutNote =>
      'El proveedor de pago te abona el importe 48 h después del espectáculo. Si lo cancelas, cada comprador recibe el reembolso completo y aun así debes el 8 % y los gastos de los reembolsos.';

  @override
  String djembeFirstYear(String date) {
    return 'Hasta el $date: solo la comisión. Después, Pokou certificado Pro los meses con la taquilla abierta.';
  }

  @override
  String djembeOwed(String amount) {
    return 'Debes $amount tras una cancelación: no hay nueva taquilla hasta que se pague.';
  }

  @override
  String get djembeCreateShow => 'Crear un espectáculo';

  @override
  String get djembeShare => 'Compartir';

  @override
  String get djembeControlEntries => 'Controlar las entradas';

  @override
  String get djembeCancelShow => 'Cancelar el espectáculo';

  @override
  String get djembeCancelReason => '¿Por qué cancelas?';

  @override
  String get djembeConfirm => 'Confirmar';

  @override
  String get djembeNoShowsYet => 'Ningún espectáculo: crea el primero.';

  @override
  String get djembeFieldTitle => 'Título del espectáculo';

  @override
  String get djembeFieldArtist => 'Artista';

  @override
  String get djembeFieldVenue => 'Lugar';

  @override
  String get djembeFieldCity => 'Ciudad';

  @override
  String get djembeFieldDate => 'Fecha y hora';

  @override
  String get djembeFieldType => 'Género';

  @override
  String get djembeFieldCategory => 'Categoría (Estándar, VIP…)';

  @override
  String get djembeFieldPrice => 'Precio en FCFA (0 = gratis)';

  @override
  String get djembeFieldCapacity => 'Plazas';

  @override
  String get djembeAddCategory => 'Añadir una categoría';

  @override
  String get djembeOpenBoxOffice => 'Abrir la taquilla';

  @override
  String get djembeFillAll =>
      'Rellena el título, el lugar, la ciudad, la fecha y al menos una categoría.';

  @override
  String get djembeFreeCommission => 'Gratis con reserva: sin comisión.';

  @override
  String get djembeControlTitle => 'Control de entradas';

  @override
  String get djembeGateDefault => 'Puerta 1';

  @override
  String get djembeAimCode => 'Apunta al código de la entrada';

  @override
  String get djembeValid => 'Entrada válida';

  @override
  String get djembeAlreadyUsed => 'Entrada ya usada';

  @override
  String djembeAlreadyUsedAt(String time, String gate) {
    return 'Rechazada, entró a las $time por $gate';
  }

  @override
  String get djembeInvalid => 'Código rechazado';

  @override
  String get djembeInvalidHint =>
      'Captura de pantalla, otro espectáculo o entrada cedida entretanto.';

  @override
  String get djembeEntries => 'Entradas';

  @override
  String djembeEntriesCount(int entered, int total) {
    return '$entered de $total';
  }

  @override
  String get djembeOfflineNote =>
      'Funciona también sin conexión: la lista de entradas se carga antes de abrir las puertas.';

  @override
  String get djembeLoadList => 'Cargar la lista de entradas';

  @override
  String get djembeListNotYet =>
      'La lista se carga a partir de 24 h antes del espectáculo.';

  @override
  String djembePendingSync(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count entradas por enviar',
      one: '1 entrada por enviar',
    );
    return '$_temp0';
  }

  @override
  String get djembeSyncNow => 'Enviar';

  @override
  String djembeEntryValidated(String time) {
    return '$time · entrada validada';
  }

  @override
  String djembeEntryRefused(String time) {
    return '$time · rechazada';
  }

  @override
  String get djembeTypeCode => 'Introducir el código';

  @override
  String get djembeOrganizerEntry => 'Espacio organizador';

  @override
  String get djembeOrganizerEntryHint => 'Ventas, pago y control de entradas';

  @override
  String get djembeNoContacts => 'Ningún contacto de Pokou en tu agenda.';

  @override
  String get groceryTitle => 'Grocery';

  @override
  String get grocerySubtitle => 'Tu compra, entregada por Win Pokou';

  @override
  String get groceryStep1 => 'Envía tu lista a la tienda';

  @override
  String get groceryStep1b => 'Escrita, en foto o en mensaje de voz';

  @override
  String get groceryStep2 => 'Te responde con el importe';

  @override
  String get groceryStep2b => 'Y lo que falta, o un equivalente';

  @override
  String get groceryStep3 => 'Pagas en Pokou';

  @override
  String get groceryStep3b => 'Cuenta Mobile Money o tarjeta';

  @override
  String get groceryStep4 => 'Un repartidor Win Pokou entrega';

  @override
  String get groceryStep4b => 'A tu casa, o a un allegado';

  @override
  String get groceryStores => 'Tiendas asociadas';

  @override
  String groceryStoresIn(String city) {
    return 'Tiendas asociadas en $city';
  }

  @override
  String groceryRespondsIn(String area, int minutes) {
    return '$area · responde en $minutes min';
  }

  @override
  String get groceryMyList => 'Mi lista';

  @override
  String get groceryNoCatalog =>
      'Sin catálogo: la tienda te dice lo que tiene y a qué precio. Pokou no toca tu compra, se ocupa de la entrega.';

  @override
  String get groceryNoStores => 'Ninguna tienda asociada aquí por ahora';

  @override
  String get groceryMyOrders => 'Mis compras';

  @override
  String get groceryNoOrders => 'Ningún pedido';

  @override
  String get groceryYourList => 'Tu lista';

  @override
  String groceryFor(String name) {
    return 'Para $name';
  }

  @override
  String get groceryListHint => 'Arroz aromático 5 kg\nAceite vegetal 1 L × 2…';

  @override
  String get groceryPhoto => 'Foto de mi lista';

  @override
  String get groceryVoice => 'Mensaje de voz';

  @override
  String get groceryVoiceStop => 'Detener la grabación';

  @override
  String get groceryAttached => 'adjunta';

  @override
  String get groceryDeliverTo => 'Entregar a';

  @override
  String get groceryMyPosition => 'Mi ubicación';

  @override
  String get groceryOtherAddress => 'Otra dirección';

  @override
  String get groceryRelative => 'Un allegado';

  @override
  String get groceryRecipientName => 'Nombre del allegado';

  @override
  String get groceryRecipientPhone => 'Su número';

  @override
  String get groceryAddress => 'Dirección o referencia';

  @override
  String get grocerySlot => 'Franja horaria';

  @override
  String get grocerySlotHint => 'Hoy, de 17 a 18 h';

  @override
  String get groceryEquivalent => 'Aceptar un equivalente';

  @override
  String get groceryEquivalentHint =>
      'Si falta un producto, la tienda propone otro';

  @override
  String grocerySendTo(String store) {
    return 'Enviar a $store';
  }

  @override
  String get grocerySent => 'Lista enviada: la tienda te responde aquí.';

  @override
  String get groceryWaitingAnswer => 'La tienda prepara su respuesta';

  @override
  String groceryAnswerFrom(String store) {
    return 'Respuesta de $store';
  }

  @override
  String groceryAnswerValid(String time) {
    return 'Recibida a las $time · válida 1 h';
  }

  @override
  String get groceryStepSent => 'Enviada';

  @override
  String get groceryStepAnswer => 'Respuesta';

  @override
  String get groceryStepPaid => 'Pagada';

  @override
  String get groceryStepReady => 'Lista';

  @override
  String get groceryStepOnWay => 'En camino';

  @override
  String get groceryStepDelivered => 'Entregada';

  @override
  String get groceryEquivalentTag => 'Equivalente';

  @override
  String get groceryMissingTag => 'Agotado';

  @override
  String get groceryItemOk => 'Disponible';

  @override
  String groceryGroceries(String kg) {
    return 'Compra · $kg kg';
  }

  @override
  String groceryGroceriesStore(String store) {
    return 'Compra · $store';
  }

  @override
  String get groceryCourse => 'Entrega Win Pokou';

  @override
  String get groceryCourseHeavy => 'Entrega, cesta de más de 10 kg';

  @override
  String get groceryHeavy => 'Cesta de más de 10 kg';

  @override
  String get groceryVeryHeavy => 'Cesta de más de 25 kg (coche)';

  @override
  String get groceryServiceFee => 'Gastos de servicio';

  @override
  String get groceryTotal => 'Total a pagar';

  @override
  String get groceryEscrowNote =>
      'Pagas en Pokou; el proveedor de pago guarda el dinero hasta la entrega.';

  @override
  String get groceryRefuse => 'Rechazar';

  @override
  String get groceryExpired =>
      'La respuesta ha caducado: vuelve a enviar tu lista.';

  @override
  String get groceryPayTitle => 'Pagar tu compra';

  @override
  String get groceryPaymentPending =>
      'Pago en curso. La tienda prepara en cuanto se confirme.';

  @override
  String groceryDeliveredTo(String name, String address) {
    return 'Entregado a $name · $address';
  }

  @override
  String get groceryCodeHolder => 'el destinatario recibe el código';

  @override
  String get groceryPayEscrow =>
      'El proveedor de pago guarda el dinero. Cuando el destinatario da su código, paga al repartidor y a la tienda. Si la entrega no se hace, se te reembolsa.';

  @override
  String groceryTrackTitle(String store) {
    return 'Compra de $store';
  }

  @override
  String groceryCourierOnWay(String name) {
    return '$name se ocupa de tu compra';
  }

  @override
  String get groceryDeliveryCode => 'Código de entrega';

  @override
  String get groceryCodeNote =>
      'El destinatario se lo da al repartidor cuando tiene la compra en sus manos.';

  @override
  String groceryPaidNote(String amount) {
    return 'Pagaste $amount en Pokou. El proveedor guarda el dinero: paga a la tienda y al repartidor cuando el destinatario da su código.';
  }

  @override
  String get groceryFailed => 'Entrega fallida: se te reembolsa todo.';

  @override
  String get groceryCancelledStore => 'Pedido cancelado.';

  @override
  String get groceryStoreSpace => 'Listas y entregas · espacio tienda';

  @override
  String get groceryStoreOpened =>
      'Socio Pokou · espacio abierto por tu comercial';

  @override
  String get groceryStoreEntry => 'Espacio tienda';

  @override
  String get groceryStoreEntryHint => 'Listas de clientes, entregas y pagos';

  @override
  String get groceryNewLists => 'Nuevas listas';

  @override
  String get groceryNothingNew => 'Nada por ahora.';

  @override
  String get groceryTagNew => 'Nueva';

  @override
  String get groceryToDeliver => 'Por entregar';

  @override
  String get groceryCourierComing => 'Repartidor en camino';

  @override
  String get groceryMarkReady => 'Lista';

  @override
  String groceryDeliveredAt(String time) {
    return 'Entregada a las $time · código dado';
  }

  @override
  String get groceryPayouts => 'Pagos';

  @override
  String get groceryTonightPayout => 'Pago de esta noche';

  @override
  String groceryOrdersDelivered(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pedidos entregados',
      one: '1 pedido entregado',
    );
    return '$_temp0';
  }

  @override
  String get groceryNothingToPay =>
      'No tienes nada que pagar: el proveedor paga al repartidor y tus ventas llegan en un pago al día.';

  @override
  String get groceryAnswerWithAmount => 'Responder con el importe';

  @override
  String get groceryItemName => 'Producto';

  @override
  String get groceryItemDetail => 'Cantidad';

  @override
  String get groceryItemPrice => 'Precio';

  @override
  String get groceryAddItem => 'Añadir un producto';

  @override
  String get groceryWeight => 'Peso de la cesta (kg)';

  @override
  String get groceryNote => 'Una nota para el cliente';

  @override
  String get grocerySendAnswer => 'Enviar la respuesta';

  @override
  String get groceryAnswerIncomplete =>
      'Indica al menos un precio y el peso de la cesta.';

  @override
  String get groceryAnswerNote =>
      'Pokou añade la entrega, el recargo por cesta pesada y 200 FCFA de gastos de servicio. Tu respuesta es válida 1 h.';

  @override
  String get groceryPaidTonight => 'Pagado esta noche a las 20 h';

  @override
  String groceryOnAccount(String account) {
    return 'En tu cuenta $account';
  }

  @override
  String grocerySalesDelivered(int count) {
    return 'Ventas entregadas · $count pedidos';
  }

  @override
  String groceryPokouFee(int count) {
    return 'Tarifa Pokou · $count × 200 FCFA';
  }

  @override
  String get groceryPaid => 'Pagado';

  @override
  String get groceryDayOrders => 'Pedidos del día';

  @override
  String get groceryPayoutNote =>
      'Cada noche, el proveedor de pago te abona los pedidos entregados en el día. Los repartidores se pagan aparte. La tarifa Pokou y los gastos ya están descontados: ninguna factura que pagar.';

  @override
  String get groceryRidesTitle => 'Entregas Grocery';

  @override
  String get groceryNoRides => 'Ninguna entrega Grocery por ahora';

  @override
  String get groceryMyRides => 'Mis entregas Grocery';

  @override
  String groceryCourierCard(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count entregas Grocery',
      one: '1 entrega Grocery',
      zero: 'Entregas Grocery',
    );
    return '$_temp0';
  }

  @override
  String get groceryNewRide => 'Nueva entrega · responde en 30 segundos';

  @override
  String groceryRideCredits(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count créditos',
      one: '1 crédito',
    );
    return '$_temp0';
  }

  @override
  String groceryRideTag(String kg) {
    return 'Grocery · compra de $kg kg';
  }

  @override
  String groceryPickupAt(String store) {
    return 'Recogida: $store';
  }

  @override
  String groceryDeliverAt(String name, String address) {
    return 'Entrega: $name, $address';
  }

  @override
  String get groceryHeavyNote =>
      'Más de 10 kg: moto con baúl o coche, con recargo; más de 25 kg: solo coche. El proveedor te paga en cuanto el destinatario da su código.';

  @override
  String get groceryPass => 'Pasar';

  @override
  String get groceryAccept => 'Aceptar';

  @override
  String get groceryPickedUp => 'Tengo la compra';

  @override
  String get groceryEnterCode => 'Código del destinatario';

  @override
  String get groceryDeliver => 'Validar la entrega';

  @override
  String get groceryFail => 'Entrega imposible';

  @override
  String get pharmaTabletBrand => 'Honam Farmacia';

  @override
  String get pharmaTabletCouriers => 'Repartidores';

  @override
  String get pharmaTabletOpenTitle => 'Farmacia abierta';

  @override
  String get pharmaTabletOpenBody => 'Los pacientes cercanos le ven';

  @override
  String get pharmaTabletHiddenTitle => 'Farmacia no visible';

  @override
  String get pharmaTabletSelect => 'Elija un pedido';

  @override
  String get pharmaTabletSelectBody =>
      'Su detalle aparece aquí, junto a la lista.';

  @override
  String tindaRateStar(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count estrellas',
      one: '1 estrella',
    );
    return '$_temp0';
  }

  @override
  String get mapsItinerary => 'Ruta';

  @override
  String get mapsCall => 'Llamar';

  @override
  String get mapsMessage => 'Mensaje';

  @override
  String mapsDistance(String distance) {
    return '$distance km';
  }

  @override
  String mapsDistanceDuration(String distance, int minutes) {
    return '$distance km · $minutes min';
  }

  @override
  String get mapsAsTheCrowFlies => 'en línea recta';

  @override
  String get mapsNextPickup => 'próxima parada: recogida';

  @override
  String get mapsNextDropoff => 'próxima parada: entrega';

  @override
  String get mapsCourier => 'Repartidor';

  @override
  String get mapsPickup => 'Punto de recogida';

  @override
  String get mapsDropoff => 'Punto de entrega';

  @override
  String get mapsDirectionsFailed => 'No se pudo abrir Google Maps';

  @override
  String get mapsPlaceSearchTitle => 'Buscar una dirección';

  @override
  String get mapsPlaceSearchHint => 'Barrio, calle, referencia…';

  @override
  String get mapsPlaceNone =>
      'No se encontró ningún lugar. Prueba con un barrio o una referencia.';

  @override
  String get mapsPlaceFailed =>
      'No se puede encontrar este lugar ahora. Vuelve a intentarlo.';

  @override
  String get mapsSearchAddress => 'Buscar la dirección';

  @override
  String get mapsCourierComesToAddress =>
      'El repartidor vendrá a esta dirección.';
}
