import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/pokou_context_menu.dart';
import '../../../l10n/app_localizations.dart';
import 'kory_controller.dart';
import 'kory_pot_screen.dart';
import 'kory_ui.dart';

/// Wero, pour la diaspora en France : le virement instantané de personne à
/// personne des banques européennes. Kory ne fait rien transiter (BM-01) —
/// comme pour le wallet, l'appli dit seulement OÙ envoyer, et chacun envoie
/// depuis l'appli de sa banque. Il n'existe pas d'API Wero ouverte pour ce
/// cas : rien n'est appelé.

/// Côté participant : « Envoie ta participation via Wero à … », avec copie
/// de l'identifiant.
class KoryWeroInstruction extends StatelessWidget {
  const KoryWeroInstruction({super.key, required this.weroId});

  final String weroId;

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    return KoryCard(
      child: Row(
        children: [
          Icon(Icons.account_balance_outlined, color: AppColors.accentPrimary),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l.koryWeroSendVia(weroId),
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  l.koryWeroHint,
                  style: TextStyle(
                    fontSize: 13,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            tooltip: l.koryWeroCopy,
            icon: const Icon(Icons.copy_outlined),
            onPressed: () async {
              await Clipboard.setData(ClipboardData(text: weroId));
              if (context.mounted) koryToast(context, l.koryCopied);
            },
          ),
        ],
      ),
    );
  }
}

/// Côté collecteur : indiquer (ou retirer) son identifiant Wero. Ne
/// s'affiche que pour un compte où le serveur propose Wero (en France).
class KoryWeroSetupRow extends ConsumerWidget {
  const KoryWeroSetupRow({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final method = ref.watch(koryReceiveMethodProvider).valueOrNull;
    if (method == null || !method.weroAvailable) return const SizedBox.shrink();
    final l = L.of(context);
    return Padding(
      padding: const EdgeInsets.only(top: 10),
      child: KoryActionRow(
        icon: Icons.account_balance_outlined,
        title: l.koryWeroSetupTitle,
        subtitle: method.weroId ?? l.koryWeroSetupNone,
        onTap: () => _edit(context, ref, method.weroId),
      ),
    );
  }

  Future<void> _edit(
    BuildContext context,
    WidgetRef ref,
    String? current,
  ) async {
    final l = L.of(context);
    final controller = TextEditingController(text: current ?? '');
    final value = await showDialog<String>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l.koryWeroSetupTitle),
        content: TextField(
          contextMenuBuilder: pokouContextMenuBuilder,
          controller: controller,
          autofocus: true,
          keyboardType: TextInputType.emailAddress,
          maxLength: 254,
          decoration: InputDecoration(
            labelText: l.koryWeroIdLabel,
            helperText: l.koryWeroIdHelp,
            helperMaxLines: 3,
          ),
        ),
        actions: [
          if (current != null)
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, ''),
              child: Text(l.koryWeroRemove),
            ),
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text(l.actionCancel),
          ),
          FilledButton(
            onPressed: () =>
                Navigator.pop(dialogContext, controller.text.trim()),
            child: Text(l.koryWeroSave),
          ),
        ],
      ),
    );
    controller.dispose();
    if (value == null || !context.mounted) return;
    try {
      await ref.read(koryRepositoryProvider).setWeroId(value);
      ref.invalidate(koryReceiveMethodProvider);
      refreshKory(ref);
      if (context.mounted) koryToast(context, l.koryWeroSaved);
    } catch (_) {
      if (context.mounted) koryToast(context, l.koryWeroInvalid);
    }
  }
}
