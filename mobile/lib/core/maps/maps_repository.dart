import 'dart:io' show Platform;
import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:latlong2/latlong.dart';

import '../api/api_client.dart';
import '../providers.dart';
import 'maps_models.dart';

/// Les appels `/maps/...` : la clé serveur Google reste sur le serveur ;
/// l'appli ne reçoit que la session de tuiles et la clé des tuiles
/// (restreinte à la Map Tiles API) quand la console les a réglées.
class MapsRepository {
  MapsRepository({required ApiClient apiClient}) : _api = apiClient;

  final ApiClient _api;

  Map<String, dynamic> _map(Object? json) =>
      (json as Map).cast<String, dynamic>();

  static String get _platform {
    if (kIsWeb) return 'other';
    try {
      if (Platform.isAndroid) return 'android';
      if (Platform.isIOS) return 'ios';
    } catch (_) {}
    return 'other';
  }

  Future<MapsConfig> config() async => MapsConfig.fromJson(
    _map(await _api.get('/maps/config?platform=$_platform')),
  );

  Future<RideRoute> route(RideRef ride, {LatLng? origin}) async =>
      RideRoute.fromJson(
        _map(
          await _api.post(
            '/maps/route',
            body: {
              'kind': ride.kind,
              'id': ride.id,
              if (origin != null)
                'origin': {'lat': origin.latitude, 'lng': origin.longitude},
            },
          ),
        ),
      );

  Future<List<PlaceSuggestion>> autocomplete(
    String query, {
    required String session,
    String? country,
    LatLng? near,
  }) async {
    final params = {
      'q': query,
      'session': session,
      'country': ?country,
      'lat': ?near?.latitude.toString(),
      'lng': ?near?.longitude.toString(),
    };
    final json = _map(
      await _api.get(
        '/maps/places/autocomplete?${Uri(queryParameters: params).query}',
      ),
    );
    return [
      for (final p in (json['items'] as List? ?? const []))
        PlaceSuggestion.fromJson((p as Map).cast<String, dynamic>()),
    ];
  }

  Future<MapPlace> place(String placeId, {required String session}) async =>
      MapPlace.fromJson(
        _map(
          await _api.get(
            '/maps/places/${Uri.encodeComponent(placeId)}?session=$session',
          ),
        ),
      );
}

final mapsRepositoryProvider = Provider<MapsRepository>(
  (ref) => MapsRepository(apiClient: ref.watch(apiClientProvider)),
);

/// La configuration de la console, relue à chaque ouverture d'écran de
/// course. Toute erreur (hors ligne, mineur, serveur ancien) : cartes
/// actuelles.
final mapsConfigProvider = FutureProvider.autoDispose<MapsConfig>((ref) async {
  try {
    return await ref.watch(mapsRepositoryProvider).config();
  } catch (_) {
    return MapsConfig.off;
  }
});

/// Un jeton de session Places : groupe l'autocomplétion et le détail du
/// lieu choisi en un seul « Place Details » facturé.
String newPlacesSession() {
  final random = math.Random.secure();
  const chars =
      'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
  return List.generate(32, (_) => chars[random.nextInt(chars.length)]).join();
}
