import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/providers.dart';
import 'griot_models.dart';

/// Le dernier épisode publié, pour la carte de l'accueil. `null` tant que
/// rien n'est publié, si le parent a fermé Griot, ou si le serveur ne répond
/// pas : la carte n'apparaît alors pas (jamais de faux contenu).
final griotLatestProvider = FutureProvider.autoDispose<GriotEpisode?>((
  ref,
) async {
  try {
    final json =
        await ref.watch(apiClientProvider).get('/griot/latest')
            as Map<String, dynamic>;
    final raw = json['episode'];
    return raw is Map<String, dynamic> ? GriotEpisode.fromJson(raw) : null;
  } catch (_) {
    return null;
  }
});

/// Les séries et épisodes publiés (écran Griot).
final griotCatalogProvider = FutureProvider.autoDispose<GriotCatalog>((
  ref,
) async {
  final json =
      await ref.watch(apiClientProvider).get('/griot') as Map<String, dynamic>;
  return GriotCatalog.fromJson(json);
});
