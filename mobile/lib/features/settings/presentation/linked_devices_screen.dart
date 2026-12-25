import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

import '../../../core/devices/linking/fake_desktop_linking_service.dart';
import '../../../core/devices/linking/linked_devices_service.dart';
import '../../../core/devices/linking/linking_providers.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_radius.dart';
import '../../../l10n/app_localizations.dart';
import 'devices_screen.dart';
import 'settings_widgets.dart';

/// Les appareils du compte, tenus à jour par le service.
final linkedDevicesProvider = StreamProvider.autoDispose<List<LinkedDevice>>(
  (ref) => ref.watch(linkedDevicesServiceProvider).watch(),
);

/// Réglages > Appareils connectés : connecter Pokou sur un ordinateur en
/// scannant le QR qu'il affiche, voir les appareils associés, en
/// déconnecter un (docs/multi-appareil.md §13.2).
///
/// Tout passe par [LinkedDevicesService]. Tant que le serveur ne sait pas
/// associer un appareil (`canLink` faux), l'écran le dit honnêtement et ne
/// propose AUCUN bouton « Connecter » ; l'entrée elle-même reste masquée en
/// release (`LinkingFlags.linkedDevicesEntry`) jusqu'à la livraison du
/// protocole.
class LinkedDevicesScreen extends ConsumerWidget {
  const LinkedDevicesScreen({super.key});

  String _label(L l, LinkedDevice device) =>
      device.label ??
      switch (device.platform) {
        'macos' => 'Pokou · macOS',
        'windows' => 'Pokou · Windows',
        'linux' => 'Pokou · Linux',
        _ => device.platform,
      };

  Future<void> _revoke(
    BuildContext context,
    WidgetRef ref,
    LinkedDevice device,
  ) async {
    final l = L.of(context);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l.linkedDevicesUnlinkTitle),
        content: Text(l.linkedDevicesUnlinkBody(_label(l, device))),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: Text(l.actionCancel),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: Text(l.linkedDevicesUnlink),
          ),
        ],
      ),
    );
    if (confirmed != true) return;
    try {
      await ref.read(linkedDevicesServiceProvider).revoke(device.deviceIndex);
    } catch (_) {
      if (context.mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(l.linkedDevicesUnlinkFailed)));
      }
    }
  }

  Future<void> _connect(BuildContext context) async {
    final linked = await Navigator.of(context).push<bool>(
      MaterialPageRoute(builder: (_) => const LinkDeviceScanScreen()),
    );
    if (linked == true && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(L.of(context).linkedDevicesLinked)),
      );
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = L.of(context);
    final service = ref.watch(linkedDevicesServiceProvider);
    final devices = ref.watch(linkedDevicesProvider);

    return SettingsScaffold(
      title: l.devicesTitle,
      children: [
        if (service is FakeLinkedDevicesService)
          SettingsNote(text: l.linkedDevicesDevNote, warning: true),
        SettingsFootnote(l.linkedDevicesIntro),
        if (!service.canLink)
          SettingsCard(
            children: [
              SettingsRow(
                key: const Key('linked-devices-not-ready'),
                icon: Icons.schedule_outlined,
                label: l.linkedDevicesNotReadyTitle,
                subtitle: l.linkedDevicesNotReadyBody,
              ),
            ],
          )
        else ...[
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: FilledButton.icon(
              key: const Key('linked-devices-connect'),
              onPressed: () => _connect(context),
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.actionButtonBackground,
                foregroundColor: AppColors.actionButtonForeground,
                minimumSize: const Size.fromHeight(48),
              ),
              icon: const Icon(Icons.qr_code_scanner),
              label: Text(l.linkedDevicesConnect),
            ),
          ),
          SettingsSectionTitle(l.linkedDevicesComputers),
          devices.when(
            loading: () => const Padding(
              padding: EdgeInsets.symmetric(vertical: 24),
              child: Center(child: CircularProgressIndicator()),
            ),
            error: (_, _) => SettingsFootnote(l.devicesUnavailable),
            data: (list) {
              final companions = [
                for (final device in list)
                  if (!device.isPrimary) device,
              ];
              if (companions.isEmpty) {
                return SettingsFootnote(l.linkedDevicesNone);
              }
              return SettingsCard(
                children: [
                  for (final device in companions)
                    SettingsRow(
                      icon: Icons.computer_outlined,
                      label: _label(l, device),
                      subtitle: device.lastSeenAt == null
                          ? null
                          : l.linkedDevicesLastActive(
                              DateFormat(
                                'd/M/y HH:mm',
                              ).format(device.lastSeenAt!.toLocal()),
                            ),
                      trailing: TextButton(
                        onPressed: () => _revoke(context, ref, device),
                        child: Text(
                          l.linkedDevicesUnlink,
                          style: TextStyle(color: AppColors.securityCritical),
                        ),
                      ),
                    ),
                ],
              );
            },
          ),
        ],
        const SizedBox(height: 8),
        SettingsCard(
          children: [
            SettingsRow(
              icon: Icons.notifications_outlined,
              label: l.linkedDevicesPushRow,
              trailing: Icon(Icons.chevron_right, color: AppColors.textMuted),
              onTap: () => Navigator.of(
                context,
              ).push(MaterialPageRoute(builder: (_) => const DevicesScreen())),
            ),
          ],
        ),
      ],
    );
  }
}

/// Le scanner : on vise le QR affiché par l'ordinateur, on confirme, et
/// l'écran se referme avec `true` une fois l'appareil associé.
class LinkDeviceScanScreen extends ConsumerStatefulWidget {
  const LinkDeviceScanScreen({super.key});

  @override
  ConsumerState<LinkDeviceScanScreen> createState() =>
      _LinkDeviceScanScreenState();
}

class _LinkDeviceScanScreenState extends ConsumerState<LinkDeviceScanScreen> {
  bool _busy = false;
  String? _error;

  String _errorText(L l, LinkScanError error) => switch (error) {
    LinkScanError.invalidCode => l.linkedDevicesNotAPokouCode,
    LinkScanError.expired ||
    LinkScanError.alreadyUsed => l.linkedDevicesExpired,
    LinkScanError.tooManyDevices => l.linkedDevicesTooMany,
    LinkScanError.notPrimary => l.linkedDevicesNotPrimary,
    LinkScanError.network => l.linkedDevicesFailed,
  };

  Future<void> _onDetect(BarcodeCapture capture) async {
    if (_busy) return;
    final raw = capture.barcodes
        .map((b) => b.rawValue)
        .whereType<String>()
        .firstOrNull;
    if (raw == null) return;
    final l = L.of(context);
    setState(() {
      _busy = true;
      _error = null;
    });
    final service = ref.read(linkedDevicesServiceProvider);
    try {
      final request = await service.beginLink(raw);
      if (!mounted) return;
      final label = switch (request.platform) {
        'macos' => 'Pokou · macOS',
        'windows' => 'Pokou · Windows',
        'linux' => 'Pokou · Linux',
        _ => request.platform,
      };
      final ok = await showDialog<bool>(
        context: context,
        builder: (dialogContext) => AlertDialog(
          title: Text(l.linkedDevicesConfirmTitle),
          content: Text(l.linkedDevicesConfirmBody(label)),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: Text(l.actionCancel),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(dialogContext, true),
              child: Text(l.linkedDevicesConfirm),
            ),
          ],
        ),
      );
      if (ok != true) {
        await service.reject(request);
        if (mounted) setState(() => _busy = false);
        return;
      }
      // Le contrat exige un déverrouillage local avant `approve` : il sera
      // branché avec la vraie implémentation (verrou de l'application).
      await service.approve(request);
      if (mounted) Navigator.of(context).pop(true);
    } on LinkScanException catch (e) {
      if (mounted) {
        setState(() {
          _busy = false;
          _error = _errorText(l, e.error);
        });
      }
    } catch (_) {
      if (mounted) {
        setState(() {
          _busy = false;
          _error = l.linkedDevicesFailed;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(l.linkedDevicesScanTitle),
        backgroundColor: AppColors.background,
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
        children: [
          Text(
            l.linkedDevicesScanIntro,
            style: TextStyle(color: AppColors.textSecondary, fontSize: 14),
          ),
          const SizedBox(height: 14),
          ClipRRect(
            borderRadius: BorderRadius.circular(AppRadius.lg),
            child: SizedBox(
              height: 320,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  MobileScanner(
                    onDetect: _onDetect,
                    errorBuilder: (context, error) => ColoredBox(
                      color: AppColors.surfaceElevated,
                      child: Center(
                        child: Padding(
                          padding: const EdgeInsets.all(20),
                          child: Text(
                            l.linkedDevicesScanNoCamera,
                            textAlign: TextAlign.center,
                            style: TextStyle(color: AppColors.textSecondary),
                          ),
                        ),
                      ),
                    ),
                  ),
                  if (_busy)
                    const ColoredBox(
                      color: Color(0x66000000),
                      child: Center(child: CircularProgressIndicator()),
                    ),
                ],
              ),
            ),
          ),
          if (_error != null) ...[
            const SizedBox(height: 14),
            Text(_error!, style: TextStyle(color: AppColors.securityCritical)),
          ],
        ],
      ),
    );
  }
}
