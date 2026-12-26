import 'dart:async';
import 'dart:ui';

import 'package:flutter/widgets.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

import '../../features/contacts/data/conversations_repository.dart';
import '../../features/groups/data/group_repository.dart';
import '../../features/messaging/data/messaging_repository.dart';
import '../api/api_client.dart';
import '../crypto/e2ee_service.dart';
import '../crypto/group_sender_keys.dart';
import '../l10n/l10n_standalone.dart';
import '../notifications/background_notifications.dart';
import '../notifications/message_notifications.dart';
import '../storage/pokou_message_store.dart';
import '../storage/secure_token_storage.dart';
import 'watch_bridge.dart';
import 'watch_live.dart';
import 'watch_platform.dart';
import 'watch_settings.dart';

/// Le genre d'événement sous lequel l'isolat d'arrière-plan confie une
/// action de la montre à l'application (voir push_service.dart).
const kWatchActionHandOffKind = 'watch_action';

/// Une action de la montre arrivée alors que Pokou ne tournait pas.
///
/// Le natif (WatchBridgePlugin.kt, WatchSessionBridge.swift) l'a mise en
/// file et démarré un moteur Flutter sans écran sur cette fonction — comme
/// l'isolat que Firebase réveille pour une notification. Elle exécute les
/// actions avec les mêmes dépôts, les mêmes clés et le même cache que
/// l'application, renvoie un instantané frais à la montre, puis rend la main.
///
/// L'application tourne quand même (processus vivant, moteur réveillé
/// entre-temps) : elle reçoit les actions, pour qu'une conversation chiffrée
/// ne soit jamais ouverte par deux isolats à la fois.
@pragma('vm:entry-point')
Future<void> watchBackgroundMain() async {
  WidgetsFlutterBinding.ensureInitialized();
  DartPluginRegistrant.ensureInitialized();
  final platform = MethodChannelWatchPlatform();
  try {
    final pending = await platform.attach();
    final remaining = <String>[];
    for (final raw in pending) {
      final taken = await handOffToMainIsolate({
        'kind': kWatchActionHandOffKind,
        'action': raw,
      });
      if (!taken) remaining.add(raw);
    }
    if (remaining.isEmpty) return;

    final bridge = await _standaloneBridge(platform);
    for (final raw in remaining) {
      await bridge.handleRaw(raw);
    }
    bridge.dispose();
  } catch (exc) {
    debugPrint('[Watch] Actions en arrière-plan échouées: $exc');
  } finally {
    await platform.finished();
  }
}

/// Le pont, reconstruit à la main : cet isolat n'a ni Riverpod ni écran.
Future<WatchBridge> _standaloneBridge(WatchPlatform platform) async {
  final l = await loadStandaloneL();
  final settings = await readWatchSettings();
  final tokens = SecureTokenStorage();
  final api = ApiClient(tokenStorage: tokens, l: l);
  final e2ee = E2EEService(apiClient: api);
  final store = PokouMessageStore();
  final messaging = MessagingRepository(
    apiClient: api,
    e2ee: e2ee,
    store: store,
  );
  final groups = GroupRepository(
    apiClient: api,
    e2ee: e2ee,
    senderKeys: GroupSenderKeys(),
    store: store,
  );
  final userId = await readStandaloneUserId(tokens);
  final plugin = FlutterLocalNotificationsPlugin();
  await initializeMessageNotificationsPlugin(plugin);
  return WatchBridge(
    platform: platform,
    data: RepositoryWatchDataSource(
      conversationsRepository: ConversationsRepository(apiClient: api),
      messaging: messaging,
      groups: groups,
      store: store,
      myUserId: () => userId,
      l: () => l,
    ),
    actions: RepositoryWatchActions(
      messaging: messaging,
      groups: groups,
      store: store,
      myUserId: () => userId,
      clearNotification: (key) =>
          MessageNotificationPresenter(plugin: plugin, l: l).clear(key),
    ),
    settings: () => settings,
    quickReplies: () => settings.repliesFor(l),
  );
}
