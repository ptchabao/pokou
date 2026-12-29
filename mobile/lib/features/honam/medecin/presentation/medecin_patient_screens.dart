import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../core/location/pokou_location.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../kory/presentation/kory_ui.dart';
import '../data/medecin_models.dart';
import 'medecin_providers.dart';
import 'medecin_ui.dart';

/// Ouvre la recherche des médecins (RDV-1).
void openMedecinSearch(BuildContext context) => Navigator.of(
  context,
).push(MaterialPageRoute(builder: (_) => const MedecinSearchScreen()));

void openMyAppointments(BuildContext context) => Navigator.of(
  context,
).push(MaterialPageRoute(builder: (_) => const MedecinAppointmentsScreen()));

/// Rendez-vous · 1. Prendre rendez-vous : « Médecin, spécialité ou
/// quartier », filtres, fiches triées par distance avec leurs prochains
/// créneaux libres. Pas de mise en avant payante.
class MedecinSearchScreen extends ConsumerStatefulWidget {
  const MedecinSearchScreen({super.key});

  @override
  ConsumerState<MedecinSearchScreen> createState() =>
      _MedecinSearchScreenState();
}

class _MedecinSearchScreenState extends ConsumerState<MedecinSearchScreen> {
  final _query = TextEditingController();
  String _q = '';
  String? _specialty;
  Position? _position;

  @override
  void initState() {
    super.initState();
    _quietPosition();
  }

  /// La position, si elle est déjà permise : sans fenêtre à l'ouverture.
  Future<void> _quietPosition() async {
    try {
      final permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.always ||
          permission == LocationPermission.whileInUse) {
        final position = await Geolocator.getLastKnownPosition();
        if (mounted && position != null) setState(() => _position = position);
      }
    } catch (_) {}
  }

  Future<void> _askPosition() async {
    final position = await obtainPosition(context);
    if (mounted && position != null) setState(() => _position = position);
  }

  @override
  void dispose() {
    _query.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final key = (
      q: _q,
      specialty: _specialty,
      lat: _position?.latitude,
      lng: _position?.longitude,
    );
    final async = ref.watch(doctorSearchProvider(key));
    return KoryPage(
      title: l.medecinBookTitle,
      subtitle: l.medecinHonamDoctors,
      actions: [
        IconButton(
          tooltip: l.medecinMyAppointments,
          icon: Icon(Icons.event_note_outlined, color: AppColors.textPrimary),
          onPressed: () => openMyAppointments(context),
        ),
      ],
      body: RefreshIndicator(
        onRefresh: () async => ref.invalidate(doctorSearchProvider),
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
          children: [
            TextField(
              controller: _query,
              textInputAction: TextInputAction.search,
              onSubmitted: (v) => setState(() => _q = v.trim()),
              decoration: InputDecoration(
                hintText: l.medecinSearchHint,
                prefixIcon: const Icon(Icons.search),
                suffixIcon: IconButton(
                  tooltip: l.medecinAroundMe,
                  icon: Icon(
                    _position == null
                        ? Icons.location_searching
                        : Icons.my_location,
                    color: _position == null ? null : MedecinColors.jade,
                  ),
                  onPressed: _askPosition,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
            ),
            const SizedBox(height: 10),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  for (final s in medecinFilterSpecialties)
                    Padding(
                      padding: const EdgeInsetsDirectional.only(end: 8),
                      child: ChoiceChip(
                        label: Text(medecinSpecialty(l, s)),
                        selected: _specialty == s,
                        onSelected: (on) =>
                            setState(() => _specialty = on ? s : null),
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            if (async.isLoading && !async.hasValue)
              const Padding(
                padding: EdgeInsets.all(32),
                child: Center(child: CircularProgressIndicator()),
              )
            else if (async.hasError)
              KoryNotice(tone: KoryTone.danger, text: l.medecinLoadFailed)
            else if (async.value!.isEmpty)
              KoryNotice(text: l.medecinNoDoctor, icon: Icons.info_outline)
            else ...[
              for (final doctor in async.value!)
                Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: _DoctorCard(doctor: doctor),
                ),
              Text(
                l.medecinTapSlot,
                style: TextStyle(fontSize: 13, color: AppColors.textSecondary),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _DoctorCard extends StatelessWidget {
  const _DoctorCard({required this.doctor});

  final MedecinDoctor doctor;

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    return KoryCard(
      onTap: () => Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) => MedecinDoctorScreen(doctorId: doctor.id),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              MedecinAvatar(doctor.name),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      doctor.name,
                      style: const TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 16,
                      ),
                    ),
                    Text(
                      medecinDoctorLine(l, doctor),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 13,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          if (doctor.nextSlots.isEmpty)
            Text(
              l.medecinNoSlotSoon,
              style: TextStyle(fontSize: 13, color: AppColors.textSecondary),
            )
          else
            Row(
              children: [
                for (final (i, slot) in doctor.nextSlots.indexed) ...[
                  if (i > 0) const SizedBox(width: 8),
                  Expanded(
                    child: MedecinSlotChip(
                      label:
                          '${medecinShortDay(context, slot).split(' ').first} '
                          '${medecinTime(context, slot)}',
                      onTap: () => openMedecinConfirm(context, doctor, slot),
                    ),
                  ),
                ],
              ],
            ),
        ],
      ),
    );
  }
}

/// La fiche d'un médecin et tous ses créneaux libres, jour par jour.
///
/// [moving] : on choisit un nouveau créneau pour ce rendez-vous (Déplacer).
class MedecinDoctorScreen extends ConsumerStatefulWidget {
  const MedecinDoctorScreen({super.key, required this.doctorId, this.moving});

  final int doctorId;
  final MedecinAppointment? moving;

  @override
  ConsumerState<MedecinDoctorScreen> createState() =>
      _MedecinDoctorScreenState();
}

class _MedecinDoctorScreenState extends ConsumerState<MedecinDoctorScreen> {
  int _day = 0;
  bool _busy = false;

  Future<void> _pick(MedecinDoctor doctor, DateTime slot) async {
    final moving = widget.moving;
    if (moving == null) {
      openMedecinConfirm(context, doctor, slot);
      return;
    }
    final l = L.of(context);
    final ok = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l.medecinMoveTitle),
        content: Text(l.medecinMoveBody(medecinWhen(context, slot))),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: Text(l.actionCancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: Text(l.actionConfirm),
          ),
        ],
      ),
    );
    if (ok != true || !mounted) return;
    setState(() => _busy = true);
    try {
      await ref.read(medecinRepositoryProvider).move(moving.id, slot);
      refreshPatient(ref);
      if (!mounted) return;
      medecinToast(context, l.medecinMoved);
      Navigator.of(context).pop();
    } catch (e) {
      if (mounted) medecinToast(context, medecinError(l, e));
      ref.invalidate(doctorPageProvider(widget.doctorId));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final async = ref.watch(doctorPageProvider(widget.doctorId));
    final page = async.valueOrNull;
    return KoryPage(
      title: widget.moving != null
          ? l.medecinMoveChoose
          : (page?.doctor.name ?? l.medecinBookTitle),
      subtitle: page == null
          ? l.medecinHonamDoctors
          : medecinDoctorLine(l, page.doctor),
      loading: page == null && !async.hasError,
      body: async.hasError
          ? ListView(
              padding: const EdgeInsets.all(16),
              children: [
                KoryNotice(tone: KoryTone.danger, text: l.medecinLoadFailed),
              ],
            )
          : page == null
          ? const SizedBox.shrink()
          : _body(context, l, page),
    );
  }

  Widget _body(BuildContext context, L l, MedecinDoctorPage page) {
    final days = page.days;
    final index = _day.clamp(0, days.isEmpty ? 0 : days.length - 1);
    final day = days.isEmpty ? null : days[index];
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
      children: [
        KoryCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                [?page.doctor.cabinet, page.doctor.address].join(' · '),
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
              if (page.doctor.price != null) ...[
                const SizedBox(height: 4),
                Text(
                  l.medecinConsultationPaid(
                    medecinPrice(page.doctor.price!, page.doctor.currency),
                  ),
                  style: TextStyle(color: AppColors.textSecondary),
                ),
              ],
            ],
          ),
        ),
        const SizedBox(height: 14),
        if (!page.doctor.onlineOpen)
          KoryNotice(text: l.medecinOnlineClosed, icon: Icons.info_outline)
        else ...[
          SizedBox(
            height: 64,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: days.length,
              separatorBuilder: (_, _) => const SizedBox(width: 8),
              itemBuilder: (context, i) {
                final date = DateTime.parse(days[i].date);
                final selected = i == index;
                return ChoiceChip(
                  selected: selected,
                  onSelected: (_) => setState(() => _day = i),
                  label: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(medecinShortDay(context, date)),
                      Text(
                        l.medecinSlotsCount(days[i].slots.length),
                        style: const TextStyle(fontSize: 11),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 14),
          if (day == null || day.slots.isEmpty)
            KoryNotice(text: l.medecinNoSlotThatDay, icon: Icons.event_busy)
          else
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final t in day.slots)
                  SizedBox(
                    width: 92,
                    child: MedecinSlotChip(
                      label: medecinTime(context, medecinLocal(day.date, t)),
                      onTap: _busy
                          ? () {}
                          : () => _pick(page.doctor, medecinLocal(day.date, t)),
                    ),
                  ),
              ],
            ),
          const SizedBox(height: 14),
          Text(
            l.medecinTapSlot,
            style: TextStyle(fontSize: 13, color: AppColors.textSecondary),
          ),
        ],
      ],
    );
  }
}

void openMedecinConfirm(
  BuildContext context,
  MedecinDoctor doctor,
  DateTime slot,
) => Navigator.of(context).push(
  MaterialPageRoute(
    builder: (_) => MedecinConfirmScreen(doctor: doctor, slot: slot),
  ),
);

/// L'accord exprès avant la première réservation (cahier, section 20 :
/// consentement explicite et horodaté). `true` si la personne l'a donné.
Future<bool> ensureMedecinConsent(BuildContext context, WidgetRef ref) async {
  final status = await ref.read(medecinStatusProvider.future);
  if (status?.consent ?? false) return true;
  if (!context.mounted) return false;
  final l = L.of(context);
  final accepted = await showModalBottomSheet<bool>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (sheetContext) => SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              l.medecinConsentTitle,
              style: const TextStyle(
                fontFamily: 'Outfit',
                fontSize: 20,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 10),
            Text(l.medecinConsentBody),
            const SizedBox(height: 16),
            FilledButton(
              onPressed: () => Navigator.pop(sheetContext, true),
              child: Text(l.medecinConsentAccept),
            ),
            TextButton(
              onPressed: () => Navigator.pop(sheetContext, false),
              child: Text(l.actionCancel),
            ),
          ],
        ),
      ),
    ),
  );
  if (accepted != true) return false;
  try {
    await ref.read(medecinRepositoryProvider).giveConsent();
    ref.invalidate(medecinStatusProvider);
    return true;
  } catch (_) {
    if (context.mounted) medecinToast(context, l.medecinActionFailed);
    return false;
  }
}

/// Rendez-vous · 2. Confirmer : réservé tout de suite, sans validation du
/// médecin, aucun paiement dans Pokou.
class MedecinConfirmScreen extends ConsumerStatefulWidget {
  const MedecinConfirmScreen({
    super.key,
    required this.doctor,
    required this.slot,
  });

  final MedecinDoctor doctor;
  final DateTime slot;

  @override
  ConsumerState<MedecinConfirmScreen> createState() =>
      _MedecinConfirmScreenState();
}

class _MedecinConfirmScreenState extends ConsumerState<MedecinConfirmScreen> {
  bool _relative = false;
  final _name = TextEditingController();
  bool _busy = false;

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  Future<void> _confirm() async {
    final l = L.of(context);
    if (_relative && _name.text.trim().length < 2) {
      medecinToast(context, l.medecinRelativeNameNeeded);
      return;
    }
    if (!await ensureMedecinConsent(context, ref) || !mounted) return;
    setState(() => _busy = true);
    try {
      final appointment = await ref
          .read(medecinRepositoryProvider)
          .book(
            doctorId: widget.doctor.id,
            slot: widget.slot,
            forRelative: _relative,
            relativeName: _name.text.trim(),
          );
      refreshPatient(ref);
      if (!mounted) return;
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (_) => MedecinBookedScreen(appointment: appointment),
        ),
      );
    } catch (e) {
      if (mounted) medecinToast(context, medecinError(l, e));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final d = widget.doctor;
    return KoryPage(
      title: l.medecinConfirmTitle,
      subtitle: d.name,
      footer: KoryFooter(
        children: [
          KoryButton(
            label: l.medecinConfirmButton,
            busy: _busy,
            onPressed: _busy ? null : _confirm,
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
        children: [
          KoryCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    MedecinAvatar(d.name, size: 40),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            d.name,
                            style: const TextStyle(fontWeight: FontWeight.w700),
                          ),
                          Text(
                            medecinSpecialty(l, d.specialty),
                            style: TextStyle(
                              fontSize: 13,
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  medecinWhen(context, widget.slot),
                  style: const TextStyle(
                    fontFamily: 'Outfit',
                    fontSize: 21,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  [
                    d.cabinet ?? d.address,
                    if (d.distanceKm != null)
                      l.medecinDistanceKm(d.distanceKm!.toStringAsFixed(1)),
                  ].join(', '),
                  style: TextStyle(color: AppColors.textSecondary),
                ),
                if (d.price != null)
                  Text(
                    l.medecinConsultationPaid(
                      medecinPrice(d.price!, d.currency),
                    ),
                    style: TextStyle(color: AppColors.textSecondary),
                  ),
              ],
            ),
          ),
          KorySection(l.medecinForWhom),
          KoryButtonPair(
            first: _WhoButton(
              label: l.medecinForMe,
              selected: !_relative,
              onTap: () => setState(() => _relative = false),
            ),
            second: _WhoButton(
              label: l.medecinForRelative,
              selected: _relative,
              onTap: () => setState(() => _relative = true),
            ),
          ),
          if (_relative) ...[
            const SizedBox(height: 10),
            TextField(
              controller: _name,
              maxLength: 80,
              textCapitalization: TextCapitalization.words,
              decoration: InputDecoration(
                labelText: l.medecinRelativeName,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ],
          const SizedBox(height: 12),
          KoryNotice(icon: Icons.info_outline, text: l.medecinCabinetSees),
        ],
      ),
    );
  }
}

class _WhoButton extends StatelessWidget {
  const _WhoButton({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Material(
    color: selected ? AppColors.textPrimary : AppColors.surface,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(14),
      side: BorderSide(color: AppColors.border),
    ),
    child: InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 14),
        child: Text(
          label,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontWeight: FontWeight.w700,
            color: selected ? AppColors.background : AppColors.textPrimary,
          ),
        ),
      ),
    ),
  );
}

/// Rendez-vous · 3. C'est réservé.
class MedecinBookedScreen extends StatelessWidget {
  const MedecinBookedScreen({super.key, required this.appointment});

  final MedecinAppointment appointment;

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final d = appointment.doctor;
    return KoryPage(
      title: l.medecinAppointmentTitle,
      subtitle: l.medecinHonamDoctors,
      footer: KoryFooter(
        children: [
          KoryButton(
            label: l.medecinAddToCalendar,
            onPressed: () => addAppointmentToCalendar(context, appointment),
          ),
          KoryButton(
            label: l.medecinSeeMyAppointments,
            quiet: true,
            onPressed: () => Navigator.of(context).pushReplacement(
              MaterialPageRoute(
                builder: (_) => const MedecinAppointmentsScreen(),
              ),
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
        children: [
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: MedecinColors.jadeTint,
              borderRadius: BorderRadius.circular(22),
            ),
            child: Column(
              children: [
                const CircleAvatar(
                  radius: 28,
                  backgroundColor: Color(0xFF1E7A46),
                  child: Icon(Icons.check, color: Colors.white, size: 30),
                ),
                const SizedBox(height: 14),
                Text(
                  l.medecinBooked,
                  style: const TextStyle(
                    fontFamily: 'Outfit',
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  medecinWhen(context, appointment.local),
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  [d.name, ?d.cabinet].join(' · '),
                  textAlign: TextAlign.center,
                  style: TextStyle(color: AppColors.textSecondary),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          KoryRowsCard(
            children: [
              ListTile(
                leading: const Icon(Icons.notifications_none),
                title: Text(l.medecinReminders),
                subtitle: Text(l.medecinRemindersWhen),
              ),
              ListTile(
                leading: const Icon(Icons.place_outlined),
                title: Text(l.medecinDirections),
                subtitle: Text(d.address),
                onTap: () => openDirections(d),
              ),
            ],
          ),
          const SizedBox(height: 12),
          KoryNotice(icon: Icons.info_outline, text: l.medecinChangeRule),
        ],
      ),
    );
  }
}

/// « Itinéraire » : l'application de cartes du téléphone.
Future<void> openDirections(MedecinDoctor d) async {
  final query = d.latitude != null && d.longitude != null
      ? '${d.latitude},${d.longitude}'
      : [d.address, d.city].join(', ');
  final uri = Uri.https('www.google.com', '/maps/search/', {
    'api': '1',
    'query': query,
  });
  await launchUrl(uri, mode: LaunchMode.externalApplication);
}

/// « Ajouter à mon calendrier » (MED-06) : un fichier .ics partagé —
/// l'agenda du téléphone l'ouvre, sans permission d'accès au calendrier.
/// Le titre ne dit ni la spécialité ni le motif.
Future<void> addAppointmentToCalendar(
  BuildContext context,
  MedecinAppointment a,
) async {
  final l = L.of(context);
  final messenger = ScaffoldMessenger.of(context);
  String stamp(DateTime v) {
    String two(int n) => n.toString().padLeft(2, '0');
    return '${v.year}${two(v.month)}${two(v.day)}T${two(v.hour)}${two(v.minute)}00';
  }

  String escape(String v) => v
      .replaceAll(r'\', r'\\')
      .replaceAll(';', r'\;')
      .replaceAll(',', r'\,')
      .replaceAll('\n', r'\n');
  final end = a.local.add(
    Duration(minutes: a.durationMinutes > 0 ? a.durationMinutes : 30),
  );
  final ics = [
    'BEGIN:VCALENDAR',
    'VERSION:2.0',
    'PRODID:-//Pokou//Honam Medecin//FR',
    'BEGIN:VEVENT',
    'UID:medecin-${a.id}@pokou',
    'DTSTAMP:${stamp(DateTime.now().toUtc())}Z',
    // Heure du cabinet, « flottante » : l'agenda la garde telle quelle.
    'DTSTART:${stamp(a.local)}',
    'DTEND:${stamp(end)}',
    'SUMMARY:${escape(l.medecinCalendarTitle(a.doctor.name))}',
    'LOCATION:${escape([?a.doctor.cabinet, a.doctor.address, a.doctor.city].join(', '))}',
    'END:VEVENT',
    'END:VCALENDAR',
    '',
  ].join('\r\n');
  try {
    final dir = await getTemporaryDirectory();
    final file = File('${dir.path}/pokou-rendez-vous-${a.id}.ics');
    await file.writeAsString(ics);
    await Share.shareXFiles([
      XFile(file.path, mimeType: 'text/calendar'),
    ], subject: l.medecinCalendarTitle(a.doctor.name));
  } catch (_) {
    messenger.showSnackBar(SnackBar(content: Text(l.medecinActionFailed)));
  }
}

/// Rendez-vous · 4. Mes rendez-vous : à venir (Déplacer, Annuler), passés
/// (Reprendre).
class MedecinAppointmentsScreen extends ConsumerWidget {
  const MedecinAppointmentsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = L.of(context);
    final async = ref.watch(myAppointmentsProvider);
    final data = async.valueOrNull;
    return KoryPage(
      title: l.medecinMyAppointments,
      subtitle: l.medecinHonamDoctors,
      loading: data == null && !async.hasError,
      footer: KoryFooter(
        children: [
          KoryButton(
            label: l.medecinBookTitle,
            onPressed: () => Navigator.of(context).pushReplacement(
              MaterialPageRoute(builder: (_) => const MedecinSearchScreen()),
            ),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async => ref.invalidate(myAppointmentsProvider),
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
          children: [
            if (async.hasError && data == null)
              KoryNotice(tone: KoryTone.danger, text: l.medecinLoadFailed)
            else if (data != null) ...[
              KorySection(l.medecinUpcoming),
              if (data.upcoming.isEmpty)
                KoryNotice(text: l.medecinNoUpcoming, icon: Icons.event_note)
              else
                for (final a in data.upcoming)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: _UpcomingCard(appointment: a),
                  ),
              if (data.past.isNotEmpty) ...[
                KorySection(l.medecinPast),
                for (final a in data.past)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: _PastCard(appointment: a),
                  ),
              ],
            ],
          ],
        ),
      ),
    );
  }
}

class _UpcomingCard extends ConsumerWidget {
  const _UpcomingCard({required this.appointment});

  final MedecinAppointment appointment;

  Future<void> _cancel(BuildContext context, WidgetRef ref) async {
    final l = L.of(context);
    final ok = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l.medecinCancelTitle),
        content: Text(l.medecinCancelBody),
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
      await ref.read(medecinRepositoryProvider).cancel(appointment.id);
      refreshPatient(ref);
      if (context.mounted) medecinToast(context, l.medecinCancelled);
    } catch (e) {
      if (context.mounted) medecinToast(context, medecinError(l, e));
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = L.of(context);
    final a = appointment;
    return KoryCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  '${medecinShortDay(context, a.local)} · '
                  '${medecinTime(context, a.local)}',
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 16,
                  ),
                ),
              ),
              _Pill(text: l.medecinStatusBooked),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            [
              a.doctor.name,
              ?a.doctor.cabinet,
              if (a.forRelative && a.relativeName != null)
                l.medecinForName(a.relativeName!),
            ].join(' · '),
            style: TextStyle(fontSize: 13, color: AppColors.textSecondary),
          ),
          const SizedBox(height: 10),
          if (a.canChange)
            Row(
              children: [
                OutlinedButton(
                  onPressed: () => Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) =>
                          MedecinDoctorScreen(doctorId: a.doctor.id, moving: a),
                    ),
                  ),
                  child: Text(l.medecinMove),
                ),
                const SizedBox(width: 8),
                OutlinedButton(
                  onPressed: () => _cancel(context, ref),
                  child: Text(l.medecinCancelAction),
                ),
              ],
            )
          else
            Text(
              l.medecinTooLate,
              style: TextStyle(fontSize: 12.5, color: AppColors.textSecondary),
            ),
        ],
      ),
    );
  }
}

class _PastCard extends StatelessWidget {
  const _PastCard({required this.appointment});

  final MedecinAppointment appointment;

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final a = appointment;
    final label = switch (a.status) {
      'CANCELLED_PATIENT' => l.medecinStatusCancelledByYou,
      'CANCELLED_DOCTOR' => l.medecinStatusCancelledByCabinet,
      'NO_SHOW' => l.medecinStatusNoShow,
      _ => medecinSpecialty(l, a.doctor.specialty),
    };
    return KoryCard(
      child: Row(
        children: [
          Icon(
            a.isBooked ? Icons.check_circle_outline : Icons.event_busy,
            color: AppColors.textSecondary,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${medecinShortDay(context, a.local)} · ${a.doctor.name}',
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 13,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          OutlinedButton(
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => MedecinDoctorScreen(doctorId: a.doctor.id),
              ),
            ),
            child: Text(l.medecinBookAgain),
          ),
        ],
      ),
    );
  }
}

class _Pill extends StatelessWidget {
  const _Pill({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
    decoration: BoxDecoration(
      color: MedecinColors.jadeTint,
      borderRadius: BorderRadius.circular(20),
    ),
    child: Text(
      text,
      style: const TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w700,
        color: MedecinColors.jade,
      ),
    ),
  );
}
