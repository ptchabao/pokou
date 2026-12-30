import '../../../core/api/api_client.dart';
import 'livraison_models.dart';

/// Les appels de Honam Livraison (`/honam/livraison/...`). Le serveur répond
/// 404 quand le service est fermé : l'appelant n'affiche alors rien.
class LivraisonRepository {
  LivraisonRepository({required ApiClient apiClient}) : _api = apiClient;

  final ApiClient _api;
  static const _base = '/honam/livraison';

  Map<String, dynamic> _map(Object? json) =>
      (json as Map).cast<String, dynamic>();

  Future<LivraisonConfig> config() async =>
      LivraisonConfig.fromJson(_map(await _api.get('$_base/config')));

  Future<List<Shipment>> shipments() async {
    final json = _map(await _api.get('$_base/shipments'));
    return [
      for (final s in (json['items'] as List? ?? const []))
        Shipment.fromJson((s as Map).cast<String, dynamic>()),
    ];
  }

  Future<Shipment> shipment(int id) async =>
      Shipment.fromJson(_map(await _api.get('$_base/shipments/$id')));

  Future<Shipment> create(Map<String, dynamic> body) async =>
      Shipment.fromJson(_map(await _api.post('$_base/shipments', body: body)));

  Future<Shipment> confirmPosition(
    int id, {
    required double lat,
    required double lng,
    String? landmark,
  }) async => Shipment.fromJson(
    _map(
      await _api.post(
        '$_base/shipments/$id/recipient/confirm',
        body: {
          'latitude': lat,
          'longitude': lng,
          if (landmark != null && landmark.isNotEmpty) 'landmark': landmark,
        },
      ),
    ),
  );

  /// Ouvre le paiement (Mobile Money ou carte) : la réponse porte
  /// `payment_url` ou `test_mode`, comme les autres paiements de Pokou.
  Future<Map<String, dynamic>> pay(
    int id, {
    String method = 'mobile_money',
  }) async => _map(
    await _api.post('$_base/shipments/$id/pay', body: {'method': method}),
  );

  Future<Shipment> action(
    int id,
    String action, {
    Map<String, dynamic>? body,
  }) async => Shipment.fromJson(
    _map(await _api.post('$_base/shipments/$id/$action', body: body)),
  );

  Future<void> incident(int id, String kind, {String? note}) => _api.post(
    '$_base/shipments/$id/incident',
    body: {'kind': kind, if (note != null && note.isNotEmpty) 'note': note},
  );

  // ── Achat Assimé ──

  Future<AssimeDeliveryState> threadState(int threadId) async =>
      AssimeDeliveryState.fromJson(
        _map(await _api.get('$_base/assime/threads/$threadId')),
      );

  Future<void> setAgreedPrice(int threadId, int price) => _api.post(
    '$_base/assime/threads/$threadId/agreed-price',
    body: {'price': price},
  );

  Future<Shipment> orderAssime(
    int threadId, {
    required String address,
    required double lat,
    required double lng,
    String? landmark,
  }) async => Shipment.fromJson(
    _map(
      await _api.post(
        '$_base/assime/threads/$threadId/order',
        body: {
          'dropoff_address': address,
          'dropoff_latitude': lat,
          'dropoff_longitude': lng,
          if (landmark != null && landmark.isNotEmpty)
            'dropoff_landmark': landmark,
        },
      ),
    ),
  );

  Future<({bool allowed, String? landmark})> productDelivery(
    int productId,
  ) async {
    final json = _map(
      await _api.get('$_base/assime/products/$productId/delivery'),
    );
    return (
      allowed: json['delivery_allowed'] as bool? ?? false,
      landmark: json['pickup_landmark'] as String?,
    );
  }

  Future<void> setProductDelivery(
    int productId, {
    required bool allowed,
    String? landmark,
    double? lat,
    double? lng,
  }) => _api.put(
    '$_base/assime/products/$productId/delivery',
    body: {
      'delivery_allowed': allowed,
      'pickup_landmark': landmark,
      'pickup_latitude': ?lat,
      'pickup_longitude': ?lng,
    },
  );

  // ── Coursier ──

  Future<LivraisonCourierRides> courierRides({double? lat, double? lng}) async {
    final query = lat != null && lng != null ? '?lat=$lat&lng=$lng' : '';
    return LivraisonCourierRides.fromJson(
      _map(await _api.get('$_base/courier/rides$query')),
    );
  }

  Future<Set<String>> setCourierTypes(Set<String> types) async {
    final json = _map(
      await _api.put('$_base/courier/prefs', body: {'types': types.toList()}),
    );
    return {for (final t in (json['types'] as List? ?? const [])) t as String};
  }

  Future<Map<String, dynamic>> courierAction(
    int id,
    String action, {
    Map<String, dynamic>? body,
  }) async =>
      _map(await _api.post('$_base/courier/rides/$id/$action', body: body));

  /// La position du coursier pendant SA course (une seule, écrasée,
  /// effacée à la remise) : le suivi côté client.
  Future<void> sendLocation(int id, double lat, double lng) => _api.post(
    '$_base/courier/rides/$id/location',
    body: {'latitude': lat, 'longitude': lng},
  );
}
