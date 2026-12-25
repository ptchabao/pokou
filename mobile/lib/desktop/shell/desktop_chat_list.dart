import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../core/theme/app_colors.dart';
import '../../core/widgets/baba_avatar.dart';
import '../../core/widgets/verified_badge.dart';
import '../../features/contacts/data/conversation_summary.dart';
import '../../l10n/app_localizations.dart';
import '../data/desktop_sources.dart';
import '../desktop_session.dart';
import 'desktop_shell_state.dart';
import 'desktop_widgets.dart';

enum _ChatFilter { all, unread, favorites, groups }

/// Colonne 2 : la liste des discussions.
///
/// En-tête (titre, « + » nouvelle discussion, « … »), recherche « Demander
/// à Baba ou rechercher », filtres, puis les lignes : avatar rond, nom,
/// aperçu (coches, pictogramme du média, « Appel vocal manqué »), heure,
/// pastille de non-lus, épingle, et le chevron au survol qui ouvre le même
/// menu que le clic droit.
class DesktopChatList extends ConsumerStatefulWidget {
  const DesktopChatList({
    super.key,
    required this.searchController,
    required this.searchFocusNode,
    required this.selectedKey,
    required this.onOpen,
    required this.onAskBaba,
    required this.onNewChat,
    required this.onOpenStarred,
  });

  final TextEditingController searchController;
  final FocusNode searchFocusNode;
  final String? selectedKey;
  final ValueChanged<ConversationSummary> onOpen;
  final ValueChanged<String> onAskBaba;
  final VoidCallback onNewChat;
  final VoidCallback onOpenStarred;

  @override
  ConsumerState<DesktopChatList> createState() => _DesktopChatListState();
}

class _DesktopChatListState extends ConsumerState<DesktopChatList> {
  _ChatFilter _filter = _ChatFilter.all;

  @override
  void initState() {
    super.initState();
    widget.searchController.addListener(_onQuery);
  }

  @override
  void didUpdateWidget(DesktopChatList oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.searchController != widget.searchController) {
      oldWidget.searchController.removeListener(_onQuery);
      widget.searchController.addListener(_onQuery);
    }
  }

  @override
  void dispose() {
    widget.searchController.removeListener(_onQuery);
    super.dispose();
  }

  void _onQuery() => setState(() {});

  List<ConversationSummary> _visible(List<ConversationSummary> chats, L l) {
    final query = widget.searchController.text.trim().toLowerCase();
    return [
      for (final chat in chats)
        if (switch (_filter) {
              _ChatFilter.all => true,
              _ChatFilter.unread => chat.unreadCount > 0,
              _ChatFilter.favorites => chat.isFavorite,
              _ChatFilter.groups => chat.kind != 'contact',
            } &&
            (query.isEmpty ||
                chat.displayName.toLowerCase().contains(query) ||
                (chat.lastMessage
                        ?.displayTextOf(l)
                        .toLowerCase()
                        .contains(query) ??
                    false)))
          chat,
    ];
  }

  Future<void> _headerMenu(Offset at) async {
    final l = L.of(context);
    final choice = await showDesktopMenu<int>(
      context,
      globalPosition: at,
      entries: [
        DesktopMenuEntry(0, l.deskNewChat, Icons.edit_square),
        DesktopMenuEntry(1, l.msgStarTitle, Icons.star_outline_rounded),
      ],
    );
    if (choice == 0) widget.onNewChat();
    if (choice == 1) widget.onOpenStarred();
  }

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final async = ref.watch(desktopDiscussionsProvider);
    final query = widget.searchController.text.trim();

    return ColoredBox(
      color: AppColors.background,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            height: 60,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 10, 0),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      l.navChats,
                      style: TextStyle(
                        fontFamily: 'Outfit',
                        fontWeight: FontWeight.w600,
                        fontSize: 22,
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ),
                  DesktopIconButton(
                    key: const Key('desktop-new-chat'),
                    icon: Icons.add,
                    tooltip: l.deskNewChat,
                    filled: true,
                    onPressed: widget.onNewChat,
                  ),
                  const SizedBox(width: 4),
                  Builder(
                    builder: (context) => DesktopIconButton(
                      icon: Icons.more_horiz,
                      tooltip: l.deskChatsMenu,
                      onPressed: () => _headerMenu(desktopMenuAnchor(context)),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 0, 14, 8),
            child: _SearchField(
              controller: widget.searchController,
              focusNode: widget.searchFocusNode,
              hint: l.deskSearchHint,
              onSubmitted: (value) {
                if (value.trim().isNotEmpty) widget.onAskBaba(value.trim());
              },
            ),
          ),
          SizedBox(
            height: 40,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 14),
              children: [
                for (final (filter, label) in [
                  (_ChatFilter.all, l.deskFilterAll),
                  (_ChatFilter.unread, l.deskFilterUnread),
                  (_ChatFilter.favorites, l.deskFilterFavorites),
                  (_ChatFilter.groups, l.deskFilterGroups),
                ])
                  Padding(
                    padding: const EdgeInsets.only(right: 8, bottom: 6),
                    child: ChoiceChip(
                      label: Text(label),
                      selected: _filter == filter,
                      showCheckmark: false,
                      onSelected: (_) => setState(() => _filter = filter),
                      labelStyle: TextStyle(
                        fontSize: 13,
                        color: _filter == filter
                            ? AppColors.onTerracottaTint
                            : AppColors.textSecondary,
                        fontWeight: FontWeight.w500,
                      ),
                      selectedColor: AppColors.terracottaTint,
                      backgroundColor: AppColors.surfaceElevated,
                      side: BorderSide.none,
                      shape: const StadiumBorder(),
                      visualDensity: VisualDensity.compact,
                    ),
                  ),
              ],
            ),
          ),
          Expanded(
            child: async.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (_, _) => _Empty(text: l.deskChatsError),
              data: (chats) {
                final visible = _visible(chats, l);
                return ListView.builder(
                  key: const Key('desktop-chat-list'),
                  padding: const EdgeInsets.only(bottom: 12),
                  itemCount:
                      visible.length +
                      (query.isEmpty ? 0 : 1) +
                      (visible.isEmpty ? 1 : 0),
                  itemBuilder: (context, index) {
                    if (query.isNotEmpty) {
                      if (index == 0) {
                        return _AskBabaRow(
                          query: query,
                          onTap: () => widget.onAskBaba(query),
                        );
                      }
                      index--;
                    }
                    if (visible.isEmpty) {
                      return _Empty(
                        text: query.isEmpty
                            ? l.deskChatsEmpty
                            : l.deskNoResults(query),
                      );
                    }
                    final chat = visible[index];
                    return DesktopChatRow(
                      key: ValueKey('desktop-chat-${desktopChatKey(chat)}'),
                      chat: chat,
                      selected: desktopChatKey(chat) == widget.selectedKey,
                      onTap: () => widget.onOpen(chat),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _SearchField extends StatelessWidget {
  const _SearchField({
    required this.controller,
    required this.focusNode,
    required this.hint,
    required this.onSubmitted,
  });

  final TextEditingController controller;
  final FocusNode focusNode;
  final String hint;
  final ValueChanged<String> onSubmitted;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: Listenable.merge([controller, focusNode]),
      builder: (context, _) => Container(
        height: 40,
        decoration: BoxDecoration(
          color: AppColors.surfaceElevated,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: focusNode.hasFocus
                ? AppColors.accentPrimaryDark
                : Colors.transparent,
            width: 1.4,
          ),
        ),
        child: Row(
          children: [
            const SizedBox(width: 12),
            Icon(Icons.search, size: 19, color: AppColors.textMuted),
            const SizedBox(width: 8),
            Expanded(
              child: TextField(
                key: const Key('desktop-search'),
                controller: controller,
                focusNode: focusNode,
                onSubmitted: onSubmitted,
                textInputAction: TextInputAction.search,
                style: TextStyle(fontSize: 14, color: AppColors.textPrimary),
                decoration: InputDecoration(
                  hintText: hint,
                  hintStyle: TextStyle(
                    fontSize: 14,
                    color: AppColors.textMuted,
                  ),
                  border: InputBorder.none,
                  isDense: true,
                  contentPadding: EdgeInsets.zero,
                ),
              ),
            ),
            if (controller.text.isNotEmpty)
              IconButton(
                iconSize: 16,
                visualDensity: VisualDensity.compact,
                tooltip: L.of(context).actionClear,
                onPressed: controller.clear,
                icon: Icon(Icons.close, color: AppColors.textMuted),
              ),
            const SizedBox(width: 4),
          ],
        ),
      ),
    );
  }
}

class _AskBabaRow extends StatelessWidget {
  const _AskBabaRow({required this.query, required this.onTap});

  final String query;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      key: const Key('desktop-ask-baba'),
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        child: Row(
          children: [
            const BabaAvatar(size: 40, interactive: false),
            const SizedBox(width: 14),
            Expanded(
              child: Text(
                L.of(context).deskAskBaba(query),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  color: AppColors.accentPrimaryDark,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Empty extends StatelessWidget {
  const _Empty({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(32),
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: TextStyle(color: AppColors.textSecondary),
      ),
    );
  }
}

enum _RowAction {
  open,
  pin,
  unpin,
  read,
  unread,
  mute,
  unmute,
  favorite,
  unfavorite,
  archive,
}

/// Une ligne de la liste.
class DesktopChatRow extends ConsumerWidget {
  const DesktopChatRow({
    super.key,
    required this.chat,
    required this.selected,
    required this.onTap,
  });

  final ConversationSummary chat;
  final bool selected;
  final VoidCallback onTap;

  Future<void> _menu(BuildContext context, WidgetRef ref, Offset at) async {
    final l = L.of(context);
    final actions = ref.read(desktopChatActionsProvider);
    final settable = chat.id != null && !chat.isUnknownContact;
    final choice = await showDesktopMenu<_RowAction>(
      context,
      globalPosition: at,
      entries: [
        DesktopMenuEntry(_RowAction.open, l.deskActionOpen, Icons.open_in_new),
        if (settable)
          chat.isPinned
              ? DesktopMenuEntry(
                  _RowAction.unpin,
                  l.deskActionUnpin,
                  Icons.push_pin_outlined,
                )
              : DesktopMenuEntry(
                  _RowAction.pin,
                  l.deskActionPin,
                  Icons.push_pin_outlined,
                ),
        if (actions.canMarkUnread)
          chat.unreadCount > 0
              ? DesktopMenuEntry(
                  _RowAction.read,
                  l.deskActionMarkRead,
                  Icons.mark_chat_read_outlined,
                )
              : DesktopMenuEntry(
                  _RowAction.unread,
                  l.deskActionMarkUnread,
                  Icons.mark_chat_unread_outlined,
                ),
        if (settable)
          chat.isMuted
              ? DesktopMenuEntry(
                  _RowAction.unmute,
                  l.deskActionUnmute,
                  Icons.notifications_active_outlined,
                )
              : DesktopMenuEntry(
                  _RowAction.mute,
                  l.deskActionMute,
                  Icons.notifications_off_outlined,
                ),
        if (settable)
          chat.isFavorite
              ? DesktopMenuEntry(
                  _RowAction.unfavorite,
                  l.deskActionUnfavorite,
                  Icons.favorite,
                )
              : DesktopMenuEntry(
                  _RowAction.favorite,
                  l.deskActionFavorite,
                  Icons.favorite_border,
                ),
        if (settable)
          DesktopMenuEntry(
            _RowAction.archive,
            l.deskActionArchive,
            Icons.archive_outlined,
          ),
      ],
    );
    switch (choice) {
      case _RowAction.open:
        onTap();
      case _RowAction.pin:
        await actions.setPinned(chat, true);
      case _RowAction.unpin:
        await actions.setPinned(chat, false);
      case _RowAction.read:
        await actions.setUnread(chat, false);
      case _RowAction.unread:
        await actions.setUnread(chat, true);
      case _RowAction.mute:
        await actions.setMuted(chat, true);
      case _RowAction.unmute:
        await actions.setMuted(chat, false);
      case _RowAction.favorite:
        await actions.setFavorite(chat, true);
      case _RowAction.unfavorite:
        await actions.setFavorite(chat, false);
      case _RowAction.archive:
        await actions.archive(chat);
      case null:
        break;
    }
  }

  String _time(BuildContext context, DateTime instant) {
    final l = L.of(context);
    final local = instant.toLocal();
    final now = DateTime.now();
    final day = DateTime(local.year, local.month, local.day);
    final today = DateTime(now.year, now.month, now.day);
    final gap = today.difference(day).inDays;
    if (gap == 0) return DateFormat.Hm().format(local);
    if (gap == 1) return l.dayYesterday;
    if (gap < 7) {
      return [
        l.weekdayMonday,
        l.weekdayTuesday,
        l.weekdayWednesday,
        l.weekdayThursday,
        l.weekdayFriday,
        l.weekdaySaturday,
        l.weekdaySunday,
      ][local.weekday - 1];
    }
    return DateFormat('d/M/y').format(local);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = L.of(context);
    final preview = chat.lastMessage;
    final unread = chat.unreadCount > 0;

    return DesktopHover(
      cursor: SystemMouseCursors.click,
      builder: (context, hovered) => GestureDetector(
        onSecondaryTapUp: (details) =>
            _menu(context, ref, details.globalPosition),
        child: Material(
          color: selected
              ? AppColors.terracottaTint.withValues(alpha: 0.75)
              : hovered
              ? AppColors.surfaceElevated.withValues(alpha: 0.7)
              : Colors.transparent,
          child: InkWell(
            onTap: onTap,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14),
              child: SizedBox(
                height: 72,
                child: Row(
                  children: [
                    DesktopAvatar(
                      name: chat.displayName,
                      avatar: chat.avatar,
                      group: chat.kind == 'group',
                      square: chat.isAnnouncement || chat.isCommunity,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          border: Border(
                            bottom: BorderSide(
                              color: AppColors.border.withValues(alpha: 0.6),
                              width: 0.6,
                            ),
                          ),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Row(
                              children: [
                                Flexible(
                                  child: Text(
                                    chat.displayName,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      fontSize: 15.5,
                                      fontWeight: FontWeight.w600,
                                      color: AppColors.textPrimary,
                                    ),
                                  ),
                                ),
                                if (chat.isVerified) ...[
                                  const SizedBox(width: 4),
                                  VerifiedBadge(size: 14, pro: chat.isProBadge),
                                ],
                                const Spacer(),
                                if (preview != null)
                                  Text(
                                    _time(context, preview.createdAt),
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: unread
                                          ? FontWeight.w600
                                          : FontWeight.w400,
                                      color: unread && !chat.isMuted
                                          ? AppColors.accentPrimaryDark
                                          : AppColors.textMuted,
                                    ),
                                  ),
                              ],
                            ),
                            const SizedBox(height: 3),
                            Row(
                              children: [
                                Expanded(
                                  child: preview == null
                                      ? const SizedBox.shrink()
                                      : _PreviewLine(
                                          chat: chat,
                                          preview: preview,
                                        ),
                                ),
                                if (chat.isMuted)
                                  Padding(
                                    padding: const EdgeInsets.only(left: 6),
                                    child: Icon(
                                      Icons.notifications_off_outlined,
                                      size: 16,
                                      color: AppColors.textMuted,
                                      semanticLabel: l.deskMuted,
                                    ),
                                  ),
                                if (chat.isPinned)
                                  Padding(
                                    padding: const EdgeInsets.only(left: 6),
                                    child: Transform.rotate(
                                      angle: 0.6,
                                      child: Icon(
                                        Icons.push_pin,
                                        size: 15,
                                        color: AppColors.textMuted,
                                        semanticLabel: l.deskPinned,
                                      ),
                                    ),
                                  ),
                                if (unread)
                                  Padding(
                                    padding: const EdgeInsets.only(left: 6),
                                    child: DesktopUnreadBadge(
                                      count: chat.unreadCount,
                                      muted: chat.isMuted,
                                    ),
                                  ),
                                // Le chevron au survol : le même menu que
                                // le clic droit, pour qui ne le connaît pas.
                                AnimatedSize(
                                  duration: const Duration(milliseconds: 120),
                                  child: hovered || selected
                                      ? Builder(
                                          builder: (context) => InkWell(
                                            key: const Key(
                                              'desktop-chat-chevron',
                                            ),
                                            borderRadius: BorderRadius.circular(
                                              12,
                                            ),
                                            onTap: () => _menu(
                                              context,
                                              ref,
                                              desktopMenuAnchor(context),
                                            ),
                                            child: Padding(
                                              padding: const EdgeInsets.only(
                                                left: 4,
                                              ),
                                              child: Icon(
                                                Icons.keyboard_arrow_down,
                                                size: 20,
                                                color: AppColors.textMuted,
                                                semanticLabel:
                                                    l.deskChatOptions,
                                              ),
                                            ),
                                          ),
                                        )
                                      : const SizedBox.shrink(),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// L'aperçu du dernier message : coches si c'est moi, auteur dans un
/// groupe, pictogramme du média, « Appel vocal manqué » en rouge.
class _PreviewLine extends ConsumerWidget {
  const _PreviewLine({required this.chat, required this.preview});

  final ConversationSummary chat;
  final ConversationPreview preview;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = L.of(context);
    // Le résumé du serveur ne dit pas si le dernier message a été lu : coches
    // grises, sauf en démo où l'on montre le bleu « lu » de la référence.
    final read = ref.watch(desktopDemoModeProvider);
    final missedCall =
        preview.messageType == 'CALL' &&
        !preview.isMine &&
        (preview.content == 'missed' || preview.content == 'declined');
    final text = missedCall
        ? l.deskMissedVoiceCall
        : preview.messageType == 'CALL'
        ? l.mediaCall
        : preview.displayTextOf(l);
    final IconData? icon = switch (preview.messageType) {
      'IMAGE' => Icons.photo_camera,
      'VIDEO' => Icons.videocam,
      'AUDIO' => Icons.mic,
      'DOCUMENT' => Icons.description_outlined,
      'LOCATION' => Icons.place_outlined,
      'CALL' => missedCall ? Icons.phone_missed : Icons.call_outlined,
      _ => null,
    };
    final color = missedCall
        ? AppColors.securityCritical
        : AppColors.textSecondary;
    final author = chat.kind != 'contact' && !preview.isMine
        ? preview.senderName
        : null;

    return Row(
      children: [
        if (preview.isMine && preview.messageType != 'CALL') ...[
          Icon(
            Icons.done_all,
            size: 16,
            color: read ? AppColors.readReceiptBlue : AppColors.deliveredGray,
          ),
          const SizedBox(width: 3),
        ],
        if (author != null)
          Text(
            '$author: ',
            style: TextStyle(fontSize: 13.5, color: AppColors.textSecondary),
          ),
        if (icon != null) ...[
          Icon(icon, size: 15, color: color),
          const SizedBox(width: 3),
        ],
        Expanded(
          child: Text(
            text,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(fontSize: 13.5, color: color),
          ),
        ),
      ],
    );
  }
}
