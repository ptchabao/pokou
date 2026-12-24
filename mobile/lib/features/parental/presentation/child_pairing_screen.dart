import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:share_plus/share_plus.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_radius.dart';
import '../../../l10n/app_localizations.dart';
import '../../modules/shared/module_ui.dart';
import '../application/age_gate.dart';
import '../data/parental_models.dart';
import 'qr_view.dart';

/// Inscription, étape 4 sur 4 (maquette p.96, écran 2) : « Avec ton parent ».
///
/// Le mineur montre ce code à son parent, qui le scanne avec son propre
/// téléphone, confirme être parent et majeur, et crée son PIN. Tant que le
/// parent n'a pas confirmé, le compte reste verrouillé côté serveur (messages
/// et appels refusés).
///
/// L'écran interroge le serveur toutes les quelques secondes : dès que le
/// parent a confirmé, l'enfant entre. « Mon parent a scanné » force la
/// vérification.
class ChildPairingScreen extends ConsumerStatefulWidget {
  const ChildPairingScreen({super.key, this.onDone});

  /// Appelé quand le parent a confirmé. Par défaut : retour à l'accueil.
  final VoidCallback? onDone;

  @override
  ConsumerState<ChildPairingScreen> createState() => _ChildPairingScreenState();
}

class _ChildPairingScreenState extends ConsumerState<ChildPairingScreen> {
  ParentalStatus? _status;
  bool _busy = true;
  bool _failed = false;
  bool _notYet = false;
  Timer? _poll;

  @override
  void initState() {
    super.initState();
    _load(renew: false);
    _poll = Timer.periodic(const Duration(seconds: 4), (_) => _check(quiet: true));
  }

  @override
  void dispose() {
    _poll?.cancel();
    super.dispose();
  }

  bool get _expired {
    final at = _status?.codeExpiresAt;
    return at != null && at.isBefore(DateTime.now().toUtc());
  }

  /// Lit l'état ; sans code valable, en demande un nouveau.
  Future<void> _load({required bool renew}) async {
    final repo = ref.read(parentalRepositoryProvider);
    setState(() {
      _busy = true;
      _failed = false;
    });
    try {
      var status = await repo.myStatus();
      if (status.active) return _done();
      if (renew || status.code == null) status = await repo.openPairing();
      if (!mounted) return;
      setState(() {
        _status = status;
        _busy = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _busy = false;
        _failed = true;
      });
    }
  }

  Future<void> _check({bool quiet = false}) async {
    try {
      final status = await ref.read(parentalRepositoryProvider).myStatus();
      if (!mounted) return;
      if (status.active) return _done();
      if (!quiet) setState(() => _notYet = true);
    } catch (_) {
      if (!quiet && mounted) setState(() => _failed = true);
    }
  }

  void _done() {
    if (!mounted) return;
    _poll?.cancel();
    ref.invalidate(parentalStatusProvider);
    if (widget.onDone != null) return widget.onDone!();
    if (Navigator.of(context).canPop()) {
      Navigator.of(context).pop();
    } else {
      context.go('/inbox');
    }
  }

  Future<void> _inviteBySms() async {
    final l = L.of(context);
    await Share.share(l.parInviteSms);
  }

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final code = _status?.code;
    return PopScope(
      // Pas de sortie sans parent : le compte d'un mineur reste fermé.
      canPop: false,
      child: Scaffold(
        backgroundColor: AppColors.background,
        body: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 14, 20, 0),
                child: Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l.parPairingTitle,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Text(
                        l.parPairingStep,
                        style: TextStyle(
                          color: AppColors.textSecondary,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(20, 14, 20, 16),
                  children: [
                    Text(
                      l.parPairingIntro,
                      style: TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 14),
                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: AppColors.surface,
                        borderRadius: BorderRadius.circular(AppRadius.lg),
                        border: Border.all(color: AppColors.border),
                      ),
                      child: Column(
                        children: [
                          if (_busy)
                            const SizedBox(
                              height: 200,
                              child: Center(child: CircularProgressIndicator()),
                            )
                          else if (_failed || code == null)
                            SizedBox(
                              height: 200,
                              child: Center(
                                child: Text(
                                  l.onbFailed,
                                  textAlign: TextAlign.center,
                                ),
                              ),
                            )
                          else ...[
                            PairingQr(data: pairingQrData(code), size: 200),
                            const SizedBox(height: 8),
                            SelectableText(
                              code,
                              key: const Key('pairing-code'),
                              style: const TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.w800,
                                letterSpacing: 4,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              _expired ? l.parPairingExpired : l.parPairingValid,
                              style: TextStyle(
                                fontSize: 12,
                                color: _expired
                                    ? AppColors.feedbackDanger
                                    : AppColors.textSecondary,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                    _Steps(
                      steps: [
                        (l.parPairingStep1, l.parPairingStep1Sub),
                        (l.parPairingStep2, l.parPairingStep2Sub),
                        (l.parPairingStep3, l.parPairingStep3Sub),
                      ],
                    ),
                    if (_notYet)
                      Padding(
                        padding: const EdgeInsets.only(top: 12),
                        child: Text(
                          l.parPairingNotYet,
                          style: TextStyle(color: AppColors.accentPrimaryDark),
                        ),
                      ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 8),
                child: ModuleActionButton(
                  label: _expired || _failed
                      ? l.parPairingNewCode
                      : l.parPairingScanned,
                  onPressed: _busy
                      ? null
                      : (_expired || _failed)
                      ? () => _load(renew: true)
                      : () => _check(),
                ),
              ),
              TextButton(
                onPressed: _inviteBySms,
                child: Text(
                  l.parPairingInvite,
                  style: TextStyle(
                    color: AppColors.accentPrimaryDark,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
  }
}

class _Steps extends StatelessWidget {
  const _Steps({required this.steps});

  final List<(String, String)> steps;

  @override
  Widget build(BuildContext context) => Container(
    decoration: BoxDecoration(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(AppRadius.lg),
      border: Border.all(color: AppColors.border),
    ),
    child: Column(
      children: [
        for (var i = 0; i < steps.length; i++) ...[
          if (i > 0) Divider(height: 1, color: AppColors.border),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Container(
                  width: 24,
                  height: 24,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: AppColors.brandTerracotta100,
                    shape: BoxShape.circle,
                  ),
                  child: Text(
                    '${i + 1}',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: AppColors.accentPrimaryDark,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        steps[i].$1,
                        style: const TextStyle(
                          fontSize: 13.5,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Text(
                        steps[i].$2,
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
        ],
      ],
    ),
  );
}
