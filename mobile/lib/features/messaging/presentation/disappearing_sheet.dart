import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_radius.dart';
import '../../../core/widgets/pokou_sheet.dart';
import '../../../l10n/app_localizations.dart';
import '../../modules/shared/module_ui.dart';
import '../data/direct_message_model.dart';
import 'messaging_controller.dart' show messagingRepositoryProvider;

/// Les durées proposées, les mêmes que pour un groupe (messages.py ::
/// DISAPPEARING_CHOICES) ; 0 = désactivés.
const _choices = [0, 86400, 604800, 7776000];

/// « Messages éphémères » d'une discussion à deux : tout le monde peut les
/// régler. Le réglage vaut pour SES envois. Si l'autre est certifié et moi
/// non, il continuera de voir les messages après leur échéance : on le dit
/// AVANT que le choix soit fait, pas après.
Future<void> showDirectDisappearingSheet(
  BuildContext context,
  WidgetRef ref, {
  required int contactUserId,
  required String contactName,
}) async {
  final l = L.of(context);
  final repository = ref.read(messagingRepositoryProvider);
  DirectDisappearing current;
  try {
    current = await repository.disappearing(contactUserId);
  } catch (_) {
    if (context.mounted) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l.dmDisappearingFailed)));
    }
    return;
  }
  if (!context.mounted) return;
  final picked = await showPokouSheet<int>(
    context: context,
    backgroundColor: AppColors.surface,
    shape: const RoundedRectangleBorder(borderRadius: AppRadius.bottomSheet),
    isScrollControlled: true,
    builder: (sheetContext) => SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 12),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.timer_outlined, color: AppColors.accentPrimaryDark),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    l.dmDisappearingTitle,
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 17,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              l.dmDisappearingHint,
              style: TextStyle(fontSize: 13, color: AppColors.textSecondary),
            ),
            if (current.contactKeepsExpired) ...[
              const SizedBox(height: 10),
              ModuleCallout(
                tone: CalloutTone.beige,
                title: l.dmDisappearingTitle,
                text: l.dmDisappearingCertifiedWarning(contactName),
              ),
            ],
            const SizedBox(height: 6),
            RadioGroup<int>(
              groupValue: current.seconds ?? 0,
              onChanged: (v) => Navigator.pop(sheetContext, v),
              child: Column(
                children: [
                  for (final seconds in _choices)
                    RadioListTile<int>(
                      contentPadding: EdgeInsets.zero,
                      value: seconds,
                      title: Text(_label(l, seconds)),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    ),
  );
  if (picked == null || picked == (current.seconds ?? 0)) return;
  try {
    await repository.setDisappearing(
      contactUserId,
      picked == 0 ? null : picked,
    );
  } catch (_) {
    if (context.mounted) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l.dmDisappearingFailed)));
    }
  }
}

String _label(L l, int seconds) => switch (seconds) {
  86400 => l.groupDisappearing24h,
  604800 => l.groupDisappearing7d,
  7776000 => l.groupDisappearing90d,
  _ => l.groupDisappearingOff,
};
