import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/country/service_modules.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_radius.dart';
import '../../../../core/widgets/pokou_icon.dart';
import '../../../../l10n/app_localizations.dart';
import '../data/medecin_models.dart';
import 'doctor_space_screens.dart';
import 'medecin_patient_screens.dart';
import 'medecin_providers.dart';
import 'medecin_ui.dart';

/// Ce qu'ouvre la tuile Livraison de l'onglet Honam. Le chantier Honam
/// Livraison la renseigne ; tant qu'elle est vide, ou que le module
/// `honam_livraison` est fermé, la tuile n'apparaît pas.
void Function(BuildContext context)? honamLivraisonEntry;

/// Rendez-vous · 0b / Honam Livraison · 1 : les trois services de l'onglet
/// Honam. Chaque tuile n'apparaît que si son service est ouvert ; sans
/// Médecin ni Livraison, l'onglet reste celui du lot 1.
bool honamShowsServiceTiles(WidgetRef ref) =>
    ref.watch(medecinOpenProvider) ||
    (ref.watch(serviceOpenProvider(ServiceModule.livraison)) &&
        honamLivraisonEntry != null);

class HonamServiceTiles extends ConsumerWidget {
  const HonamServiceTiles({
    super.key,
    required this.pharmacyOpen,
    required this.onPharmacy,
  });

  final bool pharmacyOpen;
  final VoidCallback onPharmacy;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = L.of(context);
    final medecin = ref.watch(medecinOpenProvider);
    final livraison =
        ref.watch(serviceOpenProvider(ServiceModule.livraison)) &&
        honamLivraisonEntry != null;
    final tiles = <Widget>[
      if (pharmacyOpen)
        _Tile(
          color: AppColors.accentPrimary,
          icon: Icons.receipt_long_outlined,
          title: l.medecinTilePharmacy,
          subtitle: l.medecinTilePharmacySub,
          onTap: onPharmacy,
        ),
      if (medecin)
        _Tile(
          color: MedecinColors.jade,
          icon: Icons.medical_services_outlined,
          title: l.medecinTileDoctor,
          subtitle: l.medecinTileDoctorSub,
          onTap: () => openMedecinSearch(context),
        ),
      if (livraison)
        _Tile(
          color: AppColors.brandEbene,
          icon: Icons.inventory_2_outlined,
          title: l.medecinTileDelivery,
          subtitle: l.medecinTileDeliverySub,
          onTap: () => honamLivraisonEntry?.call(context),
        ),
    ];
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final (i, tile) in tiles.indexed) ...[
          if (i > 0) const SizedBox(width: 8),
          Expanded(child: tile),
        ],
      ],
    );
  }
}

class _Tile extends StatelessWidget {
  const _Tile({
    required this.color,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final Color color;
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Material(
    color: color,
    borderRadius: BorderRadius.circular(18),
    child: InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.18),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(icon, color: Colors.white, size: 20),
            ),
            const SizedBox(height: 12),
            Text(
              title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w700,
                fontSize: 15,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              subtitle,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: Colors.white.withValues(alpha: 0.85),
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

/// La ligne « En cours » d'un rendez-vous dans l'onglet Honam.
class MedecinInProgressRow extends StatelessWidget {
  const MedecinInProgressRow({super.key, required this.appointment});

  final MedecinAppointment appointment;

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final a = appointment;
    return Material(
      color: AppColors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: AppRadius.card,
        side: BorderSide(color: AppColors.border),
      ),
      child: InkWell(
        borderRadius: AppRadius.card,
        onTap: () => openMyAppointments(context),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l.medecinInProgressTitle(a.doctor.name),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                    Text(
                      [
                        medecinShortDay(context, a.local),
                        medecinTime(context, a.local),
                        ?(a.doctor.quarter ?? a.doctor.cabinet),
                      ].join(' · '),
                      style: TextStyle(
                        fontSize: 13,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: MedecinColors.jadeTint,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  l.medecinStatusBooked,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: MedecinColors.jade,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Le cadre commun des cartes de l'accueil (même dessin que home_screen).
class _JadeCard extends StatelessWidget {
  const _JadeCard({
    required this.title,
    required this.action,
    required this.onAction,
    required this.children,
    required this.leading,
  });

  final String title;
  final String action;
  final VoidCallback onAction;
  final Widget leading;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    const ink = Colors.white;
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: MedecinColors.jade,
          borderRadius: AppRadius.card,
        ),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(14, 4, 14, 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  leading,
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontFamily: 'Outfit',
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: ink,
                      ),
                    ),
                  ),
                  InkWell(
                    onTap: onAction,
                    borderRadius: BorderRadius.circular(8),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6,
                        vertical: 10,
                      ),
                      child: Text(
                        action,
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: ink,
                          decoration: TextDecoration.underline,
                          decorationColor: ink,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              ...children,
            ],
          ),
        ),
      ),
    );
  }
}

class _WhiteRow extends StatelessWidget {
  const _WhiteRow({
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Material(
    color: AppColors.surface,
    borderRadius: BorderRadius.circular(12),
    child: InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            const Icon(Icons.event_outlined, color: MedecinColors.jade),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  Text(
                    subtitle,
                    maxLines: 2,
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

/// Rendez-vous · 0a. La carte « Honam · Médecins » de l'accueil : le
/// prochain rendez-vous, « Prendre rendez-vous » en premier, « Ordonnance »
/// en second (si Honam Pharmacie est ouvert dans le pays).
class MedecinHomeCard extends ConsumerWidget {
  const MedecinHomeCard({super.key, this.onPrescription});

  final VoidCallback? onPrescription;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = L.of(context);
    final next = ref.watch(nextAppointmentProvider);
    const ink = Colors.white;
    return _JadeCard(
      leading: const PokouModuleLogo(
        PokouModule.honam,
        size: 24,
        variant: PokouLogoVariant.symbolInverse,
      ),
      title: l.medecinHomeTitle,
      action: l.homeSeeAll,
      onAction: () => openMyAppointments(context),
      children: [
        if (next != null)
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: _WhiteRow(
              title: l.medecinHomeNext(
                medecinShortDay(context, next.local),
                medecinTime(context, next.local),
              ),
              subtitle: [next.doctor.name, ?next.doctor.quarter].join(' · '),
              onTap: () => openMyAppointments(context),
            ),
          ),
        Row(
          children: [
            Expanded(
              child: FilledButton.icon(
                onPressed: () => openMedecinSearch(context),
                icon: const Icon(Icons.medical_services_outlined, size: 18),
                label: Text(
                  l.medecinBookTitle,
                  overflow: TextOverflow.ellipsis,
                ),
                style: FilledButton.styleFrom(
                  backgroundColor: ink,
                  foregroundColor: MedecinColors.jade,
                  minimumSize: const Size.fromHeight(44),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
            if (onPrescription != null) ...[
              const SizedBox(width: 8),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: onPrescription,
                  icon: const Icon(Icons.receipt_long_outlined, size: 18),
                  label: Text(
                    l.medecinPrescription,
                    overflow: TextOverflow.ellipsis,
                  ),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: ink,
                    side: BorderSide(color: ink.withValues(alpha: 0.72)),
                    minimumSize: const Size.fromHeight(44),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),
            ],
          ],
        ),
      ],
    );
  }
}

/// Rendez-vous · 0d. Sur l'accueil du médecin, son agenda du jour remplace
/// la carte Honam.
class DoctorHomeAgendaCard extends ConsumerWidget {
  const DoctorHomeAgendaCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = L.of(context);
    final today = ref.watch(doctorMeProvider).valueOrNull?.today;
    final next = today?.next;
    return _JadeCard(
      leading: const Icon(
        Icons.medical_services_outlined,
        color: Colors.white,
        size: 22,
      ),
      title: l.medecinAgendaToday,
      action: l.medecinOpen,
      onAction: () => openDoctorSpace(context),
      children: [
        _WhiteRow(
          title: next == null
              ? l.medecinNoNextToday
              : l.medecinNextAt(
                  medecinTime(context, next.local),
                  next.name ?? l.medecinPatient,
                ),
          subtitle: today == null
              ? l.medecinLoading
              : medecinDaySummary(l, today),
          onTap: () => openDoctorSpace(context),
        ),
      ],
    );
  }
}

/// « 4 rendez-vous · 3 créneaux libres · 1 nouveau sur Pokou ».
String medecinDaySummary(L l, AgendaDay day) => [
  l.medecinAppointmentsCount(day.appointments),
  l.medecinFreeSlotsCount(day.free),
  if (day.newOnline > 0) l.medecinNewOnlineCount(day.newOnline),
].join(' · ');

/// « Espace médecin » dans Plus (Rendez-vous 0c) : seulement sur un compte
/// ouvert avec le commercial.
class DoctorSpacePlusCard extends ConsumerWidget {
  const DoctorSpacePlusCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (!ref.watch(isDoctorProvider)) return const SizedBox.shrink();
    final l = L.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
      child: Material(
        color: AppColors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: const BorderSide(color: MedecinColors.jade, width: 1.5),
        ),
        child: InkWell(
          borderRadius: BorderRadius.circular(18),
          onTap: () => openDoctorSpace(context),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                const Icon(
                  Icons.medical_services_outlined,
                  color: MedecinColors.jade,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l.medecinSpaceTitle,
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                      Text(
                        l.medecinSpaceSub,
                        style: TextStyle(
                          fontSize: 13,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(Icons.chevron_right, color: AppColors.textSecondary),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
