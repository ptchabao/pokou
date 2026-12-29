import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/app_colors.dart';
import '../../../l10n/app_localizations.dart';
import '../../modules/shared/module_ui.dart';
import '../data/tinda_models.dart';
import '../data/tinda_repository.dart';
import 'tinda_booking_screens.dart';
import 'tinda_providers.dart';
import 'tinda_traveler_screens.dart';
import 'tinda_ui.dart';

/// Ouvre une offre à réserver : chez un transporteur sans condition
/// (TIN-2) ; chez un voyageur, Pokou certifié d'abord (TIN-K1, puis K2).
void openTindaBooking(BuildContext context, WidgetRef ref, TindaOffer offer) {
  final status = ref.read(tindaStatusProvider).valueOrNull;
  final Widget screen = !offer.isTraveler
      ? TindaBookCarrierScreen(offer: offer)
      : (status?.certified ?? false)
      ? TindaBookKilosScreen(offer: offer)
      : const TindaBuyerCertifiedScreen();
  Navigator.of(context).push(MaterialPageRoute(builder: (_) => screen));
}

/// TIN-1 · Transporteurs et voyageurs : départ et arrivée, avion ou bateau,
/// qui transporte, les offres, « Tu voyages ? Vends tes kilos ».
class TindaHomeScreen extends ConsumerStatefulWidget {
  const TindaHomeScreen({super.key});

  @override
  ConsumerState<TindaHomeScreen> createState() => _TindaHomeScreenState();
}

class _TindaHomeScreenState extends ConsumerState<TindaHomeScreen> {
  TindaQuery _query = const TindaQuery();

  Future<void> _editCity({required bool origin}) async {
    final l = L.of(context);
    final controller = TextEditingController(
      text: origin ? _query.origin : _query.destination,
    );
    final value = await showDialog<String>(
      context: context,
      builder: (dialog) => AlertDialog(
        title: Text(origin ? l.tindaFrom : l.tindaTo),
        content: TextField(
          controller: controller,
          autofocus: true,
          decoration: tindaInput(null),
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
    if (value == null || value.isEmpty) return;
    setState(
      () => _query = origin
          ? _query.copyWith(origin: value)
          : _query.copyWith(destination: value),
    );
  }

  Future<void> _filters() async {
    final result = await Navigator.of(context).push<TindaQuery>(
      MaterialPageRoute(builder: (_) => TindaFiltersScreen(query: _query)),
    );
    if (result == null || !mounted) return;
    if (result.kind == 'TRAVELER') {
      await Navigator.of(context).push(
        MaterialPageRoute(builder: (_) => TindaTravelersScreen(query: result)),
      );
      return;
    }
    setState(() => _query = result);
  }

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final status = ref.watch(tindaStatusProvider).valueOrNull;
    final pro = status?.proEnabled ?? false;
    final offers = ref.watch(tindaOffersProvider(_query));
    final kinds = [null, if (pro) 'CARRIER', 'TRAVELER'];
    final kindLabels = [l.tindaAll, if (pro) l.tindaCarriers, l.tindaTravelers];
    return TindaPage(
      title: 'Tinda',
      subtitle: l.tindaSubtitle,
      actions: [
        IconButton(
          tooltip: l.tindaFiltersTitle,
          icon: const Icon(Icons.tune),
          onPressed: _filters,
        ),
        IconButton(
          tooltip: l.tindaMyParcels,
          icon: const Icon(Icons.inventory_2_outlined),
          onPressed: () => Navigator.of(context).push(
            MaterialPageRoute(builder: (_) => const TindaMyParcelsScreen()),
          ),
        ),
      ],
      children: [
        ModuleCard(
          child: Row(
            children: [
              Expanded(
                child: InkWell(
                  onTap: () => _editCity(origin: true),
                  child: _City(label: l.tindaFrom, value: _query.origin),
                ),
              ),
              IconButton.filledTonal(
                tooltip: l.tindaSwap,
                onPressed: () => setState(
                  () => _query = _query.copyWith(
                    origin: _query.destination,
                    destination: _query.origin,
                  ),
                ),
                icon: const Icon(Icons.swap_horiz),
              ),
              Expanded(
                child: InkWell(
                  onTap: () => _editCity(origin: false),
                  child: _City(
                    label: l.tindaTo,
                    value: _query.destination,
                    end: true,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: _ModeTile(
                icon: Icons.flight,
                title: l.tindaPlane,
                subtitle: l.tindaPlaneDelay,
                selected: _query.mode == 'PLANE',
                onTap: () =>
                    setState(() => _query = _query.copyWith(mode: 'PLANE')),
              ),
            ),
            if (pro) ...[
              const SizedBox(width: 10),
              Expanded(
                child: _ModeTile(
                  icon: Icons.directions_boat_outlined,
                  title: l.tindaBoat,
                  subtitle: l.tindaBoatDelay,
                  selected: _query.mode == 'BOAT',
                  onTap: () =>
                      setState(() => _query = _query.copyWith(mode: 'BOAT')),
                ),
              ),
            ],
          ],
        ),
        const SizedBox(height: 12),
        ModuleSegmented(
          labels: kindLabels,
          index: kinds.indexOf(_query.kind).clamp(0, kinds.length - 1),
          onChanged: (i) =>
              setState(() => _query = _query.copyWith(kind: () => kinds[i])),
        ),
        const SizedBox(height: 12),
        offers.when(
          loading: () => const Padding(
            padding: EdgeInsets.all(24),
            child: Center(child: CircularProgressIndicator()),
          ),
          error: (e, _) =>
              ModuleCallout(tone: CalloutTone.beige, text: l.tindaLoadFailed),
          data: (items) => Column(
            children: [
              if (items.isEmpty)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  child: Text(
                    l.tindaNoOffers,
                    textAlign: TextAlign.center,
                    style: TextStyle(color: AppColors.textSecondary),
                  ),
                ),
              for (final offer in items)
                TindaOfferCard(
                  offer: offer,
                  onBook: offer.mine
                      ? null
                      : () => openTindaBooking(context, ref, offer),
                ),
            ],
          ),
        ),
        _DashedCard(
          icon: Icons.inventory_2_outlined,
          title: l.tindaSellPrompt,
          subtitle: l.tindaSellPromptSub,
          onTap: () => openSellKilos(context, ref),
        ),
      ],
    );
  }
}

class _City extends StatelessWidget {
  const _City({required this.label, required this.value, this.end = false});

  final String label;
  final String value;
  final bool end;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: end ? CrossAxisAlignment.end : CrossAxisAlignment.start,
    children: [
      Text(
        label,
        style: TextStyle(color: AppColors.textSecondary, fontSize: 12),
      ),
      Text(
        value,
        style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 16),
        overflow: TextOverflow.ellipsis,
      ),
    ],
  );
}

class _ModeTile extends StatelessWidget {
  const _ModeTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.selected,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final fg = selected ? Colors.white : AppColors.textPrimary;
    return Material(
      color: selected ? const Color(0xFF2A211B) : AppColors.surface,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              Icon(icon, color: fg, size: 20),
              const SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(color: fg, fontWeight: FontWeight.w700),
                    ),
                    Text(
                      subtitle,
                      style: TextStyle(
                        color: selected
                            ? Colors.white70
                            : AppColors.textSecondary,
                        fontSize: 11.5,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DashedCard extends StatelessWidget {
  const _DashedCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(top: 4),
    child: Material(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: tindaTeal.withValues(alpha: 0.5)),
          ),
          child: Row(
            children: [
              Icon(icon, color: tindaTeal),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    Text(
                      subtitle,
                      style: TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right),
            ],
          ),
        ),
      ),
    ),
  );
}

/// TIN-1b · Trouver un transport : arrivée souhaitée, poids, qui
/// transporte, tri.
class TindaFiltersScreen extends ConsumerStatefulWidget {
  const TindaFiltersScreen({super.key, required this.query});

  final TindaQuery query;

  @override
  ConsumerState<TindaFiltersScreen> createState() => _TindaFiltersScreenState();
}

class _TindaFiltersScreenState extends ConsumerState<TindaFiltersScreen> {
  late TindaQuery _q = widget.query.kind == null
      ? widget.query.copyWith(kind: () => 'TRAVELER')
      : widget.query;
  late final _weight = TextEditingController(
    text: _q.weightKg == null ? '' : '${_q.weightKg}',
  );

  @override
  void dispose() {
    _weight.dispose();
    super.dispose();
  }

  Widget _chips<T>(
    List<T> values,
    List<String> labels,
    T current,
    ValueChanged<T> set,
  ) => Wrap(
    spacing: 8,
    runSpacing: 8,
    children: [
      for (final (i, v) in values.indexed)
        ChoiceChip(
          label: Text(labels[i]),
          selected: v == current,
          onSelected: (_) => set(v),
        ),
    ],
  );

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final pro = ref.watch(tindaStatusProvider).valueOrNull?.proEnabled ?? false;
    final kinds = <String?>[null, if (pro) 'CARRIER', 'TRAVELER'];
    final kindLabels = [l.tindaAll, if (pro) l.tindaCarriers, l.tindaTravelers];
    return TindaPage(
      title: l.tindaFiltersTitle,
      subtitle: l.tindaFiltersSubtitle,
      footer: [
        ModuleActionButton(
          label: _q.kind == 'TRAVELER' ? l.tindaSeeTravelers : l.tindaSeeOffers,
          onPressed: () => Navigator.pop(
            context,
            _q.copyWith(weightKg: () => tindaParseNumber(_weight.text)),
          ),
        ),
        TextButton(
          onPressed: () => Navigator.pop(
            context,
            TindaQuery(origin: _q.origin, destination: _q.destination),
          ),
          child: Text(l.tindaClearFilters),
        ),
      ],
      children: [
        ModuleCard(
          child: Text(
            '${_q.origin} → ${_q.destination}',
            style: const TextStyle(fontWeight: FontWeight.w700),
          ),
        ),
        TindaLabel(l.tindaArriveBefore),
        ModuleCard(
          onTap: () async {
            final now = DateTime.now();
            final picked = await showDatePicker(
              context: context,
              firstDate: now,
              lastDate: now.add(const Duration(days: 365)),
              initialDate: _q.arriveBefore ?? now.add(const Duration(days: 14)),
            );
            if (picked != null) {
              setState(() => _q = _q.copyWith(arriveBefore: () => picked));
            }
          },
          child: Row(
            children: [
              Expanded(child: Text(tindaDate(context, _q.arriveBefore))),
              const Icon(Icons.calendar_today_outlined, size: 18),
            ],
          ),
        ),
        TindaLabel(l.tindaParcelWeight),
        TextField(
          controller: _weight,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          decoration: tindaInput(l.tindaKgHint),
        ),
        TindaHint(l.tindaWeighedAtHandover),
        TindaLabel(l.tindaWhoCarries),
        _chips<String?>(
          kinds,
          kindLabels,
          _q.kind,
          (v) => setState(() => _q = _q.copyWith(kind: () => v)),
        ),
        TindaLabel(l.tindaSortBy),
        _chips<String>(
          const ['price', 'date', 'rating'],
          [l.tindaSortPrice, l.tindaSortDate, l.tindaSortRating],
          _q.sort,
          (v) => setState(() => _q = _q.copyWith(sort: v)),
        ),
      ],
    );
  }
}

/// TIN-1c · Les voyageurs du trajet, du moins cher au plus cher, et
/// l'alerte « Pas de vol à ta date ? ».
class TindaTravelersScreen extends ConsumerWidget {
  const TindaTravelersScreen({super.key, required this.query});

  final TindaQuery query;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = L.of(context);
    final status = ref.watch(tindaStatusProvider).valueOrNull;
    final offers = ref.watch(tindaOffersProvider(query));
    return TindaPage(
      title: l.tindaTravelersTitle(query.origin, query.destination),
      subtitle: [
        if (query.arriveBefore != null)
          l.tindaArriveBeforeShort(tindaDate(context, query.arriveBefore)),
        if (query.weightKg != null) tindaKg(query.weightKg),
      ].join(' · '),
      children: [
        if (status?.certified ?? false) ...[
          TindaOkBanner(l.tindaCertifiedActiveCanBook),
          const SizedBox(height: 12),
        ],
        offers.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (e, _) =>
              ModuleCallout(tone: CalloutTone.beige, text: l.tindaLoadFailed),
          data: (items) => Column(
            children: [
              for (final offer in items)
                TindaOfferCard(
                  offer: offer,
                  onBook: offer.mine
                      ? null
                      : () => openTindaBooking(context, ref, offer),
                ),
            ],
          ),
        ),
        _DashedCard(
          icon: Icons.event_outlined,
          title: l.tindaAlertPrompt,
          subtitle: l.tindaAlertPromptSub,
          onTap: () async {
            try {
              await ref.read(tindaRepositoryProvider).createAlert({
                'origin': query.origin,
                'destination': query.destination,
                if (query.arriveBefore != null)
                  'arrive_before': query.arriveBefore!
                      .toIso8601String()
                      .substring(0, 10),
                'weight_kg': ?query.weightKg,
              });
              if (context.mounted) tindaSnack(context, l.tindaAlertCreated);
            } catch (e) {
              if (context.mounted) {
                tindaSnack(context, tindaError(e, l.tindaActionFailed));
              }
            }
          },
        ),
      ],
    );
  }
}
