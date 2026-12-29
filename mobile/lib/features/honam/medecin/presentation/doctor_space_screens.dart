import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/layout/window_class.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../auth/presentation/auth_controller.dart';
import '../../../kory/presentation/kory_ui.dart';
import '../../../messaging/presentation/conversation_screen.dart';
import '../../presentation/honam_tracking.dart' show honamRelayedCall;
import '../data/medecin_models.dart';
import 'medecin_entry_widgets.dart' show medecinDaySummary;
import 'medecin_providers.dart';
import 'medecin_ui.dart';

/// L'espace médecin (Rendez-vous M0 à M3, Tablette 2). Tutoiement, comme
/// la CGV C10. Aucun prix ni paiement : l'état de l'abonnement seulement.
void openDoctorSpace(BuildContext context) => Navigator.of(
  context,
).push(MaterialPageRoute(builder: (_) => const DoctorSpaceScreen()));

DateTime _today() {
  final now = DateTime.now();
  return DateTime(now.year, now.month, now.day);
}

DateTime _mondayOf(DateTime day) => DateTime(
  day.year,
  day.month,
  day.day,
).subtract(Duration(days: day.weekday - 1));

class DoctorSpaceScreen extends ConsumerWidget {
  const DoctorSpaceScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = L.of(context);
    final async = ref.watch(doctorMeProvider);
    final me = async.valueOrNull;
    if (me == null) {
      return KoryPage(
        title: l.medecinMyAgenda,
        loading: !async.hasError,
        body: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            KoryNotice(tone: KoryTone.danger, text: l.medecinLoadFailed),
          ],
        ),
      );
    }
    if (!me.onboarded) return DoctorOnboardingScreen(profile: me);
    final wide =
        MediaQuery.sizeOf(context).width >= WindowClass.expandedMinWidth;
    return wide
        ? DoctorTabletScreen(profile: me)
        : DoctorAgendaScreen(profile: me);
  }
}

/// L'état de l'abonnement, sans montant (CGV C10 : le commercial envoie le
/// lien de paiement).
class _SubscriptionNotice extends StatelessWidget {
  const _SubscriptionNotice({required this.subscription});

  final DoctorSubscription subscription;

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final end = subscription.endsAt;
    final date = end == null ? '' : medecinDay(context, end);
    return switch (subscription.state) {
      'LATE' => KoryNotice(
        tone: KoryTone.warning,
        icon: Icons.schedule,
        text: l.medecinSubLate,
      ),
      'ACTIVE' => KoryNotice(
        tone: KoryTone.success,
        icon: Icons.verified_outlined,
        text: l.medecinSubActive(date),
      ),
      _ => KoryNotice(
        icon: Icons.card_giftcard_outlined,
        text: l.medecinSubOffered(date),
      ),
    };
  }
}

// ── M0 · Ouvrir mon agenda ──────────────────────────────────────────────

class DoctorOnboardingScreen extends ConsumerStatefulWidget {
  const DoctorOnboardingScreen({super.key, required this.profile});

  final DoctorProfile profile;

  @override
  ConsumerState<DoctorOnboardingScreen> createState() =>
      _DoctorOnboardingScreenState();
}

class _DoctorOnboardingScreenState
    extends ConsumerState<DoctorOnboardingScreen> {
  late String _specialty = widget.profile.doctor.specialty;
  late final _address = TextEditingController(
    text: widget.profile.doctor.address,
  );
  late final _price = TextEditingController(
    text: widget.profile.doctor.price?.toString() ?? '',
  );
  bool _busy = false;

  @override
  void dispose() {
    _address.dispose();
    _price.dispose();
    super.dispose();
  }

  Future<void> _continue() async {
    final l = L.of(context);
    setState(() => _busy = true);
    try {
      await ref
          .read(medecinRepositoryProvider)
          .updateProfile(
            specialty: _specialty,
            address: _address.text.trim().length >= 3
                ? _address.text.trim()
                : null,
            price: int.tryParse(_price.text.replaceAll(RegExp(r'\D'), '')),
          );
      if (!mounted) return;
      await Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) =>
              DoctorHoursScreen(profile: widget.profile, onboarding: true),
        ),
      );
      refreshDoctor(ref);
    } catch (_) {
      if (mounted) medecinToast(context, l.medecinActionFailed);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final p = widget.profile;
    return KoryPage(
      title: l.medecinOpenAgendaTitle,
      subtitle: l.medecinWithCommercial(p.commercialName),
      footer: KoryFooter(
        children: [
          KoryButton(
            label: l.actionContinue,
            busy: _busy,
            onPressed: _busy ? null : _continue,
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
        children: [
          Text(
            l.medecinOpenAgendaIntro,
            style: TextStyle(color: AppColors.textSecondary),
          ),
          KorySection(l.medecinOrdreNumber),
          KoryCard(
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    p.ordreNumber,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                ),
                const KoryVerifiedPill(),
              ],
            ),
          ),
          const SizedBox(height: 4),
          Text(
            l.medecinOrdreSeen(p.commercialName),
            style: TextStyle(fontSize: 12.5, color: AppColors.textSecondary),
          ),
          KorySection(l.medecinSpecialtyLabel),
          DropdownButtonFormField<String>(
            initialValue: _specialty,
            items: [
              for (final s in const [
                'GENERALIST',
                'PEDIATRICIAN',
                'GYNECOLOGIST',
                'DENTIST',
                'OPHTHALMOLOGIST',
                'CARDIOLOGIST',
                'DERMATOLOGIST',
                'ENT',
                'OTHER',
              ])
                DropdownMenuItem(value: s, child: Text(medecinSpecialty(l, s))),
            ],
            onChanged: (v) => setState(() => _specialty = v ?? _specialty),
            decoration: _field(),
          ),
          KorySection(l.medecinCabinetAddress),
          TextField(controller: _address, decoration: _field()),
          KorySection(l.medecinConsultationPrice),
          TextField(
            controller: _price,
            keyboardType: TextInputType.number,
            decoration: _field(
              suffix: p.doctor.currency == 'XOF' || p.doctor.currency == 'XAF'
                  ? 'FCFA'
                  : p.doctor.currency,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            l.medecinPriceHelp,
            style: TextStyle(fontSize: 12.5, color: AppColors.textSecondary),
          ),
        ],
      ),
    );
  }
}

InputDecoration _field({String? suffix, String? label}) => InputDecoration(
  labelText: label,
  suffixText: suffix,
  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
);

// ── M1 · Mon agenda ─────────────────────────────────────────────────────

class DoctorAgendaScreen extends ConsumerStatefulWidget {
  const DoctorAgendaScreen({super.key, required this.profile});

  final DoctorProfile profile;

  @override
  ConsumerState<DoctorAgendaScreen> createState() => _DoctorAgendaScreenState();
}

class _DoctorAgendaScreenState extends ConsumerState<DoctorAgendaScreen> {
  DateTime _day = _today();

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final async = ref.watch(doctorAgendaProvider(_day));
    final day = async.valueOrNull;
    final monday = _mondayOf(_day);
    return KoryPage(
      title: l.medecinMyAgenda,
      subtitle: widget.profile.doctor.name,
      actions: [
        IconButton(
          tooltip: l.medecinHoursTitle,
          icon: Icon(Icons.schedule, color: AppColors.textPrimary),
          onPressed: () => Navigator.of(context).push(
            MaterialPageRoute(
              builder: (_) => DoctorHoursScreen(profile: widget.profile),
            ),
          ),
        ),
        IconButton(
          tooltip: l.medecinPickDate,
          icon: Icon(
            Icons.calendar_month_outlined,
            color: AppColors.textPrimary,
          ),
          onPressed: () async {
            final picked = await showDatePicker(
              context: context,
              initialDate: _day,
              firstDate: _today().subtract(const Duration(days: 60)),
              lastDate: _today().add(const Duration(days: 120)),
            );
            if (picked != null) setState(() => _day = picked);
          },
        ),
      ],
      footer: KoryFooter(
        children: [
          KoryButtonPair(
            first: KoryButton(
              label: l.medecinAddAppointment,
              onPressed: () => _addPhone(context, ref, _day),
            ),
            second: KoryButton(
              label: l.medecinBlockMoment,
              outlined: true,
              onPressed: () => _addBlock(context, ref, _day),
            ),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async => refreshDoctor(ref),
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
          children: [
            Row(
              children: [
                IconButton(
                  tooltip: l.medecinPreviousWeek,
                  icon: const Icon(Icons.chevron_left),
                  onPressed: () => setState(
                    () => _day = _day.subtract(const Duration(days: 7)),
                  ),
                ),
                for (var i = 0; i < 6; i++)
                  Expanded(
                    child: _DayButton(
                      day: monday.add(Duration(days: i)),
                      selected: monday.add(Duration(days: i)) == _day,
                      onTap: () =>
                          setState(() => _day = monday.add(Duration(days: i))),
                    ),
                  ),
                IconButton(
                  tooltip: l.medecinNextWeek,
                  icon: const Icon(Icons.chevron_right),
                  onPressed: () =>
                      setState(() => _day = _day.add(const Duration(days: 7))),
                ),
              ],
            ),
            const SizedBox(height: 8),
            _SubscriptionNotice(subscription: widget.profile.subscription),
            const SizedBox(height: 8),
            if (day != null)
              Text(
                medecinDaySummary(l, day),
                style: TextStyle(fontSize: 13, color: AppColors.textSecondary),
              ),
            const SizedBox(height: 8),
            if (async.hasError && day == null)
              KoryNotice(tone: KoryTone.danger, text: l.medecinLoadFailed)
            else if (day == null)
              const Padding(
                padding: EdgeInsets.all(32),
                child: Center(child: CircularProgressIndicator()),
              )
            else if (day.entries.isEmpty)
              KoryNotice(text: l.medecinClosedDay, icon: Icons.event_busy)
            else
              KoryRowsCard(
                padding: EdgeInsets.zero,
                children: [
                  for (final e in day.entries)
                    _AgendaRow(
                      entry: e,
                      onTap: () => _onEntry(context, ref, _day, e),
                    ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}

class _DayButton extends StatelessWidget {
  const _DayButton({
    required this.day,
    required this.selected,
    required this.onTap,
  });

  final DateTime day;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final parts = medecinShortDay(context, day).split(' ');
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 2),
      child: Material(
        color: selected ? AppColors.textPrimary : AppColors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(color: AppColors.border),
        ),
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Column(
              children: [
                Text(
                  parts.first,
                  maxLines: 1,
                  style: TextStyle(
                    fontSize: 11,
                    color: selected
                        ? AppColors.background
                        : AppColors.textSecondary,
                  ),
                ),
                Text(
                  '${day.day}',
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    color: selected
                        ? AppColors.background
                        : AppColors.textPrimary,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

String _entryTitle(L l, AgendaEntry e) => switch (e.kind) {
  'FREE' => l.medecinFree,
  'BLOCKED' => l.medecinBlocked,
  _ => e.appointment?.name ?? l.medecinPatient,
};

String _entrySub(L l, AgendaEntry e) {
  if (e.kind == 'FREE') {
    return e.bookable ? l.medecinBookableOnline : l.medecinNotBookable;
  }
  if (e.kind == 'BLOCKED') return e.label ?? l.medecinBlockedSub;
  final a = e.appointment!;
  if (a.status == 'NO_SHOW') return l.medecinStatusNoShow;
  if (!a.online) return l.medecinTakenByPhone;
  return a.isNew ? l.medecinBookedOnPokouNew : l.medecinBookedOnPokou;
}

Color _entryColor(AgendaEntry e) => switch (e.kind) {
  'FREE' => MedecinColors.jadeTint,
  'BLOCKED' => MedecinColors.blockedTint,
  _ => e.appointment!.online ? AppColors.surface : MedecinColors.phoneTint,
};

class _AgendaRow extends StatelessWidget {
  const _AgendaRow({required this.entry, required this.onTap});

  final AgendaEntry entry;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final t = entry.time.split(':');
    final time = medecinTime(
      context,
      DateTime(2000, 1, 1, int.parse(t[0]), int.parse(t[1])),
    );
    return Material(
      color: _entryColor(entry),
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          child: Row(
            children: [
              SizedBox(
                width: 64,
                child: Text(
                  time,
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
              ),
              Container(
                width: 3,
                height: 34,
                color: entry.kind == 'BLOCKED'
                    ? AppColors.textMuted
                    : (entry.kind == 'FREE'
                          ? MedecinColors.jade
                          : AppColors.accentPrimary),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _entryTitle(l, entry),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    Text(
                      _entrySub(l, entry),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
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
        ),
      ),
    );
  }
}

Future<void> _onEntry(
  BuildContext context,
  WidgetRef ref,
  DateTime day,
  AgendaEntry e,
) async {
  final l = L.of(context);
  if (e.kind == 'APPOINTMENT' && e.appointment != null) {
    await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) =>
            DoctorAppointmentScreen(appointmentId: e.appointment!.id),
      ),
    );
    refreshDoctor(ref);
  } else if (e.kind == 'FREE') {
    final t = e.time.split(':');
    await _addPhone(
      context,
      ref,
      day,
      at: TimeOfDay(hour: int.parse(t[0]), minute: int.parse(t[1])),
    );
  } else if (e.kind == 'BLOCKED' && e.blockId != null) {
    final remove = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l.medecinUnblockTitle),
        content: Text(e.label ?? l.medecinBlockedSub),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: Text(l.actionCancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: Text(l.medecinUnblock),
          ),
        ],
      ),
    );
    if (remove != true) return;
    try {
      await ref.read(medecinRepositoryProvider).deleteBlock(e.blockId!);
      refreshDoctor(ref);
    } catch (_) {
      if (context.mounted) medecinToast(context, l.medecinActionFailed);
    }
  }
}

DateTime _at(DateTime day, TimeOfDay t) =>
    DateTime(day.year, day.month, day.day, t.hour, t.minute);

/// « Ajouter un rendez-vous » pris par téléphone.
Future<void> _addPhone(
  BuildContext context,
  WidgetRef ref,
  DateTime day, {
  TimeOfDay? at,
}) async {
  final l = L.of(context);
  final result =
      await showModalBottomSheet<({DateTime start, String name, String phone})>(
        context: context,
        isScrollControlled: true,
        showDragHandle: true,
        builder: (_) => _PhoneAppointmentSheet(day: day, at: at),
      );
  if (result == null) return;
  try {
    await ref
        .read(medecinRepositoryProvider)
        .addPhoneAppointment(
          start: result.start,
          name: result.name,
          phone: result.phone,
        );
    refreshDoctor(ref);
    if (context.mounted) medecinToast(context, l.medecinAppointmentAdded);
  } catch (e) {
    if (context.mounted) medecinToast(context, medecinError(l, e));
  }
}

class _PhoneAppointmentSheet extends StatefulWidget {
  const _PhoneAppointmentSheet({required this.day, this.at});

  final DateTime day;
  final TimeOfDay? at;

  @override
  State<_PhoneAppointmentSheet> createState() => _PhoneAppointmentSheetState();
}

class _PhoneAppointmentSheetState extends State<_PhoneAppointmentSheet> {
  late DateTime _day = widget.day;
  late TimeOfDay _time = widget.at ?? const TimeOfDay(hour: 9, minute: 0);
  final _name = TextEditingController();
  final _phone = TextEditingController();

  @override
  void dispose() {
    _name.dispose();
    _phone.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    return Padding(
      padding: EdgeInsets.fromLTRB(
        20,
        0,
        20,
        16 + MediaQuery.viewInsetsOf(context).bottom,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            l.medecinAddAppointment,
            style: const TextStyle(
              fontFamily: 'Outfit',
              fontSize: 20,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 12),
          _DateTimeRow(
            day: _day,
            time: _time,
            onDay: (d) => setState(() => _day = d),
            onTime: (t) => setState(() => _time = t),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _name,
            maxLength: 80,
            textCapitalization: TextCapitalization.words,
            decoration: _field(label: l.medecinPatientName),
          ),
          TextField(
            controller: _phone,
            keyboardType: TextInputType.phone,
            maxLength: 32,
            decoration: _field(label: l.medecinPatientPhoneOptional),
          ),
          const SizedBox(height: 8),
          FilledButton(
            onPressed: () {
              if (_name.text.trim().length < 2) return;
              Navigator.pop(context, (
                start: _at(_day, _time),
                name: _name.text.trim(),
                phone: _phone.text.trim(),
              ));
            },
            child: Text(l.actionAdd),
          ),
        ],
      ),
    );
  }
}

class _DateTimeRow extends StatelessWidget {
  const _DateTimeRow({
    required this.day,
    required this.time,
    required this.onDay,
    required this.onTime,
    this.label,
  });

  final DateTime day;
  final TimeOfDay time;
  final ValueChanged<DateTime> onDay;
  final ValueChanged<TimeOfDay> onTime;
  final String? label;

  @override
  Widget build(BuildContext context) => Row(
    children: [
      if (label != null) SizedBox(width: 56, child: Text(label!)),
      Expanded(
        child: OutlinedButton.icon(
          icon: const Icon(Icons.event, size: 18),
          label: Text(medecinShortDay(context, day)),
          onPressed: () async {
            final picked = await showDatePicker(
              context: context,
              initialDate: day,
              firstDate: _today().subtract(const Duration(days: 1)),
              lastDate: _today().add(const Duration(days: 180)),
            );
            if (picked != null) onDay(picked);
          },
        ),
      ),
      const SizedBox(width: 8),
      Expanded(
        child: OutlinedButton.icon(
          icon: const Icon(Icons.schedule, size: 18),
          label: Text(medecinTime(context, _at(day, time))),
          onPressed: () async {
            final picked = await showTimePicker(
              context: context,
              initialTime: time,
            );
            if (picked != null) onTime(picked);
          },
        ),
      ),
    ],
  );
}

/// « Bloquer un moment » (BLOCK) ou « Ajouter une absence » (ABSENCE).
Future<void> _addBlock(
  BuildContext context,
  WidgetRef ref,
  DateTime day, {
  bool absence = false,
}) async {
  final l = L.of(context);
  final result =
      await showModalBottomSheet<
        ({DateTime start, DateTime end, String label})
      >(
        context: context,
        isScrollControlled: true,
        showDragHandle: true,
        builder: (_) => _BlockSheet(day: day, absence: absence),
      );
  if (result == null) return;
  try {
    final cancelled = await ref
        .read(medecinRepositoryProvider)
        .addBlock(
          kind: absence ? 'ABSENCE' : 'BLOCK',
          start: result.start,
          end: result.end,
          label: result.label,
        );
    refreshDoctor(ref);
    if (context.mounted) {
      medecinToast(
        context,
        cancelled > 0
            ? l.medecinAbsenceCancelled(cancelled)
            : l.medecinBlockSaved,
      );
    }
  } catch (e) {
    if (context.mounted) {
      medecinToast(
        context,
        absence ? l.medecinActionFailed : l.medecinBlockConflict,
      );
    }
  }
}

class _BlockSheet extends StatefulWidget {
  const _BlockSheet({required this.day, required this.absence});

  final DateTime day;
  final bool absence;

  @override
  State<_BlockSheet> createState() => _BlockSheetState();
}

class _BlockSheetState extends State<_BlockSheet> {
  late DateTime _startDay = widget.day;
  late DateTime _endDay = widget.day;
  late TimeOfDay _start = widget.absence
      ? const TimeOfDay(hour: 0, minute: 0)
      : const TimeOfDay(hour: 10, minute: 0);
  late TimeOfDay _end = widget.absence
      ? const TimeOfDay(hour: 23, minute: 59)
      : const TimeOfDay(hour: 11, minute: 0);
  final _label = TextEditingController();

  @override
  void dispose() {
    _label.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    return Padding(
      padding: EdgeInsets.fromLTRB(
        20,
        0,
        20,
        16 + MediaQuery.viewInsetsOf(context).bottom,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            widget.absence ? l.medecinAddAbsence : l.medecinBlockMoment,
            style: const TextStyle(
              fontFamily: 'Outfit',
              fontSize: 20,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            widget.absence ? l.medecinAbsenceHelp : l.medecinBlockHelp,
            style: TextStyle(fontSize: 13, color: AppColors.textSecondary),
          ),
          const SizedBox(height: 12),
          _DateTimeRow(
            label: l.medecinFrom,
            day: _startDay,
            time: _start,
            onDay: (d) => setState(() {
              _startDay = d;
              if (_endDay.isBefore(d)) _endDay = d;
            }),
            onTime: (t) => setState(() => _start = t),
          ),
          const SizedBox(height: 8),
          _DateTimeRow(
            label: l.medecinTo,
            day: _endDay,
            time: _end,
            onDay: (d) => setState(() => _endDay = d),
            onTime: (t) => setState(() => _end = t),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _label,
            maxLength: 80,
            decoration: _field(
              label: widget.absence
                  ? l.medecinAbsenceLabel
                  : l.medecinBlockLabel,
            ),
          ),
          FilledButton(
            onPressed: () {
              final start = _at(_startDay, _start);
              final end = _at(_endDay, _end);
              if (!end.isAfter(start)) return;
              Navigator.pop(context, (
                start: start,
                end: end,
                label: _label.text.trim(),
              ));
            },
            child: Text(l.actionSave),
          ),
        ],
      ),
    );
  }
}

// ── M2 · Mes horaires ───────────────────────────────────────────────────

class DoctorHoursScreen extends ConsumerStatefulWidget {
  const DoctorHoursScreen({
    super.key,
    required this.profile,
    this.onboarding = false,
  });

  final DoctorProfile profile;
  final bool onboarding;

  @override
  ConsumerState<DoctorHoursScreen> createState() => _DoctorHoursScreenState();
}

class _DoctorHoursScreenState extends ConsumerState<DoctorHoursScreen> {
  late final Map<String, List<List<String>>> _hours = {
    for (final d in medecinDays)
      d: [
        for (final r in widget.profile.weeklyHours[d] ?? const <List<String>>[])
          [...r],
      ],
  };
  late int _slot = widget.profile.slotMinutes > 0
      ? widget.profile.slotMinutes
      : 30;
  late int _cutoff = widget.profile.cutoffMinutes;
  bool _busy = false;

  static const _slots = [10, 15, 20, 30, 45, 60];
  static const _cutoffs = [0, 30, 60, 120, 240, 1440];

  String _dayName(L l, String d) => switch (d) {
    'MON' => l.medecinMonday,
    'TUE' => l.medecinTuesday,
    'WED' => l.medecinWednesday,
    'THU' => l.medecinThursday,
    'FRI' => l.medecinFriday,
    'SAT' => l.medecinSaturday,
    _ => l.medecinSunday,
  };

  String _range(BuildContext context, List<String> r) {
    DateTime t(String v) {
      final p = v.split(':');
      return DateTime(2000, 1, 1, int.parse(p[0]), int.parse(p[1]));
    }

    return '${medecinTime(context, t(r[0]))} – ${medecinTime(context, t(r[1]))}';
  }

  String _cutoffLabel(L l, int m) => m == 0
      ? l.medecinCutoffNone
      : m >= 60
      ? l.medecinCutoffHours(m ~/ 60)
      : l.medecinCutoffMinutes(m);

  Future<List<String>?> _pickRange(List<String>? current) async {
    TimeOfDay parse(String v) {
      final p = v.split(':');
      return TimeOfDay(hour: int.parse(p[0]), minute: int.parse(p[1]));
    }

    String fmt(TimeOfDay t) =>
        '${t.hour.toString().padLeft(2, '0')}:${t.minute.toString().padLeft(2, '0')}';
    final start = await showTimePicker(
      context: context,
      initialTime: parse(current?[0] ?? '08:00'),
      helpText: L.of(context).medecinFrom,
    );
    if (start == null || !mounted) return null;
    final end = await showTimePicker(
      context: context,
      initialTime: parse(current?[1] ?? '12:00'),
      helpText: L.of(context).medecinTo,
    );
    if (end == null) return null;
    if (end.hour * 60 + end.minute <= start.hour * 60 + start.minute) {
      return null;
    }
    return [fmt(start), fmt(end)];
  }

  Future<void> _save() async {
    final l = L.of(context);
    setState(() => _busy = true);
    try {
      await ref
          .read(medecinRepositoryProvider)
          .saveHours(hours: _hours, slotMinutes: _slot, cutoffMinutes: _cutoff);
      refreshDoctor(ref);
      if (!mounted) return;
      medecinToast(context, l.medecinHoursSaved);
      Navigator.of(context).pop();
    } catch (_) {
      if (mounted) medecinToast(context, l.medecinHoursInvalid);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    return KoryPage(
      title: l.medecinHoursTitle,
      subtitle: l.medecinSpaceTitle,
      footer: KoryFooter(
        children: [
          KoryButton(
            label: l.actionSave,
            busy: _busy,
            onPressed: _busy ? null : _save,
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
        children: [
          KorySection(l.medecinDaysAndHours),
          KoryRowsCard(
            children: [
              for (final d in medecinDays)
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 8,
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        width: 96,
                        child: Padding(
                          padding: const EdgeInsets.only(top: 8),
                          child: Text(
                            _dayName(l, d),
                            style: const TextStyle(fontWeight: FontWeight.w600),
                          ),
                        ),
                      ),
                      Expanded(
                        child: Wrap(
                          alignment: WrapAlignment.end,
                          spacing: 6,
                          runSpacing: 4,
                          children: [
                            if (_hours[d]!.isEmpty)
                              Padding(
                                padding: const EdgeInsets.only(top: 8),
                                child: Text(
                                  l.medecinClosed,
                                  style: TextStyle(
                                    color: AppColors.textSecondary,
                                  ),
                                ),
                              ),
                            for (final (i, r) in _hours[d]!.indexed)
                              InputChip(
                                label: Text(_range(context, r)),
                                onPressed: () async {
                                  final picked = await _pickRange(r);
                                  if (picked != null) {
                                    setState(() => _hours[d]![i] = picked);
                                  }
                                },
                                onDeleted: () =>
                                    setState(() => _hours[d]!.removeAt(i)),
                              ),
                            if (_hours[d]!.length < 4)
                              IconButton(
                                tooltip: l.medecinAddRange,
                                icon: const Icon(Icons.add_circle_outline),
                                onPressed: () async {
                                  final picked = await _pickRange(null);
                                  if (picked != null) {
                                    setState(() => _hours[d]!.add(picked));
                                  }
                                },
                              ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
          KorySection(l.medecinOnlineBooking),
          KoryRowsCard(
            children: [
              ListTile(
                title: Text(l.medecinSlotDuration),
                trailing: DropdownButton<int>(
                  value: _slots.contains(_slot) ? _slot : 30,
                  underline: const SizedBox.shrink(),
                  items: [
                    for (final m in _slots)
                      DropdownMenuItem(
                        value: m,
                        child: Text(l.medecinMinutes(m)),
                      ),
                  ],
                  onChanged: (v) => setState(() => _slot = v ?? _slot),
                ),
              ),
              ListTile(
                title: Text(l.medecinBookUntil),
                trailing: DropdownButton<int>(
                  value: _cutoffs.contains(_cutoff) ? _cutoff : 120,
                  underline: const SizedBox.shrink(),
                  items: [
                    for (final m in _cutoffs)
                      DropdownMenuItem(
                        value: m,
                        child: Text(_cutoffLabel(l, m)),
                      ),
                  ],
                  onChanged: (v) => setState(() => _cutoff = v ?? _cutoff),
                ),
              ),
            ],
          ),
          if (!widget.onboarding) ...[
            const SizedBox(height: 12),
            KoryCard(
              onTap: () => _addBlock(context, ref, _today(), absence: true),
              child: Row(
                children: [
                  const Icon(Icons.block),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l.medecinAddAbsence,
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                        Text(
                          l.medecinAbsenceHelp,
                          style: TextStyle(
                            fontSize: 12.5,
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
          ],
        ],
      ),
    );
  }
}

// ── M3 · Un rendez-vous ─────────────────────────────────────────────────

final _doctorAppointmentProvider = FutureProvider.autoDispose
    .family<DoctorAppointment, int>((ref, id) {
      return ref.watch(medecinRepositoryProvider).doctorAppointment(id);
    });

class DoctorAppointmentScreen extends ConsumerWidget {
  const DoctorAppointmentScreen({super.key, required this.appointmentId});

  final int appointmentId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = L.of(context);
    final async = ref.watch(_doctorAppointmentProvider(appointmentId));
    final a = async.valueOrNull;
    return KoryPage(
      title: l.medecinAppointmentTitle,
      subtitle: l.medecinMyAgenda,
      loading: a == null && !async.hasError,
      body: a == null
          ? ListView(
              padding: const EdgeInsets.all(16),
              children: [
                KoryNotice(tone: KoryTone.danger, text: l.medecinLoadFailed),
              ],
            )
          : DoctorAppointmentPanel(
              appointment: a,
              onChanged: () {
                ref.invalidate(_doctorAppointmentProvider(appointmentId));
                refreshDoctor(ref);
              },
            ),
    );
  }
}

/// Le détail d'un rendez-vous et ses gestes ; chaque geste prévient le
/// patient. Partagé par le téléphone (M3) et la tablette (colonne de droite).
class DoctorAppointmentPanel extends ConsumerWidget {
  const DoctorAppointmentPanel({
    super.key,
    required this.appointment,
    required this.onChanged,
  });

  final DoctorAppointment appointment;
  final VoidCallback onChanged;

  Future<void> _move(BuildContext context, WidgetRef ref) async {
    final l = L.of(context);
    final day = await showDatePicker(
      context: context,
      initialDate: appointment.local,
      firstDate: _today(),
      lastDate: _today().add(const Duration(days: 120)),
    );
    if (day == null || !context.mounted) return;
    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(appointment.local),
    );
    if (time == null) return;
    try {
      await ref
          .read(medecinRepositoryProvider)
          .doctorMove(appointment.id, _at(day, time));
      onChanged();
      if (context.mounted) medecinToast(context, l.medecinPatientWarned);
    } catch (e) {
      if (context.mounted) medecinToast(context, medecinError(l, e));
    }
  }

  Future<void> _cancel(BuildContext context, WidgetRef ref) async {
    final l = L.of(context);
    final ok = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l.medecinCancelTitle),
        content: Text(l.medecinDoctorCancelBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: Text(l.medecinKeep),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: Text(l.medecinCancelAction),
          ),
        ],
      ),
    );
    if (ok != true) return;
    try {
      await ref.read(medecinRepositoryProvider).doctorCancel(appointment.id);
      onChanged();
      if (context.mounted) {
        medecinToast(context, l.medecinPatientWarned);
        if (Navigator.of(context).canPop() &&
            MediaQuery.sizeOf(context).width < WindowClass.expandedMinWidth) {
          Navigator.of(context).pop();
        }
      }
    } catch (e) {
      if (context.mounted) medecinToast(context, medecinError(l, e));
    }
  }

  Future<void> _absent(BuildContext context, WidgetRef ref) async {
    final l = L.of(context);
    try {
      await ref.read(medecinRepositoryProvider).markAbsent(appointment.id);
      onChanged();
    } catch (e) {
      if (context.mounted) medecinToast(context, medecinError(l, e));
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = L.of(context);
    final a = appointment;
    final name = a.name ?? l.medecinPatient;
    final origin = a.online
        ? (a.firstVisit ? l.medecinBookedFirstVisit : l.medecinBookedOnPokou)
        : l.medecinTakenByPhone;
    final myId = ref.watch(authControllerProvider).user?.id;
    final patientId = a.patientUserId;
    final booked = a.isBooked;
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
      children: [
        KoryCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  KoryAvatar(name),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          name,
                          style: const TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 16,
                          ),
                        ),
                        Text(
                          [origin, ?a.phone].join(' · '),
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
              const SizedBox(height: 10),
              Text(
                medecinWhen(context, a.local),
                style: const TextStyle(
                  fontFamily: 'Outfit',
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                ),
              ),
              if (!booked)
                Text(switch (a.status) {
                  'NO_SHOW' => l.medecinStatusNoShow,
                  'CANCELLED_PATIENT' => l.medecinStatusCancelledByPatient,
                  _ => l.medecinStatusCancelledByCabinet,
                }, style: TextStyle(color: AppColors.textSecondary)),
            ],
          ),
        ),
        const SizedBox(height: 12),
        KoryRowsCard(
          children: [
            if (patientId != null && myId != null)
              ListTile(
                leading: const Icon(Icons.chat_bubble_outline),
                title: Text(l.medecinWrite),
                subtitle: Text(l.medecinWriteSub),
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => ConversationScreen(
                      myUserId: myId,
                      contactUserId: patientId,
                      contactName: name,
                    ),
                  ),
                ),
              ),
            if (patientId != null)
              ListTile(
                leading: const Icon(Icons.call_outlined),
                title: Text(l.medecinCall),
                subtitle: Text(l.medecinCallSub),
                onTap: () => honamRelayedCall(context, ref, patientId),
              ),
            if (booked) ...[
              ListTile(
                leading: const Icon(Icons.event_repeat),
                title: Text(l.medecinMove),
                subtitle: Text(l.medecinMoveSub(name)),
                onTap: () => _move(context, ref),
              ),
              ListTile(
                leading: Icon(Icons.block, color: AppColors.securityCritical),
                title: Text(l.medecinCancelAction),
                subtitle: Text(l.medecinCancelSub(name)),
                onTap: () => _cancel(context, ref),
              ),
              ListTile(
                enabled: a.canMarkAbsent,
                leading: const Icon(Icons.person_off_outlined),
                title: Text(l.medecinAbsent),
                subtitle: Text(l.medecinAbsentSub),
                onTap: () => _absent(context, ref),
              ),
            ],
          ],
        ),
        const SizedBox(height: 12),
        KoryNotice(icon: Icons.info_outline, text: l.medecinEachChangeSent),
      ],
    );
  }
}

// ── Tablette 2 · la semaine ─────────────────────────────────────────────

class DoctorTabletScreen extends ConsumerStatefulWidget {
  const DoctorTabletScreen({super.key, required this.profile});

  final DoctorProfile profile;

  @override
  ConsumerState<DoctorTabletScreen> createState() => _DoctorTabletScreenState();
}

class _DoctorTabletScreenState extends ConsumerState<DoctorTabletScreen> {
  DateTime _monday = _mondayOf(_today());
  int? _selected;

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final async = ref.watch(doctorWeekProvider(_monday));
    final days = async.valueOrNull;
    final me = ref.watch(doctorMeProvider).valueOrNull ?? widget.profile;
    final today = days?.where((d) => d.date == _today()).firstOrNull;
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(width: 240, child: _TabletMenu(profile: me)),
            VerticalDivider(width: 1, color: AppColors.border),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
                    child: Row(
                      children: [
                        IconButton(
                          tooltip: l.medecinPreviousWeek,
                          icon: const Icon(Icons.chevron_left),
                          onPressed: () => setState(
                            () => _monday = _monday.subtract(
                              const Duration(days: 7),
                            ),
                          ),
                        ),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                l.medecinWeekOf(medecinDay(context, _monday)),
                                style: const TextStyle(
                                  fontFamily: 'Outfit',
                                  fontSize: 22,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              if (today != null)
                                Text(
                                  medecinDaySummary(l, today),
                                  style: TextStyle(
                                    color: AppColors.textSecondary,
                                  ),
                                ),
                            ],
                          ),
                        ),
                        IconButton(
                          tooltip: l.medecinNextWeek,
                          icon: const Icon(Icons.chevron_right),
                          onPressed: () => setState(
                            () =>
                                _monday = _monday.add(const Duration(days: 7)),
                          ),
                        ),
                        const SizedBox(width: 8),
                        OutlinedButton.icon(
                          icon: const Icon(Icons.lock_outline, size: 18),
                          label: Text(l.medecinBlockMoment),
                          onPressed: () => _addBlock(context, ref, _today()),
                        ),
                        const SizedBox(width: 8),
                        FilledButton.icon(
                          icon: const Icon(Icons.add, size: 18),
                          label: Text(l.medecinAddAppointment),
                          onPressed: () => _addPhone(context, ref, _today()),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: days == null
                        ? Center(
                            child: async.hasError
                                ? Text(l.medecinLoadFailed)
                                : const CircularProgressIndicator(),
                          )
                        : _WeekGrid(
                            days: days,
                            selected: _selected,
                            onAppointment: (id) =>
                                setState(() => _selected = id),
                            onFree: (day, e) => _onEntry(context, ref, day, e),
                          ),
                  ),
                ],
              ),
            ),
            VerticalDivider(width: 1, color: AppColors.border),
            SizedBox(
              width: 340,
              child: _selected == null
                  ? Center(
                      child: Padding(
                        padding: const EdgeInsets.all(24),
                        child: Text(
                          l.medecinPickAppointment,
                          textAlign: TextAlign.center,
                          style: TextStyle(color: AppColors.textSecondary),
                        ),
                      ),
                    )
                  : Consumer(
                      builder: (context, ref, _) {
                        final a = ref.watch(
                          _doctorAppointmentProvider(_selected!),
                        );
                        return a.when(
                          data: (appointment) => DoctorAppointmentPanel(
                            appointment: appointment,
                            onChanged: () {
                              ref.invalidate(
                                _doctorAppointmentProvider(_selected!),
                              );
                              refreshDoctor(ref);
                            },
                          ),
                          loading: () =>
                              const Center(child: CircularProgressIndicator()),
                          error: (_, _) =>
                              Center(child: Text(l.medecinLoadFailed)),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TabletMenu extends ConsumerWidget {
  const _TabletMenu({required this.profile});

  final DoctorProfile profile;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = L.of(context);
    final newCount = profile.today?.newOnline ?? 0;
    final open = profile.doctor.onlineOpen;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ListTile(
          leading: const BackButton(),
          title: Text(
            l.medecinServiceName,
            style: const TextStyle(fontWeight: FontWeight.w700),
          ),
          subtitle: Text(profile.doctor.name),
        ),
        ListTile(
          selected: true,
          leading: const Icon(Icons.calendar_month_outlined),
          title: Text(l.medecinMenuAgenda),
        ),
        ListTile(
          leading: const Icon(Icons.people_outline),
          title: Text(l.medecinMenuAppointments),
          trailing: newCount > 0
              ? CircleAvatar(
                  radius: 11,
                  backgroundColor: AppColors.accentPrimary,
                  child: Text(
                    '$newCount',
                    style: const TextStyle(fontSize: 11, color: Colors.white),
                  ),
                )
              : null,
          onTap: () => Navigator.of(context).push(
            MaterialPageRoute(
              builder: (_) => DoctorAgendaScreen(profile: profile),
            ),
          ),
        ),
        ListTile(
          leading: const Icon(Icons.schedule),
          title: Text(l.medecinHoursTitle),
          onTap: () => Navigator.of(context).push(
            MaterialPageRoute(
              builder: (_) => DoctorHoursScreen(profile: profile),
            ),
          ),
        ),
        ListTile(
          leading: const Icon(Icons.person_outline),
          title: Text(l.medecinMenuAccount),
          onTap: () => Navigator.of(context).push(
            MaterialPageRoute(
              builder: (_) => DoctorOnboardingScreen(profile: profile),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(12),
          child: _SubscriptionNotice(subscription: profile.subscription),
        ),
        const Spacer(),
        Padding(
          padding: const EdgeInsets.all(12),
          child: SwitchListTile(
            value: open,
            title: Text(
              open ? l.medecinOnlineOpen : l.medecinOnlineClosedShort,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
            subtitle: Text(l.medecinUntilCutoff(profile.cutoffMinutes ~/ 60)),
            onChanged: (v) async {
              try {
                await ref.read(medecinRepositoryProvider).setOnline(v);
                refreshDoctor(ref);
              } catch (_) {
                if (context.mounted) {
                  medecinToast(context, l.medecinActionFailed);
                }
              }
            },
          ),
        ),
      ],
    );
  }
}

/// La semaine en grille : une colonne par jour, une ligne par heure de
/// créneau, avec la légende Pokou · Téléphone · Bloqué · Libre.
class _WeekGrid extends StatelessWidget {
  const _WeekGrid({
    required this.days,
    required this.selected,
    required this.onAppointment,
    required this.onFree,
  });

  final List<AgendaDay> days;
  final int? selected;
  final ValueChanged<int> onAppointment;
  final void Function(DateTime day, AgendaEntry entry) onFree;

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final shown = days.where((d) => d.date.weekday <= 6).toList();
    final times = <String>{
      for (final d in shown)
        for (final e in d.entries) e.time,
    }.toList()..sort();
    AgendaEntry? at(AgendaDay d, String t) =>
        d.entries.where((e) => e.time == t).firstOrNull;
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              const SizedBox(width: 56),
              for (final d in shown)
                Expanded(
                  child: Container(
                    margin: const EdgeInsets.all(3),
                    padding: const EdgeInsets.symmetric(vertical: 6),
                    decoration: BoxDecoration(
                      color: d.date == _today()
                          ? AppColors.textPrimary
                          : AppColors.surface,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: AppColors.border),
                    ),
                    child: Text(
                      medecinShortDay(context, d.date),
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 12.5,
                        color: d.date == _today()
                            ? AppColors.background
                            : AppColors.textPrimary,
                      ),
                    ),
                  ),
                ),
            ],
          ),
          for (final t in times)
            Row(
              children: [
                SizedBox(
                  width: 56,
                  child: Text(
                    t,
                    style: TextStyle(
                      fontSize: 12,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ),
                for (final d in shown)
                  Expanded(
                    child: Builder(
                      builder: (context) {
                        final e = at(d, t);
                        final isSel =
                            e?.appointment != null &&
                            e!.appointment!.id == selected;
                        return Container(
                          height: 34,
                          margin: const EdgeInsets.all(3),
                          child: e == null
                              ? const SizedBox.shrink()
                              : Material(
                                  color: isSel
                                      ? MedecinColors.jade
                                      : _entryColor(e),
                                  borderRadius: BorderRadius.circular(8),
                                  child: InkWell(
                                    borderRadius: BorderRadius.circular(8),
                                    onTap: () => e.appointment != null
                                        ? onAppointment(e.appointment!.id)
                                        : onFree(d.date, e),
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 6,
                                      ),
                                      child: Align(
                                        alignment: Alignment.centerLeft,
                                        child: Text(
                                          e.kind == 'FREE'
                                              ? ''
                                              : _entryTitle(l, e),
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: TextStyle(
                                            fontSize: 12,
                                            fontWeight: FontWeight.w600,
                                            color: isSel
                                                ? Colors.white
                                                : AppColors.textPrimary,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                        );
                      },
                    ),
                  ),
              ],
            ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 16,
            children: [
              _Legend(color: AppColors.surface, label: l.medecinLegendPokou),
              _Legend(
                color: MedecinColors.phoneTint,
                label: l.medecinLegendPhone,
              ),
              _Legend(
                color: MedecinColors.blockedTint,
                label: l.medecinBlocked,
              ),
              _Legend(color: MedecinColors.jadeTint, label: l.medecinFree),
            ],
          ),
        ],
      ),
    );
  }
}

class _Legend extends StatelessWidget {
  const _Legend({required this.color, required this.label});

  final Color color;
  final String label;

  @override
  Widget build(BuildContext context) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      Container(
        width: 14,
        height: 14,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(4),
          border: Border.all(color: AppColors.border),
        ),
      ),
      const SizedBox(width: 6),
      Text(
        label,
        style: TextStyle(fontSize: 12, color: AppColors.textSecondary),
      ),
    ],
  );
}
