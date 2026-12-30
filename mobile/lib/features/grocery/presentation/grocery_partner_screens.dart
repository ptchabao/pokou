import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:latlong2/latlong.dart';

import '../../../core/country/country_config.dart';
import '../../../core/maps/courier_ride_map.dart';
import '../../../core/maps/maps_models.dart';
import '../../../core/theme/app_colors.dart';
import '../../../l10n/app_localizations.dart';
import '../../djembe/presentation/djembe_ui.dart';
import '../../honam/presentation/honam_tracking.dart' show honamRelayedCall;
import '../../honam/presentation/honam_ui.dart';
import '../../modules/shared/module_ui.dart';
import '../../officine/presentation/officine_ui.dart';
import '../data/grocery_repository.dart';

/// Grocery · 6. Côté magasin : listes et livraisons (GRO-6). Espace ouvert
/// par un commercial ; le magasin n'a rien à payer.
class GroceryStoreScreen extends ConsumerWidget {
  const GroceryStoreScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = L.of(context);
    final me = ref.watch(groceryStoreMeProvider).valueOrNull;
    final async = ref.watch(groceryStoreOrdersProvider);
    final data = async.valueOrNull;
    Future<void> refresh() async {
      ref.invalidate(groceryStoreOrdersProvider);
      ref.invalidate(groceryStoreMeProvider);
    }

    final today = me?['today'] as Map<String, dynamic>?;
    return OfficinePage(
      title: me?['name'] as String? ?? l.groceryTitle,
      subtitle: l.groceryStoreSpace,
      onRefresh: refresh,
      children: [
        ModuleCallout(tone: CalloutTone.green, text: l.groceryStoreOpened),
        if (data == null)
          async.hasError
              ? ModuleEmptyState(
                  icon: Icons.cloud_off,
                  title: l.honamFailed,
                  message: officineError(l, async.error!),
                )
              : const Padding(
                  padding: EdgeInsets.all(40),
                  child: Center(child: CircularProgressIndicator()),
                )
        else ...[
          ModuleSectionTitle(l.groceryNewLists),
          if (data.fresh.isEmpty)
            Text(
              l.groceryNothingNew,
              style: TextStyle(color: AppColors.textMuted),
            ),
          for (final order in data.fresh) _NewListCard(order: order),
          ModuleSectionTitle(l.groceryToDeliver),
          if (data.toDeliver.isEmpty && data.delivered.isEmpty)
            Text(
              l.groceryNothingNew,
              style: TextStyle(color: AppColors.textMuted),
            ),
          for (final order in data.toDeliver) _DeliveryRow(order: order),
          for (final order in data.delivered) _DeliveryRow(order: order),
        ],
        ModuleSectionTitle(l.groceryPayouts),
        ModuleCard(
          onTap: () => Navigator.of(context).push(
            MaterialPageRoute(builder: (_) => const GroceryPayoutsScreen()),
          ),
          child: Row(
            children: [
              HonamThumb(size: 40, child: const Icon(Icons.payments_outlined)),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l.groceryTonightPayout,
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                    Text(
                      '${formatMoney(today?['net'] as int? ?? 0)} · ${l.groceryOrdersDelivered(today?['orders_count'] as int? ?? 0)}',
                      style: TextStyle(
                        fontSize: 12,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right),
            ],
          ),
        ),
        const SizedBox(height: 10),
        ModuleCallout(tone: CalloutTone.beige, text: l.groceryNothingToPay),
      ],
    );
  }
}

class _NewListCard extends StatelessWidget {
  const _NewListCard({required this.order});

  final GroceryOrder order;

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: ModuleCard(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  backgroundColor: AppColors.terracottaTint,
                  child: Text(
                    officineInitials(order.clientName),
                    style: TextStyle(color: AppColors.accentPrimary),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${order.clientName ?? order.reference} · ${order.reference}',
                        style: const TextStyle(fontWeight: FontWeight.w700),
                      ),
                      Text(
                        [
                          l.groceryFor(order.recipientName ?? ''),
                          order.deliveryAddress,
                          ?order.slotLabel,
                        ].join(' · '),
                        style: TextStyle(
                          fontSize: 12,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
                OfficineTag(
                  order.status == 'ANSWERED'
                      ? l.groceryStepAnswer
                      : l.groceryTagNew,
                  tone: order.status == 'ANSWERED'
                      ? OfficineTone.neutral
                      : OfficineTone.warning,
                ),
              ],
            ),
            if (order.listText != null) ...[
              const SizedBox(height: 8),
              Text(order.listText!, style: const TextStyle(fontSize: 13)),
            ],
            if (order.hasPhoto || order.hasVoice) ...[
              const SizedBox(height: 4),
              Text(
                [
                  if (order.hasPhoto) l.groceryPhoto,
                  if (order.hasVoice) l.groceryVoice,
                ].join(' · '),
                style: TextStyle(fontSize: 12, color: AppColors.accentPrimary),
              ),
            ],
            const SizedBox(height: 10),
            HonamPrimaryButton(
              label: l.groceryAnswerWithAmount,
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => GroceryAnswerScreen(order: order),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DeliveryRow extends ConsumerWidget {
  const _DeliveryRow({required this.order});

  final GroceryOrder order;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = L.of(context);
    final (String tag, OfficineTone tone) = switch (order.status) {
      'PAID' => (l.groceryStepPaid, OfficineTone.warning),
      'READY' => (l.groceryStepReady, OfficineTone.neutral),
      'IN_DELIVERY' => (l.groceryCourierComing, OfficineTone.warning),
      _ => (l.groceryStepDelivered, OfficineTone.success),
    };
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: HonamThumb(
        size: 40,
        child: Icon(
          order.status == 'DELIVERED'
              ? Icons.check
              : Icons.inventory_2_outlined,
        ),
      ),
      title: Text('${order.reference} · ${order.recipientName ?? ''}'),
      subtitle: Text(
        order.status == 'DELIVERED' && order.deliveredAt != null
            ? l.groceryDeliveredAt(djembeTime(context, order.deliveredAt!))
            : [?order.courierName, ?order.slotLabel].join(' · '),
      ),
      trailing: order.status == 'PAID'
          ? FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.feedbackSuccess,
              ),
              onPressed: () async {
                await ref.read(groceryRepositoryProvider).ready(order.id);
                HapticFeedback.lightImpact();
                ref.invalidate(groceryStoreOrdersProvider);
              },
              child: Text(l.groceryMarkReady),
            )
          : OfficineTag(tag, tone: tone),
    );
  }
}

/// « Répondre avec le montant » (GRO-3) : prix, équivalents, produits plus
/// en rayon, poids du panier. Pokou ajoute la course, le supplément et les
/// frais de service ; la réponse vaut 1 h.
class GroceryAnswerScreen extends ConsumerStatefulWidget {
  const GroceryAnswerScreen({super.key, required this.order});

  final GroceryOrder order;

  @override
  ConsumerState<GroceryAnswerScreen> createState() =>
      _GroceryAnswerScreenState();
}

class _ItemDraft {
  _ItemDraft([String name = '']) : name = TextEditingController(text: name);

  final TextEditingController name;
  final detail = TextEditingController();
  final price = TextEditingController();
  String status = 'OK';

  void dispose() {
    name.dispose();
    detail.dispose();
    price.dispose();
  }
}

class _GroceryAnswerScreenState extends ConsumerState<GroceryAnswerScreen> {
  late final List<_ItemDraft> _items = [
    for (final line in (widget.order.listText ?? '').split('\n'))
      if (line.trim().isNotEmpty) _ItemDraft(line.trim()),
  ];
  final _weight = TextEditingController();
  final _note = TextEditingController();
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    if (_items.isEmpty) _items.add(_ItemDraft());
  }

  @override
  void dispose() {
    for (final i in _items) {
      i.dispose();
    }
    _weight.dispose();
    _note.dispose();
    super.dispose();
  }

  int get _total => _items
      .where((i) => i.status != 'MISSING')
      .fold(0, (sum, i) => sum + (int.tryParse(i.price.text) ?? 0));

  Future<void> _send() async {
    final l = L.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final navigator = Navigator.of(context);
    final weight = double.tryParse(_weight.text.replaceAll(',', '.'));
    final items = [
      for (final i in _items)
        if (i.name.text.trim().isNotEmpty)
          GroceryItem(
            name: i.name.text.trim(),
            detail: i.detail.text.trim(),
            price: i.status == 'MISSING' ? 0 : int.tryParse(i.price.text) ?? 0,
            status: i.status,
          ),
    ];
    if (weight == null || weight <= 0 || items.isEmpty || _total <= 0) {
      messenger.showSnackBar(
        SnackBar(content: Text(l.groceryAnswerIncomplete)),
      );
      return;
    }
    setState(() => _busy = true);
    try {
      await ref
          .read(groceryRepositoryProvider)
          .answer(widget.order.id, items, weight, _note.text.trim());
      HapticFeedback.lightImpact();
      ref.invalidate(groceryStoreOrdersProvider);
      navigator.pop();
    } catch (e) {
      messenger.showSnackBar(SnackBar(content: Text(officineError(l, e))));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    InputDecoration deco(String label) => InputDecoration(
      labelText: label,
      isDense: true,
      border: const OutlineInputBorder(),
    );
    return OfficinePage(
      title: l.groceryAnswerWithAmount,
      subtitle: '${widget.order.reference} · ${widget.order.clientName ?? ''}',
      primary: HonamPrimaryButton(
        label: '${l.grocerySendAnswer} · ${formatMoney(_total)}',
        busy: _busy,
        onPressed: _busy ? null : _send,
      ),
      children: [
        if (widget.order.listText != null)
          ModuleCallout(tone: CalloutTone.beige, text: widget.order.listText!),
        for (final item in _items)
          Padding(
            padding: const EdgeInsets.only(top: 12),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      flex: 3,
                      child: TextField(
                        controller: item.name,
                        decoration: deco(l.groceryItemName),
                      ),
                    ),
                    const SizedBox(width: 6),
                    Expanded(
                      flex: 2,
                      child: TextField(
                        controller: item.detail,
                        decoration: deco(l.groceryItemDetail),
                      ),
                    ),
                    const SizedBox(width: 6),
                    Expanded(
                      flex: 2,
                      child: TextField(
                        controller: item.price,
                        enabled: item.status != 'MISSING',
                        keyboardType: TextInputType.number,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                        ],
                        decoration: deco(l.groceryItemPrice),
                        onChanged: (_) => setState(() {}),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                SegmentedButton<String>(
                  showSelectedIcon: false,
                  segments: [
                    ButtonSegment(value: 'OK', label: Text(l.groceryItemOk)),
                    if (widget.order.acceptEquivalents)
                      ButtonSegment(
                        value: 'EQUIVALENT',
                        label: Text(l.groceryEquivalentTag),
                      ),
                    ButtonSegment(
                      value: 'MISSING',
                      label: Text(l.groceryMissingTag),
                    ),
                  ],
                  selected: {item.status},
                  onSelectionChanged: (s) =>
                      setState(() => item.status = s.first),
                ),
              ],
            ),
          ),
        TextButton.icon(
          onPressed: () => setState(() => _items.add(_ItemDraft())),
          icon: const Icon(Icons.add),
          label: Text(l.groceryAddItem),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: _weight,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          decoration: deco(l.groceryWeight),
        ),
        const SizedBox(height: 10),
        TextField(controller: _note, decoration: deco(l.groceryNote)),
        const SizedBox(height: 10),
        ModuleCallout(tone: CalloutTone.beige, text: l.groceryAnswerNote),
      ],
    );
  }
}

/// Grocery · 9. Côté magasin : un versement par jour (GRO-9, GRC-04).
class GroceryPayoutsScreen extends ConsumerStatefulWidget {
  const GroceryPayoutsScreen({super.key});

  @override
  ConsumerState<GroceryPayoutsScreen> createState() =>
      _GroceryPayoutsScreenState();
}

class _GroceryPayoutsScreenState extends ConsumerState<GroceryPayoutsScreen> {
  late final _future = ref.read(groceryRepositoryProvider).payouts();

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    return FutureBuilder(
      future: _future,
      builder: (context, snapshot) {
        final data = snapshot.data;
        return OfficinePage(
          title: l.groceryPayouts,
          subtitle: l.groceryStoreSpace,
          children: [
            if (data == null)
              snapshot.hasError
                  ? ModuleEmptyState(
                      icon: Icons.cloud_off,
                      title: l.honamFailed,
                      message: officineError(l, snapshot.error!),
                    )
                  : const Padding(
                      padding: EdgeInsets.all(40),
                      child: Center(child: CircularProgressIndicator()),
                    )
            else ...[
              ModuleCard(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l.groceryPaidTonight,
                      style: TextStyle(
                        fontSize: 12,
                        color: AppColors.textSecondary,
                      ),
                    ),
                    Text(
                      formatMoney(data.today.net),
                      style: const TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    if (data.account != null)
                      Text(
                        l.groceryOnAccount(data.account!),
                        style: TextStyle(
                          fontSize: 12,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    const Divider(height: 20),
                    DjembeAmountLine(
                      l.grocerySalesDelivered(data.today.ordersCount),
                      formatMoney(data.today.salesTotal),
                    ),
                    DjembeAmountLine(
                      l.groceryPokouFee(data.today.ordersCount),
                      formatMoney(data.today.pokouFees),
                      negative: true,
                    ),
                    DjembeAmountLine(
                      l.djembePaymentFees,
                      formatMoney(data.today.paymentFees),
                      negative: true,
                    ),
                    DjembeAmountLine(
                      l.groceryPaid,
                      formatMoney(data.today.net),
                      strong: true,
                    ),
                  ],
                ),
              ),
              ModuleSectionTitle(l.groceryDayOrders),
              for (final o in data.today.orders)
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: const CircleAvatar(
                    child: Icon(Icons.check, color: AppColors.feedbackSuccess),
                  ),
                  title: Text('${o.reference} · ${o.recipient ?? ''}'),
                  subtitle: o.deliveredAt == null
                      ? null
                      : Text(
                          l.groceryDeliveredAt(
                            djembeTime(context, o.deliveredAt!),
                          ),
                        ),
                  trailing: Text(
                    formatMoney(o.amount),
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                ),
              const SizedBox(height: 10),
              ModuleCallout(tone: CalloutTone.beige, text: l.groceryPayoutNote),
            ],
          ],
        );
      },
    );
  }
}

/// Grocery · 7. Côté coursier : une course Grocery (GRO-7, GRC-03). Ajoutée
/// au mode coursier Win Pokou existant (même profil, même pack, même code).
class GroceryCourierRidesScreen extends ConsumerStatefulWidget {
  const GroceryCourierRidesScreen({super.key});

  @override
  ConsumerState<GroceryCourierRidesScreen> createState() =>
      _GroceryCourierRidesScreenState();
}

class _GroceryCourierRidesScreenState
    extends ConsumerState<GroceryCourierRidesScreen> {
  bool _busy = false;

  Future<void> _act(int id, String action, {Map<String, dynamic>? body}) async {
    final l = L.of(context);
    final messenger = ScaffoldMessenger.of(context);
    setState(() => _busy = true);
    try {
      await ref.read(groceryRepositoryProvider).ride(id, action, body: body);
      HapticFeedback.lightImpact();
      ref.invalidate(groceryRidesProvider);
    } catch (e) {
      messenger.showSnackBar(SnackBar(content: Text(officineError(l, e))));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _deliver(GroceryOrder order) async {
    final l = L.of(context);
    final controller = TextEditingController();
    final code = await showDialog<String>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l.groceryEnterCode),
        content: TextField(
          controller: controller,
          autofocus: true,
          keyboardType: TextInputType.number,
          maxLength: 6,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        ),
        actions: [
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, controller.text),
            child: Text(l.groceryDeliver),
          ),
        ],
      ),
    );
    controller.dispose();
    if (code != null && code.length == 6) {
      await _act(order.id, 'deliver', body: {'code': code});
    }
  }

  Future<void> _fail(GroceryOrder order) async {
    final l = L.of(context);
    final controller = TextEditingController();
    final reason = await showDialog<String>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l.groceryFail),
        content: TextField(controller: controller, autofocus: true),
        actions: [
          FilledButton(
            onPressed: () =>
                Navigator.pop(dialogContext, controller.text.trim()),
            child: Text(l.djembeConfirm),
          ),
        ],
      ),
    );
    controller.dispose();
    if (reason != null && reason.length >= 3) {
      await _act(order.id, 'fail', body: {'reason': reason});
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final async = ref.watch(groceryRidesProvider);
    final data = async.valueOrNull;
    return OfficinePage(
      title: l.groceryRidesTitle,
      onRefresh: () async => ref.invalidate(groceryRidesProvider),
      children: [
        if (data == null)
          async.hasError
              ? ModuleEmptyState(
                  icon: Icons.cloud_off,
                  title: l.honamFailed,
                  message: officineError(l, async.error!),
                )
              : const Padding(
                  padding: EdgeInsets.all(40),
                  child: Center(child: CircularProgressIndicator()),
                )
        else ...[
          if (data.available.isEmpty && data.mine.isEmpty)
            ModuleEmptyState(
              icon: Icons.delivery_dining_outlined,
              title: l.groceryNoRides,
              message: l.groceryHeavyNote,
            ),
          for (final ride in data.available) ...[
            _RideOffer(
              order: ride,
              busy: _busy,
              onPass: () => _act(ride.id, 'decline'),
              onAccept: () => _act(ride.id, 'accept'),
            ),
            const SizedBox(height: 12),
          ],
          if (data.mine.isNotEmpty) ModuleSectionTitle(l.groceryMyRides),
          for (final ride in data.mine)
            ModuleCard(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${ride.reference} · ${formatMoney(ride.courierAmount ?? 0)}',
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                  Text(
                    l.groceryPickupAt(ride.store?.name ?? ''),
                    style: const TextStyle(fontSize: 13),
                  ),
                  Text(
                    l.groceryDeliverAt(
                      ride.recipientName ?? '',
                      ride.deliveryAddress,
                    ),
                    style: const TextStyle(fontSize: 13),
                  ),
                  const SizedBox(height: 8),
                  // La carte de la course (retrait puis remise, tracé,
                  // Itinéraire, appel relayé), pendant la course seulement.
                  if (ride.status == 'READY' ||
                      ride.status == 'IN_DELIVERY') ...[
                    CourierRideMapCard(
                      key: ValueKey(
                        'grocery-ride-map-${ride.id}-${ride.status}',
                      ),
                      ride: RideRef('grocery', ride.id),
                      height: 180,
                      fallbackDestination: ride.status == 'IN_DELIVERY'
                          ? (ride.deliveryLat == null
                                ? null
                                : LatLng(ride.deliveryLat!, ride.deliveryLng!))
                          : (ride.storeLat == null
                                ? null
                                : LatLng(ride.storeLat!, ride.storeLng!)),
                      onCall: ride.contactUserId == null
                          ? null
                          : () => honamRelayedCall(
                              context,
                              ref,
                              ride.contactUserId!,
                            ),
                    ),
                    const SizedBox(height: 8),
                  ],
                  if (ride.status == 'READY')
                    HonamPrimaryButton(
                      label: l.groceryPickedUp,
                      onPressed: _busy ? null : () => _act(ride.id, 'pickup'),
                    )
                  else if (ride.status == 'IN_DELIVERY') ...[
                    HonamPrimaryButton(
                      label: l.groceryDeliver,
                      onPressed: _busy ? null : () => _deliver(ride),
                    ),
                    OfficineTextAction(
                      label: l.groceryFail,
                      danger: true,
                      onPressed: _busy ? null : () => _fail(ride),
                    ),
                  ] else
                    OfficineTag(
                      l.groceryStepDelivered,
                      tone: OfficineTone.success,
                    ),
                ],
              ),
            ),
        ],
      ],
    );
  }
}

class _RideOffer extends StatelessWidget {
  const _RideOffer({
    required this.order,
    required this.busy,
    required this.onPass,
    required this.onAccept,
  });

  final GroceryOrder order;
  final bool busy;
  final VoidCallback onPass;
  final VoidCallback onAccept;

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final heavy = order.vehicle != 'ANY';
    return ModuleCard(
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l.groceryNewRide,
            style: TextStyle(fontSize: 12, color: AppColors.textSecondary),
          ),
          Text(
            formatMoney(order.courierAmount ?? 0),
            style: const TextStyle(fontSize: 30, fontWeight: FontWeight.w800),
          ),
          Text(
            [
              if (order.distanceKm != null)
                '${order.distanceKm!.toStringAsFixed(1)} km',
              if (heavy)
                order.vehicle == 'CAR' ? l.groceryVeryHeavy : l.groceryHeavy,
              l.groceryRideCredits(order.rideCredits),
            ].join(' · '),
            style: TextStyle(fontSize: 12, color: AppColors.textSecondary),
          ),
          if (order.weightKg != null) ...[
            const SizedBox(height: 6),
            OfficineTag(
              l.groceryRideTag(order.weightKg!.toStringAsFixed(1)),
              tone: OfficineTone.success,
            ),
          ],
          const Divider(height: 22),
          Text(
            l.groceryPickupAt(order.store?.name ?? ''),
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
          Text(
            order.storeAddress ?? '',
            style: TextStyle(fontSize: 12, color: AppColors.textSecondary),
          ),
          const SizedBox(height: 6),
          Text(
            l.groceryDeliverAt(
              order.recipientName ?? '',
              order.deliveryAddress,
            ),
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 8),
          Text(
            l.groceryHeavyNote,
            style: TextStyle(fontSize: 12, color: AppColors.textMuted),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: OfficineOutlineButton(
                  label: l.groceryPass,
                  onPressed: busy ? null : onPass,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.feedbackSuccess,
                    minimumSize: const Size.fromHeight(48),
                  ),
                  onPressed: busy ? null : onAccept,
                  child: Text(l.groceryAccept),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Dans le mode coursier Win Pokou : l'entrée des courses Grocery, quand
/// le service est ouvert (rien sinon). Point de jonction avec Honam
/// Livraison (28C), qui unifie la liste des courses.
class GroceryCourierCard extends ConsumerWidget {
  const GroceryCourierCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (!ref.watch(currentCountryConfigProvider).has('grocery')) {
      return const SizedBox.shrink();
    }
    final l = L.of(context);
    final rides = ref.watch(groceryRidesProvider).valueOrNull;
    final count =
        (rides?.available.length ?? 0) +
        (rides?.mine.where((r) => r.status != 'DELIVERED').length ?? 0);
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: ModuleCard(
        onTap: () => Navigator.of(context).push(
          MaterialPageRoute(builder: (_) => const GroceryCourierRidesScreen()),
        ),
        child: Row(
          children: [
            const ModuleBadge(
              icon: Icons.shopping_basket_outlined,
              color: AppColors.feedbackSuccess,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                l.groceryCourierCard(count),
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
            ),
            const Icon(Icons.chevron_right),
          ],
        ),
      ),
    );
  }
}
