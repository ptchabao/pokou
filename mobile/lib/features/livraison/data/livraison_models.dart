/// Honam Livraison (lot 2) : colis entre deux personnes, achats Assimé
/// livrés, courses colis et achats des coursiers Win Pokou.
///
/// Les montants arrivent du serveur dans la devise du payeur (`currency` :
/// XOF ou EUR) ; ils ne se recalculent jamais ici.
library;

double _num(Object? v) => (v as num?)?.toDouble() ?? 0;
int _int(Object? v) => (v as num?)?.toInt() ?? 0;
DateTime? _date(Object? v) =>
    v is String ? DateTime.tryParse(v.endsWith('Z') ? v : '${v}Z') : null;

/// Ce que le service propose dans le pays de la personne.
class LivraisonConfig {
  const LivraisonConfig({
    required this.country,
    required this.currency,
    required this.tiers,
    required this.largeFee,
    required this.serviceFee,
    required this.maxKm,
    required this.forbidden,
  });

  final String country;
  final String currency;
  final List<({int toKm, double price})> tiers;
  final double largeFee;
  final double serviceFee;
  final double maxKm;
  final List<String> forbidden;

  factory LivraisonConfig.fromJson(Map<String, dynamic> json) =>
      LivraisonConfig(
        country: json['country'] as String? ?? 'TG',
        currency: json['currency'] as String? ?? 'XOF',
        tiers: [
          for (final t in (json['tiers'] as List? ?? const []))
            (toKm: _int((t as Map)['to_km']), price: _num(t['price'])),
        ],
        largeFee: _num(json['large_fee']),
        serviceFee: _num(json['service_fee']),
        maxKm: _num(json['max_km']),
        forbidden: [
          for (final f in (json['forbidden'] as List? ?? const [])) f as String,
        ],
      );
}

class LivraisonCourier {
  const LivraisonCourier({
    required this.userId,
    this.name,
    this.transport,
    this.verified = false,
  });

  final int userId;
  final String? name;
  final String? transport;
  final bool verified;

  factory LivraisonCourier.fromJson(Map<String, dynamic> json) =>
      LivraisonCourier(
        userId: _int(json['user_id']),
        name: json['name'] as String?,
        transport: json['transport'] as String?,
        verified: json['verified'] as bool? ?? false,
      );
}

/// Un envoi, tel que la personne qui le regarde a le droit de le voir.
class Shipment {
  const Shipment({
    required this.id,
    required this.kind,
    required this.status,
    required this.roles,
    required this.currency,
    this.iPay = false,
    this.senderName,
    this.recipientName,
    this.recipientOnPokou = false,
    this.recipientConfirmed = false,
    this.sellerName,
    this.productTitle,
    this.threadId,
    this.pickupAddress = '',
    this.pickupLandmark,
    this.dropoffAddress,
    this.dropoffLandmark,
    this.size = 'SMALL',
    this.content = '',
    this.distanceKm,
    this.tierFrom,
    this.tierTo,
    this.credits = 1,
    this.itemPrice = 0,
    this.coursePrice = 0,
    this.largeFee = 0,
    this.serviceFee = 0,
    this.total = 0,
    this.escrowStatus = 'NONE',
    this.courier,
    this.etaMinutes,
    this.noCourier = false,
    this.itemReady = false,
    this.rating,
    this.deliveryCode,
    this.pickupCode,
    this.sellerReceives,
    this.commission,
    this.paymentFee,
    this.courierReceives,
    this.courierEarns,
    this.pickupLat,
    this.pickupLng,
    this.dropoffLat,
    this.dropoffLng,
    this.absentStartedAt,
    this.absentCalls = 0,
    this.absentCanDeclare = false,
    this.recipientUserId,
    this.sellerUserId,
    this.senderUserId,
    this.courierLat,
    this.courierLng,
    this.refusalReason,
    this.pickedUpAt,
    this.deliveredAt,
  });

  final int id;

  /// COLIS | ASSIME (GROCERY plus tard).
  final String kind;
  final String status;
  final Set<String> roles;
  final String currency;
  final bool iPay;
  final String? senderName;
  final String? recipientName;
  final bool recipientOnPokou;
  final bool recipientConfirmed;
  final String? sellerName;
  final String? productTitle;
  final int? threadId;
  final String pickupAddress;
  final String? pickupLandmark;
  final String? dropoffAddress;
  final String? dropoffLandmark;
  final String size;
  final String content;
  final double? distanceKm;
  final int? tierFrom;
  final int? tierTo;
  final int credits;
  final double itemPrice;
  final double coursePrice;
  final double largeFee;
  final double serviceFee;
  final double total;
  final String escrowStatus;
  final LivraisonCourier? courier;
  final int? etaMinutes;
  final bool noCourier;
  final bool itemReady;
  final int? rating;
  final String? deliveryCode;
  final String? pickupCode;
  final double? sellerReceives;
  final double? commission;
  final double? paymentFee;
  final double? courierReceives;
  final int? courierEarns;
  final double? pickupLat;
  final double? pickupLng;
  final double? dropoffLat;
  final double? dropoffLng;
  final DateTime? absentStartedAt;
  final int absentCalls;
  final bool absentCanDeclare;
  final int? recipientUserId;
  final int? sellerUserId;
  final int? senderUserId;

  /// La position du coursier pendant la course (suivi côté client), telle
  /// que son téléphone l'envoie ; null avant et après.
  final double? courierLat;
  final double? courierLng;
  final String? refusalReason;
  final DateTime? pickedUpAt;
  final DateTime? deliveredAt;

  bool get isAssime => kind == 'ASSIME';
  bool get isRecipient => roles.contains('recipient');
  bool get isSeller => roles.contains('seller');
  bool get isSender => roles.contains('sender');
  bool get isCourier => roles.contains('courier');

  bool get isFinished => const {
    'DELIVERED',
    'CANCELLED',
    'REFUSED_PICKUP',
    'REFUSED_DELIVERY',
    'RETURNED',
  }.contains(status);

  /// Étapes du suivi (LIV-1, LIV-7) : Payé, Retiré, En route, Livré.
  int get step => switch (status) {
    'SEARCHING' || 'ASSIGNED' => 1,
    'PICKED_UP' => 3,
    'DELIVERED' => 4,
    _ => 0,
  };

  factory Shipment.fromJson(Map<String, dynamic> json) {
    final tier = json['tier'] as Map?;
    return Shipment(
      id: _int(json['id']),
      kind: json['kind'] as String? ?? 'COLIS',
      status: json['status'] as String? ?? 'AWAITING_PAYMENT',
      roles: {
        for (final r in (json['roles'] as List? ?? const [])) r as String,
      },
      currency: json['currency'] as String? ?? 'XOF',
      iPay: json['i_pay'] as bool? ?? false,
      senderName: json['sender_name'] as String?,
      recipientName: json['recipient_name'] as String?,
      recipientOnPokou: json['recipient_on_pokou'] as bool? ?? false,
      recipientConfirmed: json['recipient_confirmed'] as bool? ?? false,
      sellerName: json['seller_name'] as String?,
      productTitle: json['product_title'] as String?,
      threadId: json['thread_id'] as int?,
      pickupAddress: json['pickup_address'] as String? ?? '',
      pickupLandmark: json['pickup_landmark'] as String?,
      dropoffAddress: json['dropoff_address'] as String?,
      dropoffLandmark: json['dropoff_landmark'] as String?,
      size: json['size'] as String? ?? 'SMALL',
      content: json['content'] as String? ?? '',
      distanceKm: (json['distance_km'] as num?)?.toDouble(),
      tierFrom: tier == null ? null : _int(tier['from_km']),
      tierTo: tier == null ? null : _int(tier['to_km']),
      credits: _int(json['credits'] ?? 1),
      itemPrice: _num(json['item_price']),
      coursePrice: _num(json['course_price']),
      largeFee: _num(json['large_fee']),
      serviceFee: _num(json['service_fee']),
      total: _num(json['total']),
      escrowStatus: json['escrow_status'] as String? ?? 'NONE',
      courier: json['courier'] is Map
          ? LivraisonCourier.fromJson(
              (json['courier'] as Map).cast<String, dynamic>(),
            )
          : null,
      etaMinutes: json['eta_minutes'] as int?,
      noCourier: json['no_courier'] as bool? ?? false,
      itemReady: json['item_ready'] as bool? ?? false,
      rating: json['rating'] as int?,
      deliveryCode: json['delivery_code'] as String?,
      pickupCode: json['pickup_code'] as String?,
      sellerReceives: (json['seller_receives'] as num?)?.toDouble(),
      commission: (json['commission'] as num?)?.toDouble(),
      paymentFee: (json['payment_fee'] as num?)?.toDouble(),
      courierReceives: (json['courier_receives'] as num?)?.toDouble(),
      courierEarns: json['courier_earns'] as int?,
      pickupLat: (json['pickup_latitude'] as num?)?.toDouble(),
      pickupLng: (json['pickup_longitude'] as num?)?.toDouble(),
      dropoffLat: (json['dropoff_latitude'] as num?)?.toDouble(),
      dropoffLng: (json['dropoff_longitude'] as num?)?.toDouble(),
      courierLat: ((json['courier_position'] as Map?)?['latitude'] as num?)
          ?.toDouble(),
      courierLng: ((json['courier_position'] as Map?)?['longitude'] as num?)
          ?.toDouble(),
      absentStartedAt: _date(json['absent_started_at']),
      absentCalls: _int(json['absent_calls']),
      absentCanDeclare: json['absent_can_declare'] as bool? ?? false,
      recipientUserId: json['recipient_user_id'] as int?,
      sellerUserId: json['seller_user_id'] as int?,
      senderUserId: json['sender_user_id'] as int?,
      refusalReason: json['refusal_reason'] as String?,
      pickedUpAt: _date(json['picked_up_at']),
      deliveredAt: _date(json['delivered_at']),
    );
  }
}

/// Une course colis ou achat proposée au coursier (LIV-16).
class LivraisonOffer {
  const LivraisonOffer({
    required this.id,
    required this.kind,
    required this.size,
    required this.earns,
    required this.credits,
    this.tierFrom = 0,
    this.tierTo = 5,
    this.distanceKm,
    this.toPickupKm,
    this.pickupName,
    this.pickupArea,
    this.dropoffName,
    this.dropoffArea,
    this.payerName,
    this.secondsLeft = 30,
  });

  final int id;
  final String kind;
  final String size;
  final int earns;
  final int credits;
  final int tierFrom;
  final int tierTo;
  final double? distanceKm;
  final double? toPickupKm;
  final String? pickupName;
  final String? pickupArea;
  final String? dropoffName;
  final String? dropoffArea;
  final String? payerName;
  final int secondsLeft;

  factory LivraisonOffer.fromJson(Map<String, dynamic> json) {
    final tier = (json['tier'] as Map?) ?? const {};
    return LivraisonOffer(
      id: _int(json['id']),
      kind: json['kind'] as String? ?? 'COLIS',
      size: json['size'] as String? ?? 'SMALL',
      earns: _int(json['earns']),
      credits: _int(json['credits'] ?? 1),
      tierFrom: _int(tier['from_km']),
      tierTo: _int(tier['to_km'] ?? 5),
      distanceKm: (json['distance_km'] as num?)?.toDouble(),
      toPickupKm: (json['to_pickup_km'] as num?)?.toDouble(),
      pickupName: json['pickup_name'] as String?,
      pickupArea: json['pickup_area'] as String?,
      dropoffName: json['dropoff_name'] as String?,
      dropoffArea: json['dropoff_area'] as String?,
      payerName: json['payer_name'] as String?,
      secondsLeft: _int(json['seconds_left'] ?? 30),
    );
  }
}

class LivraisonCourierRides {
  const LivraisonCourierRides({
    required this.available,
    required this.mine,
    required this.types,
    required this.monthTotal,
    required this.colisRides,
    required this.assimeRides,
  });

  final List<LivraisonOffer> available;
  final List<Shipment> mine;
  final Set<String> types;
  final int monthTotal;
  final int colisRides;
  final int assimeRides;

  factory LivraisonCourierRides.fromJson(Map<String, dynamic> json) {
    final earnings = (json['earnings'] as Map?) ?? const {};
    return LivraisonCourierRides(
      available: [
        for (final o in (json['available'] as List? ?? const []))
          LivraisonOffer.fromJson((o as Map).cast<String, dynamic>()),
      ],
      mine: [
        for (final s in (json['mine'] as List? ?? const []))
          Shipment.fromJson((s as Map).cast<String, dynamic>()),
      ],
      types: {
        for (final t in (json['types'] as List? ?? const [])) t as String,
      },
      monthTotal: _int(earnings['total']),
      colisRides: _int((earnings['colis'] as Map?)?['rides']),
      assimeRides: _int((earnings['assime'] as Map?)?['rides']),
    );
  }
}

/// Ce que le fil Assimé montre de Honam Livraison.
class AssimeDeliveryState {
  const AssimeDeliveryState({
    this.agreedPrice,
    this.deliveryAllowed = false,
    this.shipment,
  });

  final int? agreedPrice;
  final bool deliveryAllowed;
  final Shipment? shipment;

  factory AssimeDeliveryState.fromJson(Map<String, dynamic> json) =>
      AssimeDeliveryState(
        agreedPrice: json['agreed_price'] as int?,
        deliveryAllowed: json['delivery_allowed'] as bool? ?? false,
        shipment: json['shipment'] is Map
            ? Shipment.fromJson(
                (json['shipment'] as Map).cast<String, dynamic>(),
              )
            : null,
      );
}
