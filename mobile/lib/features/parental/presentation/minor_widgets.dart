import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_radius.dart';
import '../../../l10n/app_localizations.dart';
import '../../contacts/presentation/contacts_controller.dart'
    show conversationsRepositoryProvider;
import '../../modules/shared/module_ui.dart';
import '../application/age_gate.dart';
import '../data/parental_models.dart';
import 'child_pairing_screen.dart';
import 'parent_pin.dart';

const _teal = Color(0xFFDDEEEE);
const _tealInk = Color(0xFF1F5E63);
const _amber = Color(0xFFFBF0D9);
const _amberInk = Color(0xFF6B4D0E);

/// La carte « Contrôle parental · avec Afi K. » de Plus (maquette p.97,
/// écran 6). Pour un mineur seulement ; sans parent lié, elle renvoie vers le
/// code à montrer.
class MinorPlusBanner extends ConsumerWidget {
  const MinorPlusBanner({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final gate = ref.watch(ageGateProvider);
    if (!gate.isMinor) return const SizedBox.shrink();
    final l = L.of(context);
    final status = ref.watch(parentalStatusProvider).valueOrNull;
    final linked = status?.active ?? false;
    final parent = status?.parentName ?? '';
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
      child: Material(
        color: _teal,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        child: InkWell(
          key: const Key('minor-plus-banner'),
          borderRadius: BorderRadius.circular(AppRadius.lg),
          onTap: () async {
            if (linked) {
              await Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const MyParentalScreen()),
              );
            } else {
              await Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const ChildPairingScreen()),
              );
            }
            ref.invalidate(parentalStatusProvider);
          },
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Row(
              children: [
                const Icon(Icons.family_restroom_outlined, color: _tealInk),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        linked
                            ? l.parPlusBanner(parent)
                            : l.parPlusBannerNone,
                        style: const TextStyle(
                          fontWeight: FontWeight.w800,
                          color: _tealInk,
                        ),
                      ),
                      Text(
                        linked ? l.parPlusBannerSub : l.parPlusBannerNoneSub,
                        style: const TextStyle(fontSize: 12, color: _tealInk),
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.chevron_right, color: _tealInk),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// La note « Kory, Honam, Assimé et les autres services s'ouvrent à tes
/// 18 ans. » en bas de Plus (maquette p.97, écran 6).
class MinorServicesNote extends ConsumerWidget {
  const MinorServicesNote({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (!ref.watch(ageGateProvider).isMinor) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppRadius.md),
          border: Border.all(color: AppColors.border),
        ),
        child: Row(
          children: [
            Icon(Icons.lock_outline, size: 16, color: AppColors.textSecondary),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                L.of(context).parServicesOpenAt18,
                style: TextStyle(fontSize: 12, color: AppColors.textSecondary),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Ce qu'un mineur voit en tête de ses discussions (maquette p.97, écrans 7
/// et 8) : le compte géré par son parent (moins de 13 ans), les demandes de
/// personnes inconnues en attente, ou la demande d'un parent s'il n'en a pas.
class MinorDiscussionsBanner extends ConsumerWidget {
  const MinorDiscussionsBanner({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final gate = ref.watch(ageGateProvider);
    if (!gate.isMinor) return const SizedBox.shrink();
    final l = L.of(context);
    final status = ref.watch(parentalStatusProvider).valueOrNull;
    if (status == null) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.fromLTRB(0, 4, 0, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (!status.active)
            _tile(
              color: _amber,
              ink: _amberInk,
              icon: Icons.family_restroom_outlined,
              title: l.parNoParentTitle,
              body: l.parNoParentBody,
              onTap: () async {
                await Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => const ChildPairingScreen()),
                );
                ref.invalidate(parentalStatusProvider);
              },
            )
          else if (status.isChild)
            _tile(
              color: _teal,
              ink: _tealInk,
              icon: Icons.family_restroom_outlined,
              title: l.parManagedBy(status.parentName ?? ''),
              body: l.parManagedBody,
            ),
          for (final request in status.requests)
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: _tile(
                color: _amber,
                ink: _amberInk,
                icon: Icons.lock_outline,
                title: l.parPendingTitle,
                body: l.parPendingTile(request.other.label),
                onTap: () async {
                  await Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => MessageRequestScreen(request: request),
                    ),
                  );
                  ref.invalidate(parentalStatusProvider);
                },
              ),
            ),
          if (status.active && status.isChild)
            Padding(
              padding: const EdgeInsets.fromLTRB(4, 10, 4, 0),
              child: Text(
                l.parManagedFooter,
                style: TextStyle(fontSize: 12, color: AppColors.textSecondary),
              ),
            ),
        ],
      ),
    );
  }

  Widget _tile({
    required Color color,
    required Color ink,
    required IconData icon,
    required String title,
    required String body,
    VoidCallback? onTap,
  }) => Material(
    color: color,
    borderRadius: BorderRadius.circular(AppRadius.lg),
    child: InkWell(
      borderRadius: BorderRadius.circular(AppRadius.lg),
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            Icon(icon, size: 18, color: ink),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(fontWeight: FontWeight.w800, color: ink),
                  ),
                  Text(body, style: TextStyle(fontSize: 12, color: ink)),
                ],
              ),
            ),
            if (onTap != null) Icon(Icons.chevron_right, color: ink),
          ],
        ),
      ),
    ),
  );
}

/// Contrôle parental · 7 (maquette p.97) : quelqu'un qui n'est pas autorisé a
/// essayé d'écrire. L'enfant peut le soumettre à son parent, ou bloquer.
class MessageRequestScreen extends ConsumerWidget {
  const MessageRequestScreen({super.key, required this.request});

  final ParentalRequestItem request;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = L.of(context);
    final repo = ref.read(parentalRepositoryProvider);
    final other = request.other;
    final initials = other.label.isEmpty
        ? '?'
        : other.label.trim().substring(0, 1).toUpperCase();
    return ModuleScaffold(
      title: l.parRequestScreenTitle,
      subtitle: other.name == null ? l.parRequestUnknown : null,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
        children: [
          ModuleCard(
            child: Row(
              children: [
                CircleAvatar(
                  backgroundColor: AppColors.brandTerracotta100,
                  child: Text(
                    initials,
                    style: TextStyle(color: AppColors.accentPrimaryDark),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        other.name ?? other.phoneMasked ?? '',
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Text(
                        '${other.phoneMasked ?? ''} · ${l.parRequestNotContact}',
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
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: _amber,
              borderRadius: BorderRadius.circular(AppRadius.lg),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l.parPendingTitle,
                  style: const TextStyle(
                    fontWeight: FontWeight.w800,
                    color: _amberInk,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  l.parPendingBody,
                  style: const TextStyle(fontSize: 13, color: _amberInk),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          if (!request.asked)
            OutlinedButton.icon(
              icon: const Icon(Icons.family_restroom_outlined),
              label: Text(l.parAskParent),
              onPressed: () async {
                try {
                  await repo.askParent(request.id);
                  if (!context.mounted) return;
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(l.parAskParentSent)),
                  );
                  Navigator.of(context).pop();
                } catch (_) {
                  if (!context.mounted) return;
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(SnackBar(content: Text(l.onbFailed)));
                }
              },
            )
          else
            Text(
              l.parAskParentSent,
              style: TextStyle(color: AppColors.textSecondary),
            ),
          const SizedBox(height: 10),
          OutlinedButton.icon(
            icon: const Icon(Icons.shield_outlined),
            label: Text(l.parBlockReport),
            onPressed: () async {
              try {
                await ref
                    .read(conversationsRepositoryProvider)
                    .setBlocked(contactUserId: other.id, blocked: true);
                await repo.dismissRequest(request.id);
                if (context.mounted) Navigator.of(context).pop();
              } catch (_) {
                if (!context.mounted) return;
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(SnackBar(content: Text(l.onbFailed)));
              }
            },
          ),
          const SizedBox(height: 14),
          Text(
            l.parRequestAdvice,
            style: TextStyle(fontSize: 12, color: AppColors.textSecondary),
          ),
        ],
      ),
    );
  }
}

/// Ce que l'enfant voit de son contrôle parental : qui l'accompagne, les
/// réglages en vigueur. Il peut durcir un réglage seul ; l'assouplir passe par
/// son parent (PIN).
class MyParentalScreen extends ConsumerStatefulWidget {
  const MyParentalScreen({super.key});

  @override
  ConsumerState<MyParentalScreen> createState() => _MyParentalScreenState();
}

class _MyParentalScreenState extends ConsumerState<MyParentalScreen> {
  Future<void> _tighten(ParentalSettings next) async {
    final l = L.of(context);
    try {
      await ref.read(parentalRepositoryProvider).tightenMine(next);
      ref.invalidate(parentalStatusProvider);
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(parentalErrorText(l, e))));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final status = ref.watch(parentalStatusProvider).valueOrNull;
    final s = status?.settings ?? const ParentalSettings();
    final child = status?.isChild ?? false;
    Widget row(String title, bool value, ParentalSettings Function(bool) set) =>
        SwitchListTile(
          title: Text(title),
          value: value,
          // Éteindre est permis ; rallumer demande le parent.
          onChanged: value ? (_) => _tighten(set(false)) : null,
        );
    return ModuleScaffold(
      title: l.parMineTitle,
      subtitle: status?.parentName == null
          ? null
          : l.parPlusBanner(status!.parentName!),
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
        children: [
          Text(
            l.parMineIntro,
            style: TextStyle(color: AppColors.textSecondary, fontSize: 13),
          ),
          const SizedBox(height: 12),
          ModuleCard(
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: Column(
              children: [
                if (!child) ...[
                  row(l.parGroups, s.allowGroups, (v) => s.copyWith(allowGroups: v)),
                  row(l.parStatuses, s.allowStatuses, (v) => s.copyWith(allowStatuses: v)),
                  row(l.parBaba, s.allowBaba, (v) => s.copyWith(allowBaba: v)),
                ],
                row(l.parProfile, s.showProfile, (v) => s.copyWith(showProfile: v)),
                row(l.parGriot, s.allowGriot, (v) => s.copyWith(allowGriot: v)),
              ],
            ),
          ),
          const SizedBox(height: 10),
          Text(
            l.parMineLoosen,
            style: TextStyle(fontSize: 12, color: AppColors.textSecondary),
          ),
        ],
      ),
    );
  }
}
