import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/providers.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/media_image.dart';
import '../../../l10n/app_localizations.dart';
import '../../modules/shared/module_ui.dart';
import '../data/tinda_models.dart';
import '../data/tinda_repository.dart';
import 'tinda_providers.dart';
import 'tinda_ui.dart';

/// L'entrée de l'espace Tinda Pro (TIN-P0) : l'ouverture avec le commercial
/// (P1) tant qu'elle n'est pas validée, puis les départs (P3).
class TindaProEntry extends ConsumerWidget {
  const TindaProEntry({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final async = ref.watch(tindaProMeProvider);
    return async.when(
      loading: () =>
          const Scaffold(body: Center(child: CircularProgressIndicator())),
      error: (e, _) => TindaPage(
        title: 'Tinda Pro',
        children: [Text(L.of(context).tindaLoadFailed)],
      ),
      data: (me) => me.carrier.status == 'ACTIVE'
          ? TindaProHomeScreen(carrier: me.carrier)
          : TindaProOpenScreen(carrier: me.carrier),
    );
  }
}

/// TIN-P1 · Ouverture avec le commercial Pokou : société vérifiée, lignes,
/// point de dépôt, agence à l'arrivée, commission. L'abonnement est facturé
/// par le commercial : aucun prix ici.
class TindaProOpenScreen extends ConsumerStatefulWidget {
  const TindaProOpenScreen({super.key, required this.carrier});

  final TindaCarrier carrier;

  @override
  ConsumerState<TindaProOpenScreen> createState() => _TindaProOpenScreenState();
}

class _TindaProOpenScreenState extends ConsumerState<TindaProOpenScreen> {
  late final List<String> _lines = [...widget.carrier.lines];
  late final _deposit = TextEditingController(
    text: widget.carrier.depositPoint ?? '',
  );
  late final _agency = TextEditingController(
    text: widget.carrier.arrivalAgency ?? '',
  );
  bool _busy = false;

  @override
  void dispose() {
    _deposit.dispose();
    _agency.dispose();
    super.dispose();
  }

  Future<void> _addLine() async {
    final l = L.of(context);
    final controller = TextEditingController();
    final line = await showDialog<String>(
      context: context,
      builder: (dialog) => AlertDialog(
        title: Text(l.tindaProAddLine),
        content: TextField(
          controller: controller,
          decoration: tindaInput('Paris → Lomé'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialog),
            child: Text(MaterialLocalizations.of(dialog).cancelButtonLabel),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialog, controller.text.trim()),
            child: Text(MaterialLocalizations.of(dialog).okButtonLabel),
          ),
        ],
      ),
    );
    if (line != null && line.isNotEmpty) setState(() => _lines.add(line));
  }

  Future<void> _open() async {
    final l = L.of(context);
    if (_lines.isEmpty ||
        _deposit.text.trim().length < 2 ||
        _agency.text.trim().length < 2) {
      tindaSnack(context, l.tindaFillForm);
      return;
    }
    setState(() => _busy = true);
    try {
      await ref.read(tindaRepositoryProvider).proOpen({
        'lines': _lines,
        'deposit_point': _deposit.text.trim(),
        'arrival_agency': _agency.text.trim(),
      });
      ref.invalidate(tindaProMeProvider);
      ref.invalidate(tindaStatusProvider);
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
    final c = widget.carrier;
    return TindaPage(
      title: l.tindaProOpenTitle,
      subtitle: c.salesRepName == null
          ? l.tindaProWithRep
          : l.tindaProWithRepName(c.salesRepName!),
      footer: [
        ModuleActionButton(
          busy: _busy,
          label: l.tindaProValidateOpening,
          onPressed: _open,
        ),
      ],
      children: [
        Text(
          l.tindaProOpenIntro,
          style: TextStyle(color: AppColors.textSecondary),
        ),
        const SizedBox(height: 12),
        ModuleCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                c.companyName,
                style: const TextStyle(fontWeight: FontWeight.w700),
              ),
              if (c.documentsNote != null)
                Text(
                  c.documentsNote!,
                  style: TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 12.5,
                  ),
                ),
            ],
          ),
        ),
        TindaLabel(l.tindaProLines),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final line in _lines)
              InputChip(
                label: Text(line),
                onDeleted: () => setState(() => _lines.remove(line)),
              ),
            ActionChip(
              label: Text('+ ${l.tindaProAddLine}'),
              onPressed: _addLine,
            ),
          ],
        ),
        TindaLabel(l.tindaProDepositPoint),
        TextField(
          controller: _deposit,
          decoration: tindaInput('Saint-Denis (93) · lun. à sam.'),
        ),
        TindaLabel(l.tindaProArrivalAgency),
        TextField(
          controller: _agency,
          decoration: tindaInput('Bè, Lomé · retrait avec code'),
        ),
        const SizedBox(height: 12),
        ModuleCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l.tindaProCommission,
                style: const TextStyle(fontWeight: FontWeight.w700),
              ),
              Text(
                l.tindaProCommissionSub,
                style: TextStyle(color: AppColors.textSecondary, fontSize: 12),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// Les départs du transporteur, le prochain en tête ; « Nouveau départ ».
class TindaProHomeScreen extends ConsumerWidget {
  const TindaProHomeScreen({super.key, required this.carrier});

  final TindaCarrier carrier;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = L.of(context);
    final async = ref.watch(tindaDeparturesProvider);
    return TindaPage(
      title: l.tindaProSpace,
      subtitle: carrier.companyName,
      footer: [
        ModuleActionButton(
          label: l.tindaProNewDeparture,
          onPressed: () => Navigator.of(context).push(
            MaterialPageRoute(
              builder: (_) => TindaProDepartureForm(carrier: carrier),
            ),
          ),
        ),
      ],
      children: [
        async.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (e, _) => Text(l.tindaLoadFailed),
          data: (items) => Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (items.isEmpty)
                Text(
                  l.tindaProNoDeparture,
                  style: TextStyle(color: AppColors.textSecondary),
                ),
              for (final o in items)
                Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: ModuleCard(
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => TindaProDepartureScreen(offerId: o.id),
                      ),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          o.mode == 'BOAT'
                              ? Icons.directions_boat_outlined
                              : Icons.flight,
                          color: tindaTeal,
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                l.tindaProDepartureOf(
                                  tindaDate(context, o.departureDate),
                                ),
                                style: const TextStyle(
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              Text(
                                '${o.origin} → ${o.destination} · ${l.tindaProParcelsCount(o.counts.bookings)}',
                                style: TextStyle(
                                  color: AppColors.textSecondary,
                                  fontSize: 12.5,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Text(
                          tindaStatusLabel(
                            l,
                            o.status == 'OPEN' ? 'RESERVED' : o.status,
                          ),
                          style: const TextStyle(
                            color: tindaTeal,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

/// TIN-P2 · Publier un départ : avion (prix au kg) ou bateau (prix au m³).
class TindaProDepartureForm extends ConsumerStatefulWidget {
  const TindaProDepartureForm({super.key, required this.carrier});

  final TindaCarrier carrier;

  @override
  ConsumerState<TindaProDepartureForm> createState() =>
      _TindaProDepartureFormState();
}

class _TindaProDepartureFormState extends ConsumerState<TindaProDepartureForm> {
  String _mode = 'PLANE';
  late final _line = TextEditingController(
    text: widget.carrier.lines.firstOrNull ?? 'Paris → Lomé',
  );
  final _capacity = TextEditingController();
  final _price = TextEditingController();
  late final _deposit = TextEditingController(
    text: widget.carrier.depositPoint ?? '',
  );
  DateTime? _deadline;
  DateTime? _departure;
  DateTime? _arrival;
  bool _busy = false;

  @override
  void dispose() {
    for (final c in [_line, _capacity, _price, _deposit]) {
      c.dispose();
    }
    super.dispose();
  }

  Widget _date(String label, DateTime? value, ValueChanged<DateTime> set) =>
      Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TindaLabel(label),
            ModuleCard(
              padding: const EdgeInsets.all(12),
              onTap: () async {
                final now = DateTime.now();
                final picked = await showDatePicker(
                  context: context,
                  firstDate: now,
                  lastDate: now.add(const Duration(days: 365)),
                  initialDate: value ?? now,
                );
                if (picked != null) set(picked);
              },
              child: Text(tindaDate(context, value)),
            ),
          ],
        ),
      );

  Future<void> _publish() async {
    final l = L.of(context);
    final status = ref.read(tindaStatusProvider).valueOrNull;
    final currency = status?.currency ?? 'EUR';
    final parts = _line.text.split(RegExp(r'→|->'));
    final capacity = tindaParseNumber(_capacity.text);
    final price = tindaParseMinor(_price.text, currency);
    if (parts.length != 2 ||
        capacity == null ||
        price == null ||
        _deadline == null ||
        _departure == null) {
      tindaSnack(context, l.tindaFillForm);
      return;
    }
    setState(() => _busy = true);
    try {
      await ref.read(tindaRepositoryProvider).publishDeparture({
        'mode': _mode,
        'origin': parts[0].trim(),
        'destination': parts[1].trim(),
        'deposit_deadline': DateTime(
          _deadline!.year,
          _deadline!.month,
          _deadline!.day,
          19,
        ).toIso8601String(),
        'departure_date': _departure!.toIso8601String().substring(0, 10),
        if (_arrival != null)
          'arrival_date': _arrival!.toIso8601String().substring(0, 10),
        'capacity': capacity,
        'unit_price': price,
        'deposit_point': _deposit.text.trim(),
      });
      ref.invalidate(tindaDeparturesProvider);
      if (mounted) Navigator.pop(context);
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
    final boat = _mode == 'BOAT';
    final currency =
        ref.watch(tindaStatusProvider).valueOrNull?.currency ?? 'EUR';
    final symbol = currency == 'EUR' ? '€' : 'FCFA';
    return TindaPage(
      title: l.tindaProNewDeparture,
      subtitle: '${widget.carrier.companyName} · Tinda Pro',
      footer: [
        ModuleActionButton(
          busy: _busy,
          label: l.tindaProPublish,
          onPressed: _publish,
        ),
      ],
      children: [
        ModuleSegmented(
          labels: [l.tindaPlanePerKg, l.tindaBoatPerM3],
          index: boat ? 1 : 0,
          onChanged: (i) => setState(() => _mode = i == 1 ? 'BOAT' : 'PLANE'),
        ),
        TindaLabel(l.tindaProLine),
        TextField(controller: _line, decoration: tindaInput('Paris → Lomé')),
        Row(
          children: [
            _date(
              l.tindaProDepositEnd,
              _deadline,
              (d) => setState(() => _deadline = d),
            ),
            const SizedBox(width: 10),
            _date(
              l.tindaProDeparture,
              _departure,
              (d) => setState(() => _departure = d),
            ),
          ],
        ),
        Row(
          children: [
            _date(
              l.tindaProArrivalAbout,
              _arrival,
              (d) => setState(() => _arrival = d),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TindaLabel(l.tindaProCapacity),
                  TextField(
                    controller: _capacity,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    decoration: tindaInput(boat ? 'm³' : 'kg'),
                  ),
                ],
              ),
            ),
          ],
        ),
        TindaLabel(l.tindaPrice),
        TextField(
          controller: _price,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          decoration: tindaInput(
            boat
                ? l.tindaPricePerM3Hint(symbol)
                : l.tindaPricePerKgHint(symbol),
          ),
        ),
        TindaHint(boat ? l.tindaProVolumeHint : l.tindaProWeightHint),
        TindaLabel(l.tindaProDepositPoint),
        TextField(controller: _deposit, decoration: tindaInput(null)),
      ],
    );
  }
}

/// TIN-P3 · Un départ et ses réservations ; sur tablette (TAB-3), la liste
/// et la pesée en cours côte à côte.
class TindaProDepartureScreen extends ConsumerStatefulWidget {
  const TindaProDepartureScreen({super.key, required this.offerId});

  final int offerId;

  @override
  ConsumerState<TindaProDepartureScreen> createState() =>
      _TindaProDepartureScreenState();
}

class _TindaProDepartureScreenState
    extends ConsumerState<TindaProDepartureScreen> {
  TindaBooking? _weighing;
  String? _filter;

  Future<void> _scan() async {
    final l = L.of(context);
    final code = await Navigator.of(
      context,
    ).push<String>(MaterialPageRoute(builder: (_) => const TindaScanScreen()));
    if (code == null || !mounted) return;
    try {
      final booking = await ref
          .read(tindaRepositoryProvider)
          .byCode(code, pro: true);
      if (!mounted) return;
      _openWeighing(booking);
    } catch (e) {
      if (mounted) tindaSnack(context, tindaError(e, l.tindaUnknownCode));
    }
  }

  void _openWeighing(TindaBooking booking) {
    final wide = MediaQuery.sizeOf(context).width >= 900;
    if (wide) {
      setState(() => _weighing = booking);
      return;
    }
    Navigator.of(context)
        .push(
          MaterialPageRoute(
            builder: (_) => Scaffold(
              body: SafeArea(child: TindaProWeighPanel(booking: booking)),
            ),
          ),
        )
        .then((_) => ref.invalidate(tindaDepartureProvider(widget.offerId)));
  }

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final async = ref.watch(tindaDepartureProvider(widget.offerId));
    return async.when(
      loading: () =>
          const Scaffold(body: Center(child: CircularProgressIndicator())),
      error: (e, _) =>
          TindaPage(title: 'Tinda Pro', children: [Text(l.tindaLoadFailed)]),
      data: (o) {
        final bookings = o.bookings
            .where((b) => _filter == null || b.status == _filter)
            .toList();
        final list = _Reservations(
          offer: o,
          bookings: bookings,
          filter: _filter,
          onFilter: (f) => setState(() => _filter = f),
          onTap: (b) => b.status == 'RESERVED' || b.status == 'WEIGHED'
              ? _openWeighing(b)
              : null,
          onScan: _scan,
          onStage: () => Navigator.of(context)
              .push(
                MaterialPageRoute(
                  builder: (_) => TindaProStageScreen(offer: o),
                ),
              )
              .then((_) => ref.invalidate(tindaDepartureProvider(o.id))),
        );
        return LayoutBuilder(
          builder: (context, box) {
            if (box.maxWidth < 900) {
              return TindaPage(
                title: l.tindaProDepartureOf(
                  tindaDate(context, o.departureDate),
                ),
                subtitle:
                    '${o.mode == 'BOAT' ? l.tindaBoat : l.tindaPlane} · ${o.origin} → ${o.destination}',
                footer: [
                  ModuleActionButton(
                    label: l.tindaProUpdateStatus,
                    onPressed: list.onStage,
                  ),
                ],
                children: [list],
              );
            }
            return Scaffold(
              backgroundColor: AppColors.background,
              body: SafeArea(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      flex: 3,
                      child: TindaPage(
                        title: l.tindaProDepartureOf(
                          tindaDate(context, o.departureDate),
                        ),
                        subtitle:
                            '${o.origin} → ${o.destination} · ${tindaDate(context, o.arrivalDate)}',
                        actions: [
                          TextButton(
                            onPressed: list.onStage,
                            child: Text(l.tindaProUpdateStatus),
                          ),
                        ],
                        children: [list],
                      ),
                    ),
                    SizedBox(
                      width: 380,
                      child: _weighing == null
                          ? Center(
                              child: Text(
                                l.tindaProPickParcel,
                                style: TextStyle(
                                  color: AppColors.textSecondary,
                                ),
                              ),
                            )
                          : TindaProWeighPanel(
                              key: ValueKey(_weighing!.id),
                              booking: _weighing!,
                              embedded: true,
                              onDone: () {
                                setState(() => _weighing = null);
                                ref.invalidate(tindaDepartureProvider(o.id));
                              },
                            ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}

class _Reservations extends StatelessWidget {
  const _Reservations({
    required this.offer,
    required this.bookings,
    required this.filter,
    required this.onFilter,
    required this.onTap,
    required this.onScan,
    required this.onStage,
  });

  final TindaOffer offer;
  final List<TindaBooking> bookings;
  final String? filter;
  final ValueChanged<String?> onFilter;
  final ValueChanged<TindaBooking> onTap;
  final VoidCallback onScan;
  final VoidCallback onStage;

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final kgUnit = offer.priceUnit == 'KG';
    final reserved = offer.reserved ?? 0;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ModuleCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      kgUnit
                          ? l.tindaProReservedOf(
                              tindaKgFromGrams(reserved),
                              tindaKgFromGrams(offer.capacity),
                            )
                          : l.tindaProReservedOf(
                              '${(reserved / 1e6).toStringAsFixed(2)} m³',
                              '${(offer.capacity / 1e6).toStringAsFixed(1)} m³',
                            ),
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                  ),
                  Text(
                    l.tindaProDepositedOf(
                      offer.counts.bookings,
                      offer.counts.deposited,
                    ),
                    style: TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              ModuleProgressBar(
                value: offer.capacity == 0
                    ? 0
                    : (reserved / offer.capacity).clamp(0, 1).toDouble(),
                color: tindaTeal,
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        ModuleActionButton(
          icon: Icons.qr_code_scanner,
          label: l.tindaProScan,
          onPressed: onScan,
        ),
        const SizedBox(height: 10),
        Wrap(
          spacing: 8,
          children: [
            ChoiceChip(
              label: Text(l.tindaAllCount(offer.counts.bookings)),
              selected: filter == null,
              onSelected: (_) => onFilter(null),
            ),
            ChoiceChip(
              label: Text(l.tindaToDepositCount(offer.counts.toDeposit)),
              selected: filter == 'RESERVED',
              onSelected: (_) => onFilter('RESERVED'),
            ),
            ChoiceChip(
              label: Text(l.tindaToPayCount(offer.counts.toPay)),
              selected: filter == 'WEIGHED',
              onSelected: (_) => onFilter('WEIGHED'),
            ),
          ],
        ),
        const SizedBox(height: 8),
        ModuleCard(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
          child: Column(
            children: [
              if (bookings.isEmpty)
                Padding(
                  padding: const EdgeInsets.all(12),
                  child: Text(l.tindaProNoBooking),
                ),
              for (final (i, b) in bookings.indexed) ...[
                if (i > 0) Divider(height: 1, color: AppColors.border),
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  onTap: () => onTap(b),
                  title: Text(
                    '${b.senderName} → ${b.recipientName}',
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  subtitle: Text(
                    [
                      b.code,
                      if (b.weightKg != null)
                        tindaKg(b.weightKg)
                      else
                        '≈ ${tindaKg(b.estimatedWeightKg)}',
                      if (b.amount != null) tindaMoney(b.amount, b.currency),
                    ].join(' · '),
                  ),
                  trailing: TindaStatusChip(b.status),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

/// TIN-P4 · Pesée au dépôt : colis scanné, poids réel et volumétrique, photo
/// envoyée au client, cases, montant ; « Envoyer le montant », « Refuser ».
class TindaProWeighPanel extends ConsumerStatefulWidget {
  const TindaProWeighPanel({
    super.key,
    required this.booking,
    this.embedded = false,
    this.onDone,
  });

  final TindaBooking booking;
  final bool embedded;
  final VoidCallback? onDone;

  @override
  ConsumerState<TindaProWeighPanel> createState() => _TindaProWeighPanelState();
}

class _TindaProWeighPanelState extends ConsumerState<TindaProWeighPanel> {
  late final _weight = TextEditingController(
    text: widget.booking.weightKg?.toString() ?? '',
  );
  final _volumetric = TextEditingController();
  final _volume = TextEditingController();
  late int? _photo = widget.booking.photoMediaId;
  bool _opened = false;
  bool _noForbidden = false;
  bool _busy = false;

  TindaBooking get b => widget.booking;
  bool get _boat => b.offer?.priceUnit == 'M3';

  @override
  void dispose() {
    for (final c in [_weight, _volumetric, _volume]) {
      c.dispose();
    }
    super.dispose();
  }

  void _close() {
    if (widget.onDone != null) {
      widget.onDone!();
    } else {
      Navigator.pop(context);
    }
  }

  int? get _amount {
    final offer = b.offer;
    if (offer == null) return null;
    if (_boat) {
      final v = tindaParseNumber(_volume.text);
      return v == null ? null : (v * offer.unitPrice).round();
    }
    final w = tindaParseNumber(_weight.text);
    if (w == null) return null;
    final vol = tindaParseNumber(_volumetric.text) ?? 0;
    return ((w > vol ? w : vol) * offer.unitPrice).round();
  }

  Future<void> _send() async {
    final l = L.of(context);
    setState(() => _busy = true);
    try {
      await ref.read(tindaRepositoryProvider).weigh(b.id, {
        'weight_kg': ?tindaParseNumber(_weight.text),
        'volumetric_kg': ?tindaParseNumber(_volumetric.text),
        'volume_m3': ?tindaParseNumber(_volume.text),
        'photo_media_id': _photo,
        'opened_verified': _opened,
        'no_forbidden': _noForbidden,
      });
      if (mounted) {
        tindaSnack(context, l.tindaProAmountSent);
        _close();
      }
    } catch (e) {
      if (mounted) {
        setState(() => _busy = false);
        tindaSnack(context, tindaError(e, l.tindaActionFailed));
      }
    }
  }

  Future<void> _refuse() async {
    final l = L.of(context);
    try {
      await ref
          .read(tindaRepositoryProvider)
          .refuse(b.id, l.tindaRefusedAtDeposit, pro: true);
      if (mounted) _close();
    } catch (e) {
      if (mounted) tindaSnack(context, tindaError(e, l.tindaActionFailed));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final amount = _amount;
    final ready = _photo != null && amount != null && _opened && _noForbidden;
    return TindaPage(
      title: widget.embedded
          ? l.tindaProWeighingNow
          : l.tindaProParcelCode(b.code),
      subtitle: widget.embedded
          ? b.code
          : l.tindaProScannedAt(b.offer?.depositPoint ?? ''),
      footer: [
        ModuleActionButton(
          busy: _busy,
          label: l.tindaProSendAmount(b.senderName),
          onPressed: ready ? _send : null,
        ),
        TextButton(onPressed: _refuse, child: Text(l.tindaRefuseParcel)),
      ],
      children: [
        ModuleCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '${b.senderName} → ${b.recipientName}',
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
              Text(
                l.tindaDeclared(
                  b.content,
                  tindaMoney(b.declaredValue, b.currency),
                ),
                style: TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 12.5,
                ),
              ),
            ],
          ),
        ),
        if (_boat) ...[
          TindaLabel(l.tindaProVolume),
          TextField(
            controller: _volume,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: tindaInput('m³'),
            onChanged: (_) => setState(() {}),
          ),
        ] else ...[
          TindaLabel(l.tindaWeight),
          TextField(
            controller: _weight,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: tindaInput(l.tindaKgHint),
            onChanged: (_) => setState(() {}),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: _volumetric,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: tindaInput(l.tindaProVolumetric),
            onChanged: (_) => setState(() {}),
          ),
          TindaHint(l.tindaProWeightHint),
        ],
        const SizedBox(height: 10),
        ModuleCard(
          onTap: () async {
            try {
              final id = await tindaPickAndUpload(
                context,
                ref.read(mediaRepositoryProvider),
              );
              if (id != null && mounted) setState(() => _photo = id);
            } catch (e) {
              if (context.mounted) {
                tindaSnack(context, tindaError(e, l.tindaUploadFailed));
              }
            }
          },
          child: Row(
            children: [
              if (_photo != null)
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: SizedBox(
                    width: 52,
                    height: 52,
                    child: MediaImage(mediaId: _photo!),
                  ),
                )
              else
                const Icon(Icons.photo_camera_outlined, color: tindaTeal),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  _photo == null
                      ? l.tindaProParcelPhoto
                      : l.tindaProParcelPhotoOk,
                ),
              ),
            ],
          ),
        ),
        TindaCheck(
          value: _opened,
          onChanged: (v) => setState(() => _opened = v),
          label: l.tindaProOpenedVerified,
        ),
        TindaCheck(
          value: _noForbidden,
          onChanged: (v) => setState(() => _noForbidden = v),
          label: l.tindaNoForbidden,
        ),
        if (amount != null) ...[
          const SizedBox(height: 8),
          ModuleCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  tindaMoney(amount, b.currency),
                  style: const TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                Text(
                  l.tindaProPaidInPokou(b.senderName),
                  style: TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}

/// TIN-P5 · Statut en un geste : l'étape atteinte, un message facultatif,
/// tous les clients prévenus.
class TindaProStageScreen extends ConsumerStatefulWidget {
  const TindaProStageScreen({super.key, required this.offer});

  final TindaOffer offer;

  @override
  ConsumerState<TindaProStageScreen> createState() =>
      _TindaProStageScreenState();
}

class _TindaProStageScreenState extends ConsumerState<TindaProStageScreen> {
  static const _stages = ['DEPARTED', 'ARRIVED', 'CLEARED', 'READY'];
  late String _stage = _next();
  final _message = TextEditingController();
  bool _busy = false;

  String _next() {
    final i = _stages.indexOf(widget.offer.status);
    return _stages[(i + 1).clamp(0, _stages.length - 1)];
  }

  @override
  void dispose() {
    _message.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    final l = L.of(context);
    setState(() => _busy = true);
    try {
      final n = await ref
          .read(tindaRepositoryProvider)
          .updateStage(
            widget.offer.id,
            _stage,
            _message.text.trim().isEmpty ? null : _message.text.trim(),
          );
      if (mounted) {
        tindaSnack(context, l.tindaProNotified(n));
        Navigator.pop(context);
      }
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
    final o = widget.offer;
    final labels = {
      'DEPARTED': (
        l.tindaProStageDeparted(o.origin),
        l.tindaProStageDepartedSub(o.ownerName),
      ),
      'ARRIVED': (l.tindaProStageArrived(o.destination), null),
      'CLEARED': (l.tindaStCleared, null),
      'READY': (l.tindaProStageReady, l.tindaProStageReadySub),
    };
    return TindaPage(
      title: l.tindaProUpdateDeparture,
      subtitle:
          '${tindaDate(context, o.departureDate)} · ${l.tindaProParcelsCount(o.counts.bookings)}',
      footer: [
        ModuleActionButton(
          busy: _busy,
          label: l.tindaProWarnClients(o.counts.bookings),
          onPressed: _send,
        ),
      ],
      children: [
        Text(
          l.tindaProStageIntro,
          style: TextStyle(color: AppColors.textSecondary),
        ),
        const SizedBox(height: 10),
        RadioGroup<String>(
          groupValue: _stage,
          onChanged: (v) => setState(() => _stage = v ?? _stage),
          child: Column(
            children: [
              for (final s in _stages)
                RadioListTile<String>(
                  value: s,
                  enabled: _stages.indexOf(s) > _stages.indexOf(o.status),
                  title: Text(labels[s]!.$1),
                  subtitle: labels[s]!.$2 == null ? null : Text(labels[s]!.$2!),
                ),
            ],
          ),
        ),
        TindaLabel(l.tindaProClientMessage),
        TextField(
          controller: _message,
          decoration: tindaInput(l.tindaProClientMessageHint),
        ),
        const SizedBox(height: 10),
        ModuleCallout(tone: CalloutTone.green, text: l.tindaProNoMoreCalls),
      ],
    );
  }
}
