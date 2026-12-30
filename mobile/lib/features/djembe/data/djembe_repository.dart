import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../../../core/api/api_client.dart';
import '../../../core/api/api_exceptions.dart';
import '../../../core/providers.dart';
import '../application/djembe_offline_gate.dart';
import 'djembe_models.dart';

/// Les appels de Djembé, et ce qui doit tenir sans réseau : mes billets
/// (affichés même hors ligne) et la liste du contrôle des entrées. Gardés
/// dans le stockage sécurisé du téléphone : ils portent les secrets des
/// codes tournants.
class DjembeRepository {
  DjembeRepository(this._api, {FlutterSecureStorage? storage})
    : _storage = storage ?? const FlutterSecureStorage();

  final ApiClient _api;
  final FlutterSecureStorage _storage;

  static const _ticketsKey = 'pokou_djembe_tickets';
  static String _gateKey(int showId) => 'pokou_djembe_gate_$showId';

  Future<({List<DjembeShow> shows, List<String> cities})> shows({
    String? city,
    String? category,
    String? query,
    bool week = false,
  }) async {
    final params = <String, String>{
      if (city != null && city.isNotEmpty) 'city': city,
      'category': ?category,
      if (query != null && query.trim().isNotEmpty) 'q': query.trim(),
      if (week) 'week': 'true',
    };
    final uri = Uri(path: '/djembe/shows', queryParameters: params);
    final json = await _api.get(uri.toString()) as Map<String, dynamic>;
    return (
      shows: [
        for (final s in json['items'] as List)
          DjembeShow.fromJson(s as Map<String, dynamic>),
      ],
      cities: [for (final c in (json['cities'] as List? ?? const [])) '$c'],
    );
  }

  Future<DjembeShow> show(int id) async => DjembeShow.fromJson(
    await _api.get('/djembe/shows/$id') as Map<String, dynamic>,
  );

  Future<Map<String, dynamic>> buy(
    int showId, {
    required int categoryId,
    required int quantity,
    required String method,
    int? beneficiaryUserId,
  }) async =>
      await _api.post(
            '/djembe/shows/$showId/orders',
            body: {
              'category_id': categoryId,
              'quantity': quantity,
              'method': method,
              'beneficiary_user_id': ?beneficiaryUserId,
            },
          )
          as Map<String, dynamic>;

  /// Mes billets : du serveur, gardés pour l'affichage hors ligne ; sans
  /// réseau, la dernière liste gardée.
  Future<List<DjembeTicket>> tickets() async {
    try {
      final json = await _api.get('/djembe/tickets') as Map<String, dynamic>;
      final items = [
        for (final t in json['items'] as List)
          DjembeTicket.fromJson(t as Map<String, dynamic>),
      ];
      await _storage.write(
        key: _ticketsKey,
        value: jsonEncode([for (final t in items) t.toJson()]),
      );
      return items;
    } catch (_) {
      final cached = await _storage.read(key: _ticketsKey);
      if (cached == null) rethrow;
      return [
        for (final t in jsonDecode(cached) as List)
          DjembeTicket.fromJson((t as Map).cast<String, dynamic>()),
      ];
    }
  }

  Future<void> give(int ticketId, int userId) =>
      _api.post('/djembe/tickets/$ticketId/give', body: {'user_id': userId});

  Future<void> refund(int orderId) =>
      _api.post('/djembe/orders/$orderId/refund', body: const {});

  /// L'espace organisateur, ou `null` (404 : pas ouvert par un commercial).
  Future<DjembeOrganizer?> organizer() async {
    try {
      return DjembeOrganizer.fromJson(
        await _api.get('/djembe/organizer/me') as Map<String, dynamic>,
      );
    } on ApiException catch (e) {
      if (e.statusCode == 404) return null;
      rethrow;
    }
  }

  Future<DjembeShow> createShow(Map<String, dynamic> body) async =>
      DjembeShow.fromJson(
        await _api.post('/djembe/organizer/shows', body: body)
            as Map<String, dynamic>,
      );

  Future<void> cancelShow(int showId, String reason) => _api.post(
    '/djembe/organizer/shows/$showId/cancel',
    body: {'reason': reason},
  );

  Future<DjembeEntryResult> checkOnline(
    int showId,
    String code,
    String? gate,
  ) async => DjembeEntryResult.fromJson(
    await _api.post(
          '/djembe/organizer/shows/$showId/check',
          body: {'code': code, 'gate': ?gate},
        )
        as Map<String, dynamic>,
  );

  /// Charge la liste du contrôle hors ligne et la garde sur le téléphone.
  Future<DjembeOfflineGate> loadGate(int showId) async {
    final json =
        await _api.get('/djembe/organizer/shows/$showId/control-list')
            as Map<String, dynamic>;
    final previous = await savedGate(showId);
    final gate = DjembeOfflineGate(
      showId: showId,
      tickets: [
        for (final t in json['items'] as List)
          DjembeGateTicket.fromJson(t as Map<String, dynamic>),
      ],
      // Les entrées faites hors ligne et pas encore envoyées restent dues.
      pending: previous?.pending,
    );
    await saveGate(gate);
    return gate;
  }

  Future<DjembeOfflineGate?> savedGate(int showId) async {
    final raw = await _storage.read(key: _gateKey(showId));
    if (raw == null) return null;
    return DjembeOfflineGate.fromJson(jsonDecode(raw) as Map<String, dynamic>);
  }

  Future<void> saveGate(DjembeOfflineGate gate) => _storage.write(
    key: _gateKey(gate.showId),
    value: jsonEncode(gate.toJson()),
  );

  /// Envoie les entrées faites hors ligne ; renvoie le nombre envoyé.
  Future<int> syncGate(DjembeOfflineGate gate) async {
    if (gate.pending.isEmpty) return 0;
    final sent = List<Map<String, dynamic>>.of(gate.pending);
    await _api.post(
      '/djembe/organizer/shows/${gate.showId}/entries/sync',
      body: {'entries': sent},
    );
    gate.pending.removeRange(0, sent.length);
    await saveGate(gate);
    return sent.length;
  }

  Future<({int entered, int sold, List<Map<String, dynamic>> items})> entries(
    int showId,
  ) async {
    final json =
        await _api.get('/djembe/organizer/shows/$showId/entries')
            as Map<String, dynamic>;
    return (
      entered: json['entered'] as int? ?? 0,
      sold: json['sold'] as int? ?? 0,
      items: [
        for (final e in json['items'] as List)
          (e as Map).cast<String, dynamic>(),
      ],
    );
  }
}

final djembeRepositoryProvider = Provider<DjembeRepository>(
  (ref) => DjembeRepository(ref.watch(apiClientProvider)),
);

final djembeTicketsProvider = FutureProvider.autoDispose<List<DjembeTicket>>(
  (ref) => ref.watch(djembeRepositoryProvider).tickets(),
);

final djembeShowProvider = FutureProvider.autoDispose.family<DjembeShow, int>(
  (ref, id) => ref.watch(djembeRepositoryProvider).show(id),
);

/// L'espace organisateur du compte, ou `null` : l'entrée de Plus ne
/// s'affiche que s'il existe.
final djembeOrganizerProvider = FutureProvider.autoDispose<DjembeOrganizer?>(
  (ref) => ref.watch(djembeRepositoryProvider).organizer(),
);
