import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/media_image.dart';
import '../../../l10n/app_localizations.dart';
import '../../auth/presentation/auth_controller.dart';
import '../../messaging/presentation/conversation_screen.dart';
import '../../modules/shared/module_ui.dart';
import '../data/tinda_models.dart';
import '../data/tinda_repository.dart';
import 'tinda_providers.dart';
import 'tinda_ui.dart';

/// Écrire au transporteur ou au voyageur (« Écrire à Fret Démo »).
void openTindaChat(
  BuildContext context,
  WidgetRef ref,
  int userId,
  String name,
) {
  final me = ref.read(authControllerProvider).user?.id;
  if (me == null) return;
  Navigator.of(context).push(
    MaterialPageRoute(
      builder: (_) => ConversationScreen(
        myUserId: me,
        contactUserId: userId,
        contactName: name,
      ),
    ),
  );
}

/// Les catégories de marchandise à vendre (provision de douane estimée).
const tindaGoodsCategories = [
  'CLOTHING',
  'SHOES',
  'COSMETICS',
  'ELECTRONICS',
  'FOOD',
  'OTHER',
];

String tindaCategoryLabel(L l, String c) => switch (c) {
  'CLOTHING' => l.tindaCatClothing,
  'SHOES' => l.tindaCatShoes,
  'COSMETICS' => l.tindaCatCosmetics,
  'ELECTRONICS' => l.tindaCatElectronics,
  'FOOD' => l.tindaCatFood,
  _ => l.tindaCatOther,
};

/// TIN-2 (chez un transporteur) et TIN-K2 (des kilos chez un voyageur) :
/// le même formulaire, avec les règles propres à chacun.
class _BookingForm extends ConsumerStatefulWidget {
  const _BookingForm({required this.offer});

  final TindaOffer offer;

  @override
  ConsumerState<_BookingForm> createState() => _BookingFormState();
}

class _BookingFormState extends ConsumerState<_BookingForm> {
  final _weight = TextEditingController();
  final _content = TextEditingController();
  final _value = TextEditingController();
  final _recipient = TextEditingController();
  final _phone = TextEditingController();
  String _arrival = 'AGENCY';
  bool _forSale = false;
  String _category = 'CLOTHING';
  bool _pledge = false;
  bool _busy = false;

  TindaOffer get offer => widget.offer;

  @override
  void dispose() {
    for (final c in [_weight, _content, _value, _recipient, _phone]) {
      c.dispose();
    }
    super.dispose();
  }

  int? get _estimate {
    final kg = tindaParseNumber(_weight.text);
    if (kg == null || offer.priceUnit != 'KG') return null;
    return (kg * offer.unitPrice).round();
  }

  Future<void> _submit() async {
    final l = L.of(context);
    final kg = tindaParseNumber(_weight.text);
    final value = tindaParseMinor(_value.text, offer.currency) ?? 0;
    if (kg == null ||
        _content.text.trim().length < 2 ||
        _recipient.text.trim().length < 2) {
      tindaSnack(context, l.tindaFillForm);
      return;
    }
    if (offer.isTraveler && offer.valueCap != null && value > offer.valueCap!) {
      tindaSnack(context, l.tindaValueCapError);
      return;
    }
    setState(() => _busy = true);
    try {
      final booking = await ref.read(tindaRepositoryProvider).book({
        'offer_id': offer.id,
        'estimated_weight_kg': kg,
        'content': _content.text.trim(),
        'declared_value': value,
        'goods_for_sale': offer.isTraveler && _forSale,
        if (offer.isTraveler && _forSale) 'goods_category': _category,
        'recipient_name': _recipient.text.trim(),
        if (_phone.text.trim().isNotEmpty)
          'recipient_phone': _phone.text.trim(),
        'arrival_option': offer.isTraveler ? 'HAND' : _arrival,
        'accept_commitments': _pledge,
      });
      ref.invalidate(tindaMyBookingsProvider);
      if (!mounted) return;
      await Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (_) => TindaBookedScreen(booking: booking)),
      );
    } catch (e) {
      if (mounted) {
        setState(() => _busy = false);
        tindaSnack(context, tindaError(e, l.tindaActionFailed));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final estimate = _estimate;
    final traveler = offer.isTraveler;
    final status = ref.watch(tindaStatusProvider).valueOrNull;
    return TindaPage(
      title: traveler ? l.tindaBookKilosTitle : l.tindaBookTitle,
      subtitle: traveler
          ? l.tindaBookKilosSubtitle
          : l.tindaParcelFor(offer.destination),
      footer: [
        ModuleActionButton(
          busy: _busy,
          label: estimate == null
              ? l.tindaBook
              : traveler
              ? l.tindaBookKilosCta(
                  tindaKg(tindaParseNumber(_weight.text)),
                  tindaMoney(estimate, offer.currency),
                )
              : l.tindaBookAbout(tindaMoney(estimate, offer.currency)),
          onPressed: _pledge ? _submit : null,
        ),
      ],
      children: [
        ModuleCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      offer.ownerName,
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                  ),
                  Text(
                    '${tindaUnitPrice(offer.unitPrice, offer.currency)}/${offer.priceUnit == 'M3' ? 'm³' : 'kg'}',
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                ],
              ),
              Text(
                '${offer.origin} → ${offer.destination} · ${tindaDate(context, offer.arrivalDate ?? offer.departureDate)}',
                style: TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 12.5,
                ),
              ),
              if (offer.depositDeadline != null)
                Text(
                  l.tindaDepositBefore(
                    tindaDate(context, offer.depositDeadline),
                    offer.depositPoint ?? '',
                  ),
                  style: TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 12.5,
                  ),
                ),
            ],
          ),
        ),
        if (traveler && (status?.certified ?? false)) ...[
          const SizedBox(height: 10),
          TindaOkBanner(l.tindaCertifiedActive),
        ],
        TindaLabel(traveler ? l.tindaKilosToBook : l.tindaEstimatedWeight),
        TextField(
          controller: _weight,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          decoration: tindaInput(l.tindaKgHint),
          onChanged: (_) => setState(() {}),
        ),
        TindaHint(
          traveler
              ? l.tindaAvailableKg(tindaKgFromGrams(offer.available))
              : l.tindaFinalPriceHint,
        ),
        TindaLabel(l.tindaContentAndValue),
        TextField(
          controller: _content,
          decoration: tindaInput(l.tindaContentHint),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: _value,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          decoration: tindaInput(
            l.tindaValueHint(offer.currency == 'EUR' ? '€' : 'FCFA'),
          ),
        ),
        if (traveler) TindaHint(l.tindaValueCap),
        TindaLabel(
          traveler ? l.tindaRecipientAt(offer.destination) : l.tindaRecipient,
        ),
        TextField(
          controller: _recipient,
          decoration: tindaInput(l.tindaRecipientName),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: _phone,
          keyboardType: TextInputType.phone,
          decoration: tindaInput(l.tindaRecipientPhone),
        ),
        TindaHint(l.tindaRecipientFollows),
        if (!traveler) ...[
          TindaLabel(l.tindaOnArrival),
          RadioGroup<String>(
            groupValue: _arrival,
            onChanged: (v) => setState(() => _arrival = v ?? 'AGENCY'),
            child: Column(
              children: [
                RadioListTile<String>(
                  value: 'AGENCY',
                  title: Text(l.tindaPickupAgency(offer.destination)),
                  subtitle: Text(offer.arrivalPoint ?? l.tindaWithCode),
                ),
                RadioListTile<String>(
                  value: 'HONAM',
                  title: Text(l.tindaHonamDelivery),
                  subtitle: Text(l.tindaHonamDeliverySub),
                ),
              ],
            ),
          ),
        ],
        if (traveler) ...[
          const SizedBox(height: 8),
          TindaCheck(
            value: _forSale,
            onChanged: (v) => setState(() => _forSale = v),
            label: l.tindaGoodsForSale,
          ),
          if (_forSale) ...[
            DropdownButtonFormField<String>(
              initialValue: _category,
              decoration: tindaInput(l.tindaGoodsCategory),
              items: [
                for (final c in tindaGoodsCategories)
                  DropdownMenuItem(
                    value: c,
                    child: Text(tindaCategoryLabel(l, c)),
                  ),
              ],
              onChanged: (v) => setState(() => _category = v ?? 'OTHER'),
            ),
            if (offer.customsProvision) ...[
              const SizedBox(height: 8),
              ModuleCallout(
                tone: CalloutTone.beige,
                title: l.tindaCustomsProvision,
                text: l.tindaCustomsProvisionBuyer(offer.ownerName),
              ),
            ],
          ],
        ],
        const SizedBox(height: 8),
        TindaCheck(
          value: _pledge,
          onChanged: (v) => setState(() => _pledge = v),
          label: traveler
              ? l.tindaPledgeOpen(offer.ownerName)
              : l.tindaPledgeNoForbidden,
        ),
      ],
    );
  }
}

class TindaBookCarrierScreen extends StatelessWidget {
  const TindaBookCarrierScreen({super.key, required this.offer});

  final TindaOffer offer;

  @override
  Widget build(BuildContext context) => _BookingForm(offer: offer);
}

class TindaBookKilosScreen extends StatelessWidget {
  const TindaBookKilosScreen({super.key, required this.offer});

  final TindaOffer offer;

  @override
  Widget build(BuildContext context) => _BookingForm(offer: offer);
}

/// TIN-3 · Code à montrer au dépôt, et TIN-K2b · le code à montrer au
/// voyageur, avec les étapes de la remise.
class TindaBookedScreen extends ConsumerWidget {
  const TindaBookedScreen({super.key, required this.booking});

  final TindaBooking booking;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = L.of(context);
    final offer = booking.offer;
    final traveler = booking.isTraveler;
    return TindaPage(
      title: traveler
          ? l.tindaBookedAt(offer?.ownerName ?? '')
          : l.tindaParcelForName(booking.recipientName),
      subtitle: traveler
          ? '${offer?.flightLabel ?? ''} · ${offer?.origin} → ${offer?.destination}'
          : l.tindaBookedWith(offer?.ownerName ?? ''),
      footer: [
        if (offer != null)
          ModuleActionButton(
            label: traveler
                ? l.tindaWriteTo(offer.ownerName)
                : l.tindaSeeMyParcels,
            onPressed: traveler
                ? () => openTindaChat(
                    context,
                    ref,
                    offer.ownerId,
                    offer.ownerName,
                  )
                : () => Navigator.of(context).pushReplacement(
                    MaterialPageRoute(
                      builder: (_) => const TindaMyParcelsScreen(),
                    ),
                  ),
          ),
      ],
      children: [
        if (traveler)
          TindaOkBanner(
            l.tindaBookedBanner(
              tindaKg(booking.estimatedWeightKg),
              offer?.ownerName ?? '',
            ),
          )
        else ...[
          const Icon(Icons.check_circle, color: tindaTeal, size: 44),
          const SizedBox(height: 6),
          Text(
            l.tindaBooked,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
          ),
          Text(
            l.tindaDropBefore(tindaDate(context, offer?.depositDeadline)),
            textAlign: TextAlign.center,
            style: TextStyle(color: AppColors.textSecondary),
          ),
        ],
        const SizedBox(height: 12),
        TindaCodeCard(
          code: booking.code,
          caption: traveler
              ? l.tindaShowCodeTraveler(offer?.ownerName ?? '')
              : l.tindaShowCodeDeposit,
        ),
        const SizedBox(height: 12),
        if (traveler) ...[
          TindaLabel(l.tindaAtHandover),
          TindaReasonCard([
            TindaReason(
              number: 1,
              title: l.tindaK2bStep1(offer?.ownerName ?? ''),
              subtitle: l.tindaK2bStep1Sub,
            ),
            TindaReason(
              number: 2,
              title: l.tindaK2bStep2,
              subtitle: l.tindaK2bStep2Sub,
            ),
            TindaReason(
              number: 3,
              title: l.tindaK2bStep3,
              subtitle: l.tindaK2bStep3Sub(offer?.destination ?? ''),
            ),
            TindaReason(
              number: 4,
              title: l.tindaK2bStep4(
                booking.recipientName,
                offer?.ownerName ?? '',
              ),
              subtitle: l.tindaK2bStep4Sub(offer?.ownerName ?? ''),
            ),
          ]),
        ] else ...[
          ModuleCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${offer?.ownerName ?? ''} · ${offer?.depositPoint ?? ''}',
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                      child: ModuleQuietButton(
                        icon: Icons.chat_bubble_outline,
                        label: l.tindaWrite,
                        onPressed: offer == null
                            ? null
                            : () => openTindaChat(
                                context,
                                ref,
                                offer.ownerId,
                                offer.ownerName,
                              ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          ModuleCallout(
            tone: CalloutTone.beige,
            text: l.tindaDepositInfo(offer?.ownerName ?? ''),
          ),
        ],
      ],
    );
  }
}

/// TIN-4 · Payer après la pesée : poids pesé, photo datée, calcul, moyen
/// de paiement, « Contester la pesée ».
class TindaPayScreen extends ConsumerStatefulWidget {
  const TindaPayScreen({super.key, required this.bookingId});

  final int bookingId;

  @override
  ConsumerState<TindaPayScreen> createState() => _TindaPayScreenState();
}

class _TindaPayScreenState extends ConsumerState<TindaPayScreen>
    with WidgetsBindingObserver {
  String _method = 'card';
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    // Retour de la page du prestataire : relire l'état du colis.
    if (state == AppLifecycleState.resumed) {
      ref.invalidate(tindaBookingProvider(widget.bookingId));
    }
  }

  Future<void> _pay() async {
    final l = L.of(context);
    setState(() => _busy = true);
    try {
      final result = await ref
          .read(tindaRepositoryProvider)
          .pay(widget.bookingId, _method);
      final url = result['payment_url'] as String?;
      if (result['status'] == 'failed') {
        if (mounted) {
          tindaSnack(context, (result['error'] as String?) ?? l.tindaPayFailed);
        }
      } else if (url != null && url.isNotEmpty) {
        await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
      }
      ref.invalidate(tindaBookingProvider(widget.bookingId));
      ref.invalidate(tindaMyBookingsProvider);
    } catch (e) {
      if (mounted) tindaSnack(context, tindaError(e, l.tindaPayFailed));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _contest() async {
    final l = L.of(context);
    final controller = TextEditingController();
    final reason = await showDialog<String>(
      context: context,
      builder: (dialog) => AlertDialog(
        title: Text(l.tindaContest),
        content: TextField(
          controller: controller,
          maxLines: 3,
          decoration: tindaInput(l.tindaContestHint),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialog),
            child: Text(MaterialLocalizations.of(dialog).cancelButtonLabel),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialog, controller.text.trim()),
            child: Text(l.tindaSend),
          ),
        ],
      ),
    );
    if (reason == null || reason.length < 3) return;
    try {
      await ref.read(tindaRepositoryProvider).contest(widget.bookingId, reason);
      ref.invalidate(tindaBookingProvider(widget.bookingId));
      if (mounted) tindaSnack(context, l.tindaContestSent);
    } catch (e) {
      if (mounted) tindaSnack(context, tindaError(e, l.tindaActionFailed));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final async = ref.watch(tindaBookingProvider(widget.bookingId));
    return async.when(
      loading: () =>
          const Scaffold(body: Center(child: CircularProgressIndicator())),
      error: (e, _) => TindaPage(
        title: l.tindaPayTitle,
        children: [Text(l.tindaLoadFailed)],
      ),
      data: (b) {
        if (b.status != 'WEIGHED') return TindaTrackScreen(bookingId: b.id);
        final offer = b.offer;
        final weight = b.volumeM3 != null
            ? '${b.volumeM3} m³'
            : tindaKg(b.weightKg);
        return TindaPage(
          title: l.tindaPayTitle,
          subtitle: '${b.code} · ${offer?.ownerName ?? ''}',
          footer: [
            ModuleActionButton(
              busy: _busy,
              label: l.tindaPayCta(tindaMoney(b.totalToPay, b.currency)),
              onPressed: _pay,
            ),
            TextButton(onPressed: _contest, child: Text(l.tindaContest)),
          ],
          children: [
            ModuleCard(
              child: Row(
                children: [
                  if (b.photoMediaId != null)
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: SizedBox(
                        width: 64,
                        height: 64,
                        child: MediaImage(mediaId: b.photoMediaId!),
                      ),
                    ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          b.isTraveler
                              ? l.tindaWeighedAtHandoverShort
                              : l.tindaWeighedAtDeposit,
                          style: TextStyle(
                            color: AppColors.textSecondary,
                            fontSize: 12,
                          ),
                        ),
                        Text(
                          weight,
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        if (b.weighedAt != null)
                          Text(
                            l.tindaPhotoTaken(tindaDate(context, b.weighedAt)),
                            style: TextStyle(
                              color: AppColors.textSecondary,
                              fontSize: 12,
                            ),
                          ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            ModuleCard(
              child: Column(
                children: [
                  if (offer != null)
                    TindaAmountRow(
                      '$weight × ${tindaUnitPrice(offer.unitPrice, offer.currency)}',
                      tindaMoney(b.amount, b.currency),
                    ),
                  if (b.customsProvision > 0)
                    TindaAmountRow(
                      l.tindaCustomsProvision,
                      tindaMoney(b.customsProvision, b.currency),
                    ),
                  if (!b.isTraveler)
                    TindaAmountRow(
                      l.tindaDeliveryAt(offer?.destination ?? ''),
                      b.arrivalOption == 'HONAM'
                          ? l.tindaHonamDelivery
                          : l.tindaPickupShort,
                    ),
                  const Divider(),
                  TindaAmountRow(
                    l.tindaToPay,
                    tindaMoney(b.totalToPay, b.currency),
                    bold: true,
                  ),
                ],
              ),
            ),
            TindaLabel(l.tindaPayWith),
            RadioGroup<String>(
              groupValue: _method,
              onChanged: (v) => setState(() => _method = v ?? 'card'),
              child: Column(
                children: [
                  RadioListTile<String>(
                    value: 'card',
                    title: Text(l.tindaCard),
                    subtitle: Text(l.tindaCardSub),
                  ),
                  RadioListTile<String>(
                    value: 'mobile_money',
                    title: Text(l.tindaMobileMoney),
                    subtitle: Text(l.tindaMobileMoneySub),
                  ),
                ],
              ),
            ),
            ModuleCallout(
              tone: CalloutTone.green,
              text: b.isTraveler
                  ? l.tindaEscrowTraveler(offer?.destination ?? '')
                  : l.tindaEscrowCarrier(offer?.ownerName ?? ''),
            ),
          ],
        );
      },
    );
  }
}

/// TIN-5 · Suivre le colis : les étapes, le code de remise (expéditeur et
/// destinataire), « Écrire ».
class TindaTrackScreen extends ConsumerWidget {
  const TindaTrackScreen({super.key, required this.bookingId});

  final int bookingId;

  static const _carrierSteps = [
    'RESERVED',
    'WEIGHED',
    'DEPARTED',
    'ARRIVED',
    'CLEARED',
    'DELIVERED',
  ];
  static const _travelerSteps = ['RESERVED', 'WEIGHED', 'PAID', 'DELIVERED'];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = L.of(context);
    final async = ref.watch(tindaBookingProvider(bookingId));
    return async.when(
      loading: () =>
          const Scaffold(body: Center(child: CircularProgressIndicator())),
      error: (e, _) =>
          TindaPage(title: 'Tinda', children: [Text(l.tindaLoadFailed)]),
      data: (b) {
        final offer = b.offer;
        final steps = b.isTraveler ? _travelerSteps : _carrierSteps;
        final reached = {for (final e in b.events) e.status: e};
        if (b.events.any((e) => e.status == 'PAID')) {
          reached.putIfAbsent('WEIGHED', () => b.events.first);
        }
        final current = steps.lastIndexWhere(reached.containsKey);
        final mine = b.role == 'sender' || b.role == 'recipient';
        return TindaPage(
          title: l.tindaParcelForName(b.recipientName),
          subtitle: [
            b.code,
            if (b.weightKg != null) tindaKg(b.weightKg),
          ].join(' · '),
          children: [
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: tindaTeal,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  const Icon(Icons.flight, color: Colors.white),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          tindaStatusLabel(l, b.status),
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w700,
                            fontSize: 16,
                          ),
                        ),
                        if (offer?.lastMessage != null)
                          Text(
                            offer!.lastMessage!,
                            style: const TextStyle(
                              color: Colors.white70,
                              fontSize: 12.5,
                            ),
                          ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            if (b.status == 'WEIGHED' && b.role == 'sender') ...[
              ModuleActionButton(
                label: l.tindaPayCta(tindaMoney(b.totalToPay, b.currency)),
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => TindaPayScreen(bookingId: b.id),
                  ),
                ),
              ),
              const SizedBox(height: 12),
            ],
            if (b.status == 'RESERVED' && b.role == 'sender') ...[
              TindaCodeCard(
                code: b.code,
                caption: b.isTraveler
                    ? l.tindaShowCodeTraveler(offer?.ownerName ?? '')
                    : l.tindaShowCodeDeposit,
              ),
              const SizedBox(height: 12),
            ],
            if (b.recipientCode != null && mine) ...[
              ModuleCallout(
                tone: CalloutTone.amber,
                title: l.tindaRecipientCode(b.recipientCode!),
                text: b.role == 'recipient'
                    ? l.tindaRecipientCodeHint
                    : l.tindaRecipientCodeSender(b.recipientName),
              ),
              const SizedBox(height: 12),
            ],
            ModuleCard(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
              child: Column(
                children: [
                  for (final (i, s) in steps.indexed) ...[
                    if (i > 0) Divider(height: 1, color: AppColors.border),
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: Icon(
                        i <= current
                            ? Icons.check_circle
                            : Icons.radio_button_unchecked,
                        color: i <= current
                            ? AppColors.feedbackSuccess
                            : AppColors.textMuted,
                      ),
                      title: Text(tindaStatusLabel(l, s)),
                      subtitle: reached[s] == null
                          ? null
                          : Text(tindaDate(context, reached[s]!.at)),
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(height: 12),
            ModuleCallout(
              tone: CalloutTone.beige,
              text: l.tindaTrackInfo(b.recipientName),
            ),
            const SizedBox(height: 12),
            if (offer != null && !offer.mine)
              Row(
                children: [
                  Expanded(
                    child: ModuleQuietButton(
                      icon: Icons.chat_bubble_outline,
                      label: l.tindaWriteTo(offer.ownerName),
                      onPressed: () => openTindaChat(
                        context,
                        ref,
                        offer.ownerId,
                        offer.ownerName,
                      ),
                    ),
                  ),
                ],
              ),
            if (b.status == 'DELIVERED' &&
                b.role == 'sender' &&
                b.rating == null) ...[
              const SizedBox(height: 12),
              TindaLabel(l.tindaRate(offer?.ownerName ?? '')),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  for (var s = 1; s <= 5; s++)
                    IconButton(
                      tooltip: l.tindaRateStar(s),
                      icon: const Icon(Icons.star_border, color: tindaTeal),
                      onPressed: () async {
                        await ref.read(tindaRepositoryProvider).rate(b.id, s);
                        ref.invalidate(tindaBookingProvider(b.id));
                      },
                    ),
                ],
              ),
            ],
          ],
        );
      },
    );
  }
}

/// Mes colis : envoyés, et ceux qui me sont destinés.
class TindaMyParcelsScreen extends ConsumerWidget {
  const TindaMyParcelsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = L.of(context);
    final async = ref.watch(tindaMyBookingsProvider);
    Widget tile(TindaBooking b) => Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: ModuleCard(
        onTap: () => Navigator.of(context).push(
          MaterialPageRoute(
            builder: (_) => b.status == 'WEIGHED' && b.role == 'sender'
                ? TindaPayScreen(bookingId: b.id)
                : TindaTrackScreen(bookingId: b.id),
          ),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${b.code} · ${b.recipientName}',
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  Text(
                    '${b.offer?.ownerName ?? ''} · ${b.offer?.destination ?? ''}',
                    style: TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 12.5,
                    ),
                  ),
                ],
              ),
            ),
            Text(
              tindaStatusLabel(l, b.status),
              style: const TextStyle(
                color: tindaTeal,
                fontWeight: FontWeight.w600,
                fontSize: 12.5,
              ),
            ),
          ],
        ),
      ),
    );
    return TindaPage(
      title: l.tindaMyParcels,
      subtitle: 'Tinda',
      children: [
        async.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (e, _) => Text(l.tindaLoadFailed),
          data: (data) => Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (data.sent.isEmpty && data.received.isEmpty)
                Text(
                  l.tindaNoParcels,
                  style: TextStyle(color: AppColors.textSecondary),
                ),
              if (data.sent.isNotEmpty) ...[
                ModuleSectionTitle(l.tindaSent),
                for (final b in data.sent) tile(b),
              ],
              if (data.received.isNotEmpty) ...[
                ModuleSectionTitle(l.tindaReceived),
                for (final b in data.received) tile(b),
              ],
            ],
          ),
        ),
      ],
    );
  }
}
