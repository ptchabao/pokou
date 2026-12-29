/// Honam Médecin — ce que l'API renvoie (backend/app/api/v1/medecin).
///
/// Les heures des rendez-vous sont celles du CABINET (`date` « 2026-12-15 »,
/// `time` « 09:30 ») : un patient qui réserve depuis un autre fuseau voit
/// l'heure où il doit être au cabinet.
library;

int _int(Object? v) => (v as num?)?.toInt() ?? 0;

/// « 2026-12-15 » + « 09:30 » → DateTime (sans fuseau, heure du cabinet).
DateTime medecinLocal(String date, String time) {
  final d = DateTime.parse(date);
  final parts = time.split(':');
  return DateTime(
    d.year,
    d.month,
    d.day,
    int.parse(parts[0]),
    int.parse(parts[1]),
  );
}

/// « 2026-12-15T09:30 », le format que l'API attend.
String medecinSlotKey(DateTime local) {
  String two(int n) => n.toString().padLeft(2, '0');
  return '${local.year}-${two(local.month)}-${two(local.day)}T'
      '${two(local.hour)}:${two(local.minute)}';
}

String medecinDateKey(DateTime day) => medecinSlotKey(day).substring(0, 10);

class MedecinDoctor {
  const MedecinDoctor({
    required this.id,
    required this.name,
    required this.specialty,
    required this.address,
    required this.city,
    this.cabinet,
    this.quarter,
    this.distanceKm,
    this.price,
    this.currency = 'XOF',
    this.onlineOpen = true,
    this.nextSlots = const [],
    this.latitude,
    this.longitude,
  });

  final int id;
  final String name;
  final String specialty;
  final String? cabinet;
  final String address;
  final String? quarter;
  final String city;
  final double? distanceKm;
  final int? price;
  final String currency;
  final bool onlineOpen;
  final List<DateTime> nextSlots;
  final double? latitude;
  final double? longitude;

  factory MedecinDoctor.fromJson(Map<String, dynamic> j) => MedecinDoctor(
    id: _int(j['id']),
    name: j['name'] as String? ?? '',
    specialty: j['specialty'] as String? ?? 'OTHER',
    cabinet: j['cabinet'] as String?,
    address: j['address'] as String? ?? '',
    quarter: j['quarter'] as String?,
    city: j['city'] as String? ?? '',
    distanceKm: (j['distance_km'] as num?)?.toDouble(),
    price: (j['consultation_price'] as num?)?.toInt(),
    currency: j['currency'] as String? ?? 'XOF',
    onlineOpen: j['online_booking_open'] as bool? ?? true,
    latitude: (j['latitude'] as num?)?.toDouble(),
    longitude: (j['longitude'] as num?)?.toDouble(),
    nextSlots: [
      for (final s in (j['next_slots'] as List? ?? const []))
        DateTime.parse(s as String),
    ],
  );
}

class MedecinDoctorPage {
  const MedecinDoctorPage({required this.doctor, required this.days});

  final MedecinDoctor doctor;

  /// Jour (« 2026-12-15 ») → heures libres (« 09:30 »).
  final List<({String date, List<String> slots})> days;

  factory MedecinDoctorPage.fromJson(Map<String, dynamic> j) =>
      MedecinDoctorPage(
        doctor: MedecinDoctor.fromJson(j),
        days: [
          for (final d in (j['days'] as List? ?? const []))
            (
              date: (d as Map)['date'] as String,
              slots: [for (final s in (d['slots'] as List)) s as String],
            ),
        ],
      );
}

/// Un rendez-vous, vu du patient.
class MedecinAppointment {
  const MedecinAppointment({
    required this.id,
    required this.status,
    required this.local,
    required this.doctor,
    required this.canChange,
    required this.isPast,
    this.forRelative = false,
    this.relativeName,
    this.durationMinutes = 30,
  });

  final int id;
  final String status;
  final DateTime local;
  final MedecinDoctor doctor;
  final bool canChange;
  final bool isPast;
  final bool forRelative;
  final String? relativeName;
  final int durationMinutes;

  bool get isBooked => status == 'BOOKED';

  factory MedecinAppointment.fromJson(Map<String, dynamic> j) =>
      MedecinAppointment(
        id: _int(j['id']),
        status: j['status'] as String? ?? 'BOOKED',
        local: medecinLocal(j['date'] as String, j['time'] as String),
        doctor: MedecinDoctor.fromJson(j['doctor'] as Map<String, dynamic>),
        canChange: j['can_change'] as bool? ?? false,
        isPast: j['is_past'] as bool? ?? false,
        forRelative: j['for_relative'] as bool? ?? false,
        relativeName: j['relative_name'] as String?,
        durationMinutes: _int(j['duration_minutes']),
      );
}

class MedecinAppointments {
  const MedecinAppointments({required this.upcoming, required this.past});

  final List<MedecinAppointment> upcoming;
  final List<MedecinAppointment> past;

  factory MedecinAppointments.fromJson(Map<String, dynamic> j) =>
      MedecinAppointments(
        upcoming: [
          for (final a in (j['upcoming'] as List? ?? const []))
            MedecinAppointment.fromJson(a as Map<String, dynamic>),
        ],
        past: [
          for (final a in (j['past'] as List? ?? const []))
            MedecinAppointment.fromJson(a as Map<String, dynamic>),
        ],
      );
}

/// Un rendez-vous, vu du cabinet : un nom, un numéro masqué, jamais de
/// motif (MED-03, MED-05).
class DoctorAppointment {
  const DoctorAppointment({
    required this.id,
    required this.source,
    required this.status,
    required this.local,
    required this.endTime,
    this.name,
    this.phone,
    this.forRelative = false,
    this.firstVisit = false,
    this.isNew = false,
    this.patientUserId,
    this.canMarkAbsent = false,
  });

  final int id;
  final String source;
  final String status;
  final DateTime local;
  final String endTime;
  final String? name;
  final String? phone;
  final bool forRelative;
  final bool firstVisit;
  final bool isNew;
  final int? patientUserId;
  final bool canMarkAbsent;

  bool get online => source == 'ONLINE';
  bool get isBooked => status == 'BOOKED';

  factory DoctorAppointment.fromJson(Map<String, dynamic> j) =>
      DoctorAppointment(
        id: _int(j['id']),
        source: j['source'] as String? ?? 'ONLINE',
        status: j['status'] as String? ?? 'BOOKED',
        local: medecinLocal(j['date'] as String, j['time'] as String),
        endTime: j['end_time'] as String? ?? '',
        name: j['name'] as String?,
        phone: j['phone'] as String?,
        forRelative: j['for_relative'] as bool? ?? false,
        firstVisit: j['first_visit'] as bool? ?? false,
        isNew: j['is_new'] as bool? ?? false,
        patientUserId: (j['patient_user_id'] as num?)?.toInt(),
        canMarkAbsent: j['can_mark_absent'] as bool? ?? false,
      );
}

/// Une ligne de l'agenda : un créneau libre, un rendez-vous, un moment bloqué.
class AgendaEntry {
  const AgendaEntry({
    required this.kind,
    required this.time,
    this.appointment,
    this.label,
    this.blockId,
    this.blockKind,
    this.bookable = false,
  });

  /// FREE | APPOINTMENT | BLOCKED
  final String kind;
  final String time;
  final DoctorAppointment? appointment;
  final String? label;
  final int? blockId;
  final String? blockKind;
  final bool bookable;

  factory AgendaEntry.fromJson(Map<String, dynamic> j) => AgendaEntry(
    kind: j['kind'] as String,
    time: j['time'] as String,
    appointment: j['appointment'] == null
        ? null
        : DoctorAppointment.fromJson(j['appointment'] as Map<String, dynamic>),
    label: j['label'] as String?,
    blockId: (j['block_id'] as num?)?.toInt(),
    blockKind: j['block_kind'] as String?,
    bookable: j['bookable'] as bool? ?? false,
  );
}

class AgendaDay {
  const AgendaDay({
    required this.date,
    required this.appointments,
    required this.free,
    required this.newOnline,
    required this.entries,
    this.next,
  });

  final DateTime date;
  final int appointments;
  final int free;
  final int newOnline;
  final DoctorAppointment? next;
  final List<AgendaEntry> entries;

  factory AgendaDay.fromJson(Map<String, dynamic> j) => AgendaDay(
    date: DateTime.parse(j['date'] as String),
    appointments: _int(j['appointments']),
    free: _int(j['free']),
    newOnline: _int(j['new_online']),
    next: j['next'] == null
        ? null
        : DoctorAppointment.fromJson(j['next'] as Map<String, dynamic>),
    entries: [
      for (final e in (j['entries'] as List? ?? const []))
        AgendaEntry.fromJson(e as Map<String, dynamic>),
    ],
  );
}

/// L'abonnement du médecin : l'état seulement, jamais un prix (CGV C10).
class DoctorSubscription {
  const DoctorSubscription({required this.state, this.endsAt});

  /// OFFERED | ACTIVE | LATE
  final String state;
  final DateTime? endsAt;

  factory DoctorSubscription.fromJson(Map<String, dynamic> j) =>
      DoctorSubscription(
        state: j['state'] as String? ?? 'OFFERED',
        endsAt: DateTime.tryParse(j['ends_at'] as String? ?? '')?.toLocal(),
      );
}

class DoctorProfile {
  const DoctorProfile({
    required this.doctor,
    required this.ordreNumber,
    required this.commercialName,
    required this.weeklyHours,
    required this.slotMinutes,
    required this.cutoffMinutes,
    required this.onboarded,
    required this.subscription,
    this.today,
  });

  final MedecinDoctor doctor;
  final String ordreNumber;
  final String commercialName;

  /// « MON » → [[« 08:00 », « 12:00 »], …]
  final Map<String, List<List<String>>> weeklyHours;
  final int slotMinutes;
  final int cutoffMinutes;
  final bool onboarded;
  final DoctorSubscription subscription;
  final AgendaDay? today;

  factory DoctorProfile.fromJson(Map<String, dynamic> j) => DoctorProfile(
    doctor: MedecinDoctor.fromJson(j),
    ordreNumber: j['ordre_number'] as String? ?? '',
    commercialName: j['commercial_name'] as String? ?? '',
    weeklyHours: {
      for (final e in ((j['weekly_hours'] as Map?) ?? const {}).entries)
        e.key as String: [
          for (final r in (e.value as List))
            [for (final t in (r as List)) t as String],
        ],
    },
    slotMinutes: _int(j['slot_minutes']),
    cutoffMinutes: _int(j['booking_cutoff_minutes']),
    onboarded: j['onboarded'] as bool? ?? false,
    subscription: DoctorSubscription.fromJson(
      (j['subscription'] as Map<String, dynamic>?) ?? const {},
    ),
    today: j['today'] == null
        ? null
        : AgendaDay.fromJson(j['today'] as Map<String, dynamic>),
  );
}

class MedecinStatus {
  const MedecinStatus({
    required this.consent,
    required this.isDoctor,
    required this.specialties,
  });

  final bool consent;
  final bool isDoctor;
  final List<String> specialties;

  factory MedecinStatus.fromJson(Map<String, dynamic> j) => MedecinStatus(
    consent: j['consent'] as bool? ?? false,
    isDoctor: j['is_doctor'] as bool? ?? false,
    specialties: [
      for (final s in (j['specialties'] as List? ?? const [])) s as String,
    ],
  );
}

const medecinDays = ['MON', 'TUE', 'WED', 'THU', 'FRI', 'SAT', 'SUN'];
