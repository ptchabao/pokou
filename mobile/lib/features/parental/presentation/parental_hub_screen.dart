import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_radius.dart';
import '../../../l10n/app_localizations.dart';
import '../../auth/presentation/auth_controller.dart';
import '../../modules/shared/module_ui.dart';
import '../application/age_gate.dart';
import '../data/parental_models.dart';
import 'parent_link_screens.dart';
import 'parent_pin.dart';

/// Pousse le tableau de bord du contrôle parental. Le nom de la route sert à
/// y revenir une fois un enfant lié.
Future<void> openParentalHub(BuildContext context) =>
    Navigator.of(context).push(
      MaterialPageRoute(
        settings: const RouteSettings(name: 'parental-hub'),
        builder: (_) => const ParentalHubScreen(),
      ),
    );

String _first(String? name) {
  final parts = (name ?? '').trim().split(RegExp(r'\s+'));
  return parts.first.isEmpty ? '?' : parts.first;
}

String _initials(String? name) {
  final parts = (name ?? '').trim().split(RegExp(r'\s+'))
    ..removeWhere((p) => p.isEmpty);
  if (parts.isEmpty) return '?';
  return parts.take(2).map((p) => p[0].toUpperCase()).join();
}

/// Contrôle parental · 5 (maquette p.97), côté parent : les enfants
/// accompagnés, leurs demandes à valider (avec le PIN) et les alertes.
///
/// Le parent voit ce qui CHANGE sur le compte de l'enfant — nouveau contact,
/// nouveau groupe, nom, photo — jamais un message ni un appel : ils restent
/// chiffrés de bout en bout.
class ParentalHubScreen extends ConsumerWidget {
  const ParentalHubScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = L.of(context);
    final children = ref.watch(parentalChildrenProvider);
    final me = ref.watch(authControllerProvider).user;
    final count = children.valueOrNull?.length ?? 0;
    return ModuleScaffold(
      title: l.parHubTitle,
      subtitle: count == 0
          ? l.parHubSubtitleNone
          : l.parHubSubtitle(_first(me?.fullName), count),
      child: RefreshIndicator(
        onRefresh: () async => ref.refresh(parentalChildrenProvider.future),
        child: children.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (_, _) => ListView(
            children: [
              Padding(
                padding: const EdgeInsets.all(32),
                child: Text(l.onbFailed, textAlign: TextAlign.center),
              ),
            ],
          ),
          data: (items) => ListView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
            children: [
              if (items.isEmpty)
                Padding(
                  padding: const EdgeInsets.fromLTRB(8, 24, 8, 12),
                  child: Column(
                    children: [
                      Icon(
                        Icons.family_restroom_outlined,
                        size: 44,
                        color: AppColors.brandCuivre,
                      ),
                      const SizedBox(height: 12),
                      Text(
                        l.parHubEmpty,
                        textAlign: TextAlign.center,
                        style: TextStyle(color: AppColors.textSecondary),
                      ),
                    ],
                  ),
                ),
              for (final entry in items) _ChildSection(entry: entry),
              const SizedBox(height: 8),
              ModuleActionButton(
                label: l.parHubAdd,
                icon: Icons.qr_code_scanner,
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => const ParentScanScreen()),
                ),
              ),
              const SizedBox(height: 14),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFFE4F2EC),
                  borderRadius: BorderRadius.circular(AppRadius.md),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(
                      Icons.verified_user_outlined,
                      size: 16,
                      color: Color(0xFF1E6B4F),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        l.parHubPrivacy,
                        style: const TextStyle(
                          fontSize: 12,
                          color: Color(0xFF1E6B4F),
                        ),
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

class _ChildSection extends ConsumerWidget {
  const _ChildSection({required this.entry});

  final ChildEntry entry;

  Future<void> _openSettings(BuildContext context, WidgetRef ref) async {
    final l = L.of(context);
    final pin = await askParentPin(
      context,
      title: l.parSettingsTitle(_first(entry.name)),
      message: l.parSettingsProtected,
    );
    if (pin == null || !context.mounted) return;
    try {
      await ref.read(parentalRepositoryProvider).verifyPin(entry.linkId, pin);
      if (!context.mounted) return;
      await Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) => ParentEditSettingsScreen(entry: entry, pin: pin),
        ),
      );
    } catch (e) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(parentalErrorText(l, e))));
    }
  }

  Future<void> _decide(
    BuildContext context,
    WidgetRef ref,
    ParentalRequestItem request,
    bool approve,
  ) async {
    final l = L.of(context);
    final pin = await askParentPin(
      context,
      title: approve ? l.parRequestAccept : l.parRequestRefuse,
    );
    if (pin == null || !context.mounted) return;
    try {
      await ref
          .read(parentalRepositoryProvider)
          .decide(entry.linkId, request.id, pin: pin, approve: approve);
      ref.invalidate(parentalChildrenProvider);
    } catch (e) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(parentalErrorText(l, e))));
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = L.of(context);
    final first = _first(entry.name);
    final locale = Localizations.localeOf(context).toLanguageTag();
    String when(DateTime? d) => d == null
        ? ''
        : DateFormat('d MMM', locale).format(d.toLocal());
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ModuleCard(
          child: Row(
            children: [
              CircleAvatar(
                backgroundColor: AppColors.brandTerracotta100,
                child: Text(
                  _initials(entry.name),
                  style: TextStyle(color: AppColors.accentPrimaryDark),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l.parChildTitle(entry.name ?? '', entry.age ?? 0),
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      l.parChildSince(when(entry.since)),
                      style: TextStyle(
                        fontSize: 12,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              IconButton(
                tooltip: l.parSettingsTitle(first),
                icon: const Icon(Icons.lock_outline),
                onPressed: () => _openSettings(context, ref),
              ),
            ],
          ),
        ),
        for (final request in entry.requests)
          Padding(
            padding: const EdgeInsets.only(top: 10),
            child: Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: const Color(0xFFFBF0D9),
                borderRadius: BorderRadius.circular(AppRadius.lg),
                border: Border.all(color: const Color(0xFFEBD9A8)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l.parRequestTitle(first),
                    style: const TextStyle(
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF6B4D0E),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    l.parRequestBody(request.other.label),
                    style: const TextStyle(
                      fontSize: 13,
                      color: Color(0xFF6B4D0E),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () =>
                              _decide(context, ref, request, false),
                          child: Text(l.parRequestRefuse),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: FilledButton(
                          onPressed: () => _decide(context, ref, request, true),
                          child: Text(l.parRequestAccept),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        Padding(
          padding: const EdgeInsets.fromLTRB(4, 16, 4, 8),
          child: Text(
            l.parAlerts,
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w800),
          ),
        ),
        if (entry.alerts.isEmpty)
          Padding(
            padding: const EdgeInsets.fromLTRB(4, 0, 4, 12),
            child: Text(
              l.parAlertsNone,
              style: TextStyle(color: AppColors.textSecondary, fontSize: 13),
            ),
          )
        else
          ModuleCard(
            padding: EdgeInsets.zero,
            child: Column(
              children: [
                for (var i = 0; i < entry.alerts.length; i++) ...[
                  if (i > 0) Divider(height: 1, color: AppColors.border),
                  _AlertRow(entry: entry, alert: entry.alerts[i]),
                ],
              ],
            ),
          ),
        const SizedBox(height: 14),
      ],
    );
  }
}

class _AlertRow extends StatelessWidget {
  const _AlertRow({required this.entry, required this.alert});

  final ChildEntry entry;
  final ParentalAlertItem alert;

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final first = _first(entry.name);
    final detail = alert.detail ?? '';
    final (icon, text, kind) = switch (alert.kind) {
      'new_contact' => (
        Icons.person_add_alt_1_outlined,
        l.parAlertContact(first, detail),
        l.parAlertKindContact,
      ),
      'new_group' => (
        Icons.groups_outlined,
        l.parAlertGroup(first, detail),
        l.parAlertKindGroup,
      ),
      'name_changed' => (
        Icons.badge_outlined,
        l.parAlertName(first, detail),
        l.parAlertKindProfile,
      ),
      'photo_changed' => (
        Icons.image_outlined,
        l.parAlertPhoto(first),
        l.parAlertKindProfile,
      ),
      _ => (Icons.notifications_none, first, ''),
    };
    final locale = Localizations.localeOf(context).toLanguageTag();
    final at = alert.createdAt?.toLocal();
    final stamp = at == null
        ? kind
        : '${DateFormat('d MMM · HH:mm', locale).format(at)} · $kind';
    return Padding(
      padding: const EdgeInsets.all(12),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: AppColors.brandTerracotta100,
              shape: BoxShape.circle,
            ),
            child: Icon(icon, size: 18, color: AppColors.accentPrimaryDark),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  text,
                  style: const TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(
                  stamp,
                  style: TextStyle(
                    fontSize: 11.5,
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
