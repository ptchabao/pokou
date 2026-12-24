import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_radius.dart';
import '../../../l10n/app_localizations.dart';
import '../../modules/shared/module_ui.dart';
import '../application/age_gate.dart';
import '../data/parental_models.dart';
import 'parent_pin.dart';
import 'parental_settings_form.dart';
import 'qr_view.dart';

String _initials(String? name) {
  final parts = (name ?? '').trim().split(RegExp(r'\s+'))
    ..removeWhere((p) => p.isEmpty);
  if (parts.isEmpty) return '?';
  return parts.take(2).map((p) => p[0].toUpperCase()).join();
}

/// « Accompagner un enfant » (côté parent) : le parent scanne le code affiché
/// sur le téléphone de l'enfant, ou le saisit à la main quand la caméra ne le
/// lit pas. Étape suivante : la confirmation et le PIN.
class ParentScanScreen extends ConsumerStatefulWidget {
  const ParentScanScreen({super.key});

  @override
  ConsumerState<ParentScanScreen> createState() => _ParentScanScreenState();
}

class _ParentScanScreenState extends ConsumerState<ParentScanScreen> {
  final _manual = TextEditingController();
  bool _busy = false;
  String? _error;

  @override
  void dispose() {
    _manual.dispose();
    super.dispose();
  }

  Future<void> _useCode(String code) async {
    if (_busy) return;
    final l = L.of(context);
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final preview = await ref.read(parentalRepositoryProvider).lookup(code);
      if (!mounted) return;
      setState(() => _busy = false);
      await Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) => ParentConfirmScreen(code: code, preview: preview),
        ),
      );
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _busy = false;
        _error = parentalErrorText(l, e);
      });
    }
  }

  void _onDetect(BarcodeCapture capture) {
    for (final barcode in capture.barcodes) {
      final code = parsePairingQr(barcode.rawValue ?? '');
      if (code != null) {
        _useCode(code);
        return;
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    return ModuleScaffold(
      title: l.parScanTitle,
      subtitle: l.parScanSubtitle,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 14, 20, 24),
        children: [
          Text(
            l.parScanIntro,
            style: TextStyle(color: AppColors.textSecondary, fontSize: 14),
          ),
          const SizedBox(height: 14),
          ClipRRect(
            borderRadius: BorderRadius.circular(AppRadius.lg),
            child: SizedBox(
              height: 280,
              child: MobileScanner(
                onDetect: _onDetect,
                errorBuilder: (context, error) => ColoredBox(
                  color: AppColors.surfaceElevated,
                  child: Center(
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Text(
                        l.parScanNoCamera,
                        textAlign: TextAlign.center,
                        style: TextStyle(color: AppColors.textSecondary),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 18),
          Text(
            l.parScanManual,
            style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 6),
          TextField(
            key: const Key('pairing-code-input'),
            controller: _manual,
            textCapitalization: TextCapitalization.characters,
            maxLength: 8,
            style: const TextStyle(fontSize: 20, letterSpacing: 4),
            decoration: InputDecoration(
              counterText: '',
              hintText: l.parScanManualHint,
              errorText: _error,
            ),
            onSubmitted: (v) {
              if (v.trim().length >= 4) _useCode(v.trim().toUpperCase());
            },
          ),
          const SizedBox(height: 12),
          ModuleActionButton(
            label: l.actionContinue,
            busy: _busy,
            onPressed: _busy
                ? null
                : () {
                    final v = _manual.text.trim().toUpperCase();
                    if (v.length >= 4) _useCode(v);
                  },
          ),
        ],
      ),
    );
  }
}

/// Maquette p.96, écran 3 : le parent confirme être parent (ou représentant
/// légal) et majeur, puis crée son code PIN à six chiffres.
class ParentConfirmScreen extends StatefulWidget {
  const ParentConfirmScreen({
    super.key,
    required this.code,
    required this.preview,
  });

  final String code;
  final PairingPreview preview;

  @override
  State<ParentConfirmScreen> createState() => _ParentConfirmScreenState();
}

class _ParentConfirmScreenState extends State<ParentConfirmScreen> {
  final _pin = TextEditingController();
  final _again = TextEditingController();
  bool _isParent = false;
  bool _isAdult = false;
  String? _error;

  @override
  void dispose() {
    _pin.dispose();
    _again.dispose();
    super.dispose();
  }

  void _next() {
    final l = L.of(context);
    if (!_isParent || !_isAdult) {
      setState(() => _error = l.parConfirmChecks);
      return;
    }
    if (_pin.text.length != 6) {
      setState(() => _error = l.parPinSix);
      return;
    }
    if (_pin.text != _again.text) {
      setState(() => _error = l.parPinMismatch);
      return;
    }
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => ParentLinkSettingsScreen(
          code: widget.code,
          pin: _pin.text,
          preview: widget.preview,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final preview = widget.preview;
    final name = preview.childName ?? '';
    return ModuleScaffold(
      title: l.parConfirmTitle(name.split(' ').first),
      subtitle: l.parScanSubtitle,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 14, 20, 24),
        children: [
          ModuleCard(
            child: Row(
              children: [
                CircleAvatar(
                  backgroundColor: AppColors.brandTerracotta100,
                  child: Text(
                    _initials(name),
                    style: TextStyle(color: AppColors.accentPrimaryDark),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        name,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Text(
                        l.parConfirmAsks(preview.age ?? 0),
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
          const SizedBox(height: 8),
          CheckboxListTile(
            contentPadding: EdgeInsets.zero,
            controlAffinity: ListTileControlAffinity.leading,
            value: _isParent,
            onChanged: (v) => setState(() => _isParent = v ?? false),
            title: Text(l.parConfirmParent, style: const TextStyle(fontSize: 14)),
          ),
          CheckboxListTile(
            contentPadding: EdgeInsets.zero,
            controlAffinity: ListTileControlAffinity.leading,
            value: _isAdult,
            onChanged: (v) => setState(() => _isAdult = v ?? false),
            title: Text(l.parConfirmAdult, style: const TextStyle(fontSize: 14)),
          ),
          const SizedBox(height: 10),
          Text(
            l.parConfirmPinTitle,
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 6),
          ParentPinField(controller: _pin, label: l.parPinLabel),
          const SizedBox(height: 8),
          ParentPinField(controller: _again, label: l.parPinAgain),
          const SizedBox(height: 8),
          Text(
            l.parConfirmPinHelp(name.split(' ').first),
            style: TextStyle(fontSize: 12, color: AppColors.textSecondary),
          ),
          if (_error != null)
            Padding(
              padding: const EdgeInsets.only(top: 10),
              child: Text(
                _error!,
                style: const TextStyle(color: AppColors.feedbackDanger),
              ),
            ),
          const SizedBox(height: 20),
          ModuleActionButton(label: l.actionContinue, onPressed: _next),
        ],
      ),
    );
  }
}

/// Maquette p.96, écran 4 : les réglages, puis « Activer le contrôle
/// parental ».
class ParentLinkSettingsScreen extends ConsumerStatefulWidget {
  const ParentLinkSettingsScreen({
    super.key,
    required this.code,
    required this.pin,
    required this.preview,
  });

  final String code;
  final String pin;
  final PairingPreview preview;

  @override
  ConsumerState<ParentLinkSettingsScreen> createState() =>
      _ParentLinkSettingsScreenState();
}

class _ParentLinkSettingsScreenState
    extends ConsumerState<ParentLinkSettingsScreen> {
  ParentalSettings _settings = const ParentalSettings();
  bool _busy = false;
  String? _error;

  Future<void> _activate() async {
    final l = L.of(context);
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await ref
          .read(parentalRepositoryProvider)
          .confirm(
            code: widget.code,
            pin: widget.pin,
            settings: _settings,
          );
      ref.invalidate(parentalChildrenProvider);
      if (!mounted) return;
      // Retour au tableau de bord du contrôle parental.
      Navigator.of(context).popUntil(
        (route) => route.settings.name == 'parental-hub' || route.isFirst,
      );
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _busy = false;
        _error = parentalErrorText(l, e);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final first = (widget.preview.childName ?? '').split(' ').first;
    return ModuleScaffold(
      title: l.parSettingsTitle(first),
      subtitle: l.parSettingsProtected,
      child: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
              children: [
                ParentalSettingsForm(
                  value: _settings,
                  onChanged: (v) => setState(() => _settings = v),
                  isChild: widget.preview.ageGroup == 'child',
                ),
                if (_error != null)
                  Text(
                    _error!,
                    style: const TextStyle(color: AppColors.feedbackDanger),
                  ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            child: ModuleActionButton(
              label: l.parActivate,
              busy: _busy,
              onPressed: _busy ? null : _activate,
            ),
          ),
        ],
      ),
    );
  }
}

/// Les réglages d'un enfant déjà accompagné, derrière le PIN (le parent l'a
/// saisi pour entrer ; il repart avec chaque enregistrement, vérifié par le
/// serveur).
class ParentEditSettingsScreen extends ConsumerStatefulWidget {
  const ParentEditSettingsScreen({
    super.key,
    required this.entry,
    required this.pin,
  });

  final ChildEntry entry;
  final String pin;

  @override
  ConsumerState<ParentEditSettingsScreen> createState() =>
      _ParentEditSettingsScreenState();
}

class _ParentEditSettingsScreenState
    extends ConsumerState<ParentEditSettingsScreen> {
  late ParentalSettings _settings = widget.entry.settings;
  bool _busy = false;
  String? _error;

  Future<void> _save() async {
    final l = L.of(context);
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await ref
          .read(parentalRepositoryProvider)
          .updateSettings(widget.entry.linkId, widget.pin, _settings);
      ref.invalidate(parentalChildrenProvider);
      if (mounted) Navigator.of(context).pop();
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _busy = false;
        _error = parentalErrorText(l, e);
      });
    }
  }

  Future<void> _unlink() async {
    final l = L.of(context);
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l.parUnlinkTitle),
        content: Text(l.parUnlinkBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(l.actionCancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: Text(l.parUnlinkConfirm),
          ),
        ],
      ),
    );
    if (ok != true || !mounted) return;
    try {
      await ref
          .read(parentalRepositoryProvider)
          .unlink(widget.entry.linkId, widget.pin);
      ref.invalidate(parentalChildrenProvider);
      if (mounted) Navigator.of(context).pop();
    } catch (e) {
      if (mounted) setState(() => _error = parentalErrorText(l, e));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final first = (widget.entry.name ?? '').split(' ').first;
    return ModuleScaffold(
      title: l.parSettingsTitle(first),
      subtitle: l.parSettingsProtected,
      child: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
              children: [
                ParentalSettingsForm(
                  value: _settings,
                  onChanged: (v) => setState(() => _settings = v),
                  isChild: widget.entry.isChild,
                ),
                if (_error != null)
                  Text(
                    _error!,
                    style: const TextStyle(color: AppColors.feedbackDanger),
                  ),
                TextButton(
                  onPressed: _unlink,
                  child: Text(
                    l.parUnlinkTitle,
                    style: const TextStyle(color: AppColors.feedbackDanger),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            child: ModuleActionButton(
              label: l.actionSave,
              busy: _busy,
              onPressed: _busy ? null : _save,
            ),
          ),
        ],
      ),
    );
  }
}
