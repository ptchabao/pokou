import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_radius.dart';
import '../../../core/widgets/pokou_bottom_nav.dart';
import '../../../core/widgets/pokou_tab_page.dart';
import '../../../l10n/app_localizations.dart';
import '../../modules/shared/module_ui.dart';
import '../application/age_gate.dart';

/// « Kory s'ouvre à tes 18 ans » (États vides 5, maquette p.84) : l'écran
/// que voit un mineur à l'entrée de Kory, Assimé, Honam ou Pokou certifié.
/// Il dit ce qu'il peut faire, sans montrer le module.
class AgeReservedScreen extends ConsumerWidget {
  const AgeReservedScreen({
    super.key,
    required this.module,
    this.child = false,
  });

  final AgeModule module;

  /// Moins de 13 ans : ni statuts ni Griot sans l'accord du parent.
  final bool child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = L.of(context);
    final intro = module == AgeModule.kory
        ? l.ageReservedKoryIntro
        : l.ageReservedOtherIntro(module.label);
    final can = child ? l.ageReservedCanChild : l.ageReservedCanTeen;
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SafeArea(
        bottom: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 14, 20, 0),
              child: Row(
                children: [
                  if (Navigator.of(context).canPop()) ...[
                    const PokouBackButtonSlot(),
                    const SizedBox(width: 6),
                  ],
                  Text(
                    module.label,
                    style: const TextStyle(
                      fontFamily: 'Outfit',
                      fontSize: 24,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(28, 36, 28, 24),
                children: [
                  Center(
                    child: Container(
                      width: 72,
                      height: 72,
                      decoration: const BoxDecoration(
                        color: Color(0xFFF8EBCB),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.lock_outline_rounded,
                        size: 32,
                        color: AppColors.brandCuivre,
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    l.ageReservedTitle(module.label),
                    key: const Key('age-reserved-title'),
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontFamily: 'Outfit',
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    '$intro $can',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 14,
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 24),
                  ModuleActionButton(
                    label: l.ageReservedBack,
                    onPressed: () =>
                        openPokouTab(context, ref, PokouTab.discussions),
                  ),
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(AppRadius.md),
                      border: Border.all(color: AppColors.border),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(
                          Icons.info_outline,
                          size: 16,
                          color: AppColors.accentPrimaryDark,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            l.ageReservedNote,
                            style: TextStyle(
                              fontSize: 12,
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Le bouton retour des écrans poussés (voir `PokouBackButton`).
class PokouBackButtonSlot extends StatelessWidget {
  const PokouBackButtonSlot({super.key});

  @override
  Widget build(BuildContext context) => IconButton(
    tooltip: L.of(context).a11yBack,
    icon: const Icon(Icons.arrow_back),
    onPressed: () => Navigator.of(context).maybePop(),
  );
}
