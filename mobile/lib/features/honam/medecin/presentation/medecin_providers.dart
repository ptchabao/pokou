import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/country/service_modules.dart';
import '../../../../core/providers.dart';
import '../../../parental/application/age_gate.dart';
import '../data/medecin_models.dart';
import '../data/medecin_repository.dart';

final medecinRepositoryProvider = Provider<MedecinRepository>(
  (ref) => MedecinRepository(ref.watch(apiClientProvider)),
);

/// Honam Médecin est-il à montrer ? Service ouvert par l'équipe, permis dans
/// le pays (Afrique), et compte majeur (Honam : 18 ans et plus).
final medecinOpenProvider = Provider<bool>((ref) {
  if (ref.watch(ageGateProvider).isMinor) return false;
  return ref.watch(serviceOpenProvider(ServiceModule.medecin));
});

/// L'état du compte pour Honam Médecin (accord donné, médecin ou non).
/// `null` quand le service est fermé.
final medecinStatusProvider = FutureProvider.autoDispose<MedecinStatus?>((
  ref,
) async {
  if (!ref.watch(medecinOpenProvider)) return null;
  try {
    return await ref.watch(medecinRepositoryProvider).status();
  } catch (_) {
    return null;
  }
});

/// « Espace médecin » : seulement sur un compte ouvert par un commercial.
final isDoctorProvider = Provider<bool>(
  (ref) => ref.watch(medecinStatusProvider).valueOrNull?.isDoctor ?? false,
);

final myAppointmentsProvider = FutureProvider.autoDispose<MedecinAppointments>((
  ref,
) {
  return ref.watch(medecinRepositoryProvider).appointments();
});

/// Le prochain rendez-vous à venir, pour l'accueil et l'onglet Honam.
final nextAppointmentProvider = Provider.autoDispose<MedecinAppointment?>((
  ref,
) {
  if (!ref.watch(medecinOpenProvider)) return null;
  final upcoming = ref.watch(myAppointmentsProvider).valueOrNull?.upcoming;
  return (upcoming == null || upcoming.isEmpty) ? null : upcoming.first;
});

final doctorSearchProvider = FutureProvider.autoDispose
    .family<
      List<MedecinDoctor>,
      ({String q, String? specialty, double? lat, double? lng})
    >((ref, key) {
      return ref
          .watch(medecinRepositoryProvider)
          .search(
            q: key.q,
            specialty: key.specialty,
            lat: key.lat,
            lng: key.lng,
          );
    });

final doctorPageProvider = FutureProvider.autoDispose
    .family<MedecinDoctorPage, int>((ref, id) {
      return ref.watch(medecinRepositoryProvider).doctor(id);
    });

final doctorMeProvider = FutureProvider.autoDispose<DoctorProfile>((ref) {
  return ref.watch(medecinRepositoryProvider).me();
});

final doctorAgendaProvider = FutureProvider.autoDispose
    .family<AgendaDay, DateTime>((ref, day) {
      return ref.watch(medecinRepositoryProvider).agenda(day);
    });

final doctorWeekProvider = FutureProvider.autoDispose
    .family<List<AgendaDay>, DateTime>((ref, monday) {
      return ref.watch(medecinRepositoryProvider).week(monday);
    });

/// Après un geste du médecin : tout ce qui montre son agenda est relu.
void refreshDoctor(WidgetRef ref) {
  ref.invalidate(doctorMeProvider);
  ref.invalidate(doctorAgendaProvider);
  ref.invalidate(doctorWeekProvider);
}

/// Après un geste du patient.
void refreshPatient(WidgetRef ref) {
  ref.invalidate(myAppointmentsProvider);
  ref.invalidate(doctorPageProvider);
  ref.invalidate(doctorSearchProvider);
}
