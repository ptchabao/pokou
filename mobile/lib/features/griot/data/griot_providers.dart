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

/// Les séries et épisodes publiés (écran Griot), avec — Griot 2 à 6 — la
/// progression et « Ma liste » de la personne.
final griotCatalogProvider = FutureProvider.autoDispose<GriotCatalog>((
  ref,
) async {
  final json =
      await ref.watch(apiClientProvider).get('/griot') as Map<String, dynamic>;
  return GriotCatalog.fromJson(json);
});

/// Les actions de Griot 2 à 6 : reprise, « Vu » et « Ma liste », gardées par
/// le serveur pour suivre la personne d'un téléphone à l'autre.
class GriotRepository {
  GriotRepository(this._ref);

  final Ref _ref;

  /// Enregistre la position atteinte (ou « Vu » d'emblée : épisode ouvert
  /// dans YouTube). Silencieux en cas d'échec : la lecture continue.
  Future<void> saveProgress(
    int episodeId, {
    int positionSeconds = 0,
    bool completed = false,
  }) async {
    try {
      await _ref
          .read(apiClientProvider)
          .post(
            '/griot/episodes/$episodeId/progress',
            body: {
              'position_seconds': positionSeconds < 0 ? 0 : positionSeconds,
              'completed': completed,
            },
          );
    } catch (_) {}
  }

  /// Ajoute à « Ma liste » ou l'en retire. Rend le nouvel état.
  Future<bool> setInMyList(int episodeId, bool inList) async {
    final api = _ref.read(apiClientProvider);
    if (inList) {
      await api.put('/griot/episodes/$episodeId/my-list');
    } else {
      await api.delete('/griot/episodes/$episodeId/my-list');
    }
    return inList;
  }
}

final griotRepositoryProvider = Provider<GriotRepository>(
  GriotRepository.new,
);
