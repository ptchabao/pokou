import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../core/api/api_exceptions.dart';
import '../../../core/platform/store_policy.dart';
import '../../../core/providers.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/time/server_time.dart';
import '../../../core/widgets/skeleton.dart';
import '../../../core/widgets/verified_badge.dart';
import '../../../l10n/app_localizations.dart';
import '../../auth/presentation/auth_controller.dart';
import '../../modules/shared/fixed_footer.dart';
import '../../modules/shared/module_ui.dart';
import 'certified_identity_screens.dart';
import 'certified_ios_purchase.dart';
import 'certified_pro_screen.dart';
import 'certified_status_screens.dart';

final _certifiedProvider =
    FutureProvider.autoDispose<
      ({Map<String, dynamic> status, Map<String, dynamic> offer})
    >((ref) async {
      final api = ref.watch(apiClientProvider);
      final results = await Future.wait([
        api.get('/certified/me'),
        api.get('/certified/offer'),
      ]);
      return (
        status: results[0] as Map<String, dynamic>,
        offer: results[1] as Map<String, dynamic>,
      );
    });

/// Pokou certifié (sections 13 à 16 de la maquette du 21 déc.) : l'offre,
/// la vérification de la pièce d'identité, l'essai et chacun des écrans
/// qu'un abonnement traverse — « Badge actif », « Fin de l'essai », « En
/// pause », « Badge arrêté » — selon l'état renvoyé par le serveur.
///
/// Dans l'application ANDROID, le statut seulement : ni prix, ni lien de
/// paiement (les options s'achètent sur pokou.app). Sur iPhone, Apple impose
/// l'achat intégré : le bloc [CertifiedIosPurchase] s'ajoute.
class CertifiedScreen extends ConsumerStatefulWidget {
  const CertifiedScreen({super.key});

  @override
  ConsumerState<CertifiedScreen> createState() => _CertifiedScreenState();
}

class _CertifiedScreenState extends ConsumerState<CertifiedScreen> {
  /// Au retour au premier plan, l'état est relu : une décision du support ou
  /// un paiement fait ailleurs doit apparaître sans rouvrir l'écran.
  late final AppLifecycleListener _lifecycle;

  @override
  void initState() {
    super.initState();
    _lifecycle = AppLifecycleListener(
      onResume: () => ref.invalidate(_certifiedProvider),
    );
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final data = ref.watch(_certifiedProvider);

    return data.when(
      loading: () =>
          ModuleScaffold(title: l.certTitle, child: const SkeletonCards()),
      // 404 : le module n'est pas ouvert dans ce pays. Le dire, plutôt
      // qu'un « vérifie ta connexion » qui laissait croire à une panne.
      error: (error, _) => ModuleScaffold(
        title: l.certTitle,
        child: error is ApiException && error.statusCode == 404
            ? ModuleEmptyState(
                icon: Icons.public_off_outlined,
                title: l.certTitle,
                message: l.homeXCertUnavailable,
              )
            : ModuleEmptyState(
                icon: Icons.cloud_off,
                title: l.honamFailed,
                message: l.modulesCheckNetwork,
              ),
      ),
      data: (data) {
        final status = data.status;
        final state = status['status'] as String;
        void refresh() {
          ref.invalidate(_certifiedProvider);
          ref.read(authControllerProvider.notifier).reloadProfile();
        }

        final identity =
            (status['identity'] as Map?)?.cast<String, dynamic>() ?? const {};
        final identityStatus = identity['status'] as String? ?? 'NONE';

        switch (state) {
          case 'PAUSED':
            return CertifiedStoppedScreen(status: status, onChanged: refresh);
          case 'ON_HOLD':
            return CertifiedHeldScreen(status: status, onChanged: refresh);
          case 'ACTIVE':
          case 'NAME_MISMATCH':
            return CertifiedBadgeActiveScreen(
              status: status,
              onChanged: refresh,
            );
          case 'TRIAL':
            final trialEnd = parseServerTime(status['trial_ends_at'] as String);
            if (trialEnd.difference(DateTime.now()).inDays <= 3) {
              return CertifiedTrialEndingScreen(
                status: status,
                onChanged: refresh,
              );
            }
            return CertifiedTrialScreen(status: status, onChanged: refresh);
        }
        // Pas encore d'abonnement (ou essai terminé) : la pièce d'identité
        // d'abord.
        if (state == 'NONE' &&
            (identityStatus == 'PENDING' || identityStatus == 'REJECTED')) {
          return CertifiedIdentityStatusScreen(
            identity: identity,
            onChanged: refresh,
          );
        }
        return _OfferScreen(
          status: status,
          offer: data.offer,
          onChanged: refresh,
        );
      },
    );
  }
}

/// « 1. Offre » (maquette du 21 déc.) : l'accroche, les avantages, puis la
/// vérification de la pièce qui ouvre l'essai.
class _OfferScreen extends ConsumerStatefulWidget {
  const _OfferScreen({
    required this.status,
    required this.offer,
    required this.onChanged,
  });

  final Map<String, dynamic> status;
  final Map<String, dynamic> offer;
  final VoidCallback onChanged;

  @override
  ConsumerState<_OfferScreen> createState() => _OfferScreenState();
}

class _OfferScreenState extends ConsumerState<_OfferScreen> {
  bool _busy = false;

  bool get _identityApproved =>
      (widget.status['identity'] as Map?)?['status'] == 'APPROVED';

  Future<void> _start() async {
    final l = L.of(context);
    if (!_identityApproved) {
      final sent = await Navigator.of(context).push<bool>(
        MaterialPageRoute(builder: (_) => const CertifiedIdentityScreen()),
      );
      if (sent == true) widget.onChanged();
      return;
    }
    setState(() => _busy = true);
    try {
      await ref.read(apiClientProvider).post('/certified/trial');
      widget.onChanged();
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(l.honamFailed)));
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final trialAvailable = widget.status['trial_available'] == true;
    final expired = widget.status['status'] == 'EXPIRED';
    return ModuleScaffold(
      title: l.certTitle,
      child: FixedFooterLayout(
        footer: [
          if (trialAvailable) ...[
            Text(
              StorePolicy.buysInApp ? l.certOfferFooterIos : l.certOfferFooter,
              textAlign: TextAlign.center,
              style: TextStyle(color: AppColors.textSecondary, fontSize: 12),
            ),
            const SizedBox(height: 8),
            ModuleActionButton(
              label: l.certStartTrial('${widget.offer['trial_days']}'),
              busy: _busy,
              onPressed: _busy ? null : _start,
            ),
          ] else if (expired) ...[
            Text(
              l.certExpired,
              textAlign: TextAlign.center,
              style: const TextStyle(color: AppColors.feedbackDanger),
            ),
            if (StorePolicy.buysInApp)
              CertifiedIosPurchase(
                defaultYearly: true,
                onDone: widget.onChanged,
              ),
          ],
        ],
        body: ListView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const VerifiedBadge(size: 28),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    l.certPitchIdentity,
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 18),
            _advantage(
              Icons.person_outline,
              l.certAdvIdentityTitle,
              l.certAdvIdentityBody,
            ),
            _advantage(
              Icons.schedule,
              l.certAdvantageProofTitle,
              l.certAdvantageProofBody,
            ),
            _advantage(
              Icons.description_outlined,
              l.certAdvantageExportTitle,
              l.certAdvantageExportBody,
            ),
            const SizedBox(height: 10),
            Center(
              child: TextButton(
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => const CertifiedProScreen()),
                ),
                child: Text(l.certSeeProOffer),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _advantage(IconData icon, String title, String body) => Padding(
    padding: const EdgeInsets.only(bottom: 14),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 22, color: AppColors.accentPrimary),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
              Text(
                body,
                style: TextStyle(color: AppColors.textSecondary, fontSize: 13),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

/// « 5. Badge arrêté » : l'abonnement n'a pas été renouvelé et le délai de
/// grâce est écoulé. Rien n'est effacé ; le badge revient au renouvellement.
class CertifiedStoppedScreen extends StatelessWidget {
  const CertifiedStoppedScreen({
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
    String date(String? iso) => iso == null
        ? ''
        : DateFormat.yMMMd(locale).format(parseServerTime(iso));
    Widget list(String title, List<String> items, {required bool stopped}) =>
        ModuleCard(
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
                        stopped ? Icons.schedule : Icons.check,
                        size: 16,
                        color: stopped
                            ? AppColors.textMuted
                            : AppColors.feedbackSuccess,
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
      title: l.certStoppedTitle,
      child: FixedFooterLayout(
        footer: [
          if (StorePolicy.buysInApp)
            CertifiedIosPurchase(
              showHeader: false,
              defaultYearly:
                  (status['plan'] as String?)?.contains('YEARLY') == true,
              onDone: onChanged,
            ),
          ModuleActionButton(
            label: l.certUnderstood,
            onPressed: () => Navigator.of(context).pop(),
          ),
        ],
        body: ListView(
          padding: const EdgeInsets.fromLTRB(16, 20, 16, 16),
          children: [
            const Icon(
              Icons.warning_amber_rounded,
              size: 40,
              color: AppColors.feedbackWarning,
            ),
            const SizedBox(height: 14),
            Text(
              l.certStoppedBody(
                date(status['current_period_end'] as String?),
                date(status['paused_since'] as String?),
                '${status['grace_days'] ?? 7}',
              ),
            ),
            const SizedBox(height: 12),
            list(l.certWhatRemains, [
              l.certRemainsChats,
              l.certRemainsTraces,
            ], stopped: false),
            const SizedBox(height: 8),
            list(l.certStoppedStopped, [
              l.certStoppedBadge,
              l.certPausedProof,
            ], stopped: true),
            const SizedBox(height: 8),
            ModuleCallout(tone: CalloutTone.beige, text: l.certStoppedNote),
          ],
        ),
      ),
    );
  }
}
