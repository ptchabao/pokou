import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../auth/presentation/auth_controller.dart';
import '../data/tinda_models.dart';
import '../data/tinda_repository.dart';

/// L'état de Tinda pour la personne connectée, ou `null` quand le service
/// est fermé (404) ou injoignable : alors RIEN n'apparaît — ni tuile, ni
/// écran, ni « bientôt » (règle des stores).
final tindaStatusProvider = FutureProvider<TindaStatus?>((ref) async {
  final userId = ref.watch(
    authControllerProvider.select((state) => state.user?.id),
  );
  if (userId == null) return null;
  try {
    return await ref.watch(tindaRepositoryProvider).status();
  } catch (_) {
    return null;
  }
});

/// La recherche de l'écran TIN-1 / 1c.
class TindaQuery {
  const TindaQuery({
    this.origin = 'Paris',
    this.destination = 'Lomé',
    this.mode = 'PLANE',
    this.kind,
    this.arriveBefore,
    this.weightKg,
    this.sort = 'price',
  });

  final String origin;
  final String destination;
  final String mode;

  /// null (tous), CARRIER, TRAVELER.
  final String? kind;
  final DateTime? arriveBefore;
  final double? weightKg;
  final String sort;

  TindaQuery copyWith({
    String? origin,
    String? destination,
    String? mode,
    String? Function()? kind,
    DateTime? Function()? arriveBefore,
    double? Function()? weightKg,
    String? sort,
  }) => TindaQuery(
    origin: origin ?? this.origin,
    destination: destination ?? this.destination,
    mode: mode ?? this.mode,
    kind: kind != null ? kind() : this.kind,
    arriveBefore: arriveBefore != null ? arriveBefore() : this.arriveBefore,
    weightKg: weightKg != null ? weightKg() : this.weightKg,
    sort: sort ?? this.sort,
  );

  @override
  bool operator ==(Object other) =>
      other is TindaQuery &&
      other.origin == origin &&
      other.destination == destination &&
      other.mode == mode &&
      other.kind == kind &&
      other.arriveBefore == arriveBefore &&
      other.weightKg == weightKg &&
      other.sort == sort;

  @override
  int get hashCode => Object.hash(
    origin,
    destination,
    mode,
    kind,
    arriveBefore,
    weightKg,
    sort,
  );
}

final tindaOffersProvider = FutureProvider.autoDispose
    .family<List<TindaOffer>, TindaQuery>(
      (ref, q) => ref
          .watch(tindaRepositoryProvider)
          .search(
            origin: q.origin,
            destination: q.destination,
            mode: q.kind == 'TRAVELER' ? null : q.mode,
            kind: q.kind,
            arriveBefore: q.arriveBefore,
            weightKg: q.weightKg,
            sort: q.sort,
          ),
    );

final tindaMyBookingsProvider = FutureProvider.autoDispose(
  (ref) => ref.watch(tindaRepositoryProvider).myBookings(),
);

final tindaBookingProvider = FutureProvider.autoDispose
    .family<TindaBooking, int>(
      (ref, id) => ref.watch(tindaRepositoryProvider).booking(id),
    );

final tindaMyKilosProvider = FutureProvider.autoDispose(
  (ref) => ref.watch(tindaRepositoryProvider).myKilos(),
);

final tindaProMeProvider = FutureProvider.autoDispose(
  (ref) => ref.watch(tindaRepositoryProvider).proMe(),
);

final tindaDeparturesProvider = FutureProvider.autoDispose(
  (ref) => ref.watch(tindaRepositoryProvider).departures(),
);

final tindaDepartureProvider = FutureProvider.autoDispose
    .family<TindaOffer, int>(
      (ref, id) => ref.watch(tindaRepositoryProvider).departure(id),
    );
