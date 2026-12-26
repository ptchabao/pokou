import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../features/auth/presentation/auth_controller.dart';
import '../../features/contacts/presentation/contacts_controller.dart';
import '../../features/contacts/presentation/discussions_controller.dart';
import '../../features/groups/presentation/group_controller.dart';
import '../../features/messaging/presentation/messaging_controller.dart';
import '../l10n/l10n_provider.dart';
import '../notifications/message_notifications.dart';
import '../providers.dart';
import '../sync/pokou_sync_engine.dart';
import 'watch_bridge.dart';
import 'watch_call.dart';
import 'watch_live.dart';
import 'watch_platform.dart';
import 'watch_settings.dart';

/// Les événements qui changent ce que la montre affiche.
const _watchRelevantEvents = {
  'message:new',
  'conversation:updated',
  'message:deleted',
  'message:status',
  'message:edited',
  'message:reaction',
  'group:message:new',
  'group:message:edited',
  'group:message:deleted',
  'group:message:reaction',
  'group:updated',
  'group:deleted',
  'user:profile_updated',
};

final watchPlatformProvider = Provider<WatchPlatform>(
  (ref) => MethodChannelWatchPlatform(),
);

/// L'état de la montre, pour les Réglages : la section « Montre » est
/// masquée sans montre appairée.
final watchStatusProvider = StreamProvider<WatchStatus>((ref) async* {
  final platform = ref.watch(watchPlatformProvider);
  yield await platform.status();
  yield* platform.statusChanges;
});

/// Le pont vers la montre, actif pour toute la vie de l'application (voir
/// main.dart). `null` là où une montre n'existe pas (web, ordinateur).
final watchBridgeProvider = Provider<WatchBridge?>((ref) {
  if (!MethodChannelWatchPlatform.supported) return null;
  final platform = ref.watch(watchPlatformProvider);
  int? me() => ref.read(authControllerProvider).user?.id;
  final bridge = WatchBridge(
    platform: platform,
    data: RepositoryWatchDataSource(
      conversationsRepository: ref.read(conversationsRepositoryProvider),
      messaging: ref.read(messagingRepositoryProvider),
      groups: ref.read(groupRepositoryProvider),
      store: ref.read(pokouMessageStoreProvider),
      myUserId: me,
      l: () => ref.read(appL10nProvider),
    ),
    actions: RepositoryWatchActions(
      messaging: ref.read(messagingRepositoryProvider),
      groups: ref.read(groupRepositoryProvider),
      store: ref.read(pokouMessageStoreProvider),
      myUserId: me,
      onChanged: () => ref.invalidate(discussionsProvider),
      clearNotification: (key) => MessageNotificationPresenter(
        plugin: FlutterLocalNotificationsPlugin(),
        l: ref.read(appL10nProvider),
      ).clear(key),
    ),
    settings: () => ref.read(watchSettingsProvider),
    quickReplies: () =>
        ref.read(watchSettingsProvider).repliesFor(ref.read(appL10nProvider)),
  );

  // Rien n'est calculé tant que personne n'est connecté.
  bool signedIn() => ref.read(authControllerProvider).user != null;

  listenDurableEventTypes(ref, (type) {
    if (signedIn() && _watchRelevantEvents.contains(type)) {
      bridge.schedulePush();
    }
  });
  final store = ref.read(pokouMessageStoreProvider);
  final sent = store.updates.listen((_) {
    if (signedIn()) bridge.schedulePush();
  });
  ref.listen<WatchSettings>(watchSettingsProvider, (_, _) {
    if (signedIn()) bridge.schedulePush();
  });
  ref.listen(appL10nProvider, (_, _) {
    if (signedIn()) bridge.schedulePush();
  });
  // Connexion : un premier instantané. Déconnexion : la montre est purgée,
  // comme le cache local du téléphone.
  ref.listen(authControllerProvider.select((state) => state.user?.id), (
    previous,
    next,
  ) {
    if (next != null) {
      bridge.schedulePush();
    } else if (previous != null) {
      unawaited(bridge.purge());
    }
  });

  void onRinging() {
    final ringing = watchRingingCall.value;
    bridge.setCall(ringing?.call);
  }

  watchRingingCall.addListener(onRinging);

  // Au retour au premier plan : une montre appairée entre-temps.
  final lifecycle = AppLifecycleListener(
    onResume: () => unawaited(bridge.refreshStatus()),
  );

  unawaited(bridge.start());
  ref.onDispose(() {
    watchRingingCall.removeListener(onRinging);
    lifecycle.dispose();
    unawaited(sent.cancel());
    bridge.dispose();
  });
  return bridge;
});
