import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/app_colors.dart';
import '../../../l10n/app_localizations.dart';
import '../../modules/shared/module_ui.dart';
import 'tinda_home_screen.dart';
import 'tinda_pro_screens.dart';
import 'tinda_providers.dart';
import 'tinda_traveler_screens.dart';
import 'tinda_ui.dart';

/// Les cartes de Tinda dans Plus (TIN-0, TIN-P0). Rien du tout quand le
/// service est fermé : `tindaStatusProvider` vaut alors `null`.
class TindaPlusCards extends ConsumerWidget {
  const TindaPlusCards({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final status = ref.watch(tindaStatusProvider).valueOrNull;
    if (status == null) return const SizedBox.shrink();
    final l = L.of(context);
    final carrier = status.carrier;
    return Column(
      children: [
        if (carrier != null)
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
            child: _TindaCard(
              key: const ValueKey('tinda-pro-card'),
              title: l.tindaProSpace,
              subtitle: l.tindaProCardSub(carrier.companyName),
              highlighted: true,
              onTap: () => Navigator.of(
                context,
              ).push(MaterialPageRoute(builder: (_) => const TindaProEntry())),
            ),
          ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
          child: _TindaCard(
            key: const ValueKey('tinda-card'),
            title: 'Tinda',
            subtitle: l.tindaPlusSub,
            onTap: () => Navigator.of(
              context,
            ).push(MaterialPageRoute(builder: (_) => const TindaHomeScreen())),
          ),
        ),
      ],
    );
  }
}

class _TindaCard extends StatelessWidget {
  const _TindaCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.onTap,
    this.highlighted = false,
  });

  final String title;
  final String subtitle;
  final VoidCallback onTap;
  final bool highlighted;

  @override
  Widget build(BuildContext context) => Material(
    color: AppColors.surface,
    borderRadius: BorderRadius.circular(16),
    child: InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: highlighted ? tindaTeal : AppColors.border,
            width: highlighted ? 1.5 : 1,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: const BoxDecoration(
                color: tindaTealTint,
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.flight, color: tindaTeal, size: 22),
            ),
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
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(Icons.chevron_right, color: tindaTeal),
          ],
        ),
      ),
    ),
  );
}

/// TIN-K7 · Assimé : annonce de kilos refusée, renvoi vers Tinda. Montré
/// seulement quand Tinda est ouvert (le serveur le signale par `redirect`).
class TindaAssimeRefusalScreen extends ConsumerWidget {
  const TindaAssimeRefusalScreen({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = L.of(context);
    return TindaPage(
      title: l.tindaK7NewAd,
      subtitle: l.tindaK7Subtitle,
      footer: [
        ModuleActionButton(
          label: l.tindaK7Edit,
          onPressed: () => Navigator.pop(context),
        ),
      ],
      children: [
        TindaLabel(l.tindaK7AdTitle),
        ModuleCard(child: Text(title)),
        const SizedBox(height: 12),
        ModuleCallout(
          tone: CalloutTone.amber,
          title: l.tindaK7Title,
          text: l.tindaK7Body,
          children: [
            const SizedBox(height: 10),
            ModuleActionButton(
              icon: Icons.flight,
              label: l.tindaK7Cta,
              onPressed: () => Navigator.of(context).pushReplacement(
                MaterialPageRoute(
                  builder: (_) =>
                      (ref.read(tindaStatusProvider).valueOrNull?.badgeActive ??
                          false)
                      ? const TindaMyKilosScreen()
                      : const TindaSellerBadgeScreen(),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
