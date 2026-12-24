import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../core/providers.dart';
import '../../../core/sync/pokou_sync_engine.dart';
import '../data/kory_model.dart';
import '../data/kory_repository.dart';

final koryRepositoryProvider = Provider<KoryRepository>((ref) {
  return KoryRepository(apiClient: ref.watch(apiClientProvider));
});

/// Temps réel : le serveur pousse `kory:updated` à chaque contribution,
/// confirmation, tour ou clôture — l'écran se relit tout seul.
void _liveKory(Ref ref) => listenDurableEventTypes(ref, (type) {
  if (type == 'kory:updated') ref.invalidateSelf();
});

final koryPotsProvider = FutureProvider.autoDispose<List<KoryPot>>((ref) {
  _liveKory(ref);
  return ref.watch(koryRepositoryProvider).pots();
});

final korySummaryProvider = FutureProvider.autoDispose<KorySummary>((ref) {
  _liveKory(ref);
  return ref.watch(koryRepositoryProvider).summary();
});

final koryPotProvider = FutureProvider.autoDispose.family<KoryPot, int>((
  ref,
  potId,
) {
  _liveKory(ref);
  return ref.watch(koryRepositoryProvider).pot(potId);
});

// AGE_GATE: point d'accroche du chantier G.
/// POINT D'ACCROCHE (chantier G) : Kory est réservé aux 18 ans et plus.
/// Le contrôle d'âge et l'écran « Kory réservé » viennent du chantier G, qui
/// remplace ce fournisseur (`true` : accès permis) ; l'entrée de Kory
/// (onglet, liens d'invitation) doit lire `koryAgeAllowedProvider`.
final koryAgeAllowedProvider = Provider<bool>((ref) => true);

/// Mon moyen de réception (Wero, pour les comptes en France).
final koryReceiveMethodProvider = FutureProvider.autoDispose<KoryReceiveMethod>(
  (ref) {
    return ref.watch(koryRepositoryProvider).receiveMethod();
  },
);

/// « Archives » : les collectes finies que J'AI rangées.
final koryArchivedPotsProvider = FutureProvider.autoDispose<List<KoryPot>>((
  ref,
) {
  _liveKory(ref);
  return ref.watch(koryRepositoryProvider).pots(archived: true);
});

/// Relit tout ce qui affiche un total après une écriture.
void refreshKory(WidgetRef ref, {int? potId}) {
  ref.invalidate(koryPotsProvider);
  ref.invalidate(koryArchivedPotsProvider);
  ref.invalidate(korySummaryProvider);
  if (potId != null) ref.invalidate(koryPotProvider(potId));
}

/// « 25 000 FCFA », avec l'espace fine insécable des formats français.
String formatFcfa(int amount) {
  final digits = NumberFormat.decimalPattern('fr').format(amount);
  return '$digits FCFA';
}
