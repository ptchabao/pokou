import '../../../core/time/server_time.dart';
import '../data/djembe_models.dart';
import 'djembe_code.dart';

/// Une ligne de la liste du contrôle hors ligne (DJB-05).
class DjembeGateTicket {
  DjembeGateTicket({
    required this.ticketId,
    required this.secret,
    required this.status,
    this.category,
    this.holderName,
    this.seq = 1,
    this.count = 1,
    this.usedAt,
    this.usedGate,
  });

  final int ticketId;
  final String secret;
  String status;
  final String? category;
  final String? holderName;
  final int seq;
  final int count;
  DateTime? usedAt;
  String? usedGate;

  factory DjembeGateTicket.fromJson(Map<String, dynamic> json) =>
      DjembeGateTicket(
        ticketId: json['ticket_id'] as int,
        secret: json['secret'] as String,
        status: json['status'] as String? ?? 'VALID',
        category: json['category'] as String?,
        holderName: json['holder_name'] as String?,
        seq: json['seq'] as int? ?? 1,
        count: json['count'] as int? ?? 1,
        usedAt: json['used_at'] is String
            ? tryParseServerTime(json['used_at'])
            : null,
        usedGate: json['used_gate'] as String?,
      );

  Map<String, dynamic> toJson() => {
    'ticket_id': ticketId,
    'secret': secret,
    'status': status,
    'category': category,
    'holder_name': holderName,
    'seq': seq,
    'count': count,
    'used_at': usedAt?.toUtc().toIso8601String(),
    'used_gate': usedGate,
  };
}

/// Le contrôle des entrées sans réseau : la liste chargée avant
/// l'ouverture des portes, la vérification du code tournant sur place, et
/// les entrées en attente d'envoi (rejouées au retour du réseau, NFR-14).
///
/// Un billet déjà entré est refusé, avec l'heure et la porte de sa
/// première entrée.
class DjembeOfflineGate {
  DjembeOfflineGate({
    required this.showId,
    required List<DjembeGateTicket> tickets,
    List<Map<String, dynamic>>? pending,
  }) : _tickets = {for (final t in tickets) t.ticketId: t},
       pending = pending ?? [];

  final int showId;
  final Map<int, DjembeGateTicket> _tickets;

  /// Les entrées validées hors ligne, pas encore envoyées.
  final List<Map<String, dynamic>> pending;

  int get entered => _tickets.values.where((t) => t.status == 'USED').length;
  int get total => _tickets.length;

  DjembeEntryResult check(String raw, {required DateTime now, String? gate}) {
    final parsed = DjembeCode.parse(raw);
    final ticket = parsed == null ? null : _tickets[parsed.ticketId];
    if (ticket == null || !DjembeCode.matches(ticket.secret, raw, now)) {
      return const DjembeEntryResult(result: 'INVALID');
    }
    if (ticket.status == 'CANCELLED') {
      return DjembeEntryResult(result: 'CANCELLED', ticketId: ticket.ticketId);
    }
    if (ticket.status == 'USED') {
      return DjembeEntryResult(
        result: 'ALREADY_USED',
        ticketId: ticket.ticketId,
        category: ticket.category,
        holderName: ticket.holderName,
        seq: ticket.seq,
        count: ticket.count,
        usedAt: ticket.usedAt,
        usedGate: ticket.usedGate,
      );
    }
    ticket
      ..status = 'USED'
      ..usedAt = now
      ..usedGate = gate;
    pending.add({
      'ticket_id': ticket.ticketId,
      'scanned_at': now.toUtc().toIso8601String(),
      'gate': gate,
    });
    return DjembeEntryResult(
      result: 'VALID',
      ticketId: ticket.ticketId,
      category: ticket.category,
      holderName: ticket.holderName,
      seq: ticket.seq,
      count: ticket.count,
      usedAt: now,
      usedGate: gate,
    );
  }

  Map<String, dynamic> toJson() => {
    'show_id': showId,
    'items': [for (final t in _tickets.values) t.toJson()],
    'pending': pending,
  };

  factory DjembeOfflineGate.fromJson(Map<String, dynamic> json) =>
      DjembeOfflineGate(
        showId: json['show_id'] as int,
        tickets: [
          for (final t in (json['items'] as List? ?? const []))
            DjembeGateTicket.fromJson((t as Map).cast<String, dynamic>()),
        ],
        pending: [
          for (final p in (json['pending'] as List? ?? const []))
            (p as Map).cast<String, dynamic>(),
        ],
      );
}
