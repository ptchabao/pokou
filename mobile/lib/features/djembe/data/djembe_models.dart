/// Djembé — les données de la billetterie (lot 3, chantier 28E).
library;

import '../../../core/time/server_time.dart';

/// Les dates du serveur sont en UTC (sans fuseau) : relues en heure locale.
DateTime? _date(Object? raw) => tryParseServerTime(raw);

int _int(Object? raw) => raw is num ? raw.toInt() : 0;

class DjembeCategory {
  const DjembeCategory({
    required this.id,
    required this.name,
    required this.price,
    this.description,
    this.remaining = 0,
  });

  final int id;
  final String name;
  final String? description;
  final int price;
  final int remaining;

  factory DjembeCategory.fromJson(Map<String, dynamic> json) => DjembeCategory(
    id: _int(json['id']),
    name: json['name'] as String? ?? '',
    description: json['description'] as String?,
    price: _int(json['price']),
    remaining: _int(json['remaining']),
  );
}

class DjembeShow {
  const DjembeShow({
    required this.id,
    required this.title,
    required this.category,
    required this.city,
    required this.venue,
    required this.startsAt,
    required this.status,
    required this.minPrice,
    required this.free,
    required this.onSale,
    this.artist,
    this.endsAt,
    this.doorsAt,
    this.organizerName,
    this.description,
    this.categories = const [],
    this.postponedFrom,
    this.sales,
  });

  final int id;
  final String title;
  final String? artist;
  final String category;
  final String city;
  final String venue;
  final DateTime startsAt;
  final DateTime? endsAt;
  final DateTime? doorsAt;
  final String status;
  final int minPrice;
  final bool free;
  final bool onSale;
  final String? organizerName;
  final String? description;
  final List<DjembeCategory> categories;
  final DateTime? postponedFrom;
  final DjembeSales? sales;

  bool get cancelled => status.startsWith('CANCELLED');

  factory DjembeShow.fromJson(Map<String, dynamic> json) => DjembeShow(
    id: _int(json['id']),
    title: json['title'] as String? ?? '',
    artist: json['artist'] as String?,
    category: json['category'] as String? ?? 'AUTRE',
    city: json['city'] as String? ?? '',
    venue: json['venue'] as String? ?? '',
    startsAt: _date(json['starts_at']) ?? DateTime.now(),
    endsAt: _date(json['ends_at']),
    doorsAt: _date(json['doors_at']),
    status: json['status'] as String? ?? 'ON_SALE',
    minPrice: _int(json['min_price']),
    free: json['free'] == true,
    onSale: json['on_sale'] == true,
    organizerName: (json['organizer'] as Map?)?['name'] as String?,
    description: json['description'] as String?,
    postponedFrom: _date(json['postponed_from']),
    categories: [
      for (final c in (json['categories'] as List? ?? const []))
        DjembeCategory.fromJson(c as Map<String, dynamic>),
    ],
    sales: json['sales'] is Map
        ? DjembeSales.fromJson(json['sales'] as Map<String, dynamic>)
        : null,
  );
}

/// Les ventes d'un spectacle, vues par l'organisateur (DJE-5).
class DjembeSales {
  const DjembeSales({
    required this.sold,
    required this.capacity,
    required this.byCategory,
    required this.gross,
    required this.commission,
    required this.paymentFees,
    required this.net,
    required this.entries,
    this.payoutDueAt,
    this.paidNet,
  });

  final int sold;
  final int capacity;
  final List<({String name, int sold, int capacity})> byCategory;
  final int gross;
  final int commission;
  final int paymentFees;
  final int net;
  final int entries;
  final DateTime? payoutDueAt;
  final int? paidNet;

  factory DjembeSales.fromJson(Map<String, dynamic> json) => DjembeSales(
    sold: _int(json['sold']),
    capacity: _int(json['capacity']),
    byCategory: [
      for (final c in (json['by_category'] as List? ?? const []))
        (
          name: (c as Map)['name'] as String? ?? '',
          sold: _int(c['sold']),
          capacity: _int(c['capacity']),
        ),
    ],
    gross: _int(json['gross']),
    commission: _int(json['commission']),
    paymentFees: _int(json['payment_fees']),
    net: _int(json['net']),
    entries: _int(json['entries']),
    payoutDueAt: _date(json['payout_due_at']),
    paidNet: (json['payout'] as Map?)?['net'] as int?,
  );
}

/// Un billet nominatif, avec le secret de son code tournant quand il est
/// encore valable (au détenteur seulement).
class DjembeTicket {
  const DjembeTicket({
    required this.id,
    required this.seq,
    required this.count,
    required this.status,
    required this.show,
    this.category,
    this.holderName,
    this.secret,
    this.given = false,
    this.refundOrderId,
  });

  final int id;
  final int seq;
  final int count;
  final String status;
  final String? category;
  final String? holderName;
  final String? secret;
  final bool given;
  final DjembeShow show;

  /// Spectacle reporté : la commande dont l'acheteur peut demander le
  /// remboursement (jusqu'à 7 jours avant la nouvelle date).
  final int? refundOrderId;

  Map<String, dynamic> toJson() => {
    'id': id,
    'seq': seq,
    'count': count,
    'status': status,
    'category': category,
    'holder_name': holderName,
    'secret': secret,
    'given': given,
    'show': {
      'id': show.id,
      'title': show.title,
      'artist': show.artist,
      'category': show.category,
      'city': show.city,
      'venue': show.venue,
      'starts_at': show.startsAt.toUtc().toIso8601String(),
      'doors_at': show.doorsAt?.toUtc().toIso8601String(),
      'status': show.status,
    },
  };

  factory DjembeTicket.fromJson(Map<String, dynamic> json) => DjembeTicket(
    id: _int(json['id']),
    seq: _int(json['seq']),
    count: _int(json['count']),
    status: json['status'] as String? ?? 'VALID',
    category: json['category'] as String?,
    holderName: json['holder_name'] as String?,
    secret: json['secret'] as String?,
    given: json['given'] == true,
    refundOrderId: json['refund_order_id'] as int?,
    show: DjembeShow.fromJson(
      (json['show'] as Map?)?.cast<String, dynamic>() ?? const {},
    ),
  );
}

class DjembeOrganizer {
  const DjembeOrganizer({
    required this.name,
    required this.canOpenBoxOffice,
    required this.amountOwed,
    required this.shows,
    this.blockedReason,
    this.firstYearUntil,
  });

  final String name;
  final bool canOpenBoxOffice;
  final int amountOwed;
  final String? blockedReason;
  final DateTime? firstYearUntil;
  final List<DjembeShow> shows;

  factory DjembeOrganizer.fromJson(Map<String, dynamic> json) {
    final organizer = json['organizer'] as Map<String, dynamic>;
    return DjembeOrganizer(
      name: organizer['name'] as String? ?? '',
      canOpenBoxOffice: organizer['can_open_box_office'] == true,
      amountOwed: _int(organizer['amount_owed']),
      blockedReason: organizer['blocked_reason'] as String?,
      firstYearUntil: _date(organizer['first_year_until']),
      shows: [
        for (final s in (json['shows'] as List? ?? const []))
          DjembeShow.fromJson(s as Map<String, dynamic>),
      ],
    );
  }
}

/// Le résultat d'un billet visé à l'entrée (DJE-6).
class DjembeEntryResult {
  const DjembeEntryResult({
    required this.result,
    this.ticketId,
    this.category,
    this.holderName,
    this.seq,
    this.count,
    this.usedAt,
    this.usedGate,
  });

  /// VALID | ALREADY_USED | INVALID | CANCELLED
  final String result;
  final int? ticketId;
  final String? category;
  final String? holderName;
  final int? seq;
  final int? count;
  final DateTime? usedAt;
  final String? usedGate;

  bool get valid => result == 'VALID';

  factory DjembeEntryResult.fromJson(Map<String, dynamic> json) =>
      DjembeEntryResult(
        result: json['result'] as String? ?? 'INVALID',
        ticketId: json['ticket_id'] as int?,
        category: json['category'] as String?,
        holderName: json['holder_name'] as String?,
        seq: json['seq'] as int?,
        count: json['count'] as int?,
        usedAt: _date(json['used_at']),
        usedGate: json['used_gate'] as String?,
      );
}
