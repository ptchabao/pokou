import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/devices/linking/desktop_linking_service.dart';
import '../../core/devices/linking/fake_desktop_linking_service.dart';
import '../../core/devices/linking/linking_flags.dart';
import '../../core/devices/linking/linking_providers.dart';
import '../../core/theme/app_colors.dart';
import '../../features/parental/presentation/qr_view.dart' show PairingQr;
import '../../l10n/app_localizations.dart';
import '../desktop_session.dart';

/// Premier lancement sur l'ordinateur, « comme WhatsApp Web » : un grand QR
/// code, les quatre étapes en clair, « Rester connecté » et un lien d'aide.
///
/// L'écran ne sait RIEN du protocole : il affiche l'état que lui donne le
/// [DesktopLinkingService] (docs/multi-appareil.md §13.1) et rend
/// `qrPayload` tel quel. Tant que le serveur ne sait pas associer un
/// appareil, le service par défaut répond `LinkFailed(linkingDisabled)`, et
/// l'écran dit « bientôt disponible » au lieu d'afficher un QR qu'aucun
/// téléphone ne pourrait honorer.
///
/// AUCUNE connexion par numéro ou SMS n'est proposée ici : elle remplacerait
/// le trousseau du téléphone et fermerait sa session.
class DesktopLinkScreen extends ConsumerStatefulWidget {
  const DesktopLinkScreen({super.key});

  @override
  ConsumerState<DesktopLinkScreen> createState() => _DesktopLinkScreenState();
}

class _DesktopLinkScreenState extends ConsumerState<DesktopLinkScreen> {
  /// Pourquoi on revient ici (déconnecté depuis le téléphone…), lu avant de
  /// relancer l'association.
  UnlinkReason? _unlinkedBecause;

  @override
  void initState() {
    super.initState();
    final current = ref.read(desktopLinkingServiceProvider).current;
    if (current is LinkUnlinked && current.reason != UnlinkReason.byUser) {
      _unlinkedBecause = current.reason;
    }
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (!mounted) return;
      final service = ref.read(desktopLinkingServiceProvider);
      // Déjà associé (session gardée) : directement l'application.
      if (_unlinkedBecause == null) {
        await service.restore();
        if (!mounted) return;
        final restored = service.current;
        if (restored is LinkReady) {
          ref.read(desktopSessionProvider.notifier).onReady(restored);
          return;
        }
      }
      await service.start();
    });
  }

  void _showHelp() {
    final l = L.of(context);
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l.deskLinkHelp),
        content: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: Text(l.deskLinkHelpBody),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text(l.actionClose),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final service = ref.watch(desktopLinkingServiceProvider);
    final state =
        ref.watch(desktopLinkStateProvider).valueOrNull ?? service.current;
    final stayConnected = ref.watch(desktopStayConnectedProvider);
    ref.listen(desktopLinkStateProvider, (previous, next) {
      final value = next.valueOrNull;
      if (value is LinkReady) {
        ref.read(desktopSessionProvider.notifier).onReady(value);
      }
    });

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final narrow = constraints.maxWidth < 760;
            return SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(32, 24, 32, 32),
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: constraints.maxHeight - 56,
                ),
                child: Column(
                  children: [
                    const _BrandRow(),
                    const SizedBox(height: 28),
                    if (_unlinkedBecause != null)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 16),
                        child: Text(
                          _unlinkedBecause == UnlinkReason.inactive
                              ? l.deskLinkUnlinkedInactive
                              : l.deskLinkUnlinkedRevoked,
                          key: const Key('desktop-link-unlinked'),
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            color: AppColors.securityWarning,
                          ),
                        ),
                      ),
                    Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 980),
                        child: _Card(
                          child: Flex(
                            direction: narrow ? Axis.vertical : Axis.horizontal,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Flexible(
                                flex: narrow ? 0 : 1,
                                fit: FlexFit.loose,
                                child: _Instructions(
                                  stayConnected: stayConnected,
                                  onStayConnected: (value) =>
                                      ref
                                              .read(
                                                desktopStayConnectedProvider
                                                    .notifier,
                                              )
                                              .state =
                                          value,
                                  onHelp: _showHelp,
                                ),
                              ),
                              SizedBox(
                                width: narrow ? 0 : 48,
                                height: narrow ? 32 : 0,
                              ),
                              _QrPanel(state: state, onRetry: service.start),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    _DevTools(service: service),
                    const SizedBox(height: 20),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.lock_outline,
                          size: 14,
                          color: AppColors.textMuted,
                        ),
                        const SizedBox(width: 6),
                        Flexible(
                          child: Text(
                            l.deskEncrypted,
                            style: TextStyle(
                              fontSize: 12.5,
                              color: AppColors.textMuted,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _BrandRow extends StatelessWidget {
  const _BrandRow();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Image.asset(
            'assets/brand/pokou_logo.png',
            width: 34,
            height: 34,
            errorBuilder: (_, _, _) => const SizedBox.square(dimension: 34),
          ),
        ),
        const SizedBox(width: 10),
        Text(
          'Pokou',
          style: TextStyle(
            fontFamily: 'Outfit',
            fontWeight: FontWeight.w700,
            fontSize: 22,
            color: AppColors.accentPrimaryDark,
          ),
        ),
      ],
    );
  }
}

class _Card extends StatelessWidget {
  const _Card({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(44),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.border),
        boxShadow: [
          BoxShadow(
            color: AppColors.shadowTint,
            blurRadius: 24,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: child,
    );
  }
}

class _Instructions extends StatelessWidget {
  const _Instructions({
    required this.stayConnected,
    required this.onStayConnected,
    required this.onHelp,
  });

  final bool stayConnected;
  final ValueChanged<bool> onStayConnected;
  final VoidCallback onHelp;

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final steps = [
      l.deskLinkStep1,
      l.deskLinkStep2,
      l.deskLinkStep3,
      l.deskLinkStep4,
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          l.deskLinkTitle,
          style: TextStyle(
            fontFamily: 'Outfit',
            fontWeight: FontWeight.w600,
            fontSize: 28,
            height: 1.2,
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: 28),
        for (var i = 0; i < steps.length; i++)
          Padding(
            padding: const EdgeInsets.only(bottom: 18),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 28,
                  height: 28,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.terracottaTint,
                  ),
                  child: Text(
                    '${i + 1}',
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      color: AppColors.onTerracottaTint,
                    ),
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Text(
                      steps[i],
                      style: TextStyle(
                        fontSize: 16,
                        height: 1.35,
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        const SizedBox(height: 14),
        InkWell(
          borderRadius: BorderRadius.circular(8),
          onTap: () => onStayConnected(!stayConnected),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Checkbox(
                  key: const Key('desktop-stay-connected'),
                  value: stayConnected,
                  activeColor: AppColors.actionButtonBackground,
                  checkColor: AppColors.actionButtonForeground,
                  onChanged: (value) => onStayConnected(value ?? false),
                ),
                const SizedBox(width: 4),
                Flexible(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l.deskLinkStayConnected,
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      Text(
                        l.deskLinkStayConnectedHint,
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
        const SizedBox(height: 18),
        TextButton(
          onPressed: onHelp,
          style: TextButton.styleFrom(
            foregroundColor: AppColors.accentPrimaryDark,
            padding: EdgeInsets.zero,
          ),
          child: Text(
            l.deskLinkHelp,
            style: const TextStyle(decoration: TextDecoration.underline),
          ),
        ),
      ],
    );
  }
}

/// Le QR et ce qui le remplace selon l'état.
class _QrPanel extends StatefulWidget {
  const _QrPanel({required this.state, required this.onRetry});

  final DesktopLinkState state;
  final Future<void> Function() onRetry;

  @override
  State<_QrPanel> createState() => _QrPanelState();
}

class _QrPanelState extends State<_QrPanel> {
  static const _size = 264.0;
  Timer? _ticker;
  String? _lastPayload;

  @override
  void initState() {
    super.initState();
    _ticker = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted && widget.state is LinkShowingCode) setState(() {});
    });
  }

  @override
  void dispose() {
    _ticker?.cancel();
    super.dispose();
  }

  Widget _faded(Widget overlay) {
    final payload = _lastPayload;
    return Stack(
      alignment: Alignment.center,
      children: [
        Opacity(
          opacity: 0.12,
          child: payload == null
              ? Container(
                  width: _size,
                  height: _size,
                  color: AppColors.surfaceElevated,
                )
              : PairingQr(data: payload, size: _size),
        ),
        overlay,
      ],
    );
  }

  Widget _message(IconData icon, String title, {String? body, Widget? action}) {
    return Padding(
      padding: const EdgeInsets.all(18),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 40, color: AppColors.accentPrimaryDark),
          const SizedBox(height: 12),
          Text(
            title,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontWeight: FontWeight.w700,
              fontSize: 16,
              color: AppColors.textPrimary,
            ),
          ),
          if (body != null) ...[
            const SizedBox(height: 8),
            Text(
              body,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 13,
                height: 1.4,
                color: AppColors.textSecondary,
              ),
            ),
          ],
          if (action != null) ...[const SizedBox(height: 14), action],
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final state = widget.state;
    if (state is LinkShowingCode) _lastPayload = state.qrPayload;

    Widget waiting(String text) => _faded(
      Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const SizedBox(
            width: 34,
            height: 34,
            child: CircularProgressIndicator(strokeWidth: 3),
          ),
          const SizedBox(height: 14),
          SizedBox(
            width: _size - 24,
            child: Text(
              text,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            ),
          ),
        ],
      ),
    );

    final Widget content = switch (state) {
      LinkIdle() || LinkCreatingCode() || LinkUnlinked() => const SizedBox(
        width: _size,
        height: _size,
        child: Center(child: CircularProgressIndicator()),
      ),
      LinkShowingCode(:final qrPayload, :final expiresAt) => Column(
        key: const Key('desktop-link-qr'),
        mainAxisSize: MainAxisSize.min,
        children: [
          Semantics(
            label: l.deskLinkQrLabel,
            child: Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColors.border),
              ),
              // Rendu TEL QUEL (contrat §13) : pas de logo par-dessus.
              child: PairingQr(data: qrPayload, size: _size),
            ),
          ),
          const SizedBox(height: 14),
          Text(
            l.deskLinkRefreshIn(
              expiresAt.difference(DateTime.now()).inSeconds.clamp(0, 999),
            ),
            style: TextStyle(fontSize: 12.5, color: AppColors.textMuted),
          ),
        ],
      ),
      LinkScanned() => _faded(
        Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _message(Icons.check_circle_outline, l.deskLinkScanned),
            SizedBox(
              width: _size - 24,
              child: Text(
                l.deskLinkAwaiting,
                textAlign: TextAlign.center,
                style: TextStyle(color: AppColors.textSecondary),
              ),
            ),
          ],
        ),
      ),
      LinkProvisioning() => waiting(l.deskLinkProvisioning),
      LinkSyncingHistory(:final importedMessages) => waiting(
        l.deskLinkSyncing(importedMessages),
      ),
      LinkReady() => _faded(_message(Icons.check_circle, l.deskLinkLinked)),
      LinkExpired() => _faded(
        Column(
          key: const Key('desktop-link-expired'),
          mainAxisSize: MainAxisSize.min,
          children: [
            Material(
              color: AppColors.actionButtonBackground,
              shape: const CircleBorder(),
              child: InkWell(
                customBorder: const CircleBorder(),
                onTap: widget.onRetry,
                child: Padding(
                  padding: const EdgeInsets.all(18),
                  child: Icon(
                    Icons.refresh,
                    size: 30,
                    color: AppColors.actionButtonForeground,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              l.deskLinkExpired,
              style: TextStyle(
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            ),
            Text(
              l.deskLinkReload,
              style: TextStyle(fontSize: 12.5, color: AppColors.textSecondary),
            ),
          ],
        ),
      ),
      LinkFailed(reason: LinkFailure.linkingDisabled) => Container(
        key: const Key('desktop-link-unavailable'),
        width: _size + 20,
        decoration: BoxDecoration(
          color: AppColors.surfaceElevated,
          borderRadius: BorderRadius.circular(12),
        ),
        child: _message(
          Icons.devices_outlined,
          l.deskLinkUnavailableTitle,
          body: l.deskLinkUnavailableBody,
        ),
      ),
      LinkFailed(:final reason, :final retryable) => _faded(
        _message(
          Icons.error_outline,
          switch (reason) {
            LinkFailure.rejectedOnPhone => l.deskLinkRejected,
            LinkFailure.network => l.deskLinkNetwork,
            LinkFailure.phoneTooOld => l.deskLinkPhoneTooOld,
            LinkFailure.tooManyDevices => l.deskLinkTooManyDevices,
            _ => l.deskLinkFailed,
          },
          action: retryable
              ? FilledButton(
                  onPressed: widget.onRetry,
                  child: Text(l.actionRetry),
                )
              : null,
        ),
      ),
    };

    return ConstrainedBox(
      constraints: const BoxConstraints(
        minWidth: _size + 20,
        minHeight: _size + 20,
      ),
      child: Center(child: content),
    );
  }
}

/// Développement seulement : simuler le scan (service factice), ouvrir la
/// démo. Rien de tout cela n'existe en release.
class _DevTools extends ConsumerWidget {
  const _DevTools({required this.service});

  final DesktopLinkingService service;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = L.of(context);
    final fake = service is FakeDesktopLinkingService;
    final demo = LinkingFlags.desktopDemo;
    if (!fake && !demo) return const SizedBox.shrink();
    return Wrap(
      spacing: 12,
      runSpacing: 8,
      alignment: WrapAlignment.center,
      children: [
        if (fake)
          OutlinedButton.icon(
            key: const Key('desktop-link-simulate'),
            onPressed: () =>
                (service as FakeDesktopLinkingService).simulateScan(),
            icon: const Icon(Icons.qr_code_scanner, size: 18),
            label: Text(l.deskLinkSimulateScan),
          ),
        if (demo)
          OutlinedButton.icon(
            key: const Key('desktop-link-demo'),
            onPressed: () =>
                ref.read(desktopSessionProvider.notifier).enterDemo(),
            icon: const Icon(Icons.play_circle_outline, size: 18),
            label: Text(l.deskLinkOpenDemo),
          ),
      ],
    );
  }
}
