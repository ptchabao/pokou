import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/providers.dart';
import '../../auth/presentation/auth_controller.dart';
import '../data/parental_models.dart';
import '../data/parental_repository.dart';
import '../presentation/age_reserved_screen.dart';
import '../presentation/birth_date_screen.dart';

/// Les modules réservés aux 18 ans et plus (maquette du 21 déc., section 22).
enum AgeModule {
  kory('Kory'),
  assime('Assimé'),
  honam('Honam'),
  certified('Pokou certifié');

  const AgeModule(this.label);

  /// Le nom propre du module, identique dans toutes les langues.
  final String label;
}

enum AgeGroup { unknown, adult, teen, child }

/// Le contrôle d'âge, calculé par le serveur et lu sur le profil : un seul
/// point d'appel pour tous les modules.
///
/// ```dart
/// final gate = ref.watch(ageGateProvider);
/// if (gate.isMinor) ...
/// ```
/// ou, pour fermer un écran entier : `AgeGated(module: AgeModule.kory, child: …)`.
class AgeGate {
  const AgeGate({required this.group, this.needsBirthDate = false});

  final AgeGroup group;

  /// La date de naissance manque (compte ancien) : à demander avant d'ouvrir
  /// un module 18+.
  final bool needsBirthDate;

  bool get isAdult => group == AgeGroup.adult;
  bool get isTeen => group == AgeGroup.teen;
  bool get isChild => group == AgeGroup.child;
  bool get isMinor => isTeen || isChild;

  /// Ouvert aux 18 ans et plus : un compte dont l'âge est inconnu n'y entre
  /// qu'après avoir donné sa date de naissance.
  bool get canOpenAdultModules => isAdult;

  static AgeGroup parse(String? raw) => switch (raw) {
    'adult' => AgeGroup.adult,
    'teen' => AgeGroup.teen,
    'child' => AgeGroup.child,
    _ => AgeGroup.unknown,
  };
}

// AGE_GATE: point d'entrée du contrôle d'âge (chantier G). Les points
// d'accroche `// AGE_GATE:` laissés par les autres chantiers se branchent ici ;
// par exemple, pour Kory : `koryAgeAllowedProvider` =
// `ref.watch(ageGateProvider).canOpenAdultModules`.
final ageGateProvider = Provider<AgeGate>((ref) {
  final user = ref.watch(authControllerProvider.select((s) => s.user));
  if (user == null) return const AgeGate(group: AgeGroup.unknown);
  return AgeGate(
    group: AgeGate.parse(user.ageGroup),
    needsBirthDate: user.needsBirthDate,
  );
});

final parentalRepositoryProvider = Provider<ParentalRepository>(
  (ref) => ParentalRepository(ref.watch(apiClientProvider)),
);

/// L'état du contrôle parental du compte courant. `null` pour un adulte ou
/// si le serveur ne répond pas : l'interface ne se verrouille jamais sur une
/// erreur réseau (le serveur, lui, applique les règles).
final parentalStatusProvider = FutureProvider.autoDispose<ParentalStatus?>((
  ref,
) async {
  final gate = ref.watch(ageGateProvider);
  if (!gate.isMinor) return null;
  try {
    return await ref.watch(parentalRepositoryProvider).myStatus();
  } catch (_) {
    return null;
  }
});

/// Les enfants que j'accompagne (côté parent).
final parentalChildrenProvider = FutureProvider.autoDispose<List<ChildEntry>>(
  (ref) => ref.watch(parentalRepositoryProvider).children(),
);

/// Ferme un écran de module réservé aux 18 ans et plus.
///
/// - adulte : l'écran s'ouvre ;
/// - compte sans date de naissance : on la demande, puis l'écran s'ouvre (ou
///   se ferme si la personne est mineure) ;
/// - mineur : l'écran « réservé aux 18 ans ».
///
/// Le serveur refuse aussi ces routes aux mineurs (403 `age_restricted`).
class AgeGated extends ConsumerWidget {
  const AgeGated({super.key, required this.module, required this.child});

  final AgeModule module;
  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final gate = ref.watch(ageGateProvider);
    if (gate.isMinor) {
      return AgeReservedScreen(module: module, child: gate.isChild);
    }
    if (gate.needsBirthDate && !gate.isAdult) {
      return const BirthDateScreen(embedded: true);
    }
    return child;
  }
}
