import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:record/record.dart';

import '../../../core/maps/maps_repository.dart';
import '../../../core/maps/place_search_sheet.dart';
import '../../../core/providers.dart';
import '../../../core/theme/app_colors.dart';
import '../../../l10n/app_localizations.dart';
import '../../djembe/presentation/djembe_ui.dart';
import '../../honam/presentation/honam_ui.dart';
import '../../modules/shared/module_payment.dart';
import '../../modules/shared/module_ui.dart';
import '../../officine/presentation/officine_ui.dart';
import '../data/grocery_repository.dart';

/// Grocery · 1. Les magasins partenaires (GRO-1, GRC-01).
class GroceryStoresScreen extends ConsumerStatefulWidget {
  const GroceryStoresScreen({super.key});

  @override
  ConsumerState<GroceryStoresScreen> createState() =>
      _GroceryStoresScreenState();
}

class _GroceryStoresScreenState extends ConsumerState<GroceryStoresScreen> {
  late Future<({List<GroceryStore> stores, List<String> cities})> _future = ref
      .read(groceryRepositoryProvider)
      .stores();

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final steps = [
      (l.groceryStep1, l.groceryStep1b),
      (l.groceryStep2, l.groceryStep2b),
      (l.groceryStep3, l.groceryStep3b),
      (l.groceryStep4, l.groceryStep4b),
    ];
    return OfficinePage(
      title: l.groceryTitle,
      subtitle: l.grocerySubtitle,
      onRefresh: () async => setState(
        () => _future = ref.read(groceryRepositoryProvider).stores(),
      ),
      actions: [
        IconButton(
          tooltip: l.groceryMyOrders,
          icon: const Icon(Icons.receipt_long_outlined),
          onPressed: () => Navigator.of(context).push(
            MaterialPageRoute(builder: (_) => const GroceryMyOrdersScreen()),
          ),
        ),
      ],
      children: [
        ModuleCard(
          padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 12),
          child: Column(
            children: [
              for (var i = 0; i < steps.length; i++)
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: CircleAvatar(
                    radius: 14,
                    backgroundColor: AppColors.feedbackSuccess.withValues(
                      alpha: 0.12,
                    ),
                    child: Text(
                      '${i + 1}',
                      style: const TextStyle(
                        color: AppColors.feedbackSuccess,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  title: Text(
                    steps[i].$1,
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                    ),
                  ),
                  subtitle: Text(
                    steps[i].$2,
                    style: const TextStyle(fontSize: 12),
                  ),
                ),
            ],
          ),
        ),
        FutureBuilder(
          future: _future,
          builder: (context, snapshot) {
            final data = snapshot.data;
            if (data == null) {
              return snapshot.hasError
                  ? ModuleEmptyState(
                      icon: Icons.cloud_off,
                      title: l.honamFailed,
                      message: officineError(l, snapshot.error!),
                    )
                  : const Padding(
                      padding: EdgeInsets.all(40),
                      child: Center(child: CircularProgressIndicator()),
                    );
            }
            final city = data.cities.length == 1 ? data.cities.first : null;
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ModuleSectionTitle(
                  city == null ? l.groceryStores : l.groceryStoresIn(city),
                ),
                if (data.stores.isEmpty)
                  ModuleEmptyState(
                    icon: Icons.storefront_outlined,
                    title: l.groceryNoStores,
                    message: l.groceryNoCatalog,
                  ),
                for (final store in data.stores)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: ModuleCard(
                      padding: const EdgeInsets.all(12),
                      child: Row(
                        children: [
                          HonamThumb(
                            size: 42,
                            child: const Icon(Icons.shopping_basket_outlined),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  store.name,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                Text(
                                  store.responseMinutes == null
                                      ? [
                                          store.area ?? store.city,
                                          ?store.description,
                                        ].join(' · ')
                                      : l.groceryRespondsIn(
                                          store.area ?? store.city,
                                          store.responseMinutes!,
                                        ),
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: AppColors.textSecondary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          FilledButton.icon(
                            style: FilledButton.styleFrom(
                              backgroundColor: AppColors.accentPrimary,
                            ),
                            onPressed: () => Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (_) => GroceryListScreen(store: store),
                              ),
                            ),
                            icon: const Icon(Icons.list, size: 18),
                            label: Text(l.groceryMyList),
                          ),
                        ],
                      ),
                    ),
                  ),
                const SizedBox(height: 6),
                ModuleCallout(
                  tone: CalloutTone.beige,
                  text: l.groceryNoCatalog,
                ),
              ],
            );
          },
        ),
      ],
    );
  }
}

/// Grocery · 2. Envoyer sa liste au magasin (GRO-2).
class GroceryListScreen extends ConsumerStatefulWidget {
  const GroceryListScreen({super.key, required this.store});

  final GroceryStore store;

  @override
  ConsumerState<GroceryListScreen> createState() => _GroceryListScreenState();
}

class _GroceryListScreenState extends ConsumerState<GroceryListScreen> {
  final _list = TextEditingController();
  final _address = TextEditingController();
  double? _deliveryLat;
  double? _deliveryLng;

  Future<void> _searchAddress() async {
    final place = await showPlaceSearchSheet(
      context,
      initialText: _address.text.trim().isEmpty ? null : _address.text.trim(),
    );
    if (place == null || !mounted) return;
    setState(() {
      _address.text = place.address?.isNotEmpty == true
          ? place.address!
          : place.label;
      _deliveryLat = place.lat;
      _deliveryLng = place.lng;
    });
  }

  final _slot = TextEditingController();
  final _recipientName = TextEditingController();
  final _recipientPhone = TextEditingController();
  final _recorder = AudioRecorder();
  String _deliverTo = 'ME';
  PokouContactChoice? _contact;
  bool _equivalents = true;
  int? _photoId;
  int? _voiceId;
  bool _recording = false;
  bool _busy = false;

  @override
  void dispose() {
    for (final c in [_list, _address, _slot, _recipientName, _recipientPhone]) {
      c.dispose();
    }
    _recorder.dispose();
    super.dispose();
  }

  Future<void> _photo() async {
    final photo = await ImagePicker().pickImage(
      source: ImageSource.camera,
      imageQuality: 80,
      maxWidth: 1600,
    );
    if (photo == null) return;
    await _upload(
      () async =>
          (await photo.readAsBytes(), 'liste.jpg', 'image/jpeg', 'IMAGE'),
      photo: true,
    );
  }

  Future<void> _voice() async {
    if (_recording) {
      final path = await _recorder.stop();
      setState(() => _recording = false);
      if (path == null) return;
      await _upload(
        () async =>
            (await File(path).readAsBytes(), 'liste.m4a', 'audio/mp4', 'AUDIO'),
        photo: false,
      );
      return;
    }
    if (!(await Permission.microphone.request()).isGranted) return;
    final dir = await getTemporaryDirectory();
    await _recorder.start(
      const RecordConfig(encoder: AudioEncoder.aacLc),
      path: '${dir.path}/grocery_${DateTime.now().millisecondsSinceEpoch}.m4a',
    );
    setState(() => _recording = true);
  }

  Future<void> _upload(
    Future<(List<int>, String, String, String)> Function() read, {
    required bool photo,
  }) async {
    final l = L.of(context);
    final messenger = ScaffoldMessenger.of(context);
    setState(() => _busy = true);
    try {
      final (bytes, name, mime, type) = await read();
      final upload = await ref
          .read(mediaRepositoryProvider)
          .upload(
            bytes: bytes,
            filename: name,
            mimeType: mime,
            messageType: type,
            memoriser: false,
          );
      setState(() => photo ? _photoId = upload.id : _voiceId = upload.id);
    } catch (e) {
      messenger.showSnackBar(SnackBar(content: Text(officineError(l, e))));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _send() async {
    final l = L.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final navigator = Navigator.of(context);
    setState(() => _busy = true);
    try {
      final order = await ref.read(groceryRepositoryProvider).send({
        'store_id': widget.store.id,
        if (_list.text.trim().isNotEmpty) 'list_text': _list.text.trim(),
        'list_photo_media_id': ?_photoId,
        'list_voice_media_id': ?_voiceId,
        'accept_equivalents': _equivalents,
        'deliver_to': _deliverTo,
        if (_deliverTo == 'CONTACT') ...{
          'recipient_user_id': ?_contact?.userId,
          'recipient_name': _contact?.name ?? _recipientName.text.trim(),
          'recipient_phone': _contact?.phone ?? _recipientPhone.text.trim(),
        },
        'delivery_address': _address.text.trim(),
        'delivery_latitude': ?_deliveryLat,
        'delivery_longitude': ?_deliveryLng,
        if (_slot.text.trim().isNotEmpty) 'slot_label': _slot.text.trim(),
      });
      HapticFeedback.lightImpact();
      messenger.showSnackBar(SnackBar(content: Text(l.grocerySent)));
      navigator.pushReplacement(
        MaterialPageRoute(
          builder: (_) => GroceryOrderScreen(orderId: order.id),
        ),
      );
    } catch (e) {
      messenger.showSnackBar(SnackBar(content: Text(officineError(l, e))));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    InputDecoration deco(String label, {String? hint}) => InputDecoration(
      labelText: label,
      hintText: hint,
      border: const OutlineInputBorder(),
    );
    return OfficinePage(
      title: l.groceryYourList,
      subtitle: l.groceryFor(widget.store.name),
      primary: HonamPrimaryButton(
        label: l.grocerySendTo(widget.store.name),
        busy: _busy,
        onPressed: _busy || _recording ? null : _send,
      ),
      children: [
        TextField(
          controller: _list,
          minLines: 5,
          maxLines: 10,
          decoration: deco(l.groceryYourList, hint: l.groceryListHint),
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            Expanded(
              child: OfficineOutlineButton(
                icon: _photoId != null
                    ? Icons.check
                    : Icons.photo_camera_outlined,
                label: _photoId != null
                    ? '${l.groceryPhoto} · ${l.groceryAttached}'
                    : l.groceryPhoto,
                onPressed: _busy ? null : _photo,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: OfficineOutlineButton(
                icon: _recording
                    ? Icons.stop
                    : (_voiceId != null ? Icons.check : Icons.mic_none),
                label: _recording
                    ? l.groceryVoiceStop
                    : _voiceId != null
                    ? '${l.groceryVoice} · ${l.groceryAttached}'
                    : l.groceryVoice,
                onPressed: _busy ? null : _voice,
              ),
            ),
          ],
        ),
        ModuleSectionTitle(l.groceryDeliverTo),
        Wrap(
          spacing: 8,
          children: [
            for (final (value, label) in [
              ('ME', l.groceryMyPosition),
              ('ADDRESS', l.groceryOtherAddress),
              ('CONTACT', l.groceryRelative),
            ])
              ChoiceChip(
                label: Text(label),
                selected: _deliverTo == value,
                onSelected: (_) async {
                  setState(() => _deliverTo = value);
                  if (value == 'CONTACT' && _contact == null) {
                    final picked = await pickPokouContact(
                      context,
                      title: l.groceryRelative,
                    );
                    if (picked != null && mounted) {
                      setState(() => _contact = picked);
                    }
                  }
                },
              ),
          ],
        ),
        const SizedBox(height: 10),
        if (_deliverTo == 'CONTACT') ...[
          if (_contact != null)
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.person_outline),
              title: Text(_contact!.name),
              subtitle: Text(_contact!.phone),
              trailing: TextButton(
                onPressed: () async {
                  final picked = await pickPokouContact(
                    context,
                    title: l.groceryRelative,
                  );
                  if (picked != null && mounted) {
                    setState(() => _contact = picked);
                  }
                },
                child: Text(l.djembeChange),
              ),
            )
          else ...[
            TextField(
              controller: _recipientName,
              decoration: deco(l.groceryRecipientName),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _recipientPhone,
              keyboardType: TextInputType.phone,
              decoration: deco(l.groceryRecipientPhone),
            ),
          ],
          const SizedBox(height: 10),
        ],
        TextField(
          controller: _address,
          onChanged: (_) {
            // Retapée à la main : la position choisie ne vaut plus.
            if (_deliveryLat != null) {
              setState(() => _deliveryLat = _deliveryLng = null);
            }
          },
          decoration: deco(l.groceryAddress).copyWith(
            // Google Maps réglé dans la console : chercher l'adresse et sa
            // position (le point de remise du coursier).
            suffixIcon:
                (ref.watch(mapsConfigProvider).valueOrNull?.places ?? false)
                ? IconButton(
                    key: const ValueKey('grocery-search-address'),
                    tooltip: l.mapsSearchAddress,
                    icon: Icon(
                      _deliveryLat == null ? Icons.search : Icons.place,
                    ),
                    onPressed: _searchAddress,
                  )
                : null,
          ),
        ),
        const SizedBox(height: 10),
        TextField(
          controller: _slot,
          decoration: deco(l.grocerySlot, hint: l.grocerySlotHint),
        ),
        const SizedBox(height: 6),
        SwitchListTile(
          contentPadding: EdgeInsets.zero,
          value: _equivalents,
          activeThumbColor: AppColors.feedbackSuccess,
          onChanged: (v) => setState(() => _equivalents = v),
          title: Text(
            l.groceryEquivalent,
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
          subtitle: Text(l.groceryEquivalentHint),
        ),
      ],
    );
  }
}

/// Grocery · 3 à 5 : la réponse du magasin avec le montant (GRO-3), le
/// paiement (GRO-4), puis le suivi de la livraison (GRO-5). UN écran dont
/// le contenu suit l'état de la commande.
class GroceryOrderScreen extends ConsumerStatefulWidget {
  const GroceryOrderScreen({super.key, required this.orderId});

  final int orderId;

  @override
  ConsumerState<GroceryOrderScreen> createState() => _GroceryOrderScreenState();
}

class _GroceryOrderScreenState extends ConsumerState<GroceryOrderScreen> {
  bool _busy = false;
  bool _paying = false;
  String _method = 'mobile_money';

  Future<void> _decline() async {
    setState(() => _busy = true);
    try {
      await ref.read(groceryRepositoryProvider).decline(widget.orderId);
      ref.invalidate(groceryOrderProvider(widget.orderId));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _pay(GroceryOrder order) async {
    final l = L.of(context);
    final messenger = ScaffoldMessenger.of(context);
    setState(() => _busy = true);
    try {
      final result = await ref
          .read(groceryRepositoryProvider)
          .pay(order.id, _method);
      if (!mounted) return;
      await openPaymentResponse(
        context,
        result['payment'] as Map<String, dynamic>,
        pendingMessage: l.groceryPaymentPending,
      );
      ref.invalidate(groceryOrderProvider(widget.orderId));
      if (mounted) setState(() => _paying = false);
    } catch (e) {
      messenger.showSnackBar(SnackBar(content: Text(officineError(l, e))));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final async = ref.watch(groceryOrderProvider(widget.orderId));
    final order = async.valueOrNull;
    if (order == null) {
      return OfficinePage(
        title: l.groceryTitle,
        children: [
          if (async.hasError)
            ModuleEmptyState(
              icon: Icons.cloud_off,
              title: l.honamFailed,
              message: officineError(l, async.error!),
            )
          else
            const Padding(
              padding: EdgeInsets.all(40),
              child: Center(child: CircularProgressIndicator()),
            ),
        ],
      );
    }
    final storeName = order.store?.name ?? '';
    Future<void> refresh() async =>
        ref.invalidate(groceryOrderProvider(widget.orderId));
    if (order.status == 'ANSWERED' && _paying) {
      return OfficinePage(
        title: l.groceryPayTitle,
        subtitle: '$storeName · ${order.reference}',
        primary: HonamPrimaryButton(
          label: l.djembePayCta(formatMoney(order.total ?? 0)),
          busy: _busy,
          onPressed: _busy ? null : () => _pay(order),
        ),
        children: [
          GroceryTotals(order: order, showStore: true),
          const SizedBox(height: 10),
          ModuleCard(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Icon(Icons.place_outlined, color: AppColors.accentPrimary),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l.groceryDeliveredTo(
                          order.recipientName ?? '',
                          order.deliveryAddress,
                        ),
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                      Text(
                        [?order.slotLabel, l.groceryCodeHolder].join(' · '),
                        style: TextStyle(
                          fontSize: 12,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          ModuleSectionTitle(l.djembePayWith),
          OfficineChoice<String>(
            value: 'mobile_money',
            group: _method,
            onChanged: (v) => setState(() => _method = v),
            title: l.djembeMobileMoney,
            subtitle: l.djembeMobileMoneyHint,
          ),
          OfficineChoice<String>(
            value: 'card',
            group: _method,
            onChanged: (v) => setState(() => _method = v),
            title: l.djembeCard,
            subtitle: l.djembeCardHint,
          ),
          const SizedBox(height: 10),
          ModuleCallout(tone: CalloutTone.green, text: l.groceryPayEscrow),
        ],
      );
    }
    return switch (order.status) {
      'SENT' => OfficinePage(
        title: l.groceryFor(storeName),
        subtitle: order.reference,
        onRefresh: refresh,
        children: [
          GrocerySteps(status: order.status),
          const SizedBox(height: 16),
          ModuleEmptyState(
            icon: Icons.hourglass_top,
            title: l.groceryWaitingAnswer,
            message: order.listText ?? '',
          ),
        ],
      ),
      'ANSWERED' => OfficinePage(
        title: l.groceryAnswerFrom(storeName),
        subtitle: order.answeredAt == null
            ? null
            : l.groceryAnswerValid(djembeTime(context, order.answeredAt!)),
        onRefresh: refresh,
        primary: HonamPrimaryButton(
          label: l.djembePayCta(formatMoney(order.total ?? 0)),
          onPressed: () => setState(() => _paying = true),
        ),
        secondary: OfficineTextAction(
          label: l.groceryRefuse,
          onPressed: _busy ? null : _decline,
        ),
        children: [
          GrocerySteps(status: order.status),
          const SizedBox(height: 10),
          ModuleCard(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            child: Column(
              children: [
                for (final item in order.items) GroceryItemRow(item: item),
              ],
            ),
          ),
          const SizedBox(height: 10),
          GroceryTotals(order: order),
          const SizedBox(height: 10),
          ModuleCallout(tone: CalloutTone.beige, text: l.groceryEscrowNote),
        ],
      ),
      _ => _tracking(context, order, refresh),
    };
  }

  Widget _tracking(
    BuildContext context,
    GroceryOrder order,
    Future<void> Function() refresh,
  ) {
    final l = L.of(context);
    final storeName = order.store?.name ?? '';
    final closed = {
      'EXPIRED',
      'DECLINED',
      'CANCELLED',
      'FAILED',
    }.contains(order.status);
    return OfficinePage(
      title: l.groceryTrackTitle(storeName),
      subtitle: order.reference,
      onRefresh: refresh,
      children: [
        if (!closed) GrocerySteps(status: order.status),
        const SizedBox(height: 12),
        if (order.status == 'EXPIRED')
          ModuleCallout(tone: CalloutTone.amber, text: l.groceryExpired),
        if (order.status == 'FAILED')
          ModuleCallout(tone: CalloutTone.red, text: l.groceryFailed),
        if (order.status == 'CANCELLED')
          ModuleCallout(
            tone: CalloutTone.red,
            text: '${l.groceryCancelledStore} ${order.failureReason ?? ''}',
          ),
        if (order.courierName != null && !closed)
          ModuleCard(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                CircleAvatar(
                  backgroundColor: AppColors.terracottaTint,
                  child: Text(
                    officineInitials(order.courierName),
                    style: TextStyle(color: AppColors.accentPrimary),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    order.status == 'DELIVERED'
                        ? order.courierName!
                        : l.groceryCourierOnWay(order.courierName!),
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                ),
              ],
            ),
          ),
        const SizedBox(height: 10),
        ModuleCard(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l.groceryDeliveredTo(
                  order.recipientName ?? '',
                  order.deliveryAddress,
                ),
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
              if (order.deliveryCode != null) ...[
                const SizedBox(height: 8),
                Text(
                  l.groceryDeliveryCode,
                  style: TextStyle(
                    fontSize: 12,
                    color: AppColors.textSecondary,
                  ),
                ),
                Text(
                  order.deliveryCode!,
                  style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 6,
                  ),
                ),
                Text(
                  l.groceryCodeNote,
                  style: TextStyle(
                    fontSize: 12,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ],
          ),
        ),
        const SizedBox(height: 10),
        if (order.total != null && !closed)
          ModuleCallout(
            tone: CalloutTone.green,
            text: l.groceryPaidNote(formatMoney(order.total!)),
          ),
      ],
    );
  }
}

/// La frise Envoyée · Réponse · Payée · Prête · En route · Livrée.
class GrocerySteps extends StatelessWidget {
  const GrocerySteps({super.key, required this.status});

  final String status;

  static const order = [
    'SENT',
    'ANSWERED',
    'PAID',
    'READY',
    'IN_DELIVERY',
    'DELIVERED',
  ];

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final labels = [
      l.groceryStepSent,
      l.groceryStepAnswer,
      l.groceryStepPaid,
      l.groceryStepReady,
      l.groceryStepOnWay,
      l.groceryStepDelivered,
    ];
    final current = order.indexOf(status);
    return Row(
      children: [
        for (var i = 0; i < labels.length; i++)
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 2),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    height: 4,
                    decoration: BoxDecoration(
                      color: i < current
                          ? AppColors.feedbackSuccess
                          : i == current
                          ? AppColors.accentPrimary
                          : AppColors.border,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    labels[i],
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: i == current
                          ? FontWeight.w700
                          : FontWeight.w500,
                      color: i == current
                          ? AppColors.accentPrimary
                          : AppColors.textMuted,
                    ),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}

class GroceryItemRow extends StatelessWidget {
  const GroceryItemRow({super.key, required this.item});

  final GroceryItem item;

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final missing = item.status == 'MISSING';
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.name,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                Row(
                  children: [
                    if (item.detail != null)
                      Text(
                        '${item.detail}  ',
                        style: TextStyle(
                          fontSize: 12,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    if (item.status == 'EQUIVALENT')
                      OfficineTag(
                        l.groceryEquivalentTag,
                        tone: OfficineTone.warning,
                      ),
                    if (missing)
                      OfficineTag(
                        l.groceryMissingTag,
                        tone: OfficineTone.danger,
                      ),
                  ],
                ),
              ],
            ),
          ),
          Text(
            missing ? '—' : formatMoney(item.price),
            style: TextStyle(
              fontWeight: FontWeight.w700,
              color: missing ? AppColors.accentPrimary : null,
            ),
          ),
        ],
      ),
    );
  }
}

/// Courses, course (tranche), supplément de panier lourd, frais de service.
class GroceryTotals extends StatelessWidget {
  const GroceryTotals({super.key, required this.order, this.showStore = false});

  final GroceryOrder order;
  final bool showStore;

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final heavy = order.heavySupplement ?? 0;
    return ModuleCard(
      padding: const EdgeInsets.all(12),
      child: Column(
        children: [
          DjembeAmountLine(
            showStore
                ? l.groceryGroceriesStore(order.store?.name ?? '')
                : l.groceryGroceries((order.weightKg ?? 0).toStringAsFixed(1)),
            formatMoney(order.groceriesTotal ?? 0),
          ),
          if (showStore && heavy > 0)
            DjembeAmountLine(
              l.groceryCourseHeavy,
              formatMoney((order.deliveryPrice ?? 0) + heavy),
            )
          else ...[
            DjembeAmountLine(
              l.groceryCourse,
              formatMoney(order.deliveryPrice ?? 0),
            ),
            if (heavy > 0)
              DjembeAmountLine(
                order.vehicle == 'CAR' ? l.groceryVeryHeavy : l.groceryHeavy,
                formatMoney(heavy),
              ),
          ],
          DjembeAmountLine(
            l.groceryServiceFee,
            formatMoney(order.serviceFee ?? 0),
          ),
          const Divider(),
          DjembeAmountLine(
            l.groceryTotal,
            formatMoney(order.total ?? 0),
            strong: true,
          ),
        ],
      ),
    );
  }
}

class GroceryMyOrdersScreen extends ConsumerWidget {
  const GroceryMyOrdersScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = L.of(context);
    final async = ref.watch(groceryMyOrdersProvider);
    final orders = async.valueOrNull ?? const <GroceryOrder>[];
    return OfficinePage(
      title: l.groceryMyOrders,
      onRefresh: () async => ref.invalidate(groceryMyOrdersProvider),
      children: [
        if (async.isLoading && orders.isEmpty)
          const Padding(
            padding: EdgeInsets.all(40),
            child: Center(child: CircularProgressIndicator()),
          )
        else if (orders.isEmpty)
          ModuleEmptyState(
            icon: Icons.shopping_basket_outlined,
            title: l.groceryNoOrders,
            message: l.groceryNoCatalog,
          )
        else
          for (final o in orders)
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: HonamThumb(
                size: 40,
                child: const Icon(Icons.shopping_basket_outlined),
              ),
              title: Text('${o.reference} · ${o.store?.name ?? ''}'),
              subtitle: Text(_statusLabel(l, o.status)),
              trailing: o.total == null ? null : Text(formatMoney(o.total!)),
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => GroceryOrderScreen(orderId: o.id),
                ),
              ),
            ),
      ],
    );
  }
}

String _statusLabel(L l, String status) => switch (status) {
  'SENT' => l.groceryStepSent,
  'ANSWERED' => l.groceryStepAnswer,
  'PAID' => l.groceryStepPaid,
  'READY' => l.groceryStepReady,
  'IN_DELIVERY' => l.groceryStepOnWay,
  'DELIVERED' => l.groceryStepDelivered,
  'FAILED' => l.groceryFailed,
  'EXPIRED' => l.groceryExpired,
  _ => l.groceryCancelledStore,
};
