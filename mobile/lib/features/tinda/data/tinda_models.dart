/// Tinda — envoi de colis vers le pays (cahier v4.0, section 13 ; maquette
/// du 28 déc., section 39). Les montants arrivent en unités mineures de la
/// devise de l'offre (centimes d'euro, francs CFA entiers).
library;

double? _d(Object? v) => (v as num?)?.toDouble();

class TindaBadge {
  const TindaBadge({
    required this.id,
    required this.status,
    required this.active,
    required this.awaitingPayment,
    required this.origin,
    required this.destination,
    required this.flightDate,
    required this.month,
    this.flightNumber,
    this.reviewNote,
  });

  final int id;

  /// PENDING, APPROVED, REJECTED, SUSPENDED.
  final String status;
  final bool active;
  final bool awaitingPayment;
  final String origin;
  final String destination;
  final DateTime flightDate;
  final String month;
  final String? flightNumber;
  final String? reviewNote;

  factory TindaBadge.fromJson(Map<String, dynamic> j) => TindaBadge(
    id: j['id'] as int,
    status: j['status'] as String,
    active: j['active'] as bool? ?? false,
    awaitingPayment: j['awaiting_payment'] as bool? ?? false,
    origin: j['origin'] as String? ?? '',
    destination: j['destination'] as String? ?? '',
    flightDate: DateTime.parse(j['flight_date'] as String),
    month: j['month'] as String? ?? '',
    flightNumber: j['flight_number'] as String?,
    reviewNote: j['review_note'] as String?,
  );
}

class TindaCarrier {
  const TindaCarrier({
    required this.id,
    required this.companyName,
    required this.status,
    required this.opened,
    this.documentsNote,
    this.salesRepName,
    this.lines = const [],
    this.depositPoint,
    this.arrivalAgency,
  });

  final int id;
  final String companyName;

  /// PENDING_OPENING, ACTIVE.
  final String status;
  final bool opened;
  final String? documentsNote;
  final String? salesRepName;
  final List<String> lines;
  final String? depositPoint;
  final String? arrivalAgency;

  factory TindaCarrier.fromJson(Map<String, dynamic> j) => TindaCarrier(
    id: j['id'] as int,
    companyName: j['company_name'] as String? ?? '',
    status: j['status'] as String? ?? 'PENDING_OPENING',
    opened: j['opened'] as bool? ?? false,
    documentsNote: j['documents_note'] as String?,
    salesRepName: j['sales_rep_name'] as String?,
    lines: [for (final l in (j['lines'] as List? ?? const [])) l as String],
    depositPoint: j['deposit_point'] as String?,
    arrivalAgency: j['arrival_agency'] as String?,
  );
}

class TindaStatus {
  const TindaStatus({
    required this.proEnabled,
    required this.certified,
    required this.identityStatus,
    required this.badgeActive,
    required this.suspended,
    required this.warned,
    required this.feesDue,
    required this.currency,
    this.badge,
    this.carrier,
  });

  final bool proEnabled;
  final bool certified;

  /// NONE, PENDING, APPROVED, REJECTED (la pièce de Pokou certifié).
  final String identityStatus;
  final bool badgeActive;
  final bool suspended;
  final bool warned;
  final int feesDue;
  final String currency;
  final TindaBadge? badge;

  /// L'espace transporteur : seulement sur un compte ouvert par un
  /// commercial Pokou.
  final TindaCarrier? carrier;

  factory TindaStatus.fromJson(Map<String, dynamic> j) => TindaStatus(
    proEnabled: j['pro_enabled'] as bool? ?? false,
    certified: j['certified'] as bool? ?? false,
    identityStatus: j['identity_status'] as String? ?? 'NONE',
    badgeActive: j['badge_active'] as bool? ?? false,
    suspended: j['suspended'] as bool? ?? false,
    warned: j['warned'] as bool? ?? false,
    feesDue: (j['fees_due'] as List? ?? const []).length,
    currency: j['currency'] as String? ?? 'EUR',
    badge: j['badge'] == null
        ? null
        : TindaBadge.fromJson(j['badge'] as Map<String, dynamic>),
    carrier: j['carrier'] == null
        ? null
        : TindaCarrier.fromJson(j['carrier'] as Map<String, dynamic>),
  );
}

class TindaCounts {
  const TindaCounts({
    this.bookings = 0,
    this.deposited = 0,
    this.paid = 0,
    this.toDeposit = 0,
    this.toPay = 0,
  });

  final int bookings;
  final int deposited;
  final int paid;
  final int toDeposit;
  final int toPay;

  factory TindaCounts.fromJson(Map<String, dynamic>? j) => j == null
      ? const TindaCounts()
      : TindaCounts(
          bookings: j['bookings'] as int? ?? 0,
          deposited: j['deposited'] as int? ?? 0,
          paid: j['paid'] as int? ?? 0,
          toDeposit: j['to_deposit'] as int? ?? 0,
          toPay: j['to_pay'] as int? ?? 0,
        );
}

class TindaOffer {
  const TindaOffer({
    required this.id,
    required this.kind,
    required this.mode,
    required this.origin,
    required this.destination,
    required this.ownerId,
    required this.ownerName,
    required this.departureDate,
    required this.priceUnit,
    required this.unitPrice,
    required this.currency,
    required this.capacity,
    required this.available,
    required this.status,
    this.rating,
    this.reviews = 0,
    this.trips,
    this.depositDeadline,
    this.arrivalDate,
    this.depositPoint,
    this.arrivalPoint,
    this.flightLabel,
    this.customsProvision = false,
    this.valueCap,
    this.lastMessage,
    this.mine = false,
    this.counts = const TindaCounts(),
    this.reserved,
    this.bookings = const [],
  });

  final int id;

  /// CARRIER ou TRAVELER.
  final String kind;

  /// PLANE ou BOAT.
  final String mode;
  final String origin;
  final String destination;
  final int ownerId;
  final String ownerName;
  final DateTime departureDate;

  /// KG ou M3.
  final String priceUnit;
  final int unitPrice;
  final String currency;

  /// En grammes (KG) ou cm³ (M3).
  final int capacity;
  final int available;
  final String status;
  final double? rating;
  final int reviews;
  final int? trips;
  final DateTime? depositDeadline;
  final DateTime? arrivalDate;
  final String? depositPoint;
  final String? arrivalPoint;
  final String? flightLabel;
  final bool customsProvision;
  final int? valueCap;
  final String? lastMessage;
  final bool mine;
  final TindaCounts counts;
  final int? reserved;
  final List<TindaBooking> bookings;

  bool get isTraveler => kind == 'TRAVELER';

  factory TindaOffer.fromJson(Map<String, dynamic> j) => TindaOffer(
    id: j['id'] as int,
    kind: j['kind'] as String,
    mode: j['mode'] as String? ?? 'PLANE',
    origin: j['origin'] as String? ?? '',
    destination: j['destination'] as String? ?? '',
    ownerId: j['owner_id'] as int? ?? 0,
    ownerName: j['owner_name'] as String? ?? '',
    departureDate: DateTime.parse(j['departure_date'] as String),
    priceUnit: j['price_unit'] as String? ?? 'KG',
    unitPrice: j['unit_price'] as int? ?? 0,
    currency: j['currency'] as String? ?? 'EUR',
    capacity: j['capacity'] as int? ?? 0,
    available: j['available'] as int? ?? 0,
    status: j['status'] as String? ?? 'OPEN',
    rating: _d(j['rating']),
    reviews: j['reviews'] as int? ?? 0,
    trips: j['trips'] as int?,
    depositDeadline: j['deposit_deadline'] == null
        ? null
        : DateTime.parse(j['deposit_deadline'] as String),
    arrivalDate: j['arrival_date'] == null
        ? null
        : DateTime.parse(j['arrival_date'] as String),
    depositPoint: j['deposit_point'] as String?,
    arrivalPoint: j['arrival_point'] as String?,
    flightLabel: j['flight_label'] as String?,
    customsProvision: j['customs_provision'] as bool? ?? false,
    valueCap: j['value_cap'] as int?,
    lastMessage: j['last_message'] as String?,
    mine: j['mine'] as bool? ?? false,
    counts: TindaCounts.fromJson(j['counts'] as Map<String, dynamic>?),
    reserved: j['reserved'] as int?,
    bookings: [
      for (final b in (j['bookings'] as List? ?? const []))
        TindaBooking.fromJson(b as Map<String, dynamic>),
    ],
  );
}

class TindaEvent {
  const TindaEvent(this.status, this.at, this.note);

  final String status;
  final DateTime at;
  final String? note;

  factory TindaEvent.fromJson(Map<String, dynamic> j) => TindaEvent(
    j['status'] as String,
    DateTime.parse(j['at'] as String),
    j['note'] as String?,
  );
}

class TindaSettlement {
  const TindaSettlement({
    required this.commission,
    required this.commissionVat,
    required this.paymentFee,
    required this.net,
    required this.isFinal,
  });

  final int commission;
  final int commissionVat;
  final int paymentFee;
  final int net;
  final bool isFinal;

  factory TindaSettlement.fromJson(Map<String, dynamic> j) => TindaSettlement(
    commission: j['commission'] as int? ?? 0,
    commissionVat: j['commission_vat'] as int? ?? 0,
    paymentFee: j['payment_fee'] as int? ?? 0,
    net: j['net'] as int? ?? 0,
    isFinal: j['final'] as bool? ?? false,
  );
}

class TindaBooking {
  const TindaBooking({
    required this.id,
    required this.code,
    required this.status,
    required this.senderId,
    required this.senderName,
    required this.recipientName,
    required this.content,
    required this.declaredValue,
    required this.currency,
    required this.escrowStatus,
    required this.customsStatus,
    this.offer,
    this.estimatedWeightKg,
    this.weightKg,
    this.volumetricWeightKg,
    this.volumeM3,
    this.goodsForSale = false,
    this.customsProvision = 0,
    this.arrivalOption = 'AGENCY',
    this.photoMediaId,
    this.weighedAt,
    this.amount,
    this.totalToPay,
    this.recipientCode,
    this.role,
    this.events = const [],
    this.settlement,
    this.refusalReason,
    this.rating,
    this.ownerRating,
  });

  final int id;
  final String code;
  final String status;
  final int senderId;
  final String senderName;
  final String recipientName;
  final String content;
  final int declaredValue;
  final String currency;
  final String escrowStatus;
  final String customsStatus;
  final TindaOffer? offer;
  final double? estimatedWeightKg;
  final double? weightKg;
  final double? volumetricWeightKg;
  final double? volumeM3;
  final bool goodsForSale;
  final int customsProvision;
  final String arrivalOption;
  final int? photoMediaId;
  final DateTime? weighedAt;
  final int? amount;
  final int? totalToPay;

  /// Le code de remise : visible de l'expéditeur et du destinataire.
  final String? recipientCode;

  /// sender, recipient, owner.
  final String? role;
  final List<TindaEvent> events;
  final TindaSettlement? settlement;
  final String? refusalReason;
  final int? rating;
  final int? ownerRating;

  bool get isTraveler => code.startsWith('TNK');

  factory TindaBooking.fromJson(Map<String, dynamic> j) => TindaBooking(
    id: j['id'] as int,
    code: j['code'] as String,
    status: j['status'] as String,
    senderId: j['sender_id'] as int? ?? 0,
    senderName: j['sender_name'] as String? ?? '',
    recipientName: j['recipient_name'] as String? ?? '',
    content: j['content'] as String? ?? '',
    declaredValue: j['declared_value'] as int? ?? 0,
    currency: j['currency'] as String? ?? 'EUR',
    escrowStatus: j['escrow_status'] as String? ?? 'NONE',
    customsStatus: j['customs_status'] as String? ?? 'NONE',
    offer: j['offer'] == null
        ? null
        : TindaOffer.fromJson(j['offer'] as Map<String, dynamic>),
    estimatedWeightKg: _d(j['estimated_weight_kg']),
    weightKg: _d(j['weight_kg']),
    volumetricWeightKg: _d(j['volumetric_weight_kg']),
    volumeM3: _d(j['volume_m3']),
    goodsForSale: j['goods_for_sale'] as bool? ?? false,
    customsProvision: j['customs_provision'] as int? ?? 0,
    arrivalOption: j['arrival_option'] as String? ?? 'AGENCY',
    photoMediaId: j['photo_media_id'] as int?,
    weighedAt: j['weighed_at'] == null
        ? null
        : DateTime.parse(j['weighed_at'] as String),
    amount: j['amount'] as int?,
    totalToPay: j['total_to_pay'] as int?,
    recipientCode: j['recipient_code'] as String?,
    role: j['role'] as String?,
    events: [
      for (final e in (j['events'] as List? ?? const []))
        TindaEvent.fromJson(e as Map<String, dynamic>),
    ],
    settlement: j['settlement'] == null
        ? null
        : TindaSettlement.fromJson(j['settlement'] as Map<String, dynamic>),
    refusalReason: j['refusal_reason'] as String?,
    rating: j['rating'] as int?,
    ownerRating: j['owner_rating'] as int?,
  );
}
