import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:share_plus/share_plus.dart';

import '../../../core/theme/app_colors.dart';
import '../../../l10n/app_localizations.dart';
import '../../honam/presentation/honam_ui.dart';
import '../../modules/shared/module_ui.dart';
import '../../officine/presentation/officine_ui.dart';
import '../application/djembe_offline_gate.dart';
import '../data/djembe_models.dart';
import '../data/djembe_repository.dart';
import 'djembe_ui.dart';

/// Djembé · 5. Espace organisateur : ventes et versement (DJE-5). Ouvert
/// par un commercial sur un compte Pokou certifié Pro (DJB-04).
class DjembeOrganizerScreen extends ConsumerWidget {
  const DjembeOrganizerScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = L.of(context);
    final async = ref.watch(djembeOrganizerProvider);
    final organizer = async.valueOrNull;
    if (organizer == null) {
      return OfficinePage(
        title: l.djembeOrganizerEntry,
        children: [
          if (async.isLoading)
            const Padding(
              padding: EdgeInsets.all(40),
              child: Center(child: CircularProgressIndicator()),
            )
          else
            ModuleEmptyState(
              icon: Icons.cloud_off,
              title: l.honamFailed,
              message: async.hasError
                  ? officineError(l, async.error!)
                  : l.modulesCheckNetwork,
            ),
        ],
      );
    }
    final upcoming = organizer.shows.where((s) => !s.cancelled).toList();
    final current = upcoming.isEmpty ? null : upcoming.last;
    return OfficinePage(
      title: organizer.name,
      subtitle: l.djembeOrganizerSpace,
      onRefresh: () async => ref.invalidate(djembeOrganizerProvider),
      primary: current == null
          ? null
          : HonamPrimaryButton(
              label: l.djembeControlEntries,
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => DjembeControlScreen(show: current),
                ),
              ),
            ),
      children: [
        ModuleCallout(tone: CalloutTone.green, text: l.djembeOrganizerOpened),
        if (organizer.amountOwed > 0) ...[
          const SizedBox(height: 8),
          ModuleCallout(
            tone: CalloutTone.red,
            text: l.djembeOwed(formatMoney(organizer.amountOwed)),
          ),
        ],
        if (organizer.firstYearUntil != null) ...[
          const SizedBox(height: 8),
          Text(
            l.djembeFirstYear(djembeDate(context, organizer.firstYearUntil!)),
            style: TextStyle(fontSize: 12, color: AppColors.textSecondary),
          ),
        ],
        const SizedBox(height: 10),
        if (organizer.shows.isEmpty)
          ModuleEmptyState(
            icon: Icons.theater_comedy_outlined,
            title: l.djembeNoShowsYet,
            message: l.djembeFreeCommission,
          ),
        for (final show in organizer.shows) ...[
          _ShowSalesCard(show: show),
          const SizedBox(height: 10),
        ],
        ModuleCallout(tone: CalloutTone.beige, text: l.djembePayoutNote),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: OfficineOutlineButton(
                label: l.djembeCreateShow,
                icon: Icons.add,
                onPressed: organizer.canOpenBoxOffice
                    ? () => Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => const DjembeCreateShowScreen(),
                        ),
                      )
                    : null,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: OfficineOutlineButton(
                label: l.djembeShare,
                icon: Icons.share_outlined,
                onPressed: current == null
                    ? null
                    : () => Share.share(
                        '${current.title} · ${current.venue} · ${djembeDate(context, current.startsAt)} — Djembé, Pokou',
                      ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _ShowSalesCard extends ConsumerWidget {
  const _ShowSalesCard({required this.show});

  final DjembeShow show;

  Future<void> _cancel(BuildContext context, WidgetRef ref) async {
    final l = L.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final controller = TextEditingController();
    final reason = await showDialog<String>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l.djembeCancelShow),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(l.djembePayoutNote, style: const TextStyle(fontSize: 13)),
            const SizedBox(height: 10),
            TextField(
              controller: controller,
              decoration: InputDecoration(labelText: l.djembeCancelReason),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text(l.actionCancel),
          ),
          FilledButton(
            onPressed: () =>
                Navigator.pop(dialogContext, controller.text.trim()),
            child: Text(l.djembeConfirm),
          ),
        ],
      ),
    );
    controller.dispose();
    if (reason == null || reason.length < 3) return;
    try {
      await ref.read(djembeRepositoryProvider).cancelShow(show.id, reason);
      ref.invalidate(djembeOrganizerProvider);
    } catch (e) {
      messenger.showSnackBar(SnackBar(content: Text(officineError(l, e))));
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = L.of(context);
    final sales = show.sales;
    final ratio = sales == null || sales.capacity == 0
        ? 0.0
        : sales.sold / sales.capacity;
    return ModuleCard(
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '${show.title} · ${djembeDate(context, show.startsAt)}',
            style: const TextStyle(fontWeight: FontWeight.w700),
          ),
          if (show.cancelled)
            Padding(
              padding: const EdgeInsets.only(top: 4),
              child: OfficineTag(l.djembeCancelled, tone: OfficineTone.danger),
            ),
          if (sales != null) ...[
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: Text(
                    l.djembeSold(sales.sold),
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                ),
                Text(
                  l.djembeOutOf(sales.capacity),
                  style: TextStyle(color: AppColors.textMuted),
                ),
              ],
            ),
            const SizedBox(height: 6),
            ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(
                value: ratio.clamp(0, 1),
                minHeight: 6,
                color: AppColors.brandOr,
                backgroundColor: AppColors.surfaceElevated,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              [
                for (final c in sales.byCategory) '${c.name} ${c.sold}',
              ].join(' · '),
              style: TextStyle(fontSize: 12, color: AppColors.textSecondary),
            ),
            const Divider(height: 20),
            DjembeAmountLine(l.djembeSales, formatMoney(sales.gross)),
            DjembeAmountLine(
              l.djembeCommission,
              formatMoney(sales.commission),
              negative: true,
            ),
            DjembeAmountLine(
              l.djembePaymentFees,
              formatMoney(sales.paymentFees),
              negative: true,
            ),
            DjembeAmountLine(
              l.djembePaidAfter,
              formatMoney(sales.paidNet ?? sales.net),
              strong: true,
            ),
          ],
          if (!show.cancelled && show.startsAt.isAfter(DateTime.now()))
            Align(
              alignment: AlignmentDirectional.centerEnd,
              child: TextButton(
                onPressed: () => _cancel(context, ref),
                child: Text(
                  l.djembeCancelShow,
                  style: const TextStyle(color: AppColors.feedbackDanger),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// « Créer un spectacle » : la billetterie s'ouvre à l'enregistrement.
class DjembeCreateShowScreen extends ConsumerStatefulWidget {
  const DjembeCreateShowScreen({super.key});

  @override
  ConsumerState<DjembeCreateShowScreen> createState() =>
      _DjembeCreateShowScreenState();
}

class _CategoryDraft {
  final name = TextEditingController();
  final price = TextEditingController();
  final capacity = TextEditingController();

  void dispose() {
    name.dispose();
    price.dispose();
    capacity.dispose();
  }
}

class _DjembeCreateShowScreenState
    extends ConsumerState<DjembeCreateShowScreen> {
  final _title = TextEditingController();
  final _artist = TextEditingController();
  final _venue = TextEditingController();
  final _city = TextEditingController();
  String _category = 'CONCERT';
  DateTime? _startsAt;
  final List<_CategoryDraft> _categories = [_CategoryDraft()];
  bool _busy = false;

  @override
  void dispose() {
    for (final c in [_title, _artist, _venue, _city]) {
      c.dispose();
    }
    for (final c in _categories) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final day = await showDatePicker(
      context: context,
      firstDate: now,
      lastDate: now.add(const Duration(days: 730)),
      initialDate: _startsAt ?? now.add(const Duration(days: 7)),
    );
    if (day == null || !mounted) return;
    final time = await showTimePicker(
      context: context,
      initialTime: const TimeOfDay(hour: 20, minute: 0),
    );
    if (time == null) return;
    setState(
      () => _startsAt = DateTime(
        day.year,
        day.month,
        day.day,
        time.hour,
        time.minute,
      ),
    );
  }

  Future<void> _save() async {
    final l = L.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final navigator = Navigator.of(context);
    final categories = [
      for (final c in _categories)
        if (c.name.text.trim().isNotEmpty &&
            int.tryParse(c.capacity.text) != null)
          {
            'name': c.name.text.trim(),
            'price': int.tryParse(c.price.text) ?? 0,
            'capacity': int.parse(c.capacity.text),
          },
    ];
    if (_title.text.trim().length < 2 ||
        _venue.text.trim().length < 2 ||
        _city.text.trim().length < 2 ||
        _startsAt == null ||
        categories.isEmpty) {
      messenger.showSnackBar(SnackBar(content: Text(l.djembeFillAll)));
      return;
    }
    setState(() => _busy = true);
    try {
      await ref.read(djembeRepositoryProvider).createShow({
        'title': _title.text.trim(),
        if (_artist.text.trim().isNotEmpty) 'artist': _artist.text.trim(),
        'category': _category,
        'venue': _venue.text.trim(),
        'city': _city.text.trim(),
        'starts_at': _startsAt!.toUtc().toIso8601String(),
        'categories': categories,
      });
      HapticFeedback.lightImpact();
      ref.invalidate(djembeOrganizerProvider);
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
    InputDecoration deco(String label) =>
        InputDecoration(labelText: label, border: const OutlineInputBorder());
    return OfficinePage(
      title: l.djembeCreateShow,
      primary: HonamPrimaryButton(
        label: l.djembeOpenBoxOffice,
        busy: _busy,
        onPressed: _busy ? null : _save,
      ),
      children: [
        TextField(controller: _title, decoration: deco(l.djembeFieldTitle)),
        const SizedBox(height: 10),
        TextField(controller: _artist, decoration: deco(l.djembeFieldArtist)),
        const SizedBox(height: 10),
        DropdownButtonFormField<String>(
          initialValue: _category,
          decoration: deco(l.djembeFieldType),
          items: [
            DropdownMenuItem(value: 'CONCERT', child: Text(l.djembeCatConcert)),
            DropdownMenuItem(value: 'HUMOUR', child: Text(l.djembeCatHumour)),
            DropdownMenuItem(value: 'THEATRE', child: Text(l.djembeCatTheatre)),
            DropdownMenuItem(
              value: 'FESTIVAL',
              child: Text(l.djembeCatFestival),
            ),
            DropdownMenuItem(value: 'AUTRE', child: Text(l.djembeCatOther)),
          ],
          onChanged: (v) => setState(() => _category = v ?? 'CONCERT'),
        ),
        const SizedBox(height: 10),
        TextField(controller: _venue, decoration: deco(l.djembeFieldVenue)),
        const SizedBox(height: 10),
        TextField(controller: _city, decoration: deco(l.djembeFieldCity)),
        const SizedBox(height: 10),
        OfficineOutlineButton(
          icon: Icons.event_outlined,
          label: _startsAt == null
              ? l.djembeFieldDate
              : '${djembeDate(context, _startsAt!)} · ${djembeTime(context, _startsAt!)}',
          onPressed: _pickDate,
        ),
        ModuleSectionTitle(l.djembeYourTickets),
        for (final draft in _categories)
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Row(
              children: [
                Expanded(
                  flex: 3,
                  child: TextField(
                    controller: draft.name,
                    decoration: deco(l.djembeFieldCategory),
                  ),
                ),
                const SizedBox(width: 6),
                Expanded(
                  flex: 2,
                  child: TextField(
                    controller: draft.price,
                    keyboardType: TextInputType.number,
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    decoration: deco(l.djembeFieldPrice),
                  ),
                ),
                const SizedBox(width: 6),
                Expanded(
                  flex: 2,
                  child: TextField(
                    controller: draft.capacity,
                    keyboardType: TextInputType.number,
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    decoration: deco(l.djembeFieldCapacity),
                  ),
                ),
              ],
            ),
          ),
        if (_categories.length < 8)
          TextButton.icon(
            onPressed: () => setState(() => _categories.add(_CategoryDraft())),
            icon: const Icon(Icons.add),
            label: Text(l.djembeAddCategory),
          ),
        const SizedBox(height: 8),
        ModuleCallout(tone: CalloutTone.beige, text: l.djembePriceIsPaid),
      ],
    );
  }
}

/// Djembé · 6. Contrôle des entrées (DJE-6, DJB-05). La liste des billets
/// est chargée avant l'ouverture des portes : chaque code est vérifié sur
/// le téléphone, sans réseau ; les entrées partent au serveur dès que le
/// réseau revient. Un billet déjà entré est refusé, avec l'heure et la
/// porte.
class DjembeControlScreen extends ConsumerStatefulWidget {
  const DjembeControlScreen({super.key, required this.show});

  final DjembeShow show;

  @override
  ConsumerState<DjembeControlScreen> createState() =>
      _DjembeControlScreenState();
}

class _DjembeControlScreenState extends ConsumerState<DjembeControlScreen> {
  DjembeOfflineGate? _gate;
  DjembeEntryResult? _last;
  final List<DjembeEntryResult> _history = [];
  String? _lastRaw;
  DateTime _lastAt = DateTime.fromMillisecondsSinceEpoch(0);
  bool _loading = false;
  String? _notice;

  DjembeRepository get _repo => ref.read(djembeRepositoryProvider);

  @override
  void initState() {
    super.initState();
    _restore();
  }

  Future<void> _restore() async {
    final saved = await _repo.savedGate(widget.show.id);
    if (!mounted) return;
    setState(() => _gate = saved);
    await _load(silent: saved != null);
  }

  Future<void> _load({bool silent = false}) async {
    setState(() => _loading = true);
    try {
      final gate = _gate;
      if (gate != null) await _repo.syncGate(gate);
      final fresh = await _repo.loadGate(widget.show.id);
      if (mounted) setState(() => _gate = fresh);
    } catch (e) {
      if (!silent && mounted) {
        setState(() => _notice = officineError(L.of(context), e));
      }
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _onDetect(BarcodeCapture capture) async {
    for (final barcode in capture.barcodes) {
      final raw = barcode.rawValue;
      if (raw == null || !raw.startsWith('DJB1:')) continue;
      final now = DateTime.now();
      // Le même code lu deux fois de suite par la caméra : une seule entrée.
      if (raw == _lastRaw && now.difference(_lastAt).inSeconds < 3) return;
      _lastRaw = raw;
      _lastAt = now;
      await _check(raw, now);
      return;
    }
  }

  Future<void> _check(String raw, DateTime now) async {
    final l = L.of(context);
    final gate = _gate;
    DjembeEntryResult result;
    if (gate != null) {
      result = gate.check(raw, now: now, gate: l.djembeGateDefault);
      await _repo.saveGate(gate);
      // Le réseau, s'il est là : l'entrée part tout de suite.
      _repo.syncGate(gate).ignore();
    } else {
      try {
        result = await _repo.checkOnline(
          widget.show.id,
          raw,
          l.djembeGateDefault,
        );
      } catch (e) {
        if (mounted) setState(() => _notice = officineError(l, e));
        return;
      }
    }
    if (result.valid) {
      HapticFeedback.lightImpact();
    } else {
      HapticFeedback.heavyImpact();
    }
    if (mounted) {
      setState(() {
        _last = result;
        _history.insert(0, result);
        if (_history.length > 30) _history.removeLast();
      });
    }
  }

  Future<void> _typeCode() async {
    final controller = TextEditingController();
    final raw = await showDialog<String>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(L.of(dialogContext).djembeTypeCode),
        content: TextField(controller: controller, autofocus: true),
        actions: [
          FilledButton(
            onPressed: () =>
                Navigator.pop(dialogContext, controller.text.trim()),
            child: Text(L.of(dialogContext).djembeConfirm),
          ),
        ],
      ),
    );
    controller.dispose();
    if (raw != null && raw.isNotEmpty) await _check(raw, DateTime.now());
  }

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final gate = _gate;
    final last = _last;
    return OfficinePage(
      title: l.djembeControlTitle,
      subtitle: '${widget.show.title} · ${l.djembeGateDefault}',
      actions: [
        IconButton(
          tooltip: l.djembeTypeCode,
          icon: const Icon(Icons.keyboard_outlined),
          onPressed: _typeCode,
        ),
      ],
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(18),
          child: SizedBox(
            height: 230,
            child: Stack(
              fit: StackFit.expand,
              children: [
                MobileScanner(
                  onDetect: _onDetect,
                  errorBuilder: (context, error) => ColoredBox(
                    color: AppColors.brandEbene,
                    child: Center(
                      child: Text(
                        l.djembeAimCode,
                        style: const TextStyle(color: Colors.white),
                      ),
                    ),
                  ),
                ),
                IgnorePointer(
                  child: Center(
                    child: Container(
                      width: 160,
                      height: 160,
                      decoration: BoxDecoration(
                        border: Border.all(color: AppColors.brandOr, width: 3),
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                  ),
                ),
                Positioned(
                  bottom: 10,
                  left: 0,
                  right: 0,
                  child: Text(
                    l.djembeAimCode,
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: Colors.white, fontSize: 12),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        if (last != null) DjembeEntryBanner(result: last),
        if (_notice != null) ...[
          const SizedBox(height: 8),
          ModuleCallout(tone: CalloutTone.amber, text: _notice!),
        ],
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: Text(
                l.djembeEntries,
                style: TextStyle(color: AppColors.textSecondary),
              ),
            ),
            if (gate != null)
              Text(
                l.djembeEntriesCount(gate.entered, gate.total),
                style: const TextStyle(fontWeight: FontWeight.w700),
              ),
          ],
        ),
        const SizedBox(height: 8),
        for (final entry in _history) _EntryRow(result: entry),
        const SizedBox(height: 10),
        if (gate == null)
          HonamPrimaryButton(
            label: l.djembeLoadList,
            icon: Icons.download_outlined,
            busy: _loading,
            onPressed: _loading ? null : () => _load(),
          )
        else if (gate.pending.isNotEmpty)
          OfficineOutlineButton(
            label:
                '${l.djembePendingSync(gate.pending.length)} · ${l.djembeSyncNow}',
            icon: Icons.cloud_upload_outlined,
            onPressed: _loading ? null : () => _load(),
          ),
        const SizedBox(height: 8),
        Text(
          gate == null ? l.djembeListNotYet : l.djembeOfflineNote,
          style: TextStyle(fontSize: 12, color: AppColors.textMuted),
        ),
      ],
    );
  }
}

class DjembeEntryBanner extends StatelessWidget {
  const DjembeEntryBanner({super.key, required this.result});

  final DjembeEntryResult result;

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final (
      Color color,
      IconData icon,
      String title,
      String detail,
    ) = switch (result.result) {
      'VALID' => (
        AppColors.feedbackSuccess,
        Icons.check,
        l.djembeValid,
        '${result.category ?? ''} · ${result.holderName ?? ''} · ${l.djembeTicketOf(result.seq ?? 1, result.count ?? 1, result.category ?? '')}',
      ),
      'ALREADY_USED' => (
        AppColors.feedbackDanger,
        Icons.close,
        l.djembeAlreadyUsed,
        l.djembeAlreadyUsedAt(
          result.usedAt == null ? '—' : djembeTime(context, result.usedAt!),
          result.usedGate ?? l.djembeGateDefault,
        ),
      ),
      _ => (
        AppColors.feedbackDanger,
        Icons.close,
        l.djembeInvalid,
        l.djembeInvalidHint,
      ),
    };
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: color,
            child: Icon(icon, color: Colors.white),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    color: color,
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(
                  detail,
                  style: TextStyle(
                    fontSize: 12.5,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _EntryRow extends StatelessWidget {
  const _EntryRow({required this.result});

  final DjembeEntryResult result;

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final ok = result.valid;
    final time = result.usedAt == null
        ? '—'
        : djembeTime(context, result.usedAt!);
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: CircleAvatar(
        backgroundColor:
            (ok ? AppColors.feedbackSuccess : AppColors.feedbackDanger)
                .withValues(alpha: 0.12),
        child: Icon(
          ok ? Icons.check : Icons.close,
          color: ok ? AppColors.feedbackSuccess : AppColors.feedbackDanger,
        ),
      ),
      title: Text(
        ok
            ? '${result.category ?? ''} · ${result.holderName ?? ''}'
            : l.djembeAlreadyUsed,
        style: TextStyle(
          fontWeight: FontWeight.w600,
          color: ok ? null : AppColors.feedbackDanger,
        ),
      ),
      subtitle: Text(
        ok ? l.djembeEntryValidated(time) : l.djembeEntryRefused(time),
      ),
    );
  }
}
