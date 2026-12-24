import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../core/providers.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_radius.dart';
import '../../../core/widgets/pokou_context_menu.dart';
import '../../../l10n/app_localizations.dart';
import '../../messaging/presentation/day_separator.dart';
import '../data/group_model.dart';

/// Les messages lisibles de [messages] qui contiennent [query] (casse
/// ignorée), du plus récent au plus ancien. Un message encore chiffré ou
/// supprimé ne compte pas.
List<GroupMessage> searchGroupMessages(
  List<GroupMessage> messages,
  String query,
) {
  final needle = query.trim().toLowerCase();
  if (needle.isEmpty) return const [];
  return [
    for (final message in messages.reversed)
      if (!message.isEncrypted &&
          message.deletedAt == null &&
          (message.content ?? '').toLowerCase().contains(needle))
        message,
  ];
}

/// « Rechercher » dans un groupe (Discussions · 8) : parmi les messages
/// DÉCHIFFRÉS gardés sur ce téléphone (les messages de groupe sont chiffrés
/// par clé d'expéditeur, le serveur n'en lit pas un mot). Rend l'identifiant
/// du message choisi, que le groupe fait défiler jusqu'à lui.
class GroupSearchScreen extends ConsumerStatefulWidget {
  const GroupSearchScreen({
    super.key,
    required this.groupId,
    required this.groupName,
  });

  final int groupId;
  final String groupName;

  @override
  ConsumerState<GroupSearchScreen> createState() => _GroupSearchScreenState();
}

class _GroupSearchScreenState extends ConsumerState<GroupSearchScreen> {
  final _controller = TextEditingController();
  Timer? _debounce;
  List<GroupMessage>? _results;
  bool _searching = false;

  @override
  void dispose() {
    _debounce?.cancel();
    _controller.dispose();
    super.dispose();
  }

  void _onChanged(String value) {
    _debounce?.cancel();
    if (value.trim().isEmpty) {
      setState(() {
        _results = null;
        _searching = false;
      });
      return;
    }
    setState(() => _searching = true);
    _debounce = Timer(
      const Duration(milliseconds: 300),
      () => _search(value.trim()),
    );
  }

  Future<void> _search(String query) async {
    try {
      final cached = await ref
          .read(pokouMessageStoreProvider)
          .groupConversation(widget.groupId);
      final results = searchGroupMessages(cached.messages, query);
      if (mounted && _controller.text.trim() == query) {
        setState(() {
          _results = results;
          _searching = false;
        });
      }
    } catch (_) {
      if (mounted) setState(() => _searching = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final results = _results;
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        surfaceTintColor: Colors.transparent,
        title: TextField(
          contextMenuBuilder: pokouContextMenuBuilder,
          controller: _controller,
          autofocus: true,
          onChanged: _onChanged,
          decoration: InputDecoration(
            hintText: l.convSearchHint(widget.groupName),
            border: InputBorder.none,
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          if (_searching) const LinearProgressIndicator(),
          if (results == null && !_searching)
            Text(
              l.convSearchPrompt,
              style: TextStyle(color: AppColors.textSecondary, fontSize: 13),
            ),
          if (results != null && results.isEmpty && !_searching)
            Text(
              l.convSearchEmpty,
              style: TextStyle(color: AppColors.textSecondary),
            ),
          if (results != null)
            for (final message in results)
              InkWell(
                onTap: () => Navigator.of(context).pop(message.id),
                borderRadius: AppRadius.card,
                child: Container(
                  margin: const EdgeInsets.only(bottom: 8),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: AppRadius.card,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              message.senderName,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontWeight: FontWeight.w600,
                                fontSize: 12,
                              ),
                            ),
                          ),
                          Text(
                            '${dayLabel(l, message.createdAt)} · ${DateFormat.Hm().format(message.createdAt.toLocal())}',
                            style: TextStyle(
                              color: AppColors.textMuted,
                              fontSize: 11,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        message.content ?? '',
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 13,
                          color: AppColors.textPrimary,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
        ],
      ),
    );
  }
}
