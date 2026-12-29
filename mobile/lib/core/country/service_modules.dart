import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../features/auth/presentation/auth_controller.dart';
import '../providers.dart';

/// Les services des lots 2 et 3 ouverts pour ce compte (`honam_medecin`,
/// `honam_livraison`…), d'après le serveur (`/config/services`).
///
/// Chaque service a son interrupteur dans la console, FERMÉ par défaut, et
/// n'est permis que dans certains pays (Honam Médecin : Afrique seulement).
/// Un service absent de cet ensemble n'apparaît NULLE PART dans l'appli —
/// ni tuile, ni écran, ni « bientôt » (règle des stores). Sans réponse du
/// serveur : rien n'est ouvert.
final openServicesProvider = FutureProvider<Set<String>>((ref) async {
  ref.watch(authControllerProvider.select((state) => state.user?.id));
  try {
    final json = await ref.watch(apiClientProvider).get('/config/services');
    final open = (json as Map<String, dynamic>)['open'] as List? ?? const [];
    return {for (final s in open) s as String};
  } catch (_) {
    return const <String>{};
  }
});

/// Les slugs connus, pour éviter les fautes de frappe.
abstract final class ServiceModule {
  static const medecin = 'honam_medecin';
  static const livraison = 'honam_livraison';
}

/// Le service est-il ouvert MAINTENANT (faux tant que la réponse n'est pas
/// arrivée) ?
final serviceOpenProvider = Provider.family<bool, String>((ref, slug) {
  return ref.watch(openServicesProvider).valueOrNull?.contains(slug) ?? false;
});
