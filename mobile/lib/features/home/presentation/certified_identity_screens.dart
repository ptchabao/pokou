import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';

import '../../../core/providers.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_radius.dart';
import '../../../core/time/server_time.dart';
import '../../../core/widgets/pokou_context_menu.dart';
import '../../../core/widgets/verified_badge.dart';
import '../../../l10n/app_localizations.dart';
import '../../auth/presentation/auth_controller.dart';
import '../../modules/shared/fixed_footer.dart';
import '../../modules/shared/module_ui.dart';

String _certDate(BuildContext context, String? iso) => iso == null
    ? ''
    : DateFormat.yMd(
        Localizations.localeOf(context).toLanguageTag(),
      ).format(parseServerTime(iso));

/// « Pokou certifié · 8. Vérifier son identité, pièce seule » (maquette du
/// 21 déc.) : le type de pièce, le recto et le verso, le nom lu, l'accord, puis
/// l'envoi au support. Pas de selfie : la pièce suffit.
///
/// Renvoie `true` une fois la pièce envoyée.
class CertifiedIdentityScreen extends ConsumerStatefulWidget {
  const CertifiedIdentityScreen({super.key});

  @override
  ConsumerState<CertifiedIdentityScreen> createState() =>
      _CertifiedIdentityScreenState();
}

class _CertifiedIdentityScreenState
    extends ConsumerState<CertifiedIdentityScreen> {
  String _type = 'CNI';
  XFile? _front;
  XFile? _back;
  bool _consent = false;
  bool _busy = false;
  late final _name = TextEditingController(
    text: ref.read(authControllerProvider).user?.fullName ?? '',
  );

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  Future<void> _pick({required bool front}) async {
    final l = L.of(context);
    final source = await showModalBottomSheet<ImageSource>(
      context: context,
      builder: (sheet) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.photo_camera_outlined),
              title: Text(l.certIdChoose),
              onTap: () => Navigator.pop(sheet, ImageSource.camera),
            ),
            ListTile(
              leading: const Icon(Icons.photo_library_outlined),
              title: Text(l.certIdFromGallery),
              onTap: () => Navigator.pop(sheet, ImageSource.gallery),
            ),
          ],
        ),
      ),
    );
    if (source == null) return;
    final photo = await ImagePicker().pickImage(
      source: source,
      imageQuality: 85,
      maxWidth: 2400,
    );
    if (photo == null || !mounted) return;
    setState(() => front ? _front = photo : _back = photo);
  }

  Future<int> _upload(XFile file) async {
    final upload = await ref
        .read(mediaRepositoryProvider)
        .upload(
          bytes: await File(file.path).readAsBytes(),
          filename: 'piece.jpg',
          mimeType: 'image/jpeg',
          messageType: 'IMAGE',
          memoriser: false,
        );
    return upload.id;
  }

  bool get _ready =>
      _front != null && _name.text.trim().length >= 2 && _consent && !_busy;

  Future<void> _send() async {
    final l = L.of(context);
    setState(() => _busy = true);
    try {
      final frontId = await _upload(_front!);
      final backId = _back == null ? null : await _upload(_back!);
      await ref
          .read(apiClientProvider)
          .post(
            '/certified/identity',
            body: {
              'document_type': switch (_type) {
                'PASSPORT' => 'PASSPORT',
                'VOTER_CARD' => 'VOTER_CARD',
                _ => 'CNI',
              },
              'front_media_id': frontId,
              if (backId != null) 'back_media_id': backId,
              'name': _name.text.trim(),
              'consent': true,
            },
          );
      if (mounted) Navigator.of(context).pop(true);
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
    // Trois segments égaux, le choisi plein (maquette « Pokou certifié 8 ») :
    // « Carte d'électeur » reste lisible en entier.
    Widget typeChip(String code, String label) {
      final selected = _type == code;
      return Expanded(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 3),
          child: Semantics(
            button: true,
            selected: selected,
            child: InkWell(
              borderRadius: BorderRadius.circular(10),
              onTap: () => setState(() => _type = code),
              child: Container(
                height: 40,
                padding: const EdgeInsets.symmetric(horizontal: 6),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: selected ? AppColors.accentPrimary : AppColors.surface,
                  border: Border.all(
                    color: selected
                        ? AppColors.accentPrimary
                        : AppColors.border,
                  ),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    label,
                    maxLines: 1,
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 13,
                      color: selected ? Colors.white : AppColors.textPrimary,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      );
    }

    Widget photoTile({
      required XFile? file,
      required String add,
      required String done,
      required VoidCallback onTap,
    }) => Expanded(
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: onTap,
        child: Container(
          height: 96,
          margin: const EdgeInsets.symmetric(horizontal: 4),
          decoration: BoxDecoration(
            color: file != null
                ? AppColors.feedbackSuccess.withValues(alpha: 0.10)
                : null,
            border: Border.all(
              color: file != null
                  ? AppColors.feedbackSuccess
                  : AppColors.accentPrimary,
            ),
            borderRadius: BorderRadius.circular(14),
          ),
          alignment: Alignment.center,
          padding: const EdgeInsets.all(8),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                file != null ? Icons.check_circle : Icons.photo_camera_outlined,
                color: file != null
                    ? AppColors.feedbackSuccess
                    : AppColors.accentPrimary,
              ),
              const SizedBox(height: 6),
              Text(
                file != null ? done : add,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 13,
                ),
              ),
            ],
          ),
        ),
      ),
    );

    return ModuleScaffold(
      title: l.certIdTitle,
      subtitle: l.certIdSubtitle,
      child: FixedFooterLayout(
        footer: [
          ModuleActionButton(
            label: l.certIdSend,
            busy: _busy,
            onPressed: _ready ? _send : null,
          ),
        ],
        body: ListView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
          children: [
            Text(l.certIdIntro),
            const SizedBox(height: 12),
            Row(
              children: [
                typeChip('CNI', l.certIdCni),
                typeChip('PASSPORT', l.certIdPassport),
                typeChip('VOTER_CARD', l.certIdVoter),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                photoTile(
                  file: _front,
                  add: l.certIdFrontAdd,
                  done: l.certIdFrontDone,
                  onTap: () => _pick(front: true),
                ),
                photoTile(
                  file: _back,
                  add: l.certIdBackAdd,
                  done: l.certIdBackDone,
                  onTap: () => _pick(front: false),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              l.certIdNameLabel,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 6),
            TextField(
              contextMenuBuilder: pokouContextMenuBuilder,
              controller: _name,
              textCapitalization: TextCapitalization.words,
              onChanged: (_) => setState(() {}),
            ),
            const SizedBox(height: 4),
            Text(
              l.certIdNameHint,
              style: TextStyle(color: AppColors.textSecondary, fontSize: 12),
            ),
            const SizedBox(height: 8),
            CheckboxListTile(
              contentPadding: EdgeInsets.zero,
              controlAffinity: ListTileControlAffinity.leading,
              value: _consent,
              onChanged: (v) => setState(() => _consent = v ?? false),
              title: Text(
                l.certIdConsent,
                style: const TextStyle(fontSize: 14),
              ),
            ),
            ModuleCard(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.lock_outline,
                    size: 18,
                    color: AppColors.textSecondary,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      l.certIdPrivacy,
                      style: TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: 13,
                      ),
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

/// « Vérification en cours » (ou « Pièce à renvoyer » après un refus) : suit
/// l'état de la pièce et se rafraîchit seul, pour qu'une décision du support
/// ne laisse jamais l'écran figé.
class CertifiedIdentityStatusScreen extends StatefulWidget {
  const CertifiedIdentityStatusScreen({
    super.key,
    required this.identity,
    required this.onChanged,
  });

  final Map<String, dynamic> identity;
  final VoidCallback onChanged;

  @override
  State<CertifiedIdentityStatusScreen> createState() =>
      _CertifiedIdentityStatusScreenState();
}

class _CertifiedIdentityStatusScreenState
    extends State<CertifiedIdentityStatusScreen> {
  Timer? _poll;

  @override
  void initState() {
    super.initState();
    if (widget.identity['status'] == 'PENDING') {
      _poll = Timer.periodic(
        const Duration(seconds: 30),
        (_) => widget.onChanged(),
      );
    }
  }

  @override
  void dispose() {
    _poll?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final rejected = widget.identity['status'] == 'REJECTED';
    final hours = '${widget.identity['review_hours'] ?? 48}';
    return ModuleScaffold(
      title: l.certTitle,
      child: FixedFooterLayout(
        footer: [
          if (rejected)
            ModuleActionButton(
              label: l.certIdResend,
              onPressed: () async {
                final sent = await Navigator.of(context).push<bool>(
                  MaterialPageRoute(
                    builder: (_) => const CertifiedIdentityScreen(),
                  ),
                );
                if (sent == true) widget.onChanged();
              },
            )
          else
            ModuleActionButton(
              label: l.certUnderstood,
              onPressed: () => Navigator.of(context).pop(),
            ),
        ],
        body: ListView(
          padding: const EdgeInsets.fromLTRB(16, 24, 16, 16),
          children: [
            Icon(
              rejected ? Icons.warning_amber_rounded : Icons.history,
              size: 44,
              color: rejected
                  ? AppColors.feedbackDanger
                  : AppColors.accentPrimary,
            ),
            const SizedBox(height: 12),
            Text(
              rejected ? l.certIdRejectedTitle : l.certIdPendingTitle,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 8),
            Text(
              rejected
                  ? l.certIdRejectedBody(
                      widget.identity['review_note'] as String? ?? '',
                    )
                  : l.certIdPendingBody(hours),
            ),
          ],
        ),
      ),
    );
  }
}

/// « Pokou certifié · 9. Nom vérifié ou pseudo » : ce que voient les contacts
/// et les groupes à côté du badge.
class CertifiedDisplayScreen extends ConsumerStatefulWidget {
  const CertifiedDisplayScreen({super.key, required this.status});

  final Map<String, dynamic> status;

  @override
  ConsumerState<CertifiedDisplayScreen> createState() =>
      _CertifiedDisplayScreenState();
}

class _CertifiedDisplayScreenState
    extends ConsumerState<CertifiedDisplayScreen> {
  late String _mode = widget.status['badge_display'] as String? ?? 'NAME';
  bool _busy = false;

  Future<void> _save() async {
    final l = L.of(context);
    setState(() => _busy = true);
    try {
      await ref
          .read(apiClientProvider)
          .post('/certified/display', body: {'mode': _mode});
      await ref.read(authControllerProvider.notifier).reloadProfile();
      if (mounted) Navigator.of(context).pop(true);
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
    final verified = widget.status['verified_name'] as String? ?? '';
    final pseudo =
        widget.status['profile_name'] as String? ??
        ref.read(authControllerProvider).user?.fullName ??
        '';
    final initials = verified
        .split(RegExp(r'\s+'))
        .where((w) => w.isNotEmpty)
        .take(2)
        .map((w) => w.characters.first.toUpperCase())
        .join();
    final identity = widget.status['identity'] as Map<String, dynamic>?;
    final reviewedAt = DateTime.tryParse(
      identity?['reviewed_at'] as String? ?? '',
    );
    final document = switch (identity?['document_type']) {
      'PASSPORT' => l.certIdPassport,
      'VOTER_CARD' => l.certIdVoter,
      'CNI' => l.certIdCniLong,
      _ => null,
    };
    Widget choice(
      String mode,
      String title,
      String sub,
      String shown,
      String caption,
    ) => Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Container(
        // Le choix retenu est cerné de la couleur d'accent (maquette 9),
        // par-dessus la carte.
        foregroundDecoration: BoxDecoration(
          borderRadius: AppRadius.card,
          border: Border.all(
            color: _mode == mode ? AppColors.accentPrimary : Colors.transparent,
            width: 1.5,
          ),
        ),
        child: ModuleCard(
          onTap: () => setState(() => _mode = mode),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(
                _mode == mode
                    ? Icons.radio_button_checked
                    : Icons.radio_button_off,
                color: _mode == mode
                    ? AppColors.accentPrimary
                    : AppColors.textMuted,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                    Text(
                      sub,
                      style: TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: 12,
                      ),
                    ),
                    const SizedBox(height: 8),
                    // Ce que voient les autres : l'avatar, le nom et le badge.
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: AppColors.accentPrimary.withValues(alpha: 0.06),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Row(
                        children: [
                          CircleAvatar(
                            radius: 16,
                            backgroundColor: AppColors.accentPrimary.withValues(
                              alpha: 0.14,
                            ),
                            child: Text(
                              initials,
                              style: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                                color: AppColors.accentPrimary,
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Flexible(
                                      child: Text(
                                        shown,
                                        overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 4),
                                    const VerifiedBadge(size: 14),
                                  ],
                                ),
                                Text(
                                  caption,
                                  style: TextStyle(
                                    color: AppColors.textSecondary,
                                    fontSize: 11,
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
            ],
          ),
        ),
      ),
    );

    return ModuleScaffold(
      title: l.certDisplayTitle,
      subtitle: l.certDisplaySubtitle,
      child: FixedFooterLayout(
        footer: [
          ModuleActionButton(
            label: l.actionSave,
            busy: _busy,
            onPressed: _busy ? null : _save,
          ),
        ],
        body: ListView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
          children: [
            ModuleCallout(
              tone: CalloutTone.green,
              text: document != null && reviewedAt != null
                  ? '${l.certIdVerifiedLine(verified)}\n'
                        '${l.certIdVerifiedOn(document, DateFormat.yMMMd(Localizations.localeOf(context).toLanguageTag()).format(reviewedAt.toLocal()))}'
                  : l.certIdVerifiedLine(verified),
            ),
            const SizedBox(height: 14),
            ModuleSectionTitle(l.certDisplayWho),
            choice(
              'NAME',
              l.certDisplayName,
              l.certDisplayNameSub,
              verified,
              l.certDisplayShownName,
            ),
            choice(
              'PSEUDO',
              l.certDisplayPseudo,
              l.certDisplayPseudoSub(pseudo),
              pseudo,
              l.certDisplayShownPseudo,
            ),
            const SizedBox(height: 4),
            ModuleCallout(tone: CalloutTone.beige, text: l.certDisplayNote),
          ],
        ),
      ),
    );
  }
}

/// « Pokou certifié · 6. Mettre en pause » : ce qui s'arrête, ce qui reste, et
/// la règle — la pause ne prolonge pas l'abonnement.
class CertifiedPauseScreen extends ConsumerStatefulWidget {
  const CertifiedPauseScreen({super.key, required this.status});

  final Map<String, dynamic> status;

  @override
  ConsumerState<CertifiedPauseScreen> createState() =>
      _CertifiedPauseScreenState();
}

class _CertifiedPauseScreenState extends ConsumerState<CertifiedPauseScreen> {
  bool _busy = false;

  Future<void> _pause() async {
    final l = L.of(context);
    setState(() => _busy = true);
    try {
      await ref.read(apiClientProvider).post('/certified/pause');
      await ref.read(authControllerProvider.notifier).reloadProfile();
      if (mounted) Navigator.of(context).pop(true);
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
    final plan = widget.status['plan'] as String?;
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
                        stopped ? Icons.close : Icons.check,
                        size: 16,
                        color: stopped
                            ? AppColors.feedbackDanger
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
      title: l.certPauseAppbar,
      subtitle:
          l.certTitle +
          ' · ' +
          (plan?.contains('YEARLY') == true
              ? l.certYearlyLabel
              : l.certMonthlyLabel),
      child: FixedFooterLayout(
        footer: [
          ModuleActionButton(
            label: l.certPauseAction,
            busy: _busy,
            onPressed: _busy ? null : _pause,
          ),
          const SizedBox(height: 6),
          Center(
            child: TextButton(
              onPressed: _busy ? null : () => Navigator.of(context).pop(),
              child: Text(l.actionCancel),
            ),
          ),
        ],
        body: ListView(
          padding: const EdgeInsets.fromLTRB(16, 24, 16, 16),
          children: [
            const Icon(
              Icons.pause_circle_outline,
              size: 48,
              color: AppColors.accentPrimary,
            ),
            const SizedBox(height: 10),
            Text(
              l.certPauseHeading,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 6),
            Text(
              l.certPauseSub,
              textAlign: TextAlign.center,
              style: TextStyle(color: AppColors.textSecondary),
            ),
            const SizedBox(height: 16),
            list(l.certPauseDuring, [
              l.certPauseHideBadge,
              l.certPauseHideProof,
            ], stopped: true),
            const SizedBox(height: 8),
            list(l.certWhatRemains, [
              l.certRemainsChats,
              l.certRemainsTraces,
            ], stopped: false),
            const SizedBox(height: 8),
            ModuleCallout(
              tone: CalloutTone.amber,
              text: l.certPauseWarn(
                _certDate(
                  context,
                  widget.status['current_period_end'] as String?,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// « Pokou certifié · 7. En pause, réactivable ».
class CertifiedHeldScreen extends ConsumerStatefulWidget {
  const CertifiedHeldScreen({
    super.key,
    required this.status,
    required this.onChanged,
  });

  final Map<String, dynamic> status;
  final VoidCallback onChanged;

  @override
  ConsumerState<CertifiedHeldScreen> createState() =>
      _CertifiedHeldScreenState();
}

class _CertifiedHeldScreenState extends ConsumerState<CertifiedHeldScreen> {
  bool _busy = false;

  Future<void> _resume() async {
    final l = L.of(context);
    setState(() => _busy = true);
    try {
      await ref.read(apiClientProvider).post('/certified/resume');
      await ref.read(authControllerProvider.notifier).reloadProfile();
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
    final status = widget.status;
    final end = status['current_period_end'] as String?;
    final held = status['held_at'] as String?;
    final endDate = end == null ? null : parseServerTime(end);
    final heldDate = held == null ? null : parseServerTime(held);
    final daysLeft = endDate == null
        ? 0
        : endDate.difference(DateTime.now()).inDays.clamp(0, 9999);
    final totalDays = endDate == null || heldDate == null
        ? 1
        : endDate.difference(heldDate).inDays.clamp(1, 9999);
    final isYearly = (status['plan'] as String?)?.contains('YEARLY') == true;
    Widget line(String a, String b) => Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(a, style: TextStyle(color: AppColors.textSecondary)),
          Text(b, style: const TextStyle(fontWeight: FontWeight.w700)),
        ],
      ),
    );
    return ModuleScaffold(
      title: l.certTitle,
      subtitle: l.certHeldAppbarSub,
      child: FixedFooterLayout(
        footer: [
          ModuleActionButton(
            label: l.certHeldResume,
            busy: _busy,
            onPressed: _busy ? null : _resume,
          ),
          const SizedBox(height: 6),
          Center(
            child: TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(l.certLater),
            ),
          ),
        ],
        body: ListView(
          padding: const EdgeInsets.fromLTRB(16, 24, 16, 16),
          children: [
            const Icon(
              Icons.pause_circle_outline,
              size: 48,
              color: AppColors.accentPrimary,
            ),
            const SizedBox(height: 10),
            Text(
              l.certHeldTitle,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 6),
            Text(
              l.certHeldSince(_certDate(context, held)),
              textAlign: TextAlign.center,
              style: TextStyle(color: AppColors.textSecondary),
            ),
            const SizedBox(height: 16),
            ModuleCard(
              child: Column(
                children: [
                  line(
                    l.certFormulaLabel,
                    isYearly ? l.certYearlyLabel : l.certMonthlyLabel,
                  ),
                  line(l.certHeldUntil, _certDate(context, end)),
                  line(l.certHeldReactivable, l.certHeldDays(daysLeft)),
                  const SizedBox(height: 6),
                  ModuleProgressBar(
                    value: (daysLeft / totalDays).clamp(0.0, 1.0),
                    color: AppColors.feedbackWarning,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            ModuleCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l.certHeldPausedLabel,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 6),
                  for (final item in [
                    l.certPauseHideBadge,
                    l.certPauseHideProof,
                  ])
                    Padding(
                      padding: const EdgeInsets.only(top: 4),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Icon(
                            Icons.close,
                            size: 16,
                            color: AppColors.feedbackDanger,
                          ),
                          const SizedBox(width: 8),
                          Expanded(child: Text(item)),
                        ],
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            ModuleCallout(
              tone: CalloutTone.beige,
              text: l.certHeldNote(_certDate(context, end)),
            ),
          ],
        ),
      ),
    );
  }
}
