import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../l10n/app_localizations.dart';
import '../../kory/presentation/kory_controller.dart' show formatFcfa;
import '../../kory/presentation/kory_ui.dart';
import '../data/honam_models.dart';

/// Les packs Win Pokou, sans prix (21 déc.) : « Oseï Tutu · 20 courses »,
/// ses courses offertes, et pour Queen Pokou la condition « aucun défaut le
/// mois dernier ». Les packs se règlent hors de l'application.
class CourierPackRows extends StatelessWidget {
  const CourierPackRows({
    super.key,
    required this.status,
    this.highlight,
    this.showCurrent = true,
    this.exclude,
  });

  final CourierStatus status;

  /// Le pack recommandé ou conseillé, mis en avant.
  final String? highlight;
  final bool showCurrent;

  /// Un pack déjà montré ailleurs (la carte « recommandé »).
  final String? exclude;

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    return KoryCard(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      child: Column(
        children: [
          for (final (index, p)
              in status.packs.where((p) => p.code != exclude).indexed) ...[
            if (index > 0) Divider(height: 1, color: AppColors.border),
            Container(
              color: p.code == highlight
                  ? AppColors.accentPrimary.withValues(alpha: 0.07)
                  : null,
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l.courierPackRides(p.label, p.rides ?? 0),
                          style: TextStyle(
                            fontWeight: FontWeight.w700,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        Text(
                          p.code == 'ABLAVI'
                              ? l.courierPackExactTen
                              : l.courierPackOffered(p.offeredRides),
                          style: TextStyle(
                            fontSize: 12.5,
                            color: AppColors.textSecondary,
                          ),
                        ),
                        if (p.code == 'QUEEN')
                          Text(
                            status.queenUnlocked
                                ? l.courierQueenUnlocked
                                : l.honamQueenLocked,
                            style: TextStyle(
                              fontSize: 12.5,
                              fontWeight: FontWeight.w700,
                              color: status.queenUnlocked
                                  ? AppColors.feedbackSuccess
                                  : AppColors.textSecondary,
                            ),
                          ),
                      ],
                    ),
                  ),
                  if (showCurrent && p.code == status.currentPack)
                    Text(
                      l.courierCurrentPack,
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        color: AppColors.feedbackSuccess,
                      ),
                    ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// Maquette Coursiers 14b : le pack est épuisé hors d'une course. Aucun prix,
/// aucun bouton de paiement : on dit où l'on en est et ce qui reprend.
class CourierPackSpentScreen extends StatelessWidget {
  const CourierPackSpentScreen({super.key, required this.status, this.earned});

  final CourierStatus status;

  /// Les gains du mois, quand ils sont connus.
  final int? earned;

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final month = koryMonth(context, DateTime.now());
    final pack = status.packs
        .where((p) => p.code == status.currentPack)
        .firstOrNull;
    final done = status.packRides ?? pack?.rides ?? status.monthPaidRides;
    return KoryPage(
      title: l.courierPackSpentTitle,
      subtitle: l.courierPackSpentSubtitle(month),
      footer: KoryFooter(
        children: [
          KoryButton(
            label: l.courierUnderstood,
            onPressed: () => Navigator.of(context).maybePop(),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        children: [
          KoryCard(
            color: AppColors.securityWarning.withValues(alpha: 0.12),
            borderColor: Colors.transparent,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l.courierPackExhausted(pack?.label ?? ''),
                  style: TextStyle(
                    fontFamily: 'Outfit',
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  l.courierPackSpentBody(
                    done,
                    formatFcfa(earned ?? status.monthEarnings),
                  ),
                  style: TextStyle(color: AppColors.textPrimary),
                ),
              ],
            ),
          ),
          KorySection(l.courierPacksTitle),
          CourierPackRows(status: status, showCurrent: false),
          const SizedBox(height: 12),
          KoryNotice(
            icon: Icons.info_outline,
            text: l.courierPackSpentNote(month),
          ),
        ],
      ),
    );
  }
}
