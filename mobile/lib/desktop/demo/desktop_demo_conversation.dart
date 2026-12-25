import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../core/platform/enter_to_send.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/chat_wallpaper.dart';
import '../../features/contacts/data/conversation_summary.dart';
import '../../features/messaging/presentation/call_event_row.dart';
import '../../features/messaging/presentation/composer/emoji_panel.dart';
import '../../features/messaging/presentation/day_separator.dart';
import '../../l10n/app_localizations.dart';
import '../shell/desktop_shell_state.dart';
import '../shell/desktop_widgets.dart';
import 'desktop_demo_store.dart';

void showNotInDemo(BuildContext context) {
  ScaffoldMessenger.maybeOf(context)
    ?..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        content: Text(L.of(context).deskNotInDemo),
        behavior: SnackBarBehavior.floating,
        width: 360,
        duration: const Duration(seconds: 2),
      ),
    );
}

/// Colonne 3 en mode démo : en-tête, fil sur le papier peint, barre de
/// saisie.
///
/// Réutilisé du téléphone : le papier peint (`ChatWallpaper`), les
/// séparateurs de jour (`DaySeparator`), les cartes d'appel
/// (`CallEventRow`), le panneau d'emoji (`EmojiPanel`) et la palette des
/// bulles (`AppColors.chatBubble…`). La bulle elle-même est une version
/// allégée : celle du téléphone est privée à `ConversationScreen` et liée à
/// son état (chiffrement, médias, réponses), qu'un compte associé affiche
/// tel quel (voir `LiveDesktopPanes`).
class DemoConversationPane extends ConsumerStatefulWidget {
  const DemoConversationPane({super.key, required this.chat});

  final ConversationSummary chat;

  @override
  ConsumerState<DemoConversationPane> createState() =>
      _DemoConversationPaneState();
}

class _DemoConversationPaneState extends ConsumerState<DemoConversationPane> {
  final _text = TextEditingController();
  final _focus = FocusNode(debugLabel: 'desktop-composer');
  DemoMessage? _replyTo;
  bool _emojiOpen = false;
  late final DesktopEscapeStack _escape;

  String get _key => desktopChatKey(widget.chat);

  @override
  void initState() {
    super.initState();
    _escape = ref.read(desktopEscapeStackProvider)..push(_onEscape);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _focus.requestFocus();
    });
  }

  @override
  void dispose() {
    _escape.remove(_onEscape);
    _text.dispose();
    _focus.dispose();
    super.dispose();
  }

  bool _onEscape() {
    if (_emojiOpen) {
      setState(() => _emojiOpen = false);
      return true;
    }
    if (_replyTo != null) {
      setState(() => _replyTo = null);
      return true;
    }
    return false;
  }

  void _send() {
    final text = _text.text;
    if (text.trim().isEmpty) return;
    ref
        .read(desktopDemoStoreProvider.notifier)
        .send(_key, text, replyTo: _replyTo);
    _text.clear();
    setState(() {
      _replyTo = null;
      _emojiOpen = false;
    });
    _focus.requestFocus();
  }

  Future<void> _messageMenu(DemoMessage message, Offset at) async {
    final l = L.of(context);
    final store = ref.read(desktopDemoStoreProvider.notifier);
    final choice = await showDesktopMenu<String>(
      context,
      globalPosition: at,
      entries: [
        DesktopMenuEntry('reply', l.deskMsgReply, Icons.reply),
        DesktopMenuEntry('react', l.deskMsgReact, Icons.add_reaction_outlined),
        if (message.text != null)
          DesktopMenuEntry('copy', l.deskMsgCopy, Icons.copy_outlined),
        DesktopMenuEntry('forward', l.deskMsgForward, Icons.shortcut),
        DesktopMenuEntry(
          'star',
          l.deskMsgStar,
          message.starred ? Icons.star : Icons.star_outline,
        ),
        DesktopMenuEntry(
          'delete',
          l.actionDelete,
          Icons.delete_outline,
          destructive: true,
        ),
      ],
    );
    if (!mounted) return;
    switch (choice) {
      case 'reply':
        setState(() => _replyTo = message);
        _focus.requestFocus();
      case 'react':
        store.react(_key, message.id, '❤️');
      case 'copy':
        await Clipboard.setData(ClipboardData(text: message.text ?? ''));
        if (mounted) {
          ScaffoldMessenger.maybeOf(context)?.showSnackBar(
            SnackBar(
              content: Text(l.deskCopied),
              behavior: SnackBarBehavior.floating,
              width: 200,
              duration: const Duration(seconds: 1),
            ),
          );
        }
      case 'forward':
        showNotInDemo(context);
      case 'star':
        store.toggleStar(_key, message.id);
      case 'delete':
        store.delete(_key, message.id);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final messages =
        ref.watch(desktopDemoStoreProvider.select((s) => s.messages[_key])) ??
        const <DemoMessage>[];
    final group = widget.chat.kind != 'contact';

    // Le fil, du plus récent au plus ancien (liste inversée : elle s'ouvre
    // en bas, comme toute messagerie).
    final items = <Widget>[];
    for (var i = messages.length - 1; i >= 0; i--) {
      final message = messages[i];
      items.add(
        message.kind == DemoMessageKind.call
            ? CallEventRow(
                key: ValueKey(message.id),
                payload: message.callPayload ?? const {},
                isMine: message.mine,
                onCallBack: ({required bool video}) => showNotInDemo(context),
              )
            : _DemoBubble(
                key: ValueKey(message.id),
                message: message,
                showAuthor: group,
                onMenu: (at) => _messageMenu(message, at),
                onReact: () => ref
                    .read(desktopDemoStoreProvider.notifier)
                    .react(_key, message.id, '👍'),
              ),
      );
      final previous = i > 0 ? messages[i - 1] : null;
      if (previous == null || isDifferentDay(previous.at, message.at)) {
        items.add(DaySeparator(instant: message.at));
      }
    }

    return Column(
      key: const Key('desktop-demo-conversation'),
      children: [
        _Header(chat: widget.chat),
        Expanded(
          child: ChatWallpaper(
            scope: widget.chat.kind == 'group'
                ? 'group:${widget.chat.id}'
                : 'contact:${widget.chat.contactUserId}',
            child: ListView(
              reverse: true,
              padding: const EdgeInsets.fromLTRB(0, 12, 0, 12),
              children: items,
            ),
          ),
        ),
        if (_emojiOpen)
          EmojiPanel(
            controller: _text,
            height: 260,
            onBackspace: () {
              final text = _text.text.characters;
              if (text.isEmpty) return;
              _text.text = text.skipLast(1).toString();
            },
          ),
        if (_replyTo != null)
          _ReplyBar(
            message: _replyTo!,
            onClose: () => setState(() => _replyTo = null),
          ),
        _Composer(
          controller: _text,
          focusNode: _focus,
          emojiOpen: _emojiOpen,
          onToggleEmoji: () => setState(() => _emojiOpen = !_emojiOpen),
          onSend: _send,
          onAttach: (at) async {
            final choice = await showDesktopMenu<int>(
              context,
              globalPosition: at,
              entries: [
                DesktopMenuEntry(0, l.deskAttachPhoto, Icons.photo_outlined),
                DesktopMenuEntry(
                  1,
                  l.deskAttachDocument,
                  Icons.description_outlined,
                ),
                DesktopMenuEntry(2, l.deskAttachContact, Icons.person_outline),
                DesktopMenuEntry(3, l.deskAttachPoll, Icons.poll_outlined),
              ],
            );
            if (choice != null && context.mounted) showNotInDemo(context);
          },
        ),
      ],
    );
  }
}

class _Header extends ConsumerWidget {
  const _Header({required this.chat});

  final ConversationSummary chat;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = L.of(context);
    final group = chat.kind != 'contact';
    // En démo : les contacts « pairs » sont en ligne. Rien n'est inventé
    // pour un vrai compte — cet en-tête n'existe qu'en démo.
    final online = !group && (chat.contactUserId ?? 1).isEven;
    final subtitle = group
        ? (chat.isAnnouncement
              ? chat.communityName
              : 'Maman, Papa, Kofi, ${l.deskYouLabel}')
        : online
        ? l.presenceOnlineNow
        : null;
    return Container(
      height: 60,
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(
        color: AppColors.surface,
        border: Border(bottom: BorderSide(color: AppColors.border)),
      ),
      child: Row(
        children: [
          DesktopAvatar(
            name: chat.displayName,
            avatar: chat.avatar,
            size: 40,
            group: chat.kind == 'group',
            square: chat.isAnnouncement,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  chat.displayName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 15.5,
                    color: AppColors.textPrimary,
                  ),
                ),
                if (subtitle != null)
                  Text(
                    subtitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 12.5,
                      color: online
                          ? AppColors.accentPrimaryDark
                          : AppColors.textSecondary,
                    ),
                  ),
              ],
            ),
          ),
          DesktopIconButton(
            icon: Icons.videocam_outlined,
            tooltip: l.deskVideoCall,
            onPressed: () => showNotInDemo(context),
          ),
          DesktopIconButton(
            icon: Icons.call_outlined,
            tooltip: l.deskVoiceCall,
            onPressed: () => showNotInDemo(context),
          ),
          DesktopIconButton(
            icon: Icons.search,
            tooltip: l.deskSearchInChat,
            onPressed: () => showNotInDemo(context),
          ),
          Builder(
            builder: (context) => DesktopIconButton(
              icon: Icons.more_vert,
              tooltip: l.deskChatMenu,
              onPressed: () async {
                final choice = await showDesktopMenu<int>(
                  context,
                  globalPosition: desktopMenuAnchor(context),
                  entries: [DesktopMenuEntry(0, l.deskCloseChat, Icons.close)],
                );
                if (choice == 0) {
                  ref.read(desktopSelectedChatProvider.notifier).state = null;
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _DemoBubble extends StatelessWidget {
  const _DemoBubble({
    super.key,
    required this.message,
    required this.showAuthor,
    required this.onMenu,
    required this.onReact,
  });

  final DemoMessage message;
  final bool showAuthor;
  final ValueChanged<Offset> onMenu;
  final VoidCallback onReact;

  @override
  Widget build(BuildContext context) {
    final mine = message.mine;
    final maxWidth = (MediaQuery.sizeOf(context).width * 0.38).clamp(
      240.0,
      560.0,
    );
    final time = DateFormat.Hm().format(message.at);

    Widget content = switch (message.kind) {
      DemoMessageKind.photo => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.asset(
              message.photoAsset!,
              width: 300,
              height: 200,
              fit: BoxFit.cover,
              errorBuilder: (_, _, _) => Container(
                width: 300,
                height: 200,
                color: AppColors.surfaceElevated,
                child: Icon(Icons.image_outlined, color: AppColors.textMuted),
              ),
            ),
          ),
          if (message.text != null)
            Padding(
              padding: const EdgeInsets.fromLTRB(4, 6, 4, 0),
              child: Text(message.text!, style: _textStyle),
            ),
        ],
      ),
      DemoMessageKind.voice => _VoiceNote(
        seconds: message.voiceSeconds,
        mine: mine,
      ),
      _ => Text(message.text ?? '', style: _textStyle),
    };

    final bubble = Container(
      constraints: BoxConstraints(maxWidth: maxWidth),
      padding: EdgeInsets.fromLTRB(
        message.kind == DemoMessageKind.photo ? 4 : 10,
        message.kind == DemoMessageKind.photo ? 4 : 7,
        message.kind == DemoMessageKind.photo ? 4 : 10,
        6,
      ),
      decoration: BoxDecoration(
        color: mine ? AppColors.chatBubbleSent : AppColors.chatBubbleReceived,
        gradient: mine ? AppGradients.sentBubble : null,
        borderRadius: BorderRadius.only(
          topLeft: const Radius.circular(12),
          topRight: const Radius.circular(12),
          bottomLeft: Radius.circular(mine ? 12 : 3),
          bottomRight: Radius.circular(mine ? 3 : 12),
        ),
        border: Border.all(
          color: mine
              ? AppColors.chatBubbleSentBorder
              : AppColors.chatBubbleReceivedBorder,
          width: 0.6,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.chatBubbleShadow,
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          if (showAuthor && !mine && message.author != null)
            Padding(
              padding: const EdgeInsets.only(bottom: 2),
              child: Text(
                message.author!,
                style: TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w700,
                  color: AppColors.authorName(message.authorId),
                ),
              ),
            ),
          if (message.replyTo != null) _Quote(message: message.replyTo!),
          content,
          const SizedBox(height: 2),
          Align(
            alignment: Alignment.centerRight,
            widthFactor: 1,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (message.starred)
                  Padding(
                    padding: const EdgeInsets.only(right: 3),
                    child: Icon(
                      Icons.star,
                      size: 11,
                      color: AppColors.chatTimestamp,
                    ),
                  ),
                Text(
                  time,
                  style: TextStyle(
                    fontSize: 11,
                    color: AppColors.chatTimestamp,
                  ),
                ),
                if (mine) ...[
                  const SizedBox(width: 3),
                  Icon(
                    message.receipt == DemoReceipt.sent
                        ? Icons.done
                        : Icons.done_all,
                    size: 15,
                    color: message.receipt == DemoReceipt.read
                        ? AppColors.readReceiptBlue
                        : AppColors.deliveredGray,
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );

    return DesktopHover(
      builder: (context, hovered) => GestureDetector(
        onSecondaryTapUp: (details) => onMenu(details.globalPosition),
        child: Padding(
          padding: EdgeInsets.fromLTRB(
            mine ? 80 : 56,
            2,
            mine ? 56 : 80,
            message.reaction != null ? 16 : 2,
          ),
          child: Row(
            mainAxisAlignment: mine
                ? MainAxisAlignment.end
                : MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              if (mine) _HoverReact(visible: hovered, onTap: onReact),
              Flexible(
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    bubble,
                    if (hovered)
                      Positioned(
                        top: 2,
                        right: 2,
                        child: Builder(
                          builder: (context) => InkWell(
                            borderRadius: BorderRadius.circular(10),
                            onTap: () => onMenu(desktopMenuAnchor(context)),
                            child: Container(
                              decoration: BoxDecoration(
                                color:
                                    (mine
                                            ? AppColors.chatBubbleSent
                                            : AppColors.chatBubbleReceived)
                                        .withValues(alpha: 0.9),
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                Icons.keyboard_arrow_down,
                                size: 20,
                                color: AppColors.textMuted,
                                semanticLabel: L.of(context).deskMsgMenu,
                              ),
                            ),
                          ),
                        ),
                      ),
                    if (message.reaction != null)
                      Positioned(
                        bottom: -14,
                        right: mine ? 10 : null,
                        left: mine ? null : 10,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 5,
                            vertical: 1,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.surface,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: AppColors.border),
                          ),
                          child: Text(
                            message.reaction!,
                            style: const TextStyle(fontSize: 13),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              if (!mine) _HoverReact(visible: hovered, onTap: onReact),
            ],
          ),
        ),
      ),
    );
  }

  TextStyle get _textStyle => TextStyle(
    fontSize: 14.5,
    height: 1.35,
    color: AppColors.chatTextReceived,
  );
}

class _HoverReact extends StatelessWidget {
  const _HoverReact({required this.visible, required this.onTap});

  final bool visible;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 36,
      child: visible
          ? IconButton(
              iconSize: 18,
              visualDensity: VisualDensity.compact,
              tooltip: L.of(context).deskMsgReact,
              onPressed: onTap,
              icon: Icon(
                Icons.add_reaction_outlined,
                color: AppColors.textMuted,
              ),
            )
          : null,
    );
  }
}

class _Quote extends StatelessWidget {
  const _Quote({required this.message});

  final DemoMessage message;

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    return Container(
      margin: const EdgeInsets.only(bottom: 4),
      padding: const EdgeInsets.fromLTRB(8, 5, 8, 5),
      decoration: BoxDecoration(
        color: AppColors.surfaceElevated.withValues(alpha: 0.7),
        borderRadius: BorderRadius.circular(6),
        border: Border(
          left: BorderSide(color: AppColors.accentPrimaryDark, width: 3),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            message.mine ? l.deskYouLabel : (message.author ?? ''),
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: AppColors.accentPrimaryDark,
            ),
          ),
          Text(
            message.text ?? l.mediaPhoto,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(fontSize: 12.5, color: AppColors.textSecondary),
          ),
        ],
      ),
    );
  }
}

class _VoiceNote extends StatelessWidget {
  const _VoiceNote({required this.seconds, required this.mine});

  final int seconds;
  final bool mine;

  @override
  Widget build(BuildContext context) {
    const bars = [
      6,
      12,
      18,
      10,
      22,
      16,
      8,
      20,
      14,
      24,
      12,
      6,
      16,
      20,
      10,
      18,
      8,
      14,
      22,
      12,
      6,
      10,
    ];
    return SizedBox(
      width: 240,
      child: Row(
        children: [
          Icon(
            Icons.play_arrow_rounded,
            size: 32,
            color: AppColors.accentPrimaryDark,
          ),
          const SizedBox(width: 4),
          Expanded(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                for (final h in bars)
                  Container(
                    width: 3,
                    height: h.toDouble(),
                    decoration: BoxDecoration(
                      color: AppColors.textMuted.withValues(alpha: 0.7),
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Text(
            '${seconds ~/ 60}:${(seconds % 60).toString().padLeft(2, '0')}',
            style: TextStyle(fontSize: 12, color: AppColors.textSecondary),
          ),
        ],
      ),
    );
  }
}

class _ReplyBar extends StatelessWidget {
  const _ReplyBar({required this.message, required this.onClose});

  final DemoMessage message;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    return Container(
      key: const Key('desktop-reply-bar'),
      color: AppColors.surface,
      padding: const EdgeInsets.fromLTRB(16, 8, 8, 0),
      child: Row(
        children: [
          Expanded(
            child: Container(
              padding: const EdgeInsets.fromLTRB(10, 6, 10, 6),
              decoration: BoxDecoration(
                color: AppColors.surfaceElevated,
                borderRadius: BorderRadius.circular(8),
                border: Border(
                  left: BorderSide(
                    color: AppColors.accentPrimaryDark,
                    width: 3,
                  ),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l.deskReplyingTo(
                      message.mine ? l.deskYouLabel : (message.author ?? ''),
                    ),
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: AppColors.accentPrimaryDark,
                    ),
                  ),
                  Text(
                    message.text ?? l.mediaPhoto,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 13,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
          ),
          IconButton(
            tooltip: l.actionClose,
            onPressed: onClose,
            icon: Icon(Icons.close, size: 18, color: AppColors.textMuted),
          ),
        ],
      ),
    );
  }
}

/// La barre de saisie : « + », le champ (Entrée envoie, Maj+Entrée va à la
/// ligne), l'emoji, et le micro qui devient « Envoyer » dès qu'on écrit.
class _Composer extends StatelessWidget {
  const _Composer({
    required this.controller,
    required this.focusNode,
    required this.emojiOpen,
    required this.onToggleEmoji,
    required this.onSend,
    required this.onAttach,
  });

  final TextEditingController controller;
  final FocusNode focusNode;
  final bool emojiOpen;
  final VoidCallback onToggleEmoji;
  final VoidCallback onSend;
  final ValueChanged<Offset> onAttach;

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    return Container(
      color: AppColors.surface,
      padding: const EdgeInsets.fromLTRB(10, 8, 10, 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Builder(
            builder: (context) => DesktopIconButton(
              icon: Icons.add,
              size: 24,
              tooltip: l.deskAttach,
              onPressed: () => onAttach(desktopMenuAnchor(context)),
            ),
          ),
          const SizedBox(width: 4),
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: AppColors.chatComposerBg,
                borderRadius: BorderRadius.circular(22),
                border: Border.all(color: AppColors.chatComposerBorder),
              ),
              padding: const EdgeInsets.only(left: 16, right: 4),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 11),
                      child: EnterToSend(
                        controller: controller,
                        onSend: onSend,
                        child: TextField(
                          key: const Key('desktop-composer'),
                          controller: controller,
                          focusNode: focusNode,
                          minLines: 1,
                          maxLines: 6,
                          keyboardType: TextInputType.multiline,
                          textInputAction: TextInputAction.newline,
                          style: TextStyle(
                            fontSize: 14.5,
                            color: AppColors.textPrimary,
                          ),
                          decoration: InputDecoration(
                            hintText: l.deskComposerHint,
                            hintStyle: TextStyle(color: AppColors.textMuted),
                            border: InputBorder.none,
                            isDense: true,
                            contentPadding: EdgeInsets.zero,
                          ),
                        ),
                      ),
                    ),
                  ),
                  DesktopIconButton(
                    icon: emojiOpen
                        ? Icons.keyboard_outlined
                        : Icons.sentiment_satisfied_alt_outlined,
                    tooltip: l.deskEmoji,
                    onPressed: onToggleEmoji,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 6),
          ValueListenableBuilder<TextEditingValue>(
            valueListenable: controller,
            builder: (context, value, _) {
              final typing = value.text.trim().isNotEmpty;
              return Material(
                color: typing
                    ? AppColors.actionButtonBackground
                    : Colors.transparent,
                shape: const CircleBorder(),
                child: IconButton(
                  key: const Key('desktop-send'),
                  tooltip: typing ? l.deskSend : l.deskVoiceNote,
                  onPressed: typing ? onSend : () => showNotInDemo(context),
                  icon: Icon(
                    typing ? Icons.send_rounded : Icons.mic_none_rounded,
                    color: typing
                        ? AppColors.actionButtonForeground
                        : AppColors.textSecondary,
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
