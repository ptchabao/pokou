import '../../../core/api/api_client.dart';
import 'parental_models.dart';

/// Les appels de `/parental` et la date de naissance (`PATCH /auth/me`).
class ParentalRepository {
  ParentalRepository(this._api);

  final ApiClient _api;

  // ── Date de naissance ────────────────────────────────────────────────

  /// Enregistre la date de naissance (inscription, ou compte ancien), ou la
  /// corrige UNE fois. Le serveur ne la renvoie jamais.
  Future<void> saveBirthDate(DateTime date) async {
    final iso =
        '${date.year.toString().padLeft(4, '0')}-'
        '${date.month.toString().padLeft(2, '0')}-'
        '${date.day.toString().padLeft(2, '0')}';
    await _api.patch('/auth/me', body: {'birth_date': iso});
  }

  // ── Côté enfant ──────────────────────────────────────────────────────

  Future<ParentalStatus> myStatus() async => ParentalStatus.fromJson(
    await _api.get('/parental/me') as Map<String, dynamic>,
  );

  /// Affiche (ou renouvelle) le code à montrer au parent, valable 10 minutes.
  Future<ParentalStatus> openPairing() async {
    await _api.post('/parental/pairing');
    return myStatus();
  }

  Future<void> tightenMine(ParentalSettings settings) =>
      _api.put('/parental/me/settings', body: settings.toJson());

  Future<void> askParent(int requestId) =>
      _api.post('/parental/me/requests/$requestId/ask');

  Future<void> dismissRequest(int requestId) =>
      _api.post('/parental/me/requests/$requestId/dismiss');

  // ── Côté parent ──────────────────────────────────────────────────────

  Future<PairingPreview> lookup(String code) async => PairingPreview.fromJson(
    await _api.get('/parental/lookup/${Uri.encodeComponent(code)}')
        as Map<String, dynamic>,
  );

  Future<void> confirm({
    required String code,
    required String pin,
    required ParentalSettings settings,
  }) => _api.post(
    '/parental/confirm',
    body: {
      'code': code,
      'is_parent': true,
      'is_adult': true,
      'pin': pin,
      'settings': settings.toJson(),
    },
  );

  Future<List<ChildEntry>> children() async {
    final json = await _api.get('/parental/children') as Map<String, dynamic>;
    return [
      for (final i in (json['items'] as List? ?? const []))
        ChildEntry.fromJson(i as Map<String, dynamic>),
    ];
  }

  Future<void> verifyPin(int linkId, String pin) =>
      _api.post('/parental/children/$linkId/verify-pin', body: {'pin': pin});

  Future<void> updateSettings(
    int linkId,
    String pin,
    ParentalSettings settings,
  ) => _api.put(
    '/parental/children/$linkId/settings',
    body: {'pin': pin, 'settings': settings.toJson()},
  );

  Future<void> decide(
    int linkId,
    int requestId, {
    required String pin,
    required bool approve,
  }) => _api.post(
    '/parental/children/$linkId/requests/$requestId/decide',
    body: {'pin': pin, 'approve': approve},
  );

  Future<void> unlink(int linkId, String pin) =>
      _api.post('/parental/children/$linkId/unlink', body: {'pin': pin});
}
