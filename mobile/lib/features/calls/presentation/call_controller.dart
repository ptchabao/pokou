import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/media/media_repository.dart';
import '../../../core/crypto/call_keys.dart';
import '../../../core/crypto/e2ee_service.dart';
import '../../auth/presentation/auth_controller.dart';

import '../../../core/providers.dart';
import '../../../core/sync/offline_list.dart';
import '../../../core/router/app_router.dart';
import '../data/call_repository.dart';
import 'call_session.dart';
import 'incoming_call_screen.dart';
import '../../groups/presentation/group_controller.dart';

final callRepositoryProvider = Provider<CallRepository>((ref) {
  return CallRepository(
    apiClient: ref.watch(apiClientProvider),
    e2ee: ref.watch(e2eeServiceProvider),
    groups: ref.watch(groupRepositoryProvider),
    vault: CallKeyVault(),
    myUserId: () => ref.read(authControllerProvider).user?.id,
  );
});

final callLogProvider = StreamProvider.autoDispose<List<CallLogEntry>>((ref) {
  return offlineList(
    store: ref.watch(pokouMessageStoreProvider),
    scope: 'calls_log',
    fetch: ref.watch(callRepositoryProvider).getLogRaw,
    parse: CallLogEntry.fromJson,
  );
});

/// Les appels de groupe en cours dans mes groupes — la section « En cours »
/// de l'onglet Appels.
final ongoingGroupCallsProvider =
    FutureProvider.autoDispose<List<OngoingGroupCall>>((ref) {
      return ref.watch(callRepositoryProvider).ongoingGroupCalls();
    });

/// Appel de groupe en cours, pour le bandeau « Rejoindre » d'une conversation
/// de groupe. Renvoie null quand il n'y a pas d'appel. À invalider quand un
/// `call:invite` de ce groupe arrive (voir GroupConversationScreen).
final activeGroupCallProvider = FutureProvider.autoDispose
    .family<ActiveGroupCall?, int>((ref, groupId) {
      return ref.watch(callRepositoryProvider).activeGroupCall(groupId);
    });

/// Écoute globale des invitations d'appel (`call:invite` sur le WebSocket) —
/// active pour toute la durée de vie de l'app dès qu'on la regarde une fois
/// (voir main.dart), pas seulement pendant qu'un écran de messagerie précis
/// est affiché, pour ne rater aucun appel entrant pendant qu'on navigue.
final callSignalingProvider = Provider<void>((ref) {
  final ws = ref.watch(wsClientProvider);
  final subscription = ws.events.listen((event) async {
    if (event['type'] != 'call:invite') return;
    final room = event['room'] as String?;
    final fromUserId = event['from_user_id'] as int?;
    if (room == null || fromUserId == null) return;
    // Une invitation pour l'appel DÉJÀ en cours (renvoyée au retour du
    // réseau, ou arrivée en double) ne doit pas refaire sonner : c'était
    // « l'appel qui se relance ».
    final current = activeCall.value;
    if (current != null && !current.ended && current.roomName == room) return;
    final callType = event['call_type'] as String? ?? '1:1';
    final isVideo = event['is_video'] as bool? ?? true;
    final groupId = event['group_id'] as int?;
    final groupName = event['group_name'] as String?;
    final callerIsVerified = event['caller_is_verified'] as bool? ?? false;
    final callerCertifiedName = event['caller_certified_name'] as String?;
    // Nom résolu par le serveur pour CET utilisateur (son carnet d'abord) :
    // annoncé même quand l'appelant n'est pas dans le carnet de l'appareil.
    final callerName = event['caller_name'] as String?;
    showIncomingCall(
      room: room,
      fromUserId: fromUserId,
      callType: callType,
      isVideo: isVideo,
      groupId: groupId,
      groupName: groupName,
      callerName: callerCertifiedName ?? callerName,
      callerAvatar: event['caller_avatar'] is Map<String, dynamic>
          ? MediaMeta.fromJson(event['caller_avatar'] as Map<String, dynamic>)
          : null,
      groupAvatar: event['group_avatar'] is Map<String, dynamic>
          ? MediaMeta.fromJson(event['group_avatar'] as Map<String, dynamic>)
          : null,
      callerIsVerified: callerIsVerified,
    );
  });
  ref.onDispose(subscription.cancel);
});

/// Les salles dont l'écran d'appel entrant est déjà affiché : le WebSocket et
/// une notification push peuvent annoncer le même appel, il ne doit sonner
/// qu'une fois.
final Set<String> _shownIncomingRooms = {};

/// Ouvre l'écran d'appel entrant, une seule fois par appel.
///
/// Appelé par le WebSocket (`call:invite`) ET par une notification d'appel
/// reçue appli ouverte : quand le serveur passait par le push (socket jugé
/// absent), une appli au premier plan n'affichait qu'une bannière et
/// l'appel passait inaperçu.
void showIncomingCall({
  required String room,
  required int fromUserId,
  required String callType,
  required bool isVideo,
  int? groupId,
  String? groupName,
  String? callerName,
  MediaMeta? callerAvatar,
  MediaMeta? groupAvatar,
  bool callerIsVerified = false,
}) {
  final current = activeCall.value;
  if (current != null && !current.ended && current.roomName == room) return;
  if (!_shownIncomingRooms.add(room)) return;
  // Libérée au bout d'une minute : un rappel ultérieur dans la même salle
  // (rare) doit pouvoir sonner de nouveau.
  Timer(const Duration(minutes: 1), () => _shownIncomingRooms.remove(room));
  rootNavigatorKey.currentState?.push(
    MaterialPageRoute(
      builder: (_) => IncomingCallScreen(
        room: room,
        fromUserId: fromUserId,
        callType: callType,
        isVideo: isVideo,
        groupId: groupId,
        groupName: groupName,
        callerName: callerName,
        callerAvatar: callerAvatar,
        groupAvatar: groupAvatar,
        callerIsVerified: callerIsVerified,
      ),
    ),
  );
}
