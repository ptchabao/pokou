import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/theme/app_colors.dart';
import '../../l10n/app_localizations.dart';
import '../data/desktop_sources.dart';
import 'desktop_widgets.dart';

/// « Nouvelle discussion » (bouton « + », ⌘/Ctrl+N) : les contacts, avec une
/// recherche qui a le focus d'emblée. Échap ferme.
Future<DesktopContactEntry?> showDesktopNewChatDialog(BuildContext context) {
  return showDialog<DesktopContactEntry>(
    context: context,
    builder: (_) => const _NewChatDialog(),
  );
}

class _NewChatDialog extends ConsumerStatefulWidget {
  const _NewChatDialog();

  @override
  ConsumerState<_NewChatDialog> createState() => _NewChatDialogState();
}

class _NewChatDialogState extends ConsumerState<_NewChatDialog> {
  final _query = TextEditingController();

  @override
  void dispose() {
    _query.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final query = _query.text.trim().toLowerCase();
    final contacts = [
      for (final contact in ref.watch(desktopContactsProvider))
        if (query.isEmpty || contact.name.toLowerCase().contains(query))
          contact,
    ];
    return Dialog(
      key: const Key('desktop-new-chat-dialog'),
      backgroundColor: AppColors.surface,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 420, maxHeight: 560),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 18, 8, 8),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      l.deskNewChat,
                      style: TextStyle(
                        fontFamily: 'Outfit',
                        fontWeight: FontWeight.w600,
                        fontSize: 20,
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ),
                  IconButton(
                    tooltip: l.actionClose,
                    onPressed: () => Navigator.pop(context),
                    icon: Icon(Icons.close, color: AppColors.textSecondary),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: TextField(
                key: const Key('desktop-new-chat-search'),
                controller: _query,
                autofocus: true,
                onChanged: (_) => setState(() {}),
                onSubmitted: (_) {
                  if (contacts.isNotEmpty) {
                    Navigator.pop(context, contacts.first);
                  }
                },
                decoration: InputDecoration(
                  hintText: l.deskNewChatSearch,
                  prefixIcon: const Icon(Icons.search, size: 20),
                  filled: true,
                  fillColor: AppColors.surfaceElevated,
                  isDense: true,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 8),
            Flexible(
              child: ListView(
                shrinkWrap: true,
                padding: const EdgeInsets.only(bottom: 12),
                children: [
                  for (final contact in contacts)
                    ListTile(
                      leading: DesktopAvatar(
                        name: contact.name,
                        avatar: contact.avatar,
                        size: 40,
                      ),
                      title: Text(
                        contact.name,
                        style: TextStyle(color: AppColors.textPrimary),
                      ),
                      subtitle: contact.about == null
                          ? null
                          : Text(
                              contact.about!,
                              style: TextStyle(color: AppColors.textSecondary),
                            ),
                      onTap: () => Navigator.pop(context, contact),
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
