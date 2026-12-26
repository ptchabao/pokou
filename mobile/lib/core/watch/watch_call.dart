import 'package:flutter/foundation.dart';

import 'watch_protocol.dart';

/// L'appel entrant que l'écran du téléphone fait sonner, et ses deux
/// réponses — décrocher (sur le téléphone) ou refuser.
///
/// Posé par `IncomingCallScreen` tant qu'il sonne, lu par le pont de la
/// montre : la montre affiche l'appelant, et ses boutons appellent les MÊMES
/// fonctions que ceux de l'écran.
@immutable
class WatchRingingCall {
  const WatchRingingCall({
    required this.call,
    required this.answer,
    required this.decline,
  });

  final WatchCall call;
  final Future<void> Function() answer;
  final Future<void> Function() decline;
}

final ValueNotifier<WatchRingingCall?> watchRingingCall = ValueNotifier(null);

/// L'écran d'appel entrant s'ouvre.
void announceRingingCall(WatchRingingCall ringing) =>
    watchRingingCall.value = ringing;

/// L'écran se ferme (décroché, refusé, annulé) — seulement s'il s'agit
/// toujours du même appel.
void clearRingingCall(String callId) {
  if (watchRingingCall.value?.call.id == callId) watchRingingCall.value = null;
}
