import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/l10n/l10n_provider.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/watch/watch_platform.dart';
import '../../../core/watch/watch_protocol.dart';
import '../../../core/watch/watch_providers.dart';
import '../../../core/watch/watch_settings.dart';
import '../../../l10n/app_localizations.dart';
import 'settings_widgets.dart';

/// Réglages › Montre : réponses rapides, aperçu du contenu, purge.
///
/// La ligne qui mène ici n'apparaît qu'avec une montre appairée (voir
/// profile_screen.dart).
class WatchSettingsScreen extends ConsumerWidget {
  const WatchSettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = L.of(context);
    final settings = ref.watch(watchSettingsProvider);
    final controller = ref.read(watchSettingsProvider.notifier);
    final status = ref.watch(watchStatusProvider).valueOrNull ?? WatchStatus.none;
    final replies = settings.repliesFor(ref.watch(appL10nProvider));

    return SettingsScaffold(
      title: l.watchTitle,
      children: [
        const SizedBox(height: 8),
        SettingsCard(
          children: [
            SettingsRow(
              icon: Icons.watch_outlined,
              label: l.watchTitle,
              subtitle: status.installed
                  ? l.watchConnected
                  : l.watchNotInstalled,
              trailing: const SizedBox(),
            ),
          ],
        ),
        SettingsSectionTitle(l.watchSectionContent),
        SettingsCard(
          children: [
            SettingsRow(
              label: l.watchShowContent,
              trailing: SettingsSwitch(
                value: settings.showContent,
                semanticLabel: l.watchShowContent,
                onChanged: controller.setShowContent,
              ),
            ),
          ],
        ),
        SettingsFootnote(l.watchShowContentNote),
        SettingsSectionTitle(l.watchSectionReplies),
        SettingsCard(
          children: [
            for (var i = 0; i < replies.length; i++)
              SettingsRow(
                label: replies[i],
                onTap: () async {
                  final edited = await _editReply(context, l, replies[i]);
                  if (edited == null) return;
                  final next = [...replies];
                  if (edited.isEmpty) {
                    next.removeAt(i);
                  } else {
                    next[i] = edited;
                  }
                  await controller.setQuickReplies(next);
                },
                trailing: Icon(
                  Icons.edit_outlined,
                  size: 18,
                  color: AppColors.textMuted,
                ),
              ),
            if (replies.length < kWatchMaxQuickReplies)
              SettingsRow(
                icon: Icons.add,
                label: l.watchReplyAdd,
                onTap: () async {
                  final added = await _editReply(context, l, '');
                  if (added == null || added.isEmpty) return;
                  await controller.setQuickReplies([...replies, added]);
                },
              ),
            if (settings.quickReplies != null)
              SettingsRow(
                icon: Icons.restart_alt,
                label: l.watchRepliesReset,
                onTap: controller.resetQuickReplies,
              ),
          ],
        ),
        SettingsFootnote(
          '${l.watchRepliesNote} ${l.watchRepliesMax(kWatchMaxQuickReplies)}',
        ),
        SettingsSectionTitle(l.watchSectionData),
        SettingsCard(
          children: [
            SettingsRow(
              icon: Icons.delete_sweep_outlined,
              label: l.watchPurge,
              destructive: true,
              onTap: () => _purge(context, ref, l),
            ),
          ],
        ),
        const SizedBox(height: 12),
        SettingsNote(text: l.watchPrivacyNote),
      ],
    );
  }

  /// Le texte saisi, une chaîne vide pour « Supprimer », `null` si annulé.
  Future<String?> _editReply(BuildContext context, L l, String initial) {
    final controller = TextEditingController(text: initial);
    return showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(initial.isEmpty ? l.watchReplyAdd : l.watchReplyEdit),
        content: TextField(
          controller: controller,
          autofocus: true,
          maxLength: kWatchMaxQuickReplyChars,
          decoration: InputDecoration(hintText: l.watchReplyHint),
          onSubmitted: (value) => Navigator.of(context).pop(value.trim()),
        ),
        actions: [
          if (initial.isNotEmpty)
            TextButton(
              onPressed: () => Navigator.of(context).pop(''),
              child: Text(
                l.actionDelete,
                style: TextStyle(color: AppColors.semanticError),
              ),
            ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(l.actionCancel),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(controller.text.trim()),
            child: Text(l.actionSave),
          ),
        ],
      ),
    ).whenComplete(controller.dispose);
  }

  Future<void> _purge(BuildContext context, WidgetRef ref, L l) async {
    final messenger = ScaffoldMessenger.of(context);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l.watchPurge),
        content: Text(l.watchPurgeConfirm),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(l.actionCancel),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(
              l.actionDelete,
              style: TextStyle(color: AppColors.semanticError),
            ),
          ),
        ],
      ),
    );
    if (confirmed != true) return;
    await ref.read(watchBridgeProvider)?.purge();
    messenger.showSnackBar(SnackBar(content: Text(l.watchPurgeDone)));
  }
}
