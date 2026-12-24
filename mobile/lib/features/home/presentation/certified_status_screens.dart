import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../../../core/platform/store_policy.dart';
import '../../../core/providers.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/time/server_time.dart';
import '../../../core/widgets/verified_badge.dart';
import '../../../l10n/app_localizations.dart';
import '../../kory/presentation/kory_ui.dart' show KoryLine;
import '../../messaging/presentation/proof_choose_discussion_screen.dart';
import '../../modules/shared/fixed_footer.dart';
import '../../modules/shared/module_ui.dart';
import 'certified_identity_screens.dart';
import 'certified_ios_purchase.dart';

String _date(BuildContext context, String? iso) => iso == null
    ? ''
    : DateFormat.yMd(
        Localizations.localeOf(context).toLanguageTag(),
      ).format(parseServerTime(iso));

/// « 3. Badge actif » : l'identité vérifiée, la formule, l'échéance, la
/// facture, le choix nom vérifié / pseudo, la pause et l'entrée du mode preuve.
class CertifiedBadgeActiveScreen extends ConsumerWidget {
  const CertifiedBadgeActiveScreen({
    super.key,
    required this.status,
    required this.onChanged,
  });

  final Map<String, dynamic> status;
  final VoidCallback onChanged;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = L.of(context);
    final planCode = status['plan'] as String?;
    final isYearly = planCode?.contains('YEARLY') == true;
    final pseudo = status['badge_display'] == 'PSEUDO';
    final end = _date(context, status['current_period_end'] as String?);
    final name = pseudo
        ? (status['profile_name'] as String? ?? '')
        : (status['verified_name'] as String? ??
              status['profile_name'] as String? ??
              '');

    Widget action(IconData icon, String title, String sub, VoidCallback tap) =>
        InkWell(
          onTap: tap,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 10),
            child: Row(
              children: [
                Icon(icon, size: 20, color: AppColors.textSecondary),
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
                        sub,
                        style: TextStyle(
                          color: AppColors.textSecondary,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(Icons.chevron_right, color: AppColors.textMuted),
              ],
            ),
          ),
        );

    return ModuleScaffold(
      title: l.certTitle,
      child: FixedFooterLayout(
        footer: [
          Text(
            l.proofModeActivatesAnywhere,
            textAlign: TextAlign.center,
            style: TextStyle(color: AppColors.textSecondary, fontSize: 13),
          ),
          const SizedBox(height: 10),
          ModuleActionButton(
            label: l.proofModeEnable,
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => const ProofChooseDiscussionScreen(),
              ),
            ),
          ),
          const SizedBox(height: 6),
          Center(
            child: TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(l.actionDone),
            ),
          ),
        ],
        body: ListView(
          padding: const EdgeInsets.fromLTRB(16, 24, 16, 16),
          children: [
            const Center(child: VerifiedBadge(size: 72)),
            const SizedBox(height: 16),
            Text(
              l.certBadgeActiveTitle,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 6),
            Text(
              l.certBadgeActiveBodyId,
              textAlign: TextAlign.center,
              style: TextStyle(color: AppColors.textSecondary),
            ),
            const SizedBox(height: 20),
            ModuleCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          name,
                          style: const TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 16,
                          ),
                        ),
                      ),
                      const VerifiedBadge(size: 18),
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 2),
                    child: Text(
                      l.certIdentityVerifiedSub,
                      style: TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: 12,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  KoryLine(
                    l.certFormulaLabel,
                    isYearly ? l.certYearlyLabel : l.certMonthlyLabel,
                  ),
                  KoryLine(l.certActiveUntilLabel, end),
                  KoryLine(
                    l.certDisplayShownLabel,
                    pseudo ? l.certDisplayShownPseudo : l.certDisplayShownName,
                  ),
                  if (status['invoice_available'] == true) ...[
                    const SizedBox(height: 8),
                    TextButton(
                      onPressed: () => _downloadInvoice(context, ref),
                      child: Text(l.certDownloadInvoice),
                    ),
                  ],
                  const Divider(height: 18),
                  if (status['verified_name'] != null)
                    action(
                      Icons.visibility_outlined,
                      l.certDisplayRow,
                      l.certDisplayRowSub,
                      () async {
                        final saved = await Navigator.of(context).push<bool>(
                          MaterialPageRoute(
                            builder: (_) =>
                                CertifiedDisplayScreen(status: status),
                          ),
                        );
                        if (saved == true) onChanged();
                      },
                    ),
                  action(
                    Icons.pause_circle_outline,
                    l.certPauseRow,
                    l.certPauseRowSub(end),
                    () async {
                      final paused = await Navigator.of(context).push<bool>(
                        MaterialPageRoute(
                          builder: (_) => CertifiedPauseScreen(status: status),
                        ),
                      );
                      if (paused == true) onChanged();
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _downloadInvoice(BuildContext context, WidgetRef ref) async {
    final messenger = ScaffoldMessenger.of(context);
    final l = L.of(context);
    try {
      final bytes = await ref
          .read(apiClientProvider)
          .getBytes('/certified/invoice');
      final dir = await getTemporaryDirectory();
      final file = File('${dir.path}/pokou-facture-certifie.pdf');
      await file.writeAsBytes(bytes, flush: true);
      await Share.shareXFiles([XFile(file.path, mimeType: 'application/pdf')]);
    } catch (_) {
      messenger.showSnackBar(SnackBar(content: Text(l.honamFailed)));
    }
  }
}

/// L'essai d'un mois est en cours : le mode preuve est ouvert, le badge
/// s'affichera à l'activation de l'abonnement.
class CertifiedTrialScreen extends StatelessWidget {
  const CertifiedTrialScreen({
    super.key,
    required this.status,
    required this.onChanged,
  });

  final Map<String, dynamic> status;
  final VoidCallback onChanged;

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    return ModuleScaffold(
      title: l.certTitle,
      child: FixedFooterLayout(
        footer: [
          if (StorePolicy.buysInApp)
            CertifiedIosPurchase(defaultYearly: true, onDone: onChanged),
          ModuleActionButton(
            label: l.proofModeEnable,
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => const ProofChooseDiscussionScreen(),
              ),
            ),
          ),
        ],
        body: ListView(
          padding: const EdgeInsets.fromLTRB(16, 24, 16, 16),
          children: [
            const Center(child: VerifiedBadge(size: 56)),
            const SizedBox(height: 14),
            Text(
              l.certIdVerifiedLine(
                status['verified_name'] as String? ??
                    status['profile_name'] as String? ??
                    '',
              ),
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 12),
            ModuleCallout(
              tone: CalloutTone.beige,
              text: l.certTrialUntil(
                _date(context, status['trial_ends_at'] as String?),
              ),
            ),
            const SizedBox(height: 10),
            Text(
              l.certTrialNote,
              textAlign: TextAlign.center,
              style: TextStyle(color: AppColors.textSecondary, fontSize: 13),
            ),
          ],
        ),
      ),
    );
  }
}

/// « 4. Fin de l'essai » : trois jours avant, ce que change le badge et ce
/// que l'absence d'abonnement retire. Sans prix dans l'application Android.
class CertifiedTrialEndingScreen extends StatelessWidget {
  const CertifiedTrialEndingScreen({
    super.key,
    required this.status,
    required this.onChanged,
  });

  final Map<String, dynamic> status;
  final VoidCallback onChanged;

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();
    final trialEnd = parseServerTime(status['trial_ends_at'] as String);
    final daysLeft = trialEnd.difference(DateTime.now()).inDays.clamp(0, 999);

    Widget list(String title, List<String> items, bool positive) => ModuleCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
          const SizedBox(height: 6),
          for (final item in items)
            Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    positive ? Icons.check : Icons.close,
                    size: 16,
                    color: positive
                        ? AppColors.feedbackSuccess
                        : AppColors.textMuted,
                  ),
                  const SizedBox(width: 8),
                  Expanded(child: Text(item)),
                ],
              ),
            ),
        ],
      ),
    );

    return ModuleScaffold(
      title: l.certTitle,
      child: FixedFooterLayout(
        footer: [
          if (StorePolicy.buysInApp)
            CertifiedIosPurchase(
              showHeader: false,
              defaultYearly: true,
              onDone: onChanged,
            ),
          ModuleActionButton(
            label: l.certUnderstood,
            onPressed: () => Navigator.of(context).pop(),
          ),
        ],
        body: ListView(
          padding: const EdgeInsets.fromLTRB(16, 24, 16, 16),
          children: [
            const Icon(
              Icons.schedule,
              size: 48,
              color: AppColors.accentPrimary,
            ),
            const SizedBox(height: 12),
            Text(
              l.certTrialEndingTitle(
                '$daysLeft',
                DateFormat.yMMMd(locale).format(trialEnd),
              ),
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 16),
            list(l.certWithBadge, [
              l.certWithBadgeShown,
              l.certIfYouPayProof,
            ], true),
            const SizedBox(height: 10),
            list(l.certWithoutBadge, [
              l.certWithoutPaymentActivate,
              l.certWithoutPaymentTraces,
            ], false),
          ],
        ),
      ),
    );
  }
}
