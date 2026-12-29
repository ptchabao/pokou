import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_client.dart';
import '../../../core/providers.dart';
import 'tinda_models.dart';

/// Les appels de Tinda (backend/app/api/v1/tinda). Le service fermé répond
/// 404 partout : l'appli n'affiche alors rien.
class TindaRepository {
  TindaRepository(this._api);

  final ApiClient _api;

  Map<String, dynamic> _m(Object? v) => v as Map<String, dynamic>;

  Future<TindaStatus> status() async =>
      TindaStatus.fromJson(_m(await _api.get('/tinda/status')));

  Future<List<TindaOffer>> search({
    String? origin,
    String? destination,
    String? mode,
    String? kind,
    DateTime? arriveBefore,
    double? weightKg,
    String sort = 'price',
  }) async {
    final q = <String, String>{
      if (origin != null && origin.isNotEmpty) 'origin': origin,
      if (destination != null && destination.isNotEmpty)
        'destination': destination,
      'mode': ?mode,
      'kind': ?kind,
      if (arriveBefore != null)
        'arrive_before': arriveBefore.toIso8601String().substring(0, 10),
      if (weightKg != null) 'weight_kg': '$weightKg',
      'sort': sort,
    };
    final query = Uri(queryParameters: q).query;
    final json = _m(await _api.get('/tinda/offers?$query'));
    return [
      for (final o in json['items'] as List)
        TindaOffer.fromJson(o as Map<String, dynamic>),
    ];
  }

  Future<TindaBooking> book(Map<String, dynamic> body) async =>
      TindaBooking.fromJson(_m(await _api.post('/tinda/bookings', body: body)));

  Future<({List<TindaBooking> sent, List<TindaBooking> received})>
  myBookings() async {
    final json = _m(await _api.get('/tinda/bookings'));
    List<TindaBooking> list(String k) => [
      for (final b in json[k] as List)
        TindaBooking.fromJson(b as Map<String, dynamic>),
    ];
    return (sent: list('sent'), received: list('received'));
  }

  Future<TindaBooking> booking(int id) async =>
      TindaBooking.fromJson(_m(await _api.get('/tinda/bookings/$id')));

  /// Ouvre le paiement : la réponse porte `payment_url` (page du
  /// prestataire) ou `test_mode`.
  Future<Map<String, dynamic>> pay(int id, String method) async =>
      _m(await _api.post('/tinda/bookings/$id/pay', body: {'method': method}));

  Future<TindaBooking> contest(int id, String reason) async =>
      TindaBooking.fromJson(
        _m(
          await _api.post(
            '/tinda/bookings/$id/contest',
            body: {'reason': reason},
          ),
        ),
      );

  Future<TindaBooking> rate(int id, int stars) async => TindaBooking.fromJson(
    _m(await _api.post('/tinda/bookings/$id/rate', body: {'stars': stars})),
  );

  Future<TindaBadge> submitTicket(Map<String, dynamic> body) async =>
      TindaBadge.fromJson(_m(await _api.post('/tinda/badge', body: body)));

  Future<TindaOffer> publishKilos(Map<String, dynamic> body) async =>
      TindaOffer.fromJson(
        _m(await _api.post('/tinda/traveler/offers', body: body)),
      );

  Future<List<TindaOffer>> myKilos() async {
    final json = _m(await _api.get('/tinda/traveler/offers'));
    return [
      for (final o in json['items'] as List)
        TindaOffer.fromJson(o as Map<String, dynamic>),
    ];
  }

  Future<void> cancelKilos(int offerId) async =>
      _api.post('/tinda/traveler/offers/$offerId/cancel', body: {});

  /// Le code scanné, chez le voyageur (K5) ou au dépôt (P4).
  Future<TindaBooking> byCode(
    String code, {
    required bool pro,
  }) async => TindaBooking.fromJson(
    _m(
      await _api.get(
        pro
            ? '/tinda/pro/bookings/by-code/${Uri.encodeComponent(code)}'
            : '/tinda/traveler/bookings/by-code/${Uri.encodeComponent(code)}',
      ),
    ),
  );

  Future<TindaBooking> travelerAccept(
    int id,
    Map<String, dynamic> body,
  ) async => TindaBooking.fromJson(
    _m(await _api.post('/tinda/traveler/bookings/$id/accept', body: body)),
  );

  Future<TindaBooking> refuse(
    int id,
    String reason, {
    required bool pro,
  }) async => TindaBooking.fromJson(
    _m(
      await _api.post(
        pro
            ? '/tinda/pro/bookings/$id/refuse'
            : '/tinda/traveler/bookings/$id/refuse',
        body: {'reason': reason},
      ),
    ),
  );

  Future<TindaBooking> deliver(
    int id,
    String code, {
    required bool pro,
  }) async => TindaBooking.fromJson(
    _m(
      await _api.post(
        pro
            ? '/tinda/pro/bookings/$id/deliver'
            : '/tinda/traveler/bookings/$id/deliver',
        body: {'code': code},
      ),
    ),
  );

  Future<void> createAlert(Map<String, dynamic> body) async =>
      _api.post('/tinda/alerts', body: body);

  // ── Tinda Pro ──

  Future<({TindaCarrier carrier, TindaOffer? next})> proMe() async {
    final json = _m(await _api.get('/tinda/pro/me'));
    return (
      carrier: TindaCarrier.fromJson(_m(json['carrier'])),
      next: json['next_departure'] == null
          ? null
          : TindaOffer.fromJson(_m(json['next_departure'])),
    );
  }

  Future<TindaCarrier> proOpen(Map<String, dynamic> body) async =>
      TindaCarrier.fromJson(_m(await _api.post('/tinda/pro/open', body: body)));

  Future<TindaOffer> publishDeparture(Map<String, dynamic> body) async =>
      TindaOffer.fromJson(
        _m(await _api.post('/tinda/pro/departures', body: body)),
      );

  Future<List<TindaOffer>> departures() async {
    final json = _m(await _api.get('/tinda/pro/departures'));
    return [
      for (final o in json['items'] as List)
        TindaOffer.fromJson(o as Map<String, dynamic>),
    ];
  }

  Future<TindaOffer> departure(int id) async =>
      TindaOffer.fromJson(_m(await _api.get('/tinda/pro/departures/$id')));

  Future<TindaBooking> weigh(int id, Map<String, dynamic> body) async =>
      TindaBooking.fromJson(
        _m(await _api.post('/tinda/pro/bookings/$id/weigh', body: body)),
      );

  Future<int> updateStage(int offerId, String stage, String? message) async {
    final json = _m(
      await _api.post(
        '/tinda/pro/departures/$offerId/status',
        body: {'stage': stage, 'message': ?message},
      ),
    );
    return json['notified'] as int? ?? 0;
  }
}

final tindaRepositoryProvider = Provider<TindaRepository>(
  (ref) => TindaRepository(ref.watch(apiClientProvider)),
);
