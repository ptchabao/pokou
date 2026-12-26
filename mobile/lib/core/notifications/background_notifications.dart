import 'dart:async';
import 'dart:convert';
import 'dart:isolate';
import 'dart:ui';

import 'package:flutter/widgets.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../../features/messaging/data/messaging_repository.dart';
import '../../features/groups/data/group_repository.dart';
import '../api/api_client.dart';
import '../crypto/e2ee_retry_service.dart';
import '../crypto/e2ee_service.dart';
import '../crypto/group_sender_keys.dart';
import '../l10n/l10n_standalone.dart';
import '../settings/app_settings.dart';
import '../storage/secure_token_storage.dart';
import '../storage/pokou_message_store.dart';
import '../watch/watch_settings.dart';
import 'message_notification_handler.dart';
import 'message_notifications.dart';
import 'notification_policy.dart';

/// Les notifications de message HORS de l'application : l'isolat que
/// Firebase réveille pour un push, et celui que le greffon de notifications
/// démarre pour un bouton (« Répondre », « Marquer comme lu »).
///
/// ── D'abord, confier à l'application si elle tourne ─────────────────────
///
/// Application en arrière-plan, Android livre quand même le push à un
/// isolat À PART. Deux isolats qui ouvrent la même conversation chiffrée en
/// même temps consomment la même clé, ou font diverger l'état du cliquet :
/// c'est l'application qui traite, et cet isolat-ci s'efface.
///
/// L'application répond qu'elle a pris le relais. Sans réponse, elle n'est
/// plus là — un nom resté enregistré après sa fermeture, alors que le
/// processus, lui, survit — et cet isolat traite lui-même.

const _handoffTimeout = Duration(seconds: 2);

/// Confie un événement à l'application. `true` si elle l'a pris.
Future<bool> handOffToMainIsolate(Map<String, Object?> event) async {
  final main = IsolateNameServer.lookupPortByName(kMainNotificationsPortName);
  if (main == null) return false;
  final reply = ReceivePort();
  try {
    main.send({...event, 'ack': reply.sendPort});
    return await reply.first.timeout(_handoffTimeout, onTimeout: () => false)
        as bool;
  } catch (_) {
    return false;
  } finally {
    reply.close();
  }
}

/// Un push silencieux de re-livraison : quelqu'un n'a pas pu ouvrir un de
/// mes messages, ou ma demande a reçu sa réponse. Traité ici même quand
/// l'application est fermée — sinon l'autre restait devant « En attente de
/// ce message » jusqu'à ce que je rouvre Pokou.
Future<void> handleE2eeRetryPushInBackground() async {
  final taken = await handOffToMainIsolate({'kind': kE2eeRetryPushType});
  if (taken) return;
  final worker = await _StandaloneNotifications.retryWorker();
  try {
    await worker.process();
  } finally {
    worker.dispose();
  }
}

/// Un push de message enrichi, reçu par l'isolat de Firebase.
Future<void> handleRichPushInBackground(Map<String, dynamic> data) async {
  final push = MessagePush.tryParse(data);
  if (push == null) return;
  final taken = await handOffToMainIsolate({
    'kind': 'push',
    'data': {for (final e in data.entries) e.key: e.value?.toString()},
  });
  if (taken) return;

  final standalone = await _StandaloneNotifications.open();
  final settings = standalone.settings;
  final presentation = decidePresentation(
    type: push.type,
    priority: parsePriority(push.priority),
    muted: push.muted,
    contactUserId: push.contactUserId,
    groupId: push.groupId,
    // Aucun écran ouvert : l'application ne tourne pas.
    active: null,
    settings: settings,
  );
  await standalone.handler.handle(
    push,
    presentation: presentation,
    withSound: settings.notificationSound,
    fallbackFirst: true,
    showPreview: settings.messagePreview,
  );
}

/// Un bouton touché sur une notification de message, application fermée ou
/// en arrière-plan. Enregistré auprès du greffon dans les deux isolats —
/// voir [initializeMessageNotificationsPlugin].
@pragma('vm:entry-point')
Future<void> notificationResponseInBackground(
  NotificationResponse response,
) async {
  final actionId = response.actionId;
  final payload = response.payload;
  if (actionId == null || payload == null) return;
  if (actionId != kReplyActionId && actionId != kMarkReadActionId) return;

  WidgetsFlutterBinding.ensureInitialized();
  DartPluginRegistrant.ensureInitialized();

  final taken = await handOffToMainIsolate({
    'kind': 'action',
    'action': actionId,
    'payload': payload,
    'input': response.input,
  });
  if (taken) return;

  final standalone = await _StandaloneNotifications.open();
  await standalone.handler.onAction(
    actionId,
    jsonDecode(payload) as Map<String, dynamic>,
    input: response.input,
  );
}

/// Initialise le greffon pour les notifications de message. Le gestionnaire
/// des boutons est TOUJOURS passé : le greffon garde le dernier enregistré,
/// et l'oublier dans un isolat suffirait à rendre les boutons muets.
Future<void> initializeMessageNotificationsPlugin(
  FlutterLocalNotificationsPlugin plugin, {
  DarwinInitializationSettings? darwin,
  DidReceiveNotificationResponseCallback? onResponse,
}) {
  return plugin
      .initialize(
        InitializationSettings(
          android: const AndroidInitializationSettings(
            '@drawable/ic_stat_pokou',
          ),
          iOS:
              darwin ??
              const DarwinInitializationSettings(
                requestAlertPermission: false,
                requestBadgePermission: false,
                requestSoundPermission: false,
              ),
        ),
        onDidReceiveNotificationResponse: onResponse,
        onDidReceiveBackgroundNotificationResponse:
            notificationResponseInBackground,
      )
      .then((_) {});
}

/// Ce que l'application fournit d'ordinaire par Riverpod, reconstruit à la
/// main : cet isolat n'a ni conteneur ni contexte.
class _StandaloneNotifications {
  _StandaloneNotifications(this.handler, this.settings);

  final MessageNotificationHandler handler;
  final AppSettings settings;

  static Future<_StandaloneNotifications> open() async {
    final l = await loadStandaloneL();
    final plugin = FlutterLocalNotificationsPlugin();
    await initializeMessageNotificationsPlugin(plugin);
    final presenter = MessageNotificationPresenter(
      plugin: plugin,
      l: l,
      replyChoices: (await readWatchSettings()).repliesFor(l),
    );
    await plugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >()
        ?.createNotificationChannel(presenter.channel);

    final tokens = SecureTokenStorage();
    final api = ApiClient(tokenStorage: tokens, l: l);
    final e2ee = E2EEService(apiClient: api);
    final groupStore = PokouMessageStore();
    final messaging = MessagingRepository(
      apiClient: api,
      e2ee: e2ee,
      store: groupStore,
    );
    final groups = GroupRepository(
      apiClient: api,
      e2ee: e2ee,
      senderKeys: GroupSenderKeys(),
      store: groupStore,
    );
    final pending = PendingReplies();
    final userId = await _myUserId(tokens);
    final handler = MessageNotificationHandler(
      presenter: presenter,
      api: api,
      messaging: messaging,
      groups: groups,
      groupStore: groupStore,
      myUserId: userId,
      // La réponse privée est scellée et envoyée ici, comme celle d'un
      // groupe : cet isolat ouvre déjà les messages reçus avec les mêmes
      // clés. Elle attendait l'ouverture de l'application, et n'apparaissait
      // donc nulle part — ni chez le correspondant, ni dans la discussion.
      // La file ne sert plus qu'en secours, si l'envoi échoue.
      sendDirect: (recipientId, text) async {
        try {
          final saved = await messaging.send(
            recipientId: recipientId,
            content: text,
          );
          await groupStore.saveDirect([saved]);
          return true;
        } catch (_) {
          await pending.add(recipientId, text);
          return false;
        }
      },
      sendGroup: (groupId, text) async {
        if (userId == null) return false;
        final group = await groups.getGroup(groupId);
        final message = await groups.send(
          group: group,
          senderId: userId,
          content: text,
          messageType: 'TEXT',
        );
        await groupStore.saveGroup([message]);
        return true;
      },
    );
    return _StandaloneNotifications(handler, await _settings());
  }

  /// Les re-livraisons, avec les mêmes clés et le même stockage que les
  /// notifications de cet isolat.
  static Future<E2EERetryWorker> retryWorker() async {
    final l = await loadStandaloneL();
    final tokens = SecureTokenStorage();
    final api = ApiClient(tokenStorage: tokens, l: l);
    final e2ee = E2EEService(apiClient: api);
    final store = PokouMessageStore();
    final userId = await _myUserId(tokens);
    return E2EERetryWorker(
      api: api,
      store: store,
      e2ee: e2ee,
      messaging: MessagingRepository(apiClient: api, e2ee: e2ee, store: store),
      groups: GroupRepository(
        apiClient: api,
        e2ee: e2ee,
        senderKeys: GroupSenderKeys(),
        store: store,
      ),
      me: () => userId,
    );
  }

  static Future<int?> _myUserId(SecureTokenStorage tokens) =>
      readStandaloneUserId(tokens);

  static Future<AppSettings> _settings() async {
    try {
      final raw = await const FlutterSecureStorage().read(
        key: 'pokou_app_settings',
      );
      if (raw == null) return const AppSettings();
      return AppSettings.fromJson(jsonDecode(raw) as Map<String, dynamic>);
    } catch (_) {
      return const AppSettings();
    }
  }
}

/// L'utilisateur connecté, relu depuis le coffre — pour un isolat sans
/// Riverpod (notifications, montre).
Future<int?> readStandaloneUserId(SecureTokenStorage tokens) async {
  try {
    final raw = await tokens.readProfile();
    if (raw == null) return null;
    return (jsonDecode(raw) as Map<String, dynamic>)['id'] as int?;
  } catch (_) {
    return null;
  }
}
