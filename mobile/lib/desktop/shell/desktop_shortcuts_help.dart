import 'package:flutter/material.dart';

import '../../core/platform/desktop_platform.dart';
import '../../core/theme/app_colors.dart';
import '../../l10n/app_localizations.dart';

/// La liste des raccourcis clavier (menu « Toi » > Raccourcis clavier).
Future<void> showDesktopShortcutsHelp(BuildContext context) {
  final l = L.of(context);
  final mod = usesMetaForShortcuts ? '⌘' : 'Ctrl';
  final rows = [
    (l.deskShortcutSend, [l.deskKeyEnter]),
    (l.deskShortcutNewline, [l.deskKeyShift, l.deskKeyEnter]),
    (l.deskShortcutSearch, [mod, 'F']),
    (l.deskShortcutNewChat, [mod, 'N']),
    (l.deskShortcutClose, [l.deskKeyEscape]),
  ];
  return showDialog<void>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      backgroundColor: AppColors.surface,
      title: Text(l.deskMenuShortcuts),
      content: SizedBox(
        width: 380,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (final (label, keys) in rows)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 6),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        label,
                        style: TextStyle(color: AppColors.textPrimary),
                      ),
                    ),
                    for (final key in keys) ...[
                      const SizedBox(width: 6),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.surfaceElevated,
                          borderRadius: BorderRadius.circular(6),
                          border: Border.all(color: AppColors.border),
                        ),
                        child: Text(
                          key,
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
          ],
        ),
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
