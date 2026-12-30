import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_client.dart';
import '../../../core/api/api_exceptions.dart';
import '../../../core/providers.dart';
import '../../../core/time/server_time.dart';

/// Les dates du serveur sont en UTC (sans fuseau) : relues en heure locale.
DateTime? _date(Object? raw) => tryParseServerTime(raw);

int? _intOrNull(Object? raw) => raw is num ? raw.toInt() : null;

class GroceryStore {
  const GroceryStore({
    required this.id,
    required this.name,
    required this.city,
    this.description,
    this.area,
    this.address,
    this.responseMinutes,
  });

  final int id;
  final String name;
  final String city;
  final String? description;
  final String? area;
  final String? address;
  final int? responseMinutes;

  factory GroceryStore.fromJson(Map<String, dynamic> json) => GroceryStore(
    id: json['id'] as int,
    name: json['name'] as String? ?? '',
    city: json['city'] as String? ?? '',
    description: json['description'] as String?,
    area: json['area'] as String?,
    address: json['address'] as String?,
    responseMinutes: _intOrNull(json['response_minutes']),
  );
}

/// Un article de la réponse du magasin : OK, EQUIVALENT ou MISSING.
class GroceryItem {
  const GroceryItem({
    required this.name,
    required this.price,
    this.detail,
    this.status = 'OK',
  });

  final String name;
  final String? detail;
  final int price;
  final String status;

  factory GroceryItem.fromJson(Map<String, dynamic> json) => GroceryItem(
    name: json['name'] as String? ?? '',
    detail: json['detail'] as String?,
    price: _intOrNull(json['price']) ?? 0,
    status: json['status'] as String? ?? 'OK',
  );

  Map<String, dynamic> toJson() => {
    'name': name,
    if (detail != null && detail!.isNotEmpty) 'detail': detail,
    'price': price,
    'status': status,
  };
}

class GroceryOrder {
  const GroceryOrder({
    required this.id,
    required this.reference,
    required this.status,
    required this.deliveryAddress,
    this.store,
    this.listText,
    this.recipientName,
    this.slotLabel,
    this.items = const [],
    this.answeredAt,
    this.answerExpiresAt,
    this.groceriesTotal,
    this.weightKg,
    this.deliveryPrice,
    this.heavySupplement,
    this.serviceFee,
    this.total,
    this.rideCredits = 1,
    this.vehicle = 'ANY',
    this.deliveryCode,
    this.courierName,
    this.courierTransport,
    this.clientName,
    this.courierAmount,
    this.distanceKm,
    this.storeAddress,
    this.deliveredAt,
    this.escrow,
    this.failureReason,
    this.hasPhoto = false,
    this.hasVoice = false,
    this.acceptEquivalents = true,
    this.deliveryLat,
    this.deliveryLng,
    this.contactUserId,
    this.storeLat,
    this.storeLng,
  });

  final bool acceptEquivalents;

  /// Pour le coursier, pendant SA course seulement : le point de remise et
  /// le compte à joindre par l'appel relayé de Pokou (jamais un numéro).
  final double? deliveryLat;
  final double? deliveryLng;
  final int? contactUserId;
  final double? storeLat;
  final double? storeLng;

  final int id;
  final String reference;
  final String status;
  final GroceryStore? store;
  final String? listText;
  final String? recipientName;
  final String deliveryAddress;
  final String? slotLabel;
  final List<GroceryItem> items;
  final DateTime? answeredAt;
  final DateTime? answerExpiresAt;
  final int? groceriesTotal;
  final double? weightKg;
  final int? deliveryPrice;
  final int? heavySupplement;
  final int? serviceFee;
  final int? total;
  final int rideCredits;
  final String vehicle;
  final String? deliveryCode;
  final String? courierName;
  final String? courierTransport;
  final String? clientName;
  final int? courierAmount;
  final double? distanceKm;
  final String? storeAddress;
  final DateTime? deliveredAt;
  final String? escrow;
  final String? failureReason;
  final bool hasPhoto;
  final bool hasVoice;

  factory GroceryOrder.fromJson(Map<String, dynamic> json) => GroceryOrder(
    id: json['id'] as int,
    reference: json['reference'] as String? ?? '',
    status: json['status'] as String? ?? 'SENT',
    store: json['store'] is Map
        ? GroceryStore.fromJson((json['store'] as Map).cast<String, dynamic>())
        : null,
    listText: json['list_text'] as String?,
    recipientName: json['recipient_name'] as String?,
    deliveryAddress: json['delivery_address'] as String? ?? '',
    slotLabel: json['slot_label'] as String?,
    items: [
      for (final i in (json['answer_items'] as List? ?? const []))
        GroceryItem.fromJson((i as Map).cast<String, dynamic>()),
    ],
    answeredAt: _date(json['answered_at']),
    answerExpiresAt: _date(json['answer_expires_at']),
    groceriesTotal: _intOrNull(json['groceries_total']),
    weightKg: (json['weight_kg'] as num?)?.toDouble(),
    deliveryPrice: _intOrNull(json['delivery_price']),
    heavySupplement: _intOrNull(json['heavy_supplement']),
    serviceFee: _intOrNull(json['service_fee']),
    total: _intOrNull(json['total']),
    rideCredits: _intOrNull(json['ride_credits']) ?? 1,
    vehicle: json['vehicle'] as String? ?? 'ANY',
    deliveryCode: json['delivery_code'] as String?,
    courierName: json['courier_name'] as String?,
    courierTransport: json['courier_transport'] as String?,
    clientName: json['client_name'] as String?,
    courierAmount: _intOrNull(json['courier_amount']),
    distanceKm: (json['distance_km'] as num?)?.toDouble(),
    storeAddress: json['store_address'] as String?,
    deliveredAt: _date(json['delivered_at']),
    escrow: json['escrow'] as String?,
    failureReason: json['failure_reason'] as String?,
    hasPhoto: json['list_photo_media_id'] != null,
    hasVoice: json['list_voice_media_id'] != null,
    acceptEquivalents: json['accept_equivalents'] != false,
    deliveryLat: (json['delivery_latitude'] as num?)?.toDouble(),
    deliveryLng: (json['delivery_longitude'] as num?)?.toDouble(),
    contactUserId: _intOrNull(json['contact_user_id']),
    storeLat: (json['store_latitude'] as num?)?.toDouble(),
    storeLng: (json['store_longitude'] as num?)?.toDouble(),
  );
}

/// Le relevé d'une journée du magasin (GRO-9).
class GroceryStatement {
  const GroceryStatement({
    required this.day,
    required this.ordersCount,
    required this.salesTotal,
    required this.pokouFees,
    required this.paymentFees,
    required this.net,
    required this.paid,
    required this.orders,
  });

  final String day;
  final int ordersCount;
  final int salesTotal;
  final int pokouFees;
  final int paymentFees;
  final int net;
  final bool paid;
  final List<
    ({String reference, String? recipient, int amount, DateTime? deliveredAt})
  >
  orders;

  factory GroceryStatement.fromJson(Map<String, dynamic> json) =>
      GroceryStatement(
        day: json['day'] as String? ?? '',
        ordersCount: _intOrNull(json['orders_count']) ?? 0,
        salesTotal: _intOrNull(json['sales_total']) ?? 0,
        pokouFees: _intOrNull(json['pokou_fees']) ?? 0,
        paymentFees: _intOrNull(json['payment_fees']) ?? 0,
        net: _intOrNull(json['net']) ?? 0,
        paid: json['paid'] == true,
        orders: [
          for (final o in (json['orders'] as List? ?? const []))
            (
              reference: (o as Map)['reference'] as String? ?? '',
              recipient: o['recipient_name'] as String?,
              amount: _intOrNull(o['amount']) ?? 0,
              deliveredAt: _date(o['delivered_at']),
            ),
        ],
      );
}

class GroceryRepository {
  GroceryRepository(this._api);

  final ApiClient _api;

  Future<({List<GroceryStore> stores, List<String> cities})> stores({
    String? city,
  }) async {
    final uri = Uri(path: '/grocery/stores', queryParameters: {'city': ?city});
    final json = await _api.get(uri.toString()) as Map<String, dynamic>;
    return (
      stores: [
        for (final s in json['items'] as List)
          GroceryStore.fromJson(s as Map<String, dynamic>),
      ],
      cities: [for (final c in (json['cities'] as List? ?? const [])) '$c'],
    );
  }

  Future<GroceryOrder> send(Map<String, dynamic> body) async =>
      GroceryOrder.fromJson(
        await _api.post('/grocery/orders', body: body) as Map<String, dynamic>,
      );

  Future<List<GroceryOrder>> myOrders() async {
    final json = await _api.get('/grocery/orders') as Map<String, dynamic>;
    return [
      for (final o in json['items'] as List)
        GroceryOrder.fromJson(o as Map<String, dynamic>),
    ];
  }

  Future<GroceryOrder> order(int id) async => GroceryOrder.fromJson(
    await _api.get('/grocery/orders/$id') as Map<String, dynamic>,
  );

  Future<void> decline(int id) =>
      _api.post('/grocery/orders/$id/decline', body: const {});

  Future<Map<String, dynamic>> pay(int id, String method) async =>
      await _api.post('/grocery/orders/$id/pay', body: {'method': method})
          as Map<String, dynamic>;

  // ── Magasin ──

  /// L'espace magasin, ou `null` (404 : pas ouvert par un commercial).
  Future<Map<String, dynamic>?> storeMe() async {
    try {
      return await _api.get('/grocery/store/me') as Map<String, dynamic>;
    } on ApiException catch (e) {
      if (e.statusCode == 404) return null;
      rethrow;
    }
  }

  Future<
    ({
      List<GroceryOrder> fresh,
      List<GroceryOrder> toDeliver,
      List<GroceryOrder> delivered,
    })
  >
  storeOrders() async {
    final json =
        await _api.get('/grocery/store/orders') as Map<String, dynamic>;
    List<GroceryOrder> list(String key) => [
      for (final o in json[key] as List)
        GroceryOrder.fromJson(o as Map<String, dynamic>),
    ];
    return (
      fresh: list('new'),
      toDeliver: list('to_deliver'),
      delivered: list('delivered'),
    );
  }

  Future<void> answer(
    int id,
    List<GroceryItem> items,
    double weightKg,
    String? note,
  ) => _api.post(
    '/grocery/store/orders/$id/answer',
    body: {
      'items': [for (final i in items) i.toJson()],
      'weight_kg': weightKg,
      if (note != null && note.isNotEmpty) 'note': note,
    },
  );

  Future<void> ready(int id) =>
      _api.post('/grocery/store/orders/$id/ready', body: const {});

  Future<({GroceryStatement today, String? account})> payouts() async {
    final json =
        await _api.get('/grocery/store/payouts') as Map<String, dynamic>;
    return (
      today: GroceryStatement.fromJson(json['today'] as Map<String, dynamic>),
      account: json['payout_account'] as String?,
    );
  }

  // ── Coursier ──

  Future<({List<GroceryOrder> available, List<GroceryOrder> mine})>
  rides() async {
    final json =
        await _api.get('/grocery/courier/rides') as Map<String, dynamic>;
    List<GroceryOrder> list(String key) => [
      for (final o in json[key] as List)
        GroceryOrder.fromJson(o as Map<String, dynamic>),
    ];
    return (available: list('available'), mine: list('mine'));
  }

  Future<void> ride(int id, String action, {Map<String, dynamic>? body}) =>
      _api.post('/grocery/courier/rides/$id/$action', body: body ?? const {});
}

final groceryRepositoryProvider = Provider<GroceryRepository>(
  (ref) => GroceryRepository(ref.watch(apiClientProvider)),
);

final groceryOrderProvider = FutureProvider.autoDispose
    .family<GroceryOrder, int>(
      (ref, id) => ref.watch(groceryRepositoryProvider).order(id),
    );

final groceryMyOrdersProvider = FutureProvider.autoDispose<List<GroceryOrder>>(
  (ref) => ref.watch(groceryRepositoryProvider).myOrders(),
);

/// L'espace magasin du compte, ou `null` : l'entrée de Plus ne s'affiche
/// que s'il existe.
final groceryStoreMeProvider =
    FutureProvider.autoDispose<Map<String, dynamic>?>(
      (ref) => ref.watch(groceryRepositoryProvider).storeMe(),
    );

final groceryStoreOrdersProvider = FutureProvider.autoDispose(
  (ref) => ref.watch(groceryRepositoryProvider).storeOrders(),
);

final groceryRidesProvider = FutureProvider.autoDispose(
  (ref) => ref.watch(groceryRepositoryProvider).rides(),
);
