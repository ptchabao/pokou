import '../../../../core/api/api_client.dart';
import 'medecin_models.dart';

/// Les appels de Honam Médecin. Toutes ces routes répondent 404 quand le
/// service est fermé : les écrans ne s'ouvrent alors pas (voir
/// `openServicesProvider`).
class MedecinRepository {
  MedecinRepository(this._api);

  final ApiClient _api;

  Future<MedecinStatus> status() async => MedecinStatus.fromJson(
    await _api.get('/medecin/status') as Map<String, dynamic>,
  );

  Future<void> giveConsent() =>
      _api.post('/medecin/consent', body: {'accept': true});

  Future<void> withdrawConsent() => _api.delete('/medecin/consent');

  Future<List<MedecinDoctor>> search({
    String? q,
    String? specialty,
    double? lat,
    double? lng,
  }) async {
    final params = <String, String>{
      if (q != null && q.trim().isNotEmpty) 'q': q.trim(),
      'specialty': ?specialty,
      if (lat != null) 'lat': '$lat',
      if (lng != null) 'lng': '$lng',
    };
    final query = params.isEmpty
        ? ''
        : '?${Uri(queryParameters: params).query}';
    final json = await _api.get('/medecin/doctors$query') as Map;
    return [
      for (final d in (json['items'] as List? ?? const []))
        MedecinDoctor.fromJson(d as Map<String, dynamic>),
    ];
  }

  Future<MedecinDoctorPage> doctor(int id, {DateTime? start}) async {
    final query = start == null ? '' : '&start=${medecinDateKey(start)}';
    return MedecinDoctorPage.fromJson(
      await _api.get('/medecin/doctors/$id?days=14$query')
          as Map<String, dynamic>,
    );
  }

  Future<MedecinAppointment> book({
    required int doctorId,
    required DateTime slot,
    bool forRelative = false,
    String? relativeName,
  }) async => MedecinAppointment.fromJson(
    await _api.post(
          '/medecin/appointments',
          body: {
            'doctor_id': doctorId,
            'starts_at': medecinSlotKey(slot),
            'for_relative': forRelative,
            if (forRelative) 'relative_name': relativeName,
          },
        )
        as Map<String, dynamic>,
  );

  Future<MedecinAppointments> appointments() async =>
      MedecinAppointments.fromJson(
        await _api.get('/medecin/appointments') as Map<String, dynamic>,
      );

  Future<void> move(int id, DateTime slot) => _api.post(
    '/medecin/appointments/$id/move',
    body: {'starts_at': medecinSlotKey(slot)},
  );

  Future<void> cancel(int id) => _api.post('/medecin/appointments/$id/cancel');

  // ── Espace médecin ──────────────────────────────────────────────────

  Future<DoctorProfile> me() async => DoctorProfile.fromJson(
    await _api.get('/medecin/doctor/me') as Map<String, dynamic>,
  );

  Future<AgendaDay> agenda(DateTime day) async => AgendaDay.fromJson(
    await _api.get('/medecin/doctor/agenda?date=${medecinDateKey(day)}')
        as Map<String, dynamic>,
  );

  Future<List<AgendaDay>> week(DateTime start) async {
    final json =
        await _api.get('/medecin/doctor/week?start=${medecinDateKey(start)}')
            as Map;
    return [
      for (final d in (json['days'] as List? ?? const []))
        AgendaDay.fromJson(d as Map<String, dynamic>),
    ];
  }

  Future<void> updateProfile({
    String? specialty,
    String? address,
    int? price,
  }) => _api.put(
    '/medecin/doctor/profile',
    body: {
      'specialty': ?specialty,
      'address': ?address,
      'consultation_price': ?price,
    },
  );

  Future<void> saveHours({
    required Map<String, List<List<String>>> hours,
    required int slotMinutes,
    required int cutoffMinutes,
  }) => _api.put(
    '/medecin/doctor/hours',
    body: {
      'weekly_hours': hours,
      'slot_minutes': slotMinutes,
      'booking_cutoff_minutes': cutoffMinutes,
    },
  );

  Future<void> setOnline(bool open) =>
      _api.put('/medecin/doctor/online', body: {'open': open});

  Future<void> addPhoneAppointment({
    required DateTime start,
    required String name,
    String? phone,
  }) => _api.post(
    '/medecin/doctor/appointments',
    body: {
      'starts_at': medecinSlotKey(start),
      'name': name,
      if (phone != null && phone.trim().isNotEmpty) 'phone': phone.trim(),
    },
  );

  Future<DoctorAppointment> doctorAppointment(int id) async =>
      DoctorAppointment.fromJson(
        await _api.get('/medecin/doctor/appointments/$id')
            as Map<String, dynamic>,
      );

  Future<void> doctorMove(int id, DateTime start) => _api.post(
    '/medecin/doctor/appointments/$id/move',
    body: {'starts_at': medecinSlotKey(start)},
  );

  Future<void> doctorCancel(int id) =>
      _api.post('/medecin/doctor/appointments/$id/cancel');

  Future<void> markAbsent(int id) =>
      _api.post('/medecin/doctor/appointments/$id/absent');

  /// [kind] : BLOCK (un moment) ou ABSENCE (plusieurs jours). Renvoie le
  /// nombre de rendez-vous annulés (une absence prévient les patients).
  Future<int> addBlock({
    required String kind,
    required DateTime start,
    required DateTime end,
    String? label,
  }) async {
    final json =
        await _api.post(
              '/medecin/doctor/blocks',
              body: {
                'kind': kind,
                'starts_at': medecinSlotKey(start),
                'ends_at': medecinSlotKey(end),
                if (label != null && label.trim().isNotEmpty)
                  'label': label.trim(),
              },
            )
            as Map;
    return (json['cancelled_appointments'] as num?)?.toInt() ?? 0;
  }

  Future<void> deleteBlock(int id) => _api.delete('/medecin/doctor/blocks/$id');
}
