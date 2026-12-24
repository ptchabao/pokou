import '../../../core/platform/store_policy.dart';

import 'dart:async';

import '../../../core/widgets/keyboard_height.dart';

import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'group_search_screen.dart';

import '../../../l10n/app_localizations.dart';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:share_plus/share_plus.dart';
import 'package:path_provider/path_provider.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:mime/mime.dart';
import 'package:permission_handler/permission_handler.dart';

import 'package:flutter/gestures.dart';

import '../../../core/widgets/contact_avatar.dart';
import '../../../core/widgets/skeleton.dart';
import '../../../core/text/emoji_only.dart';
import '../../../core/media/image_cropper.dart';
import '../../../core/media/media_repository.dart' show MediaMeta;
import '../../../core/crypto/call_keys.dart' show CallEncryptionException;
import '../../../core/country/country_config.dart';
import '../../../core/providers.dart';
import '../../kory/presentation/kory_create_screen.dart';
import '../../kory/presentation/kory_activity_row.dart';
import '../../../core/settings/app_settings.dart';
import '../../../core/notifications/active_conversation.dart';
import '../../messaging/presentation/message_links.dart';
import '../../messaging/presentation/encryption_banner.dart';
import '../../messaging/presentation/composer/composer_state.dart';
import '../../messaging/presentation/composer/mic_button.dart';
import '../../messaging/presentation/composer/recording_bar.dart';
import '../../messaging/presentation/composer/voice_recording.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_radius.dart';
import '../../../core/widgets/chat_wallpaper.dart';
import '../../../core/wallpaper/wallpaper_settings.dart';
import '../../settings/presentation/chat_wallpaper_screen.dart';
import '../../calls/presentation/call_controller.dart';
import '../../calls/presentation/call_screen.dart';
import '../../contacts/presentation/contacts_controller.dart';
import '../../messaging/data/direct_message_model.dart'
    show MessageReactionSummary, PollData;
import '../../messaging/presentation/bubble_widgets.dart';
import '../../pokoumoji/data/pokoumoji_runtime.dart';
import '../../pokoumoji/domain/pokoumoji.dart';
import '../../pokoumoji/presentation/pokoumoji_text_controller.dart';
import '../../pokoumoji/presentation/pokoumoji_widgets.dart';
import '../../messaging/data/event_content.dart';
import '../../messaging/data/event_rsvp_repository.dart';
import '../../messaging/presentation/event_bubble.dart';
import '../../messaging/presentation/event_composer.dart';
import '../../messaging/presentation/contact_card_bubble.dart'
    show ContactCardBubble;
import '../../messaging/presentation/location_bubble.dart';
import '../../messaging/presentation/conversation_screen.dart';
import '../../messaging/presentation/day_separator.dart';
import '../../../core/widgets/verified_badge.dart';
import '../../home/presentation/certified_screen.dart';
import '../../messaging/presentation/media_bubble.dart';
import '../../messaging/presentation/media_composer_screen.dart';
import '../../messaging/presentation/view_once.dart';
import '../../messaging/presentation/poll_bubble.dart';
import '../../messaging/presentation/composer/composer_input.dart';
import '../../messaging/presentation/composer/composer_panel.dart';
import '../../messaging/presentation/message_appear.dart';
import '../../messaging/presentation/attach_sheet.dart';
import '../../messaging/presentation/share_sheets.dart'
    show pickLocationToShare;
import '../../messaging/presentation/forward_screen.dart';
import '../../communities/presentation/community_detail_screen.dart';
import '../../messaging/presentation/offline_banner.dart';
import '../../messaging/presentation/report_sheet.dart';
import 'group_info_screen.dart';
import 'group_receipts.dart';
import 'group_kory_banner.dart';
import 'mention_picker.dart';
import '../../../core/api/api_exceptions.dart';
import '../../stickers/data/sticker_models.dart';
import '../../stickers/presentation/sticker_image.dart';
import '../../stickers/presentation/sticker_providers.dart';
import '../../stickers/presentation/sticker_suggestion_bar.dart';
import '../../stickers/presentation/trailing_emoji.dart';
import '../../messaging/presentation/call_event_row.dart';
import '../../messaging/presentation/pending_media_bubble.dart';
import '../../home/presentation/certified_pay_screen.dart';
import '../../messaging/presentation/proof_export_screens.dart';
import '../../messaging/presentation/proof_sheets.dart';
import '../../messaging/presentation/proof_widgets.dart';
import '../data/group_model.dart';
import '../../../core/widgets/identity_avatar.dart';
import '../data/group_poll.dart';
import 'group_poll_bubble.dart';
import '../../messaging/presentation/poll_composer.dart';
import '../../contacts/presentation/discussions_controller.dart';
import 'group_controller.dart';
import 'group_settings_screen.dart';
import '../../messaging/presentation/message_text_actions.dart';
import '../../messaging/pins/message_pins.dart';
import '../../messaging/pins/pinned_banner.dart';
import '../../messaging/starred/starred_messages.dart';
import '../../../core/storage/pokou_message_store.dart';
import '../../../core/widgets/pokou_context_menu.dart';
import '../../../core/widgets/pokou_sheet.dart';
import '../../messaging/presentation/e2ee_waiting_bubble.dart';

/// Conversation de groupe — pendant de ConversationScreen. Différences
/// assumées : pas de Mode Bouclier (il note une conversation par contact),
/// pas d'accusé de lecture (voir la docstring de GroupMessage côté API), et
/// le nom de l'auteur au-dessus des bulles reçues.
///
/// Les appels de groupe passent par un salon LiveKit éphémère rattaché au
/// groupe (`call_logs.group_id`) : deux membres qui appellent au même moment
/// convergent vers le même appel, et un membre arrivé en retard le rejoint
/// via le bandeau « Appel en cours ».
class GroupConversationScreen extends ConsumerStatefulWidget {
  const GroupConversationScreen({
    super.key,
    required this.myUserId,
    required this.groupId,
    required this.groupName,
    this.initialMessageId,
    this.joinedFromCommunity = false,
  });

  final int myUserId;
  final int groupId;
  final String groupName;

  /// Ouvert juste après « Rejoindre le groupe » depuis une communauté
  /// (COM-21 → COM-22) : le fil commence par « Tu as rejoint le groupe depuis
  /// la communauté. »
  final bool joinedFromCommunity;

  /// Ouvre le groupe à ce message (depuis « Messages importants »).
  final String? initialMessageId;

  @override
  ConsumerState<GroupConversationScreen> createState() =>
      _GroupConversationScreenState();
}

class _GroupConversationScreenState
    extends ConsumerState<GroupConversationScreen> {
  /// Les textes traduits, relus à chaque accès.
  L get _l => L.of(context);
  final _inputController = PokoumojiTextController();

  /// Le champ garde le FOCUS quand le panneau s'ouvre — c'est ce qui
  /// permet de revenir taper d'une touche, et de garder le curseur là où
  /// il était.
  final _inputFocus = FocusNode();

  /// Le panneau (emoji ou stickers) est-il ouvert ?
  bool _emojiOpen = false;

  /// Sur QUEL onglet il s'ouvrira — conservé entre deux ouvertures, parce
  /// qu'on envoie rarement un seul sticker.
  ComposerPanelTab _panelTab = ComposerPanelTab.emoji;

  /// L'emoji sur lequel se termine le champ, ou '' — ce qui déclenche les
  /// suggestions de stickers.
  String _trailingEmoji = '';

  /// La hauteur du clavier, mémorisée pendant qu'il était visible : le
  /// panneau la reprend, sinon l'ouvrir ferait sauter toute la
  /// conversation. 280 est la hauteur moyenne d'un clavier Android, tant
  /// qu'on n'en a pas vu un vrai.
  double _keyboardHeight = 280;
  final _scrollController = ScrollController();

  /// Même machine à états que le tête-à-tête : la barre d'écriture se
  /// comporte pareil dans les deux écrans, et c'est le même code qui le
  /// garantit plutôt que deux copies qui divergent.
  static const _composerMachine = ComposerMachine();
  ComposerState _composer = const ComposerState();
  late final VoiceRecordingController _voice = VoiceRecordingController();

  bool _hasText = false;
  bool _startingCall = false;
  GroupMessage? _replyingTo;
  StreamSubscription? _callWatch;
  Timer? _callPoll;

  // Superposition d'événements temps réel que GroupChatController n'expose
  // pas encore dans son état (réaction, modification, vote de sondage) —
  // voir _onRichContentEvent, pendant de conversation_screen.dart pour les
  // groupes.
  final Map<String, GroupMessage> _patches = {};
  StreamSubscription? _richContentSub;

  // Une clé par bulle affichée pour le défilement best-effort vers un
  // message cité — voir conversation_screen.dart::_scrollToMessage.
  final Map<String, GlobalKey> _bubbleKeys = {};

  @override
  void initState() {
    super.initState();
    _inputFocus.addListener(_onInputFocusChanged);
    // Le catalogue Pokoumoji : le champ et les bulles en ont besoin pour
    // dessiner les emojis (sinon, texte de repli).
    unawaited(
      PokoumojiRuntime.instance
          .ensureLoaded(ref.read(apiClientProvider).baseUrl)
          .then((_) {
            if (mounted) setState(() {});
          }),
    );
    _activeConversation = ref.read(activeConversationProvider.notifier);
    // Même règle qu'en tête-à-tête : pas de notification pour le groupe
    // qu'on est en train de lire. Après la première image, sinon modifier
    // un provider pendant la construction de l'arbre lève.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        _activeConversation.state = ActiveConversation.group(widget.groupId);
      }
    });
    _inputController.addListener(_onInputChanged);
    _scrollController.addListener(_maybeLoadOlder);
    final initial = widget.initialMessageId;
    if (initial != null) {
      Future<void>.delayed(const Duration(milliseconds: 700), () {
        if (mounted) _revealMessage(initial);
      });
    }
    // Le bandeau « Appel en cours » doit apparaître dès qu'un membre lance un
    // appel, sans attendre une réouverture de l'écran.
    _callWatch = ref.read(wsClientProvider).events.listen((event) {
      if (event['type'] != 'call:invite') return;
      if (event['group_id'] != widget.groupId) return;
      ref.invalidate(activeGroupCallProvider(widget.groupId));
    });
    // …et disparaître quand l'appel se termine. Seuls ses participants en
    // reçoivent le signal : les autres membres gardaient le bandeau
    // « Rejoindre » sur un appel fini. Tant qu'il est affiché, on revérifie.
    _callPoll = Timer.periodic(const Duration(seconds: 20), (_) {
      if (!mounted) return;
      final provider = activeGroupCallProvider(widget.groupId);
      if (ref.read(provider).valueOrNull != null) ref.invalidate(provider);
    });
    // Groupe supprimé, ou moi retiré, pendant que l'écran est ouvert : il
    // se ferme en le disant.
    ref.listenManual(
      groupChatControllerProvider(
        widget.groupId,
      ).select((state) => state.closed),
      (_, closed) {
        if (closed == null || !mounted) return;
        final l = L.of(context);
        final messenger = ScaffoldMessenger.of(context);
        Navigator.of(context).popUntil((route) => route.isFirst);
        messenger.showSnackBar(
          SnackBar(
            content: Text(
              closed == GroupClosed.deleted
                  ? l.groupClosedDeleted
                  : l.groupClosedRemoved,
            ),
          ),
        );
      },
    );
    _richContentSub = ref
        .read(wsClientProvider)
        .events
        .listen(_onRichContentEvent);
    // Lu par lot : le plus récent message d'un AUTRE affiché vaut tout ce
    // qui le précède, d'où un seul appel et non un par bulle.
    ref.listenManual(
      groupChatControllerProvider(widget.groupId).select(_newestIncomingId),
      (_, newest) {
        if (newest != null) {
          ref
              .read(groupReceiptsProvider(widget.groupId).notifier)
              .reportRead(newest);
        }
      },
      fireImmediately: true,
    );
  }

  /// L'identifiant du dernier message reçu d'un autre membre, ou `null`.
  String? _newestIncomingId(GroupChatState state) {
    for (var i = state.messages.length - 1; i >= 0; i--) {
      final message = state.messages[i];
      if (message.senderId != widget.myUserId &&
          !PokouMessageStore.isLocalId(message.id)) {
        return message.id;
      }
    }
    return null;
  }

  @override
  void dispose() {
    _inputController.removeListener(_onInputChanged);
    _inputController.dispose();
    _inputFocus.removeListener(_onInputFocusChanged);
    _inputFocus.dispose();
    _scrollController.removeListener(_maybeLoadOlder);
    _scrollController.dispose();
    _voice.dispose();
    _callWatch?.cancel();
    _callPoll?.cancel();
    _richContentSub?.cancel();
    // Après la phase de démontage : Riverpod refuse une modification
    // pendant que Flutter verrouille l'arbre.
    Future<void>.delayed(Duration.zero, () => _activeConversation.state = null);
    super.dispose();
  }

  /// Capturé à l'initialisation : au démontage, lire un provider depuis un
  /// élément déjà retiré de l'arbre lève.
  late final StateController<ActiveConversation?> _activeConversation;

  GlobalKey _keyFor(String messageId) =>
      _bubbleKeys.putIfAbsent(messageId, () => GlobalKey());

  /// Rich events are handled by GroupChatController so encrypted edits are
  /// decrypted once and saved only in the SQLCipher cache.
  void _onRichContentEvent(Map<String, dynamic> event) {
    final type = event['type'] as String?;

    if (type == 'group:message:reaction') {
      final eventGroupId = event['group_id'] as int?;
      final messageId = event['message_id'] as String?;
      final reactionsJson = event['reactions'] as List<dynamic>?;
      if (eventGroupId != widget.groupId ||
          messageId == null ||
          reactionsJson == null)
        return;
      final base = _findMessage(messageId);
      if (base == null || !mounted) return;
      final reactions = reactionsJson
          .map(
            (raw) =>
                MessageReactionSummary.fromJson(raw as Map<String, dynamic>),
          )
          .toList();
      setState(() => _patches[messageId] = base.copyWith(reactions: reactions));
      return;
    }

    if (type == 'poll:vote') {
      final messageId = event['message_id'] as String?;
      final pollJson = event['poll'] as Map<String, dynamic>?;
      if (messageId == null || pollJson == null) return;
      final base = _findMessage(messageId);
      if (base == null || !mounted) return;
      setState(
        () => _patches[messageId] = base.copyWith(
          poll: PollData.fromJson(pollJson),
        ),
      );
    }
  }

  GroupMessage? _findMessage(String messageId) {
    final patched = _patches[messageId];
    if (patched != null) return patched;
    for (final message
        in ref.read(groupChatControllerProvider(widget.groupId)).messages) {
      if (message.id == messageId) return message;
    }
    return null;
  }

  DateTime? _holdScrollUntil;

  /// Voir conversation_screen.dart::_revealMessage — même mécanique.
  Future<void> _revealMessage(String messageId) async {
    _holdScrollUntil = DateTime.now().add(const Duration(seconds: 3));
    for (var attempt = 0; attempt < 3; attempt++) {
      if (!mounted) return;
      if (_bubbleKeys[messageId]?.currentContext != null) {
        _scrollToMessage(messageId);
        return;
      }
      final messages = ref
          .read(groupChatControllerProvider(widget.groupId))
          .messages;
      final index = messages.indexWhere((m) => m.id == messageId);
      if (index < 0 || !_scrollController.hasClients) return;
      final position = _scrollController.position;
      _scrollController.jumpTo(
        (position.maxScrollExtent * index / messages.length).clamp(
          0,
          position.maxScrollExtent,
        ),
      );
      await WidgetsBinding.instance.endOfFrame;
    }
  }

  StarKey get _starKey => StarKey(StarScope.group, widget.groupId);

  PinScope get _pinScope => PinScope.group(widget.groupId);

  String _pinExcerpt(String messageId) {
    final message = _findMessage(messageId);
    return messageExcerpt(
      _l,
      content: message?.content,
      messageType: message?.messageType,
      locked: message?.isEncrypted ?? true,
    );
  }

  Future<void> _togglePin(GroupMessage message) async {
    final pins = ref.read(pinsControllerProvider(_pinScope).notifier);
    final pinned = pins.isPinned(message.id);
    int? seconds;
    if (!pinned) {
      seconds = await showPinDurationSheet(
        context,
        replacesOldest: pins.active.length >= maxPins,
      );
      if (seconds == null || !mounted) return;
    }
    final outcome = pinned
        ? await pins.unpin(message.id)
        : await pins.pin(message.id, seconds!);
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(pinOutcomeMessage(_l, outcome, pinned: !pinned))),
    );
  }

  Future<void> _openStarred() async {
    final messageId = await Navigator.of(context).push<String>(
      MaterialPageRoute(
        builder: (_) => StarredMessagesScreen(
          myUserId: widget.myUserId,
          scope: StarScope.group,
          conversationId: widget.groupId,
        ),
      ),
    );
    if (messageId == null || !mounted) return;
    await Future<void>.delayed(const Duration(milliseconds: 120));
    if (mounted) await _revealMessage(messageId);
  }

  void _scrollToMessage(String messageId) {
    final ctx = _bubbleKeys[messageId]?.currentContext;
    if (ctx == null) return;
    Scrollable.ensureVisible(
      ctx,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOutCubic,
      alignment: 0.5,
    );
  }

  Future<void> _reactTo(GroupMessage message, String emoji) async {
    final repository = ref.read(groupRepositoryProvider);
    try {
      final alreadyMine = message.reactions.any(
        (r) => r.emoji == emoji && r.mine,
      );
      final reactions = alreadyMine
          ? await repository.removeReaction(
              groupId: widget.groupId,
              messageId: message.id,
            )
          : await repository.setReaction(
              groupId: widget.groupId,
              messageId: message.id,
              emoji: emoji,
            );
      if (!mounted) return;
      setState(
        () => _patches[message.id] = message.copyWith(reactions: reactions),
      );
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(_l.convReactionFailed)));
      }
    }
  }

  Future<void> _showReactionSheet(GroupMessage message) async {
    await showPokouSheet<void>(
      scrollable: true,
      context: context,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(borderRadius: AppRadius.bottomSheet),
      builder: (sheetContext) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ReactionQuickBar(
              onPick: (emoji) {
                Navigator.pop(sheetContext);
                _reactTo(message, emoji);
              },
              onMore: () async {
                Navigator.pop(sheetContext);
                final emoji = await pickReactionEmoji(context);
                if (emoji != null && emoji.isNotEmpty) _reactTo(message, emoji);
              },
            ),
            ListTile(
              leading: const Icon(Icons.reply_rounded),
              title: Text(_l.conversationReply),
              onTap: () {
                Navigator.pop(sheetContext);
                setState(() => _replyingTo = message);
                _inputFocus.requestFocus();
              },
            ),
            // COM-20 : dans Annonces, un membre répond EN PRIVÉ à l'auteur de
            // l'annonce (si la communauté l'autorise, COM-11).
            if (message.senderId != widget.myUserId &&
                message.deletedAt == null &&
                _offersPrivateReply)
              ListTile(
                leading: const Icon(Icons.lock_outline),
                title: Text(_l.comReplyPrivately),
                onTap: () {
                  Navigator.pop(sheetContext);
                  _messageMember(
                    message.senderId,
                    _authorName(
                      message.senderId,
                      message.senderName,
                      certifiedName: message.senderCertifiedName,
                    ),
                  );
                },
              ),
            // Un message resté chiffré n'a rien à transférer : on ne le lit
            // pas soi-même (voir Discussions · 3, audit « en groupe aussi »).
            // Une vue unique ne se transfère jamais.
            if (!message.isEncrypted && !message.viewOnce)
              ListTile(
                leading: const Icon(Icons.forward),
                title: Text(_l.conversationForward),
                onTap: () {
                  Navigator.pop(sheetContext);
                  openForwardScreen(
                    context,
                    payload: ForwardPayload.fromGroup(message),
                    myUserId: widget.myUserId,
                  );
                },
              ),
            if (!message.viewOnce)
              if (copyableText(
                    message.content,
                    deleted: message.deletedAt != null,
                    locked: message.isEncrypted,
                  )
                  case final text?)
                ...messageTextActionTiles(
                  context: context,
                  text: text,
                  close: () => Navigator.pop(sheetContext),
                ),
            // Épingler : la règle des réglages du groupe (« modifier les
            // infos » — admins, ou tous si le groupe l'autorise), la même
            // que le serveur applique.
            if (!PokouMessageStore.isLocalId(message.id) &&
                message.deletedAt == null &&
                (ref
                        .read(groupChatControllerProvider(widget.groupId))
                        .group
                        ?.canEditInfo ??
                    false))
              ListTile(
                leading: Icon(
                  ref
                          .read(pinsControllerProvider(_pinScope).notifier)
                          .isPinned(message.id)
                      ? Icons.push_pin
                      : Icons.push_pin_outlined,
                ),
                title: Text(
                  ref
                          .read(pinsControllerProvider(_pinScope).notifier)
                          .isPinned(message.id)
                      ? _l.msgPinUnpin
                      : _l.msgPinAction,
                ),
                onTap: () {
                  Navigator.pop(sheetContext);
                  _togglePin(message);
                },
              ),
            if (!PokouMessageStore.isLocalId(message.id) &&
                message.deletedAt == null)
              ListTile(
                leading: Icon(
                  ref
                          .read(starredControllerProvider(_starKey))
                          .contains(message.id)
                      ? Icons.star_rounded
                      : Icons.star_outline_rounded,
                ),
                title: Text(
                  ref
                          .read(starredControllerProvider(_starKey))
                          .contains(message.id)
                      ? _l.msgStarRemove
                      : _l.msgStarAction,
                ),
                onTap: () {
                  Navigator.pop(sheetContext);
                  ref
                      .read(starredControllerProvider(_starKey).notifier)
                      .toggle(
                        message.id,
                        conversationName:
                            ref
                                .read(
                                  groupChatControllerProvider(widget.groupId),
                                )
                                .group
                                ?.name ??
                            widget.groupName,
                      );
                },
              ),
            if (ref
                .read(groupChatControllerProvider(widget.groupId).notifier)
                .canEdit(message))
              ListTile(
                leading: const Icon(Icons.edit_outlined),
                title: Text(_l.conversationEdit),
                onTap: () {
                  Navigator.pop(sheetContext);
                  _editMessage(message);
                },
              ),
            // Infos du message : qui l'a reçu, qui l'a lu — à l'expéditeur
            // seul, le serveur refuse tout autre.
            if (message.senderId == widget.myUserId &&
                !PokouMessageStore.isLocalId(message.id) &&
                message.deletedAt == null)
              ListTile(
                leading: const Icon(Icons.info_outline),
                title: Text(_l.messageInfoTitle),
                onTap: () {
                  Navigator.pop(sheetContext);
                  showGroupMessageInfo(
                    context,
                    api: ref.read(apiClientProvider),
                    groupId: widget.groupId,
                    messageId: message.id,
                  );
                },
              ),
            if (message.deletedAt == null &&
                (message.senderId == widget.myUserId ||
                    (ref
                            .read(groupChatControllerProvider(widget.groupId))
                            .group
                            ?.canManage ??
                        false)))
              ListTile(
                leading: const Icon(
                  Icons.delete_outline,
                  color: AppColors.feedbackDanger,
                ),
                // « Supprimer », comme la maquette — le sort du message
                // (gardé barré en mode preuve, effacé sinon) ne change pas :
                // seul le libellé est repris.
                title: Text(_l.actionDelete),
                onTap: () {
                  Navigator.pop(sheetContext);
                  _deleteForEveryone(message);
                },
              ),
            // Un sticker se GARDE — dans ses stickers, pas dans la galerie.
            // Le même geste qu'en tête-à-tête : recevoir un sticker qui
            // plaît et ne pas pouvoir le reprendre serait frustrant
            // exactement là où on en envoie le plus.
            if (message.messageType == 'STICKER' && message.media != null) ...[
              const Divider(height: 1),
              ListTile(
                leading: const Icon(Icons.add_reaction_outlined),
                title: Text(_l.stickerSaveToMine),
                onTap: () {
                  Navigator.pop(sheetContext);
                  _saveSticker(message.media!.id);
                },
              ),
            ],
          ],
        ),
      ),
    );
  }

  Future<void> _editMessage(GroupMessage message) async {
    final controller = TextEditingController(text: message.content ?? '');
    final edited = await showDialog<String>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(_l.convEditTitle),
        content: TextField(
          contextMenuBuilder: pokouContextMenuBuilder,
          controller: controller,
          autofocus: true,
          maxLength: 4000,
          decoration: InputDecoration(hintText: _l.convEditHint),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text(_l.actionCancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, controller.text),
            child: Text(_l.actionSave),
          ),
        ],
      ),
    );
    controller.dispose();
    if (edited == null || !mounted) return;
    if (edited.trim().isEmpty || edited.trim() == message.content?.trim()) {
      return;
    }
    try {
      await ref
          .read(groupChatControllerProvider(widget.groupId).notifier)
          .editMessage(message.id, edited);
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(_l.convEditFailed)));
    }
  }

  /// Supprimer pour tous, ou pour soi seulement en mode preuve (maquette 6) :
  /// l'auteur est prévenu AVANT que le message restera visible, barré, chez
  /// les autres.
  Future<void> _deleteForEveryone(GroupMessage message) async {
    final proof =
        ref
            .read(groupChatControllerProvider(widget.groupId))
            .group
            ?.proofMode ??
        false;
    if (proof) {
      final choice = await showProofDeleteSheet(
        context,
        preview: message.content ?? _l.proofExportAttachment,
        proofActive: true,
      );
      if (choice == null || !mounted) return;
      if (choice == ProofDeleteChoice.forMeOnly) {
        ref
            .read(groupChatControllerProvider(widget.groupId).notifier)
            .hideLocally(message.id);
        return;
      }
    } else {
      final ok = await showDialog<bool>(
        context: context,
        builder: (dialogContext) => AlertDialog(
          title: Text(_l.deleteForAll),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: Text(_l.actionCancel),
            ),
            FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.feedbackDanger,
              ),
              onPressed: () => Navigator.pop(dialogContext, true),
              child: Text(_l.actionDelete),
            ),
          ],
        ),
      );
      if (ok != true || !mounted) return;
    }
    try {
      await ref
          .read(groupChatControllerProvider(widget.groupId).notifier)
          .deleteForEveryone(message.id);
      _patches.remove(message.id);
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(_l.honamFailed)));
    }
  }

  Future<void> _toggleProofMode(Group group) async {
    // Maquettes 4 et 10 : la feuille de confirmation vient AVANT l'appel
    // réseau.
    final confirmed = group.proofMode
        ? await showProofDeactivateSheet(context)
        : await showProofActivationSheet(
            context,
            isGroup: true,
            scopeName: group.name,
            memberCount: group.memberCount,
          );
    if (!confirmed || !mounted) return;
    try {
      await ref
          .read(groupChatControllerProvider(widget.groupId).notifier)
          .setProofMode(!group.proofMode);
    } on ApiException catch (error) {
      if (!mounted) return;
      if (error.statusCode == 403 && group.proofMode) {
        await _showDisableReserved();
      } else if (error.statusCode == 403) {
        final open = await showDialog<bool>(
          context: context,
          builder: (dialogContext) => AlertDialog(
            title: Text(_l.proofModeTitle),
            content: Text(_l.proofModeNeedsCert),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(dialogContext, false),
                child: Text(_l.actionCancel),
              ),
              if (!StorePolicy.hidesPaidFeatures)
                FilledButton(
                  onPressed: () => Navigator.pop(dialogContext, true),
                  child: Text(_l.certTitle),
                ),
            ],
          ),
        );
        if (open == true && mounted) {
          await Navigator.of(
            context,
          ).push(MaterialPageRoute(builder: (_) => const CertifiedScreen()));
        }
      } else {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(error.message)));
      }
    }
  }

  /// « 7. Désactivation réservée » : l'essai ne donne pas ce droit à un
  /// administrateur, qui doit payer le badge pour couper le mode preuve.
  Future<void> _showDisableReserved() async {
    final api = ref.read(apiClientProvider);
    Map<String, dynamic> status;
    List<Map<String, dynamic>> plans;
    try {
      final results = await Future.wait([
        api.get('/certified/me'),
        api.get('/certified/offer'),
      ]);
      status = results[0] as Map<String, dynamic>;
      plans =
          (((results[1] as Map<String, dynamic>)['plans'] as List?) ?? const [])
              .cast<Map<String, dynamic>>();
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(_l.honamFailed)));
      }
      return;
    }
    if (!mounted) return;
    final plan = plans
        .where((p) => !(p['code'] as String).startsWith('PRO'))
        .where((p) => p['code'] == status['plan'])
        .firstOrNull;
    final choice = await showProofDisableReservedSheet(
      context,
      trialOrBadgeLabel: status['status'] == 'TRIAL'
          ? _l.proofReservedTrial
          : _l.proofReservedPaidBadge,
      plan:
          plan ??
          plans
              .where((p) => !(p['code'] as String).startsWith('PRO'))
              .firstOrNull,
    );
    if (choice == ProofDisableReservedAction.pay && mounted && plan != null) {
      await Navigator.of(
        context,
      ).push(MaterialPageRoute(builder: (_) => CertifiedPayScreen(plan: plan)));
    }
  }

  /// « 8. Exporter la discussion » (maquette 28/68) : la période et les
  /// médias choisis sur l'écran d'options, avant le PDF du SERVEUR — un
  /// groupe est chiffré, ce téléphone n'a pas le texte des autres membres.
  Future<void> _openExportOptions(Group group) async {
    await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => ProofExportOptionsScreen(
          scopeName: group.name,
          since: group.proofModeSince ?? DateTime.now(),
          onCreate: (options) async {
            final params = <String, String>{
              if (options.period == ProofExportPeriod.all)
                'since': '1970-01-01T00:00:00',
              if (options.period == ProofExportPeriod.custom &&
                  options.customFrom != null)
                'since': options.customFrom!.toUtc().toIso8601String(),
              if (options.period == ProofExportPeriod.custom &&
                  options.customTo != null)
                'until': options.customTo!.toUtc().toIso8601String(),
              'include_media': '${options.includeMedia}',
            };
            final bytes = await ref
                .read(apiClientProvider)
                .getBytes(
                  '/groups/${widget.groupId}/proof-export?${Uri(queryParameters: params).query}',
                );
            final dir = await getTemporaryDirectory();
            final stamp = DateFormat('yyyyMMdd-HHmm').format(DateTime.now());
            final file = File(
              '${dir.path}/pokou-preuve-${widget.groupId}-$stamp.pdf',
            );
            return file.writeAsBytes(bytes, flush: true);
          },
        ),
      ),
    );
  }

  /// Garder un sticker reçu dans un groupe.
  ///
  /// L'image appartient au pack, jamais à celui qui l'enregistre : c'est le
  /// serveur qui vérifie qu'on avait le droit de la voir, et qu'il s'agit
  /// bien d'un sticker et non d'une photo quelconque.
  Future<void> _saveSticker(int mediaAssetId) async {
    final messenger = ScaffoldMessenger.of(context);
    try {
      await ref.read(stickerPanelProvider.notifier).saveReceived(mediaAssetId);
      messenger.showSnackBar(SnackBar(content: Text(_l.stickerSaved)));
    } on ApiException catch (error) {
      messenger.showSnackBar(
        SnackBar(
          content: Text(
            error.statusCode == 409 ? _l.stickerLimitReached : error.message,
          ),
        ),
      );
    } catch (_) {
      messenger.showSnackBar(SnackBar(content: Text(_l.stickerSendFailed)));
    }
  }

  /// Ce qui suit le « @ » en cours de frappe — le sélecteur « Mentionner »
  /// s'ouvre tant qu'il n'est pas nul.
  String? _mentionQuery;

  void _onInputChanged() {
    final mention = mentionQueryAt(_inputController.value);
    if (mention != _mentionQuery) setState(() => _mentionQuery = mention);
    final hasText = _inputController.text.trim().isNotEmpty;
    final next = _composerMachine.onTextChanged(
      _composer,
      _inputController.text,
    );
    // Comparé avant de reconstruire : sans ce test, chaque lettre d'un
    // message ordinaire redessinerait l'écran alors que rien n'a changé.
    final emoji = trailingEmoji(_inputController.text) ?? '';
    if (hasText == _hasText && next == _composer && emoji == _trailingEmoji) {
      return;
    }
    if (hasText != _hasText) HapticFeedback.selectionClick();
    setState(() {
      _hasText = hasText;
      _composer = next;
      _trailingEmoji = emoji;
    });
  }

  /// Bascule entre le clavier et le panneau.
  ///
  /// L'un ferme l'autre : les deux à la fois occuperaient tout l'écran et
  /// la conversation disparaîtrait.
  void _toggleEmoji() {
    if (_emojiOpen) {
      _inputFocus.requestFocus();
      _closePanelForKeyboard();
      return;
    }
    _panelCloseTimer?.cancel();
    // Le clavier se retire AVANT que le panneau ne s'ouvre, sinon les deux
    // se superposent le temps de l'animation. Le panneau, lui, ne montre
    // que la place que le clavier libère (voir ComposerPanel) : la barre
    // ne bouge pas.
    FocusScope.of(context).unfocus();
    // Certains claviers Android restent affichés après la perte du focus :
    // le panneau, une fois posé à pleine hauteur, s'empilait alors sur eux
    // et semblait coincé. On les congédie explicitement.
    unawaited(SystemChannels.textInput.invokeMethod<void>('TextInput.hide'));
    setState(() => _emojiOpen = true);
  }

  /// Le champ reprend le focus alors que le panneau est ouvert (réponse,
  /// modification, retour d'une autre page) : le clavier va monter, le
  /// panneau doit lui céder la place. Sans cela, il restait affiché sous le
  /// clavier — ou par-dessus la conversation — jusqu'à un nouvel appui sur
  /// le bouton emoji.
  void _onInputFocusChanged() {
    if (!_inputFocus.hasFocus || !_emojiOpen) return;
    if (_panelCloseTimer?.isActive ?? false) return;
    _closePanelForKeyboard();
  }

  Timer? _panelCloseTimer;

  /// Retour au clavier : le panneau reste le temps que le clavier monte,
  /// en ne montrant que la place qu'il ne couvre pas encore. Le retirer
  /// tout de suite ferait tomber la barre, puis remonter avec le clavier.
  void _closePanelForKeyboard() {
    _panelCloseTimer?.cancel();
    _panelCloseTimer = Timer(const Duration(milliseconds: 400), () {
      if (mounted) setState(() => _emojiOpen = false);
    });
  }

  /// Retire un caractère depuis le panneau — un emoji peut occuper
  /// plusieurs unités de code, et `length - 1` en couperait un en deux.
  void _emojiBackspace() {
    final value = _inputController.value;
    final offset = value.selection.baseOffset;
    if (offset <= 0) return;
    final avant = value.text.substring(0, offset);
    final apres = value.text.substring(offset);
    final caracteres = avant.characters;
    if (caracteres.isEmpty) return;
    final tronque = caracteres.skipLast(1).toString();
    _inputController.value = TextEditingValue(
      text: tronque + apres,
      selection: TextSelection.collapsed(offset: tronque.length),
    );
  }

  /// Le panneau reste OUVERT après l'envoi : on en envoie souvent
  /// plusieurs d'affilée.
  Future<void> _sendSticker(Sticker sticker) async {
    ref.read(stickerPanelProvider.notifier).noteSent(sticker);
    await ref
        .read(groupChatControllerProvider(widget.groupId).notifier)
        .sendExistingMedia(
          mediaAssetId: sticker.mediaId,
          messageType: 'STICKER',
        );
    _scrollToBottom();
  }

  /// Un sticker Pokoumoji : un message à part, jamais dans un texte.
  Future<void> _sendPokoumojiSticker(PokoumojiEntry entry) async {
    await ref
        .read(groupChatControllerProvider(widget.groupId).notifier)
        .send(entry.fallback, pokoumoji: pokoumojiSticker(entry));
    _scrollToBottom();
  }

  /// La hauteur du clavier pendant qu'il est visible — le panneau la
  /// reprendra une fois qu'il aura disparu.
  void _rememberKeyboardHeight(BuildContext context) {
    final inset = MediaQuery.viewInsetsOf(context).bottom;
    if (inset > 120 && inset != _keyboardHeight) {
      _keyboardHeight = inset;
    }
    KeyboardHeight.remember(inset);
  }

  /// Le nom d'un auteur, même règle que partout (voir
  /// api/app/utils/identity.py::nom_affiche) : celui d'un compte CERTIFIÉ
  /// d'abord, puis celui de mon carnet, puis celui que le serveur donne (le
  /// nom que la personne s'est choisi, ou son numéro).
  ///
  /// Seul le dernier était affiché : quelqu'un enregistré « Tonton Kossi »
  /// apparaissait sous un nom que l'on ne reconnaissait pas.
  String _authorName(int userId, String serverName, {String? certifiedName}) {
    if (certifiedName != null && certifiedName.trim().isNotEmpty) {
      return certifiedName;
    }
    final contacts = ref.watch(contactsProvider).valueOrNull;
    if (contacts != null) {
      for (final contact in contacts) {
        if (contact.contactUserId == userId &&
            contact.displayName.trim().isNotEmpty) {
          return contact.displayName;
        }
      }
    }
    return serverName;
  }

  /// Voir ConversationScreen._maybeLoadOlder — même geste, même règle.
  Future<void> _maybeLoadOlder() async {
    if (!_scrollController.hasClients) return;
    final position = _scrollController.position;
    if (position.pixels > 400) return;
    final current = ref.read(groupChatControllerProvider(widget.groupId));
    if (!current.hasOlder || current.loadingOlder) return;
    final fromBottom = position.maxScrollExtent - position.pixels;
    await ref
        .read(groupChatControllerProvider(widget.groupId).notifier)
        .loadOlder();
    if (!mounted) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_scrollController.hasClients) return;
      final after = _scrollController.position;
      _scrollController.jumpTo(
        (after.maxScrollExtent - fromBottom).clamp(0.0, after.maxScrollExtent),
      );
    });
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_scrollController.hasClients) return;
      // Voir conversation_screen.dart::_holdScrollUntil.
      final hold = _holdScrollUntil;
      if (hold != null && DateTime.now().isBefore(hold)) return;
      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOut,
      );
    });
  }

  Future<void> _send() async {
    final text = _inputController.text;
    if (text.trim().isEmpty) return;
    final rich = PokoumojiComposer.encode(
      text,
      PokoumojiRuntime.instance.catalogue.value,
    );
    if (rich != null && rich.errors.isNotEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(L.of(context).pokoumojiTooMany)));
      return;
    }
    final replyTo = _replyingTo;
    _inputController.clear();
    setState(() => _replyingTo = null);
    await ref
        .read(groupChatControllerProvider(widget.groupId).notifier)
        .send(
          rich?.plainText ?? text,
          replyTo: replyTo,
          pokoumoji: rich?.message,
        );
    _scrollToBottom();
  }

  /// Une image ou un GIF venu du clavier : envoyé comme une photo.
  Future<void> _sendInsertedContent(KeyboardInsertedContent content) async {
    final bytes = content.data;
    if (bytes == null || bytes.isEmpty) return;
    final extension = content.mimeType.split('/').last;
    final directory = await getTemporaryDirectory();
    final file = File(
      '${directory.path}/clavier-${DateTime.now().millisecondsSinceEpoch}.$extension',
    );
    await file.writeAsBytes(bytes, flush: true);
    await _sendMediaFile(
      path: file.path,
      bytes: bytes,
      filename: file.uri.pathSegments.last,
      mimeType: content.mimeType,
      messageType: 'IMAGE',
    );
  }

  Future<void> _sendMediaFile({
    required String path,
    required List<int> bytes,
    required String filename,
    required String mimeType,
    required String messageType,
    String? caption,
    bool viewOnce = false,
  }) async {
    await ref
        .read(groupChatControllerProvider(widget.groupId).notifier)
        .sendMedia(
          path: path,
          bytes: bytes,
          filename: filename,
          mimeType: mimeType,
          messageType: messageType,
          caption: caption,
          viewOnce: viewOnce,
        );
    _scrollToBottom();
  }

  Future<bool> _ensurePermission(Permission permission) async {
    final status = await permission.request();
    if (!status.isGranted && mounted) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(_l.convPermissionDenied)));
    }
    return status.isGranted;
  }

  /// Un GIF, depuis les fichiers de l'appareil.
  ///
  /// Le même chemin que dans une conversation à deux : pas de catalogue en
  /// ligne, pas de clé d'API, rien qui sorte. Le bouton du panneau dit donc
  /// ce qu'il fait — ouvrir un fichier.
  Future<void> _pickAndSendGif() async {
    final result = await FilePicker.pickFiles(
      type: FileType.custom,
      allowedExtensions: const ['gif'],
    );
    final picked = result?.files.single;
    if (picked == null || picked.path == null) return;
    await _sendMediaFile(
      path: picked.path!,
      bytes: await File(picked.path!).readAsBytes(),
      filename: picked.name,
      // Le type EXACT : en `application/octet-stream`, le GIF s'afficherait
      // comme un document à télécharger.
      mimeType: 'image/gif',
      // IMAGE et non DOCUMENT : c'est ce qui le fait rendre par
      // `Image.file`, qui anime les GIF sans rien demander.
      messageType: 'IMAGE',
    );
  }

  Future<void> _pickAndSendDocument() async {
    final result = await FilePicker.pickFiles(type: FileType.any);
    final picked = result?.files.single;
    if (picked == null || picked.path == null) return;
    final bytes = await File(picked.path!).readAsBytes();
    await _sendMediaFile(
      path: picked.path!,
      bytes: bytes,
      filename: picked.name,
      mimeType: lookupMimeType(picked.name) ?? 'application/octet-stream',
      messageType: 'DOCUMENT',
    );
  }

  Future<void> _pickImage(ImageSource source) async {
    if (source == ImageSource.camera &&
        !await _ensurePermission(Permission.camera)) {
      return;
    }
    final picked = await ImagePicker().pickImage(source: source);
    if (picked == null || !mounted) return;
    await _prepareAndSendImages([File(picked.path)]);
  }

  /// L'aperçu avant l'envoi (plusieurs photos, légendes, texte, HD, vue
  /// unique), puis un message par photo. Revenir en arrière annule.
  Future<void> _prepareAndSendImages(List<File> files) async {
    final prepared = await openMediaComposer(
      context,
      files: files,
      recipientName: widget.groupName,
      quality: ref.read(appSettingsProvider).imageUploadQuality,
    );
    if (prepared == null) return;
    for (final item in prepared) {
      await _sendMediaFile(
        path: item.file.path,
        bytes: await item.file.readAsBytes(),
        filename: item.name,
        mimeType: item.mime,
        messageType: 'IMAGE',
        caption: item.caption,
        viewOnce: item.viewOnce,
      );
    }
  }

  /// Discussions · 2 — « Joindre à {nom} » : Galerie / Caméra / Document /
  /// Sondage, et « Cagnotte Kory » seulement dans un pays où Kory est ouvert
  /// (jamais en Lot 1). Le sondage de groupe est chiffré comme le reste des
  /// messages (voir group_poll.dart).
  Future<void> _showAttachmentSheet() async {
    final hasKory = ref.read(currentCountryConfigProvider).has('kory');
    final choice = await showAttachSheet(
      context,
      targetName: widget.groupName,
      offerPoll: true,
      offerKory: hasKory,
    );
    switch (choice) {
      case AttachChoice.document:
        await _pickAndSendDocument();
      case AttachChoice.gallery:
        await _pickGalleryMedia();
      case AttachChoice.camera:
        await _pickImage(ImageSource.camera);
      case AttachChoice.kory:
        if (mounted)
          await openKoryCreate(context, ref, groupId: widget.groupId);
      case AttachChoice.poll:
        await _createPoll();
      case AttachChoice.location:
        await _shareLocation();
      case AttachChoice.event:
        await _shareEvent();
      // Jamais proposé dans un groupe (offerContact reste faux).
      case AttachChoice.contact:
      case null:
        break;
    }
  }

  /// La photo de l'auteur d'une bulle : celle du message, sinon celle de la
  /// liste des membres (lue par CE lecteur, donc avec la règle exacte du
  /// réglage « Photo de profil » — un événement diffusé n'a que les photos
  /// publiques).
  MediaMeta? _senderAvatar(GroupMessage message) {
    final own = message.senderAvatar;
    if (own != null) return own;
    final members =
        ref.read(groupChatControllerProvider(widget.groupId)).group?.members ??
        const <GroupMember>[];
    for (final member in members) {
      if (member.userId == message.senderId) return member.avatar;
    }
    return null;
  }

  /// « Répondre en privé » : seulement dans Annonces, et si la communauté
  /// l'autorise (« Réponses privées aux annonces », COM-11).
  bool get _offersPrivateReply {
    final group = ref.read(groupChatControllerProvider(widget.groupId)).group;
    return group != null &&
        group.isAnnouncement &&
        group.communityPrivateReplies;
  }

  /// Ouvre l'accueil de la communauté du groupe (COM-22 → COM-19).
  void _openCommunity(Group group) {
    final id = group.communityId;
    if (id == null) return;
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) =>
            CommunityDetailScreen(communityId: id, myUserId: widget.myUserId),
      ),
    );
  }

  /// Le nom de l'auteur ; dans Annonces, « Edem K. · admin » (COM-10, COM-20).
  String _announcerLabel(Group? group, GroupMessage message) {
    final name = _authorName(
      message.senderId,
      message.senderName,
      certifiedName: message.senderCertifiedName,
    );
    if (group == null || !group.isAnnouncement) return name;
    final role = group.members
        .where((member) => member.userId == message.senderId)
        .map((member) => member.role)
        .firstOrNull;
    return role == 'OWNER' || role == 'ADMIN'
        ? '$name · ${_l.comAdminTag}'
        : name;
  }

  /// Écrire à un membre, à deux. Le serveur l'autorise : partager un
  /// groupe suffit pour joindre quelqu'un (messages.py::_require_reachable,
  /// règle 4). Son numéro, lui, ne vient jamais du groupe.
  Future<void> _messageMember(int userId, String name) async {
    if (userId == widget.myUserId || !mounted) return;
    await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => ConversationScreen(
          myUserId: widget.myUserId,
          contactUserId: userId,
          contactName: name,
        ),
      ),
    );
  }

  /// Un évènement dans le groupe, chiffré comme une position.
  Future<void> _shareEvent() async {
    final event = await composeEvent(context);
    if (event == null || !mounted) return;
    try {
      await ref
          .read(groupChatControllerProvider(widget.groupId).notifier)
          .shareEvent(event);
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            error is ApiException ? error.message : _l.convAttachmentFailed,
          ),
        ),
      );
    }
  }

  /// Ma position actuelle dans le groupe, chiffrée comme un texte.
  Future<void> _shareLocation() async {
    final place = await pickLocationToShare(context, ref);
    if (place == null || !mounted) return;
    try {
      await ref
          .read(groupChatControllerProvider(widget.groupId).notifier)
          .shareLocation(
            latitude: place.latitude,
            longitude: place.longitude,
            label: place.label,
          );
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            error is ApiException ? error.message : _l.chatXLocationFailed,
          ),
        ),
      );
    }
  }

  /// Discussions · 20 — un sondage dans un groupe : même rédaction qu'en
  /// discussion à deux (showPollComposer).
  Future<void> _createPoll() async {
    final draft = await showPollComposer(context);
    if (draft == null || !mounted) return;
    try {
      await ref
          .read(groupChatControllerProvider(widget.groupId).notifier)
          .createPoll(
            question: draft.question,
            options: draft.options,
            allowsMultiple: draft.allowsMultiple,
          );
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            error is ApiException ? error.message : _l.groupPollSendFailed,
          ),
        ),
      );
    }
  }

  /// Un seul sélecteur pour la galerie : image ou vidéo — voir
  /// conversation_screen.dart::_pickGalleryMedia, même logique.
  Future<void> _pickGalleryMedia() async {
    final picked = await ImagePicker().pickMultipleMedia();
    if (picked.isEmpty || !mounted) return;
    final images = <File>[];
    for (final item in picked) {
      final mime = lookupMimeType(item.path) ?? '';
      if (mime.startsWith('video/')) {
        await _sendMediaFile(
          path: item.path,
          bytes: await item.readAsBytes(),
          filename: item.name,
          mimeType: mime,
          messageType: 'VIDEO',
        );
      } else {
        images.add(File(item.path));
      }
    }
    if (images.isNotEmpty && mounted) await _prepareAndSendImages(images);
  }

  Future<void> _beginRecording() async {
    if (!await _ensurePermission(Permission.microphone)) {
      if (mounted) setState(() => _composer = const ComposerState());
      return;
    }
    if (!await _voice.start() && mounted) {
      setState(() => _composer = const ComposerState());
    }
  }

  Future<void> _finishRecording(ComposerRelease action) async {
    switch (action) {
      case ComposerRelease.cancel:
        await _voice.cancel();
      case ComposerRelease.send:
        await _sendRecording();
      case ComposerRelease.none:
        break;
    }
  }

  Future<void> _sendRecording() async {
    final elapsed = _voice.elapsed;
    final file = await _voice.stop();
    if (file == null) return;
    // Une note d'une demi-seconde est un effleurement, pas un message.
    if (elapsed < const Duration(seconds: 1)) {
      unawaited(file.delete());
      return;
    }
    await _sendMediaFile(
      path: file.path,
      bytes: await file.readAsBytes(),
      filename: 'note_vocale.m4a',
      mimeType: 'audio/mp4',
      messageType: 'AUDIO',
    );
    unawaited(file.delete());
  }

  // ---------------------------------------------------------------- appels

  /// Lance OU rejoint l'appel du groupe : le serveur renvoie le salon de
  /// l'appel déjà en cours s'il y en a un (`joined_existing`), sinon il en
  /// ouvre un nouveau et sonne chez tous les membres. Le bandeau
  /// « Rejoindre » passe par ici aussi — jamais par le nom de salon mémorisé,
  /// qui pourrait désigner un appel terminé entre-temps.
  Future<void> _startOrJoinCall({required bool withVideo}) async {
    if (_startingCall) return;
    setState(() => _startingCall = true);
    final group = ref.read(groupChatControllerProvider(widget.groupId)).group;
    try {
      final token = await ref
          .read(callRepositoryProvider)
          .startGroupCall(
            widget.groupId,
            isVideo: withVideo,
            memberUserIds: [
              for (final member in group?.members ?? const <GroupMember>[])
                if (member.userId != widget.myUserId) member.userId,
            ],
          );
      if (!mounted) return;
      setState(() => _startingCall = false);
      await Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) => CallScreen(
            livekitUrl: token.livekitUrl,
            token: token.token,
            room: token.room,
            otherParticipantIds: token.participantIds,
            startWithVideo: withVideo,
            groupId: widget.groupId,
            title: widget.groupName,
            joiningExistingCall: token.joinedExisting,
            groupMembers: [
              for (final member in group?.members ?? const <GroupMember>[])
                if (member.userId != widget.myUserId)
                  (userId: member.userId, displayName: member.displayName),
            ],
          ),
        ),
      );
      if (!mounted) return;
      ref.invalidate(activeGroupCallProvider(widget.groupId));
    } on CallEncryptionException catch (error) {
      if (!mounted) return;
      setState(() => _startingCall = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            error.message.isEmpty ? _l.contactCallFailed : error.message,
          ),
        ),
      );
    } catch (_) {
      if (!mounted) return;
      setState(() => _startingCall = false);
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(_l.contactCallFailed)));
    }
  }

  // ---------------------------------------------------------------- membres

  Future<void> _showGroupSheet(Group? group) async {
    if (group == null) return;
    // Discussions · 8 — un écran « Infos du groupe », qui rend le geste
    // choisi ; les méthodes qui l'exécutent restent celles de cet écran.
    final action = await Navigator.of(context).push<String>(
      MaterialPageRoute(
        builder: (_) =>
            GroupInfoScreen(group: group, myUserId: widget.myUserId),
      ),
    );

    if (!mounted || action == null) return;
    if (action == 'call:audio' || action == 'call:video') {
      await _startOrJoinCall(withVideo: action == 'call:video');
    } else if (action == 'report') {
      final recent = await recentGroupForReport(
        ref,
        groupId: widget.groupId,
        myUserId: widget.myUserId,
      );
      if (!mounted) return;
      await showReportSheet(
        context,
        ref,
        title: _l.reportGroupNamed(group.name),
        groupId: widget.groupId,
        recentMessages: recent,
      );
    } else if (action == 'proof') {
      await _toggleProofMode(group);
    } else if (action == 'proof:export') {
      await _openExportOptions(group);
    } else if (action == 'add') {
      await _addMembers(group);
    } else if (action == 'leave') {
      await _leave();
    } else if (action == 'delete') {
      await _deleteGroup();
    } else if (action.startsWith('dm:')) {
      final userId = int.tryParse(action.substring(3));
      final member = group.members.where((m) => m.userId == userId).firstOrNull;
      if (userId != null && member != null && mounted) {
        await _messageMember(userId, member.displayName);
      }
    } else if (action == 'starred') {
      await _openStarred();
    } else if (action == 'search') {
      final messageId = await Navigator.of(context).push<String>(
        MaterialPageRoute(
          builder: (_) =>
              GroupSearchScreen(groupId: widget.groupId, groupName: group.name),
        ),
      );
      if (messageId != null && mounted) {
        await Future<void>.delayed(const Duration(milliseconds: 120));
        if (mounted) await _revealMessage(messageId);
      }
    } else if (action == 'wallpaper') {
      await Navigator.of(context).push(
        MaterialPageRoute<void>(
          builder: (_) => ChatWallpaperScreen(
            scope: scopeForGroup(widget.groupId),
            chatName: group.name,
          ),
        ),
      );
    } else if (action == 'manage') {
      // « Gérer le groupe » peut rendre la main avec un geste qui vit ici
      // (lien d'invitation, mode preuve).
      final next = await Navigator.of(context).push<String>(
        MaterialPageRoute(
          builder: (_) => GroupSettingsScreen(groupId: widget.groupId),
        ),
      );
      if (mounted) {
        await ref
            .read(groupChatControllerProvider(widget.groupId).notifier)
            .refreshGroup();
      }
      if (!mounted) return;
      if (next == 'invite') await _manageInviteLink(group);
      if (next == 'proof') await _toggleProofMode(group);
    } else if (action == 'rename') {
      await _renameGroup(group);
    } else if (action == 'photo') {
      await _changeGroupPhoto();
    } else if (action == 'photo:clear') {
      await _clearGroupPhoto();
    } else if (action == 'invite') {
      await _manageInviteLink(group);
    } else if (action.startsWith('remove:')) {
      final userId = int.tryParse(action.substring('remove:'.length));
      if (userId != null) {
        await ref
            .read(groupChatControllerProvider(widget.groupId).notifier)
            .removeMember(userId);
      }
    } else if (action.startsWith('role:')) {
      final parts = action.split(':');
      final userId = int.tryParse(parts[1]);
      if (userId != null) {
        await ref
            .read(groupChatControllerProvider(widget.groupId).notifier)
            .setMemberRole(userId: userId, role: parts[2]);
      }
    }
  }

  Future<void> _renameGroup(Group group) async {
    final controller = TextEditingController(text: group.name);
    final newName = await showPokouSheet<String>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(borderRadius: AppRadius.bottomSheet),
      builder: (sheetContext) => Padding(
        padding: EdgeInsets.only(
          left: 20,
          right: 20,
          top: 20,
          bottom: MediaQuery.of(sheetContext).viewInsets.bottom + 20,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              _l.groupName,
              style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
            ),
            const SizedBox(height: 16),
            TextField(
              contextMenuBuilder: pokouContextMenuBuilder,
              controller: controller,
              autofocus: true,
              maxLength: 255,
              decoration: const InputDecoration(counterText: ''),
              onSubmitted: (value) => Navigator.pop(sheetContext, value),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () => Navigator.pop(sheetContext, controller.text),
              child: Text(_l.actionSave),
            ),
          ],
        ),
      ),
    );
    controller.dispose();
    if (newName == null || newName.trim().isEmpty || !mounted) return;
    await ref
        .read(groupChatControllerProvider(widget.groupId).notifier)
        .rename(newName.trim());
  }

  Future<void> _changeGroupPhoto() async {
    final source = await showPokouSheet<ImageSource>(
      scrollable: true,
      context: context,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(borderRadius: AppRadius.bottomSheet),
      builder: (sheetContext) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: Icon(
                Icons.photo_library,
                color: AppColors.accentPrimaryDark,
              ),
              title: Text(_l.profileGallery),
              onTap: () => Navigator.pop(sheetContext, ImageSource.gallery),
            ),
            ListTile(
              leading: Icon(
                Icons.camera_alt,
                color: AppColors.accentPrimaryDark,
              ),
              title: Text(_l.convAttachCamera),
              onTap: () => Navigator.pop(sheetContext, ImageSource.camera),
            ),
          ],
        ),
      ),
    );
    if (source == null || !mounted) return;

    final picked = await ImagePicker().pickImage(
      source: source,
      imageQuality: ref.read(appSettingsProvider).imageUploadQuality,
    );
    if (picked == null || !mounted) return;
    final bytes = await picked.readAsBytes();
    if (!mounted) return;
    final cropped = await cropSquareImage(context, bytes);
    if (cropped == null || !mounted) return;

    await ref
        .read(groupChatControllerProvider(widget.groupId).notifier)
        .changePhoto(bytes: cropped, filename: picked.name);
  }

  Future<void> _clearGroupPhoto() => ref
      .read(groupChatControllerProvider(widget.groupId).notifier)
      .clearPhoto();

  /// Le lien est une autorisation à lui seul : on le montre, on le copie, et
  /// on peut le régénérer — seul moyen de révoquer un lien déjà diffusé.
  Future<void> _manageInviteLink(Group group) async {
    final controller = ref.read(
      groupChatControllerProvider(widget.groupId).notifier,
    );
    var code = group.inviteCode;
    code ??= await controller.createInviteLink();
    if (code == null || !mounted) return;

    final link = inviteLinkFor(code);
    final action = await showPokouSheet<String>(
      scrollable: true,
      context: context,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(borderRadius: AppRadius.bottomSheet),
      builder: (sheetContext) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 4),
              child: Text(
                _l.groupInviteLink,
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 16,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
              child: Text(
                link,
                style: TextStyle(fontSize: 13, color: AppColors.textSecondary),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                // Depuis les App Links (voir core/deeplink/), toucher ce
                // lien sur un téléphone où Pokou est installé rejoint le
                // groupe directement, sans coller le code à la main.
                _l.groupInviteLinkBody,
                style: TextStyle(
                  fontSize: 12,
                  color: AppColors.textMuted,
                  height: 1.4,
                ),
              ),
            ),
            const SizedBox(height: 8),
            ListTile(
              leading: Icon(
                Icons.share_outlined,
                color: AppColors.accentPrimaryDark,
              ),
              title: Text(_l.actionShare),
              onTap: () => Navigator.pop(sheetContext, 'share'),
            ),
            ListTile(
              leading: Icon(Icons.copy, color: AppColors.accentPrimaryDark),
              title: Text(_l.groupCopyLink),
              onTap: () => Navigator.pop(sheetContext, 'copy'),
            ),
            ListTile(
              leading: Icon(
                Icons.autorenew,
                color: AppColors.accentPrimaryDark,
              ),
              title: Text(_l.groupRegenLink),
              onTap: () => Navigator.pop(sheetContext, 'rotate'),
            ),
            ListTile(
              leading: const Icon(
                Icons.link_off,
                color: AppColors.semanticError,
              ),
              title: Text(
                _l.groupDisableLink,
                style: TextStyle(color: AppColors.semanticError),
              ),
              onTap: () => Navigator.pop(sheetContext, 'revoke'),
            ),
          ],
        ),
      ),
    );
    if (!mounted || action == null) return;

    if (action == 'share') {
      await Share.share(
        '${widget.groupName} — Rejoignez notre groupe sur Pokou Messenger : $link',
        subject: widget.groupName,
      );
    } else if (action == 'copy') {
      await Clipboard.setData(ClipboardData(text: link));
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(_l.groupLinkCopied)));
      }
    } else if (action == 'rotate') {
      await controller.createInviteLink();
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(_l.groupNewLinkCreated)));
      }
    } else if (action == 'revoke') {
      await controller.revokeInviteLink();
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(_l.groupLinkDisabled)));
      }
    }
  }

  Future<void> _addMembers(Group group) async {
    final contacts = await ref.read(contactsProvider.future);
    final memberIds = group.members.map((member) => member.userId).toSet();
    final candidates = contacts
        .where(
          (contact) =>
              contact.isRegistered &&
              contact.contactUserId != null &&
              !memberIds.contains(contact.contactUserId),
        )
        .toList();
    if (!mounted) return;
    if (candidates.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(_l.groupAllContactsIn)));
      return;
    }

    final picked = <int>{};
    final confirmed = await showPokouSheet<bool>(
      context: context,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(borderRadius: AppRadius.bottomSheet),
      isScrollControlled: true,
      builder: (sheetContext) => SafeArea(
        child: StatefulBuilder(
          builder: (context, setSheetState) => Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: EdgeInsets.fromLTRB(20, 20, 20, 8),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    _l.groupAddToGroup,
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                ),
              ),
              Flexible(
                child: ListView(
                  shrinkWrap: true,
                  children: [
                    for (final contact in candidates)
                      CheckboxListTile(
                        value: picked.contains(contact.contactUserId),
                        title: Text(contact.displayName),
                        onChanged: (checked) => setSheetState(() {
                          checked == true
                              ? picked.add(contact.contactUserId!)
                              : picked.remove(contact.contactUserId);
                        }),
                      ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16),
                child: SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: picked.isEmpty
                        ? null
                        : () => Navigator.pop(sheetContext, true),
                    child: Text(_l.actionAdd),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );

    if (confirmed != true || picked.isEmpty || !mounted) return;
    try {
      final resultat = await ref
          .read(groupRepositoryProvider)
          .inviteMembers(groupId: widget.groupId, userIds: picked.toList());
      ref.invalidate(myGroupsProvider);
      if (!mounted) return;
      // « Invitations envoyées », et non « membres ajoutés » : ils ne le sont
      // pas encore, et annoncer le contraire ferait chercher dans la liste
      // des membres des gens qui n'ont rien accepté.
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(_l.groupInvitesSent(resultat.invited))),
      );
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(_l.groupAddFailed)));
    }
  }

  Future<void> _deleteGroup() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(_l.groupDeleteTitle(widget.groupName)),
        content: Text(_l.groupDeleteBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: Text(_l.actionCancel),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: Text(
              _l.groupDelete,
              style: TextStyle(color: AppColors.semanticError),
            ),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;
    final ok = await ref
        .read(groupChatControllerProvider(widget.groupId).notifier)
        .deleteGroup();
    ref.invalidate(myGroupsProvider);
    ref.invalidate(discussionsProvider);
    if (!mounted || !ok) return;
    Navigator.of(context).maybePop();
  }

  Future<void> _leave() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(_l.groupLeaveTitle),
        content: Text(_l.groupLeaveBody(widget.groupName)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: Text(_l.actionCancel),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: Text(
              _l.groupLeaveAction,
              style: TextStyle(color: AppColors.semanticError),
            ),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;

    final ok = await ref
        .read(groupChatControllerProvider(widget.groupId).notifier)
        .leave(widget.myUserId);
    ref.invalidate(myGroupsProvider);
    if (!mounted || !ok) return;
    Navigator.of(context).maybePop();
  }

  // ------------------------------------------------------------------- vue

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(groupChatControllerProvider(widget.groupId));
    final receipts = ref.watch(groupReceiptsProvider(widget.groupId));
    final group = state.group;
    final starredIds = ref.watch(starredControllerProvider(_starKey));
    ref.watch(pinsControllerProvider(_pinScope));
    final activePins = ref
        .read(pinsControllerProvider(_pinScope).notifier)
        .active;
    // Pendant que le clavier est là — c'est le seul moment où sa hauteur
    // est lisible, et le panneau en aura besoin une fois qu'il aura
    // disparu.
    _rememberKeyboardHeight(context);
    _scrollToBottom();

    return PopScope(
      // Retour avec le panneau emoji ouvert : on ferme le panneau, comme
      // on fermerait le clavier — quitter la conversation à la place
      // surprenait, et le brouillon semblait perdu.
      canPop: !_emojiOpen,
      onPopInvokedWithResult: (didPop, _) {
        if (didPop || !_emojiOpen) return;
        _panelCloseTimer?.cancel();
        setState(() => _emojiOpen = false);
      },
      child: Scaffold(
        backgroundColor: AppColors.chatBackground,
        body: ChatWallpaper(
          scope: scopeForGroup(widget.groupId),
          // Même traitement qu'en 1:1 : la barre gère l'encoche elle-même pour
          // que son blanc monte jusqu'en haut, sinon le motif réapparaît dans
          // la bande de statut au-dessus d'elle.
          child: SafeArea(
            top: false,
            // Panneau ouvert : il couvre lui-même le bas de l'écran.
            bottom: !_emojiOpen,
            child: Column(
              children: [
                Container(
                  color: AppColors.surface,
                  padding: EdgeInsets.only(
                    top: MediaQuery.paddingOf(context).top,
                  ),
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(8, 8, 16, 8),
                    child: Row(
                      children: [
                        _ChatIconButton(
                          icon: Icons.arrow_back,
                          onPressed: () => Navigator.of(context).maybePop(),

                          tooltip: L.of(context).a11yBack,
                        ),
                        const SizedBox(width: 4),
                        Expanded(
                          child: InkWell(
                            borderRadius: BorderRadius.circular(AppRadius.md),
                            onTap: () => _showGroupSheet(group),
                            child: Row(
                              children: [
                                // La photo du groupe : elle n'apparaissait
                                // pas, l'en-tête montrait toujours l'icône.
                                group?.avatar != null
                                    ? ContactAvatar(
                                        avatar: group!.avatar,
                                        displayName: group.name,
                                        size: 36,
                                      )
                                    : Container(
                                        width: 36,
                                        height: 36,
                                        decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          color: AppColors.surfaceElevated,
                                        ),
                                        child: Icon(
                                          Icons.groups,
                                          size: 20,
                                          color: AppColors.textMuted,
                                        ),
                                      ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        group?.name ?? widget.groupName,
                                        style: TextStyle(
                                          fontWeight: FontWeight.w600,
                                          fontSize: 16,
                                          color: AppColors.textPrimary,
                                        ),
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                      // Discussions · 1 — « 9 membres », et
                                      // non la liste des prénoms : elle ne
                                      // tient pas sur une ligne passé 4.
                                      if (group != null &&
                                          group.communityId != null &&
                                          group.communityName != null)
                                        // COM-10 : « Communauté · N membres » sous
                                        // Annonces. COM-22 : le nom de la
                                        // communauté, qui ramène à son accueil.
                                        GestureDetector(
                                          behavior: HitTestBehavior.opaque,
                                          onTap: group.isAnnouncement
                                              ? null
                                              : () => _openCommunity(group),
                                          child: Row(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              Flexible(
                                                child: Text(
                                                  group.isAnnouncement
                                                      ? _l.comAnnouncementsHeader(
                                                          group.communityName!,
                                                          group.memberCount,
                                                        )
                                                      : group.communityName!,
                                                  maxLines: 1,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  style: TextStyle(
                                                    color: group.isAnnouncement
                                                        ? AppColors
                                                              .textSecondary
                                                        : AppColors
                                                              .accentPrimary,
                                                    fontSize: 11,
                                                    fontWeight:
                                                        group.isAnnouncement
                                                        ? FontWeight.w400
                                                        : FontWeight.w600,
                                                  ),
                                                ),
                                              ),
                                              if (!group.isAnnouncement)
                                                const Icon(
                                                  Icons.chevron_right,
                                                  size: 14,
                                                  color:
                                                      AppColors.accentPrimary,
                                                ),
                                            ],
                                          ),
                                        )
                                      else if (group != null)
                                        Text(
                                          group.proofMode
                                              // « N membres · mode preuve
                                              // actif » (maquette 5).
                                              ? _l.proofGroupHeaderSubtitle(
                                                  '${group.memberCount}',
                                                )
                                              : _l.groupInvitationMembers(
                                                  group.members.length,
                                                ),
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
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
                        ),
                        // Vidéo puis audio, dans l'ordre de la maquette.
                        _ChatIconButton(
                          icon: Icons.videocam_outlined,
                          onPressed: _startingCall
                              ? null
                              : () => _startOrJoinCall(withVideo: true),

                          tooltip: L.of(context).a11yVideoCall,
                        ),
                        _ChatIconButton(
                          icon: Icons.call_outlined,
                          onPressed: _startingCall
                              ? null
                              : () => _startOrJoinCall(withVideo: false),

                          tooltip: L.of(context).a11yVoiceCall,
                        ),
                        _ChatIconButton(
                          icon: Icons.more_vert,
                          onPressed: () => _showGroupSheet(group),

                          tooltip: L.of(context).a11yMoreOptions,
                        ),
                      ],
                    ),
                  ),
                ),
                const OfflineBanner(),
                GroupKoryBanner(groupId: widget.groupId),
                if (group?.proofMode ?? false)
                  ProofModeBanner(
                    activatedBy: group?.proofModeByName,
                    onLearnMore: () => showProofLearnMoreSheet(context),
                  ),
                _ActiveCallBanner(
                  groupId: widget.groupId,
                  onJoin: _startingCall
                      ? null
                      : () => _startOrJoinCall(withVideo: false),
                ),
                PinnedMessagesBanner(
                  pins: activePins,
                  excerptFor: _pinExcerpt,
                  onOpen: _revealMessage,
                ),
                Expanded(
                  child: !state.initialCacheLoaded
                      // L'attente a la forme d'une conversation — et seulement
                      // si elle dure : le cache se lit en quelques
                      // millisecondes.
                      ? const DelayedSkeleton(child: SkeletonBubbles())
                      : state.messages.isEmpty
                      ? ListView(
                          padding: const EdgeInsets.all(16),
                          children: [
                            const GroupEncryptionNotice(),
                            const SizedBox(height: 24),
                            Center(
                              child: Text(
                                _l.groupNoMessage,
                                style: TextStyle(
                                  color: AppColors.textSecondary,
                                ),
                              ),
                            ),
                          ],
                        )
                      : ListView.builder(
                          controller: _scrollController,
                          padding: const EdgeInsets.all(16),
                          itemCount: state.messages.length,
                          itemBuilder: (context, index) {
                            final messages = state.messages;
                            final rawMessage = messages[index];
                            // Superposition des mises à jour temps réel non
                            // portées par GroupChatController — voir
                            // _onRichContentEvent.
                            final message =
                                _patches[rawMessage.id] ?? rawMessage;
                            final isFirstInGroup =
                                index == 0 ||
                                messages[index - 1].senderId !=
                                    message.senderId;
                            final isLastInGroup =
                                index == messages.length - 1 ||
                                messages[index + 1].senderId !=
                                    message.senderId;
                            // Séparateur de date au changement de journée,
                            // même règle que dans une conversation 1:1 (voir
                            // day_separator.dart).
                            final needsDaySeparator =
                                index == 0 ||
                                isDifferentDay(
                                  messages[index - 1].createdAt,
                                  message.createdAt,
                                );
                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                // En tête du fil, une seule fois : il est le
                                // début de l'historique, pas d'une page.
                                if (index == 0 && !state.hasOlder)
                                  const GroupEncryptionNotice(),
                                if (index == 0 &&
                                    !state.hasOlder &&
                                    widget.joinedFromCommunity)
                                  _CommunityNote(
                                    icon: Icons.group_add_outlined,
                                    text: _l.comJoinedGroupNote,
                                  ),
                                if (index == 0 && state.loadingOlder)
                                  const OlderMessagesLoader(),
                                if (needsDaySeparator)
                                  DaySeparator(instant: message.createdAt),
                                // Un appel terminé se range au centre, pas en
                                // bulle : c'est un événement du groupe, pas la
                                // parole de quelqu'un. « Rappeler » relance ou
                                // rejoint l'appel en cours, exactement comme
                                // le bandeau du haut.
                                if (message.messageType == 'CALL' &&
                                    message.payload != null)
                                  CallEventRow(
                                    payload: message.payload!,
                                    isMine: message.senderId == widget.myUserId,
                                    onCallBack: ({required video}) =>
                                        _startOrJoinCall(withVideo: video),
                                  )
                                // La vie d'une collecte Kory du groupe :
                                // écrite par le serveur, en carte discrète.
                                else if (isKoryActivity(message.payload))
                                  KoryActivityRow(payload: message.payload!)
                                else if ((message.payload?['kind']) ==
                                    'proof_mode')
                                  ProofModeNotice(
                                    text: message.payload?['enabled'] == true
                                        ? _l.proofModeOn(
                                            _authorName(
                                              message.senderId,
                                              message.senderName,
                                            ),
                                          )
                                        : _l.proofModeOff(
                                            _authorName(
                                              message.senderId,
                                              message.senderName,
                                            ),
                                          ),
                                  )
                                else if (message.tombstone)
                                  DeletedMessageBubble(
                                    key: _keyFor(message.id),
                                    isMine: message.senderId == widget.myUserId,
                                  )
                                else if (message.deletedAt != null)
                                  ProofKeptMessage(
                                    key: _keyFor(message.id),
                                    author: _authorName(
                                      message.senderId,
                                      message.senderName,
                                      certifiedName:
                                          message.senderCertifiedName,
                                    ),
                                    content: message.content,
                                    isMine: message.senderId == widget.myUserId,
                                  )
                                else if (message.originalContent != null)
                                  // Modifié en mode preuve (maquette 14) : la
                                  // version d'origine reste lisible de tous.
                                  ProofKeptMessage(
                                    key: _keyFor(message.id),
                                    author: _authorName(
                                      message.senderId,
                                      message.senderName,
                                      certifiedName:
                                          message.senderCertifiedName,
                                    ),
                                    content: message.content,
                                    original: message.originalContent,
                                    editedAt: message.editedAt,
                                    isMine: message.senderId == widget.myUserId,
                                  )
                                else
                                  KeyedSubtree(
                                    key: _keyFor(message.id),
                                    child: MessageAppear(
                                      messageId: message.id,
                                      isMine:
                                          message.senderId == widget.myUserId,
                                      isLast: index == messages.length - 1,
                                      child: _GroupBubble(
                                        receiptStatus:
                                            message.senderId ==
                                                    widget.myUserId &&
                                                !PokouMessageStore.isLocalId(
                                                  message.id,
                                                ) &&
                                                !state.pendingIds.contains(
                                                  message.id,
                                                ) &&
                                                !state.failedIds.contains(
                                                  message.id,
                                                )
                                            ? (receipts[message.id] ?? 'sent')
                                            : null,
                                        onSenderTap: () => _messageMember(
                                          message.senderId,
                                          _authorName(
                                            message.senderId,
                                            message.senderName,
                                            certifiedName:
                                                message.senderCertifiedName,
                                          ),
                                        ),
                                        message: message,
                                        senderAvatar: _senderAvatar(message),
                                        senderDisplayName: _announcerLabel(
                                          group,
                                          message,
                                        ),
                                        replySenderDisplayName:
                                            message.replyTo == null
                                            ? null
                                            : _authorName(
                                                message.replyTo!.senderId,
                                                message.replyTo!.senderName ??
                                                    _l.commonUnknownName,
                                                certifiedName: message
                                                    .replyTo!
                                                    .senderCertifiedName,
                                              ),
                                        isMine:
                                            message.senderId == widget.myUserId,
                                        isFirstInGroup: isFirstInGroup,
                                        isLastInGroup: isLastInGroup,
                                        isPending: state.pendingIds.contains(
                                          message.id,
                                        ),
                                        isFailed: state.failedIds.contains(
                                          message.id,
                                        ),
                                        onRetry: () => ref
                                            .read(
                                              groupChatControllerProvider(
                                                widget.groupId,
                                              ).notifier,
                                            )
                                            .retry(message.id),
                                        starred: starredIds.contains(
                                          message.id,
                                        ),
                                        onLongPress: () =>
                                            _showReactionSheet(message),
                                        onViewOnceOpen: () => ref
                                            .read(
                                              groupChatControllerProvider(
                                                widget.groupId,
                                              ).notifier,
                                            )
                                            .openViewOnce(message),
                                        onReactionPick: (emoji) =>
                                            _reactTo(message, emoji),
                                        onTapReply: message.replyToId == null
                                            ? null
                                            : () => _scrollToMessage(
                                                message.replyToId!,
                                              ),
                                        onPollVoted: (updated) {
                                          setState(
                                            () => _patches[message.id] = message
                                                .copyWith(poll: updated),
                                          );
                                        },
                                      ),
                                    ),
                                  ),
                                // COM-10 : dire, à la fin du fil d'Annonces, qui
                                // y écrit et ce que font les autres membres.
                                if (index == messages.length - 1 &&
                                    group != null &&
                                    group.isAnnouncement)
                                  _CommunityNote(
                                    icon: Icons.campaign_outlined,
                                    text: _l.comAnnouncementsSystemNote,
                                  ),
                              ],
                            );
                          },
                        ),
                ),
                if (state.error != null)
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.error_outline,
                          size: 14,
                          color: AppColors.semanticError,
                        ),
                        const SizedBox(width: 6),
                        Flexible(
                          child: Text(
                            state.error!,
                            style: const TextStyle(
                              color: AppColors.semanticError,
                              fontSize: 12,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                Padding(
                  padding: EdgeInsets.fromLTRB(16, 8, 16, _emojiOpen ? 8 : 16),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (_composer.mode == ComposerMode.recording ||
                          _composer.mode == ComposerMode.cancelling)
                        Align(
                          alignment: Alignment.centerRight,
                          child: Padding(
                            padding: const EdgeInsets.only(right: 8, bottom: 8),
                            child: LockAffordance(
                              progress: _composer.lockProgress,
                            ),
                          ),
                        ),
                      if (_mentionQuery != null && state.group != null)
                        MentionPicker(
                          query: _mentionQuery!,
                          members: state.group!.members,
                          myUserId: widget.myUserId,
                          onPick: (member) =>
                              _inputController.value = insertMention(
                                _inputController.value,
                                member.displayName,
                              ),
                        ),
                      if (_replyingTo case final replyingTo?)
                        _GroupReplyComposerPreview(
                          message: replyingTo,
                          onClose: () => setState(() => _replyingTo = null),
                        ),
                      // COM-10 : l'administrateur sait à combien de personnes
                      // part son annonce.
                      if (group != null &&
                          group.isAnnouncement &&
                          group.canPost)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 6),
                          child: Text(
                            _l.comAnnouncementReach(group.memberCount),
                            style: TextStyle(
                              fontSize: 12,
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ),
                      _composerRow(state),
                      // Les suggestions, SOUS la barre. Jamais en même temps
                      // que le panneau, qui montre déjà des stickers.
                      if (!_emojiOpen)
                        StickerSuggestionBar(
                          emoji: _trailingEmoji,
                          onSelected: _sendSticker,
                        ),
                    ],
                  ),
                ),
                // Le panneau emoji/stickers occupe TOUTE la largeur et descend
                // jusqu'au bas de l'écran, comme le clavier qu'il remplace : il
                // flottait en retrait, avec le papier peint visible autour.
                if (_emojiOpen)
                  ComposerPanel(
                    controller: _inputController,
                    height: KeyboardHeight.of(context),
                    onBackspace: _emojiBackspace,
                    tab: _panelTab,
                    onTabChanged: (tab) => setState(() => _panelTab = tab),
                    onStickerSelected: _sendSticker,
                    onPokoumojiSticker: _sendPokoumojiSticker,
                    onGifRequested: () {
                      setState(() => _emojiOpen = false);
                      _pickAndSendGif();
                    },
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _composerRow(GroupChatState state) {
    // Groupe d'annonces et je ne suis pas administrateur : on le dit au lieu
    // de laisser écrire un message que le serveur refuserait (403).
    final group = state.group;
    if (group != null && !group.canPost) {
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            const Icon(
              Icons.campaign_outlined,
              size: 16,
              color: AppColors.chatIconMuted,
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                // COM-20 : dans Annonces, dire aussi ce que le membre PEUT
                // faire — réagir, ou répondre en privé à l'auteur.
                group.isAnnouncement
                    ? '${_l.comAnnouncementsAdminsOnly}\n${_l.comAnnouncementsLongPress}'
                    : _l.groupAdminsOnly,
                style: TextStyle(
                  fontSize: 12,
                  color: AppColors.chatIconMuted,
                  height: 1.4,
                ),
              ),
            ),
          ],
        ),
      );
    }

    final busy = state.sending || state.uploading;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        // SEULE la pilule change pendant l'enregistrement : le bouton de
        // droite porte le geste de l'appui long et doit rester monté, sans
        // quoi ni le glissement pour annuler ni le verrouillage ne lui
        // parviennent (voir recording_bar.dart).
        if (_composer.isRecording)
          Expanded(
            child: ListenableBuilder(
              listenable: _voice,
              builder: (context, _) => RecordingBar(
                state: _composer,
                elapsed: _voice.elapsed,
                levels: _voice.levels,
                onCancel: () {
                  setState(
                    () => _composer = _composerMachine.onCancel(_composer),
                  );
                  unawaited(_voice.cancel());
                },
              ),
            ),
          )
        else
          Expanded(
            // La même pilule qu'en conversation — voir composer_input.dart.
            child: ComposerInputPill(
              controller: _inputController,
              onContentInserted: (content) =>
                  unawaited(_sendInsertedContent(content)),
              focusNode: _inputFocus,
              hintText: _l.composerWriteHint,
              emojiOpen: _emojiOpen,
              enabled: !busy,
              onFieldTap: () {
                if (_emojiOpen) _closePanelForKeyboard();
              },
              onSubmitted: (_) => _send(),
              onAttach: _showAttachmentSheet,
              onToggleEmoji: _toggleEmoji,
              onCamera: () => _pickImage(ImageSource.camera),
              attachTooltip: L.of(context).a11yAttach,
              emojiTooltip: L.of(context).stickerTabEmoji,
              cameraTooltip: _l.convAttachCamera,
            ),
          ),
        const SizedBox(width: 10),
        ComposerActionButton(
          state: _composer,
          machine: _composerMachine,
          enabled: !busy,
          onSendText: _send,
          onSendRecording: () {
            setState(() => _composer = _composerMachine.onSend(_composer));
            unawaited(_sendRecording());
          },
          onRecordStart: _beginRecording,
          onStateChanged: (next) => setState(() => _composer = next),
          onRelease: (action) => unawaited(_finishRecording(action)),
          busyChild: busy
              ? const Padding(
                  padding: EdgeInsets.all(14),
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: Colors.white,
                  ),
                )
              : null,
        ),
      ],
    );
  }
}

/// « Appel en cours · Rejoindre » — visible pour un membre qui a refusé ou
/// manqué l'appel alors que les autres se parlent encore. N'occupe aucune
/// place quand il n'y a pas d'appel (et en cas d'erreur réseau : un bandeau
/// d'appel fantôme serait pire que pas de bandeau).
class _GroupReplyComposerPreview extends StatelessWidget {
  const _GroupReplyComposerPreview({
    required this.message,
    required this.onClose,
  });

  final GroupMessage message;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final preview = message.content?.trim().isNotEmpty == true
        ? message.content!.trim()
        : message.messageType;
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(
        color: AppColors.surface,
        border: Border.all(color: AppColors.border),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Icon(
            Icons.reply_rounded,
            size: 17,
            color: AppColors.accentPrimaryDark,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  message.senderName.isEmpty
                      ? l.conversationReply
                      : message.senderName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(
                  preview,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: onClose,
            icon: const Icon(Icons.close_rounded, size: 18),
            tooltip: L.of(context).actionClose,
            visualDensity: VisualDensity.compact,
          ),
        ],
      ),
    );
  }
}

class _ActiveCallBanner extends ConsumerWidget {
  const _ActiveCallBanner({required this.groupId, required this.onJoin});

  final int groupId;
  final VoidCallback? onJoin;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final call = ref
        .watch(activeGroupCallProvider(groupId))
        .maybeWhen(data: (value) => value, orElse: () => null);
    if (call == null) return const SizedBox.shrink();

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
      child: Material(
        color: AppColors.accentPrimaryDark,
        borderRadius: AppRadius.card,
        child: InkWell(
          borderRadius: AppRadius.card,
          onTap: onJoin,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            child: Row(
              children: [
                Icon(
                  call.isVideo ? Icons.videocam : Icons.call,
                  size: 18,
                  color: Colors.white,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    L.of(context).groupCallOngoing,
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                Text(
                  L.of(context).actionJoin,
                  style: TextStyle(color: Colors.white70),
                ),
                const SizedBox(width: 4),
                const Icon(
                  Icons.arrow_forward,
                  size: 16,
                  color: Colors.white70,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Icône minimaliste de l'en-tête et de la barre de saisie (copie locale de
/// celle de conversation_screen.dart, privée à ce fichier là-bas).
class _ChatIconButton extends StatelessWidget {
  const _ChatIconButton({required this.icon, this.onPressed, this.tooltip});

  final IconData icon;
  final VoidCallback? onPressed;

  /// Le libellé lu par un lecteur d'écran, et affiché à l'appui long.
  ///
  /// Ces boutons enveloppent un `InkWell` nu : sans lui, TalkBack et
  /// VoiceOver annoncent « bouton » sans dire lequel. Une seule propriété
  /// couvre les deux besoins.
  final String? tooltip;

  @override
  Widget build(BuildContext context) {
    final button = Material(
      color: Colors.transparent,
      shape: const CircleBorder(),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onPressed,
        child: SizedBox(
          width: kMinInteractiveDimension,
          height: kMinInteractiveDimension,
          child: Icon(icon, size: 22, color: AppColors.chatIconMuted),
        ),
      ),
    );
    final label = tooltip;
    return label == null ? button : Tooltip(message: label, child: button);
  }
}

class _GroupBubble extends StatefulWidget {
  const _GroupBubble({
    required this.message,
    required this.senderDisplayName,
    this.replySenderDisplayName,
    required this.isMine,
    required this.isFirstInGroup,
    required this.isLastInGroup,
    required this.onRetry,
    required this.onLongPress,
    required this.onReactionPick,
    required this.onPollVoted,
    this.onTapReply,
    this.isPending = false,
    this.isFailed = false,
    this.starred = false,
    this.onViewOnceOpen,
    this.onSenderTap,
    this.senderAvatar,
    this.receiptStatus,
  });

  final GroupMessage message;

  /// Statut agrégé de MON message (`sent`, `delivered`, `read`) — `null`
  /// pour le message d'un autre, ou tant qu'il n'est pas parti (voir
  /// group_receipts.dart).
  final String? receiptStatus;

  /// La photo de l'auteur (réglage « Photo de profil » respecté par le
  /// serveur) — `null` : l'initiale.
  final MediaMeta? senderAvatar;

  /// Toucher le nom au-dessus de la bulle : écrire à son auteur, à deux.
  final VoidCallback? onSenderTap;

  /// Vue unique de groupe ouverte par MOI (une fois) — voir
  /// GroupChatController.openViewOnce.
  final Future<bool> Function()? onViewOnceOpen;

  /// Marqué « important » sur ce téléphone.
  final bool starred;

  /// Le nom à afficher au-dessus de la bulle — résolu par l'écran, qui
  /// connaît le carnet (voir `_authorName`).
  final String senderDisplayName;
  final String? replySenderDisplayName;
  final bool isMine;
  final bool isFirstInGroup;
  final bool isLastInGroup;

  /// Voir _Bubble dans messaging/presentation/conversation_screen.dart —
  /// même sémantique, même affichage.
  final bool isPending;
  final bool isFailed;
  final VoidCallback onRetry;

  /// Ouvre le sélecteur de réaction rapide — pas d'actions de transfert/
  /// suppression côté groupe pour l'instant (aucune n'existait déjà avant
  /// cette bulle, hors du périmètre de cette mission).
  final VoidCallback onLongPress;

  /// Tap sur une pastille de réaction déjà posée — bascule ma réaction.
  final void Function(String emoji) onReactionPick;

  /// Défilement best-effort vers le message cité.
  final VoidCallback? onTapReply;

  /// Sondage voté/changé — remonté à l'écran.
  final void Function(PollData updated) onPollVoted;

  @override
  State<_GroupBubble> createState() => _GroupBubbleState();
}

class _GroupBubbleState extends State<_GroupBubble> {
  // Heure permanente sous chaque bulle, comme en 1:1 (voir
  // conversation_screen.dart).
  static const _showTimestamp = true;

  GroupMessage get message => widget.message;
  bool get isMine => widget.isMine;

  bool get _isViewOnce =>
      message.viewOnce &&
      (message.messageType == 'IMAGE' || message.messageType == 'VIDEO');

  bool get _isFlushMedia {
    if (message.media == null) return false;
    if (message.messageType != 'IMAGE' && message.messageType != 'VIDEO')
      return false;
    if (message.viewOnce) return false;
    return message.content == null || message.content!.trim().isEmpty;
  }

  /// Un sticker : ni bulle, ni cadre, ni fond — voir le pendant 1:1 dans
  /// conversation_screen.dart. Sa transparence fait partie du dessin ;
  /// l'enfermer dans le cadre des médias le poserait sur un rectangle de
  /// couleur, et le découpage n'aurait servi à rien.
  bool get _isSticker =>
      message.messageType == 'STICKER' && message.media != null;

  /// Même taille qu'en tête-à-tête : un sticker ne doit pas changer de
  /// dimension selon qu'on écrit à une personne ou à un groupe.
  static const double _stickerSize = 128;

  Widget _mediaWidget(MediaMeta media) => _isViewOnce
      // Même pastille qu'en tête-à-tête, jamais l'image : chaque membre
      // l'ouvre une fois (le serveur cesse ensuite de la lui servir).
      ? ViewOnceBubble(
          media: media,
          mediaKey: message.mediaKey,
          isVideo: message.messageType == 'VIDEO',
          isMine: isMine,
          opened: message.isViewed,
          onOpen: widget.onViewOnceOpen ?? () async => false,
        )
      : switch (message.messageType) {
          'STICKER' => StickerImage(mediaId: media.id, size: _stickerSize),
          'AUDIO' => AudioMessageBubble(
            media: media,
            isMine: isMine,
            mediaKey: message.mediaKey,
          ),
          'IMAGE' => ImageMessageBubble(
            media: media,
            mediaKey: message.mediaKey,
          ),
          'VIDEO' => VideoMessageBubble(
            media: media,
            mediaKey: message.mediaKey,
          ),
          _ => DocumentMessageBubble(media: media, isMine: isMine),
        };

  /// POLL/LOCATION/CONTACT n'ont pas de pièce jointe — voir le pendant 1:1
  /// dans conversation_screen.dart::_richContentWidget.
  Widget? _richContentWidget(L l, TextStyle textStyle) {
    switch (message.messageType) {
      case 'POLL':
        // Sondage chiffré (le cas normal en groupe) : sa définition est dans
        // le corps déchiffré du message.
        final encrypted = GroupPollDefinition.fromPayload(message.payload);
        if (encrypted != null) {
          return GroupPollBubble(
            groupId: message.groupId,
            messageId: message.id,
            poll: encrypted,
          );
        }
        final poll = message.poll;
        if (poll == null)
          return Text(message.content ?? l.mediaPoll, style: textStyle);
        return PollBubble(poll: poll, onVoted: widget.onPollVoted);
      case 'LOCATION':
        final payload = message.payload;
        if (payload == null)
          return Text(message.content ?? l.mediaLocation, style: textStyle);
        return LocationBubble(payload: payload);
      case 'CONTACT':
        final payload = message.payload;
        if (payload == null)
          return Text(message.content ?? l.mediaContact, style: textStyle);
        return ContactCardBubble(payload: payload);
      case 'EVENT':
        final event = EventDefinition.fromPayload(message.payload);
        if (event == null) {
          return Text(message.content ?? l.mediaEvent, style: textStyle);
        }
        return EventBubble(
          messageId: message.id,
          event: event,
          scope: EventScope.group(message.groupId),
        );
      default:
        return null;
    }
  }

  Widget _content() {
    final textStyle = TextStyle(color: AppColors.chatTextReceived, height: 1.5);

    final richContent = _richContentWidget(L.of(context), textStyle);
    if (richContent != null) return richContent;

    // Pas encore ouvert : une re-livraison a été demandée à l'expéditeur
    // (voir e2ee_retry_service.dart). Le dire, plutôt qu'une bulle vide —
    // et dire aussi quand elle ne viendra plus.
    if (message.isEncrypted && message.mediaAssetId == null) {
      return E2EEWaitingBubble(
        kind: 'group',
        messageId: message.id,
        textStyle: textStyle,
      );
    }

    // Pièce jointe pas encore partie : même bulle qu'en tête-à-tête, même
    // aperçu local, mêmes états. Les deux conversations ne doivent pas se
    // comporter différemment pour une photo.
    if (message.pendingMedia != null) {
      return PendingMediaBubble.group(
        message: message,
        onRetry: widget.onRetry,
      );
    }

    final media = message.media;
    if (media == null) {
      final pokoumoji = pokoumojiOf(message.payload);
      if (pokoumoji != null) {
        return PokoumojiMessageView(message: pokoumoji, style: textStyle);
      }
      final emojis = emojiOnlyCount(message.content);
      if (emojis != null) {
        return Text(
          withEmojiPresentation(message.content!.trim()),
          style: emojiOnlyStyle(textStyle, emojis),
        );
      }
      // Mentions ET numéros de téléphone se combinent sur le même texte,
      // d'où ce widget dédié plutôt que réutiliser LinkifiedText tel quel
      // (voir _GroupMessageText).
      return _GroupMessageText(
        text: message.content ?? '',
        mentions: message.mentions,
        style: textStyle,
      );
    }

    final mediaWidget = _mediaWidget(media);
    if (_isViewOnce ||
        message.content == null ||
        message.content!.trim().isEmpty)
      return mediaWidget;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        mediaWidget,
        const SizedBox(height: 6),
        _GroupMessageText(
          text: message.content!,
          mentions: message.mentions,
          style: textStyle,
        ),
      ],
    );
  }

  /// Toujours visible, contrairement à l'horodatage qui se révèle au tap :
  /// « en attente » et « échec » sont les deux états où l'expéditeur doit
  /// savoir sans geste que son message n'est pas parti.
  Widget? _persistentStateBadge() {
    if (!widget.isMine || (!widget.isPending && !widget.isFailed)) return null;
    final failed = widget.isFailed;
    return Padding(
      padding: const EdgeInsets.only(top: 4, left: 8, right: 8),
      child: GestureDetector(
        onTap: failed ? widget.onRetry : null,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              failed ? Icons.error_outline : Icons.schedule,
              size: 12,
              color: failed ? AppColors.semanticError : AppColors.chatTimestamp,
            ),
            const SizedBox(width: 4),
            Text(
              failed
                  ? L.of(context).msgNotSentRetry
                  : L.of(context).msgPendingSend,
              style: TextStyle(
                fontSize: 10,
                color: failed
                    ? AppColors.semanticError
                    : AppColors.chatTimestamp,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _timestampRow() {
    return AnimatedSize(
      duration: const Duration(milliseconds: 180),
      alignment: Alignment.topCenter,
      child: !_showTimestamp
          ? const SizedBox(width: double.infinity)
          : Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (widget.starred)
                    StarredMark(color: AppColors.chatTimestamp),
                  Text(
                    DateFormat.Hm().format(message.createdAt),
                    style: TextStyle(
                      color: AppColors.chatTimestamp,
                      fontSize: 10,
                    ),
                  ),
                  if (message.isEdited)
                    EditedLabel(color: AppColors.chatTimestamp),
                  if (widget.receiptStatus != null) ...[
                    const SizedBox(width: 4),
                    GroupTicks(status: widget.receiptStatus),
                  ],
                ],
              ),
            ),
    );
  }

  /// Voir conversation_screen.dart::_Bubble._replyBanner — même bandeau,
  /// `sender_name` est déjà fourni par groups.py (contrairement à messages.py),
  /// donc pas besoin de le déduire ici.
  Widget? _replyBanner() {
    final preview = message.replyTo;
    if (preview == null) return null;
    return ReplyPreviewBanner(
      preview: preview,
      senderLabel:
          widget.replySenderDisplayName ??
          preview.senderName ??
          L.of(context).commonUnknownName,
      isMine: isMine,
      onTap: widget.onTapReply,
    );
  }

  @override
  Widget build(BuildContext context) {
    final maxWidth = MediaQuery.of(context).size.width * 0.8;
    final marginTop = widget.isFirstInGroup ? 16.0 : 8.0;
    // Le nom de l'auteur n'apparaît qu'en tête de bloc et seulement sur les
    // bulles reçues : dans un groupe, savoir qui parle est indispensable,
    // mais le répéter à chaque bulle consécutive alourdit la lecture.
    final senderLabel = !isMine && widget.isFirstInGroup
        ? GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: widget.onSenderTap,
            child: Padding(
              padding: const EdgeInsets.only(left: 8, bottom: 3),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Flexible(
                    child: Text(
                      widget.senderDisplayName,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: AppColors.authorName(message.senderId),
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  if (message.senderIsVerified) ...[
                    const SizedBox(width: 3),
                    const VerifiedBadge(size: 13),
                  ],
                ],
              ),
            ),
          )
        : null;

    // Coins arrondis partout sauf le coin qui pointe vers l'émetteur sur la
    // PREMIÈRE bulle d'un groupe de messages consécutifs — voir le pendant
    // 1:1 dans conversation_screen.dart::_BubbleState.build pour le détail.
    const fullRadius = Radius.circular(20);
    // 2 points, comme en tête-à-tête : les deux écrans doivent rendre
    // la même bulle, sinon la même conversation change de forme selon
    // qu'elle a deux ou dix participants.
    const tailRadius = Radius.circular(2);
    final radius = widget.isFirstInGroup
        // Coin réduit EN HAUT, comme en tête-à-tête — voir
        // conversation_screen.dart pour le pourquoi.
        ? BorderRadius.only(
            topLeft: isMine ? fullRadius : tailRadius,
            topRight: isMine ? tailRadius : fullRadius,
            bottomLeft: fullRadius,
            bottomRight: fullRadius,
          )
        : const BorderRadius.all(fullRadius);

    // Le sticker en premier : rien autour de lui, pas même le cadre des
    // médias « à nu ». Toute enveloppe reviendrait à remettre ce qu'on
    // vient d'enlever.
    final Widget body = _isSticker
        ? StickerImage(mediaId: message.media!.id, size: _stickerSize)
        : _isFlushMedia
        ? ConstrainedBox(
            constraints: BoxConstraints(maxWidth: maxWidth),
            child: Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: AppColors.chatMediaFrame,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: AppColors.chatMediaFrameBorder),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(11),
                child: _content(),
              ),
            ),
          )
        : Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            constraints: BoxConstraints(maxWidth: maxWidth),
            decoration: BoxDecoration(
              // Maquette Figma : bulle envoyée en dégradé pêche, bulle
              // reçue blanche cerclée. À plat : aucune ombre sous les bulles.
              color: isMine
                  ? AppColors.chatBubbleSent
                  : AppColors.chatBubbleReceived,
              gradient: isMine ? AppGradients.sentBubble : null,
              borderRadius: radius,
              border: isMine
                  ? null
                  : Border.all(color: AppColors.chatBubbleReceivedBorder),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                ForwardedLabel(
                  score: message.forwardScore,
                  color: isMine
                      ? AppColors.chatBubbleSentBorder
                      : AppColors.textMuted,
                ),
                ?_replyBanner(),
                _content(),
              ],
            ),
          );

    return GestureDetector(
      onLongPress: widget.onLongPress,
      child: Align(
        alignment: isMine ? Alignment.centerRight : Alignment.centerLeft,
        child: Padding(
          padding: EdgeInsets.only(top: marginTop),
          child: _withSenderAvatar(
            Column(
              crossAxisAlignment: isMine
                  ? CrossAxisAlignment.end
                  : CrossAxisAlignment.start,
              children: [
                ?senderLabel,
                body,
                // Pastille de réaction superposée au coin inférieur de la bulle
                // — voir le pendant 1:1 pour la justification de la translation
                // plutôt qu'un Stack/Positioned dans une ListView virtualisée.
                if (message.reactions.isNotEmpty)
                  Transform.translate(
                    offset: const Offset(0, -10),
                    child: Align(
                      alignment: isMine
                          ? Alignment.centerRight
                          : Alignment.centerLeft,
                      child: Padding(
                        padding: EdgeInsets.only(
                          left: isMine ? 0 : 14,
                          right: isMine ? 14 : 0,
                        ),
                        child: ReactionPillRow(
                          reactions: message.reactions,
                          onTap: widget.onReactionPick,
                        ),
                      ),
                    ),
                  ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: _timestampRow(),
                ),
                ?_persistentStateBadge(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// Bulle reçue : la petite photo de l'auteur à sa gauche, comme WhatsApp
  /// — seulement sous la DERNIÈRE bulle d'une série du même auteur ; les
  /// autres gardent la place vide pour rester alignées. La toucher ouvre la
  /// discussion à deux (même geste que le nom au-dessus de la bulle).
  Widget _withSenderAvatar(Widget column) {
    if (isMine) return column;
    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        SizedBox(
          width: _senderAvatarSlot,
          child: widget.isLastInGroup
              ? Padding(
                  // Aligné sur le bas de la bulle, au-dessus de l'heure.
                  padding: const EdgeInsets.only(bottom: 18, right: 6),
                  child: GestureDetector(
                    onTap: widget.onSenderTap,
                    child: IdentityAvatar(
                      userId: message.senderId,
                      avatar: widget.senderAvatar,
                      displayName: widget.senderDisplayName,
                      size: _senderAvatarSize,
                      showPresence: false,
                      showStatusRing: false,
                    ),
                  ),
                )
              : null,
        ),
        Flexible(child: column),
      ],
    );
  }

  static const _senderAvatarSize = 28.0;
  static const _senderAvatarSlot = _senderAvatarSize + 6;
}

/// Texte d'un message de groupe avec mentions "@Nom" en surbrillance ET
/// numéros de téléphone tappables, combinés sur le même texte. L'API ne
/// donne pas d'offset de mention (voir groups.py::_serialize_mentions), la
/// correspondance se fait donc par recherche textuelle de "@Nom" — best
/// effort si le nom a changé depuis l'envoi (renommage, contact modifié).
class _GroupMessageText extends StatefulWidget {
  const _GroupMessageText({
    required this.text,
    required this.mentions,
    required this.style,
  });

  final String text;
  final List<GroupMentionRef> mentions;
  final TextStyle style;

  @override
  State<_GroupMessageText> createState() => _GroupMessageTextState();
}

class _MentionOrPhoneRange {
  _MentionOrPhoneRange(this.start, this.end, {required this.isMention});
  final int start;
  final int end;
  final bool isMention;
}

class _GroupMessageTextState extends State<_GroupMessageText> {
  final List<GestureRecognizer> _recognizers = [];

  void _disposeRecognizers() {
    for (final recognizer in _recognizers) {
      recognizer.dispose();
    }
    _recognizers.clear();
  }

  @override
  void dispose() {
    _disposeRecognizers();
    super.dispose();
  }

  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    _disposeRecognizers();
    final collapsed = _expanded ? null : collapsedMessageText(widget.text);
    final text = collapsed ?? widget.text;

    // Étendues des mentions : toutes les occurrences de "@Nom" par personne
    // citée — une mention peut apparaître plusieurs fois dans un long message.
    final ranges = <_MentionOrPhoneRange>[];
    for (final mention in widget.mentions) {
      final needle = '@${mention.displayName}';
      if (needle.length <= 1) continue;
      var searchFrom = 0;
      while (true) {
        final index = text.indexOf(needle, searchFrom);
        if (index == -1) break;
        ranges.add(
          _MentionOrPhoneRange(index, index + needle.length, isMention: true),
        );
        searchFrom = index + needle.length;
      }
    }

    // Étendues des numéros plausibles, hors des étendues déjà prises par une
    // mention (un numéro ne devrait jamais chevaucher un "@Nom", mais la
    // garde évite un rendu incohérent si ça arrivait).
    // Liens, e-mails, codes USSD et numéros (message_links.dart), hors des
    // mentions.
    final links = <int, MessageLink>{};
    for (final link in findMessageLinks(text)) {
      final overlaps = ranges.any(
        (r) => link.start < r.end && r.start < link.end,
      );
      if (!overlaps) {
        ranges.add(
          _MentionOrPhoneRange(link.start, link.end, isMention: false),
        );
        links[link.start] = link;
      }
    }
    ranges.sort((a, b) => a.start.compareTo(b.start));

    final spans = <InlineSpan>[];
    var lastEnd = 0;
    for (final range in ranges) {
      if (range.start < lastEnd) continue;
      if (range.start > lastEnd)
        spans.add(TextSpan(text: text.substring(lastEnd, range.start)));
      final raw = text.substring(range.start, range.end);
      if (range.isMention) {
        spans.add(
          TextSpan(
            text: raw,
            style: widget.style.copyWith(
              fontWeight: FontWeight.w700,
              backgroundColor:
                  (widget.style.color ?? AppColors.chatTextReceived).withValues(
                    alpha: 0.12,
                  ),
            ),
          ),
        );
      } else {
        spans.add(
          messageLinkSpan(
            context,
            links[range.start]!,
            widget.style,
            _recognizers,
          ),
        );
      }
      lastEnd = range.end;
    }
    if (lastEnd < text.length)
      spans.add(TextSpan(text: text.substring(lastEnd)));
    if (spans.isEmpty) spans.add(TextSpan(text: text));
    if (collapsed != null) {
      spans.add(
        readMoreSpan(
          context,
          widget.style,
          () => setState(() => _expanded = true),
          _recognizers,
        ),
      );
    }
    return Text.rich(TextSpan(style: widget.style, children: spans));
  }
}

/// Ce que le fil d'un groupe dit du chiffrement — en tête, une fois.
///
/// Les groupes sont chiffrés de bout en bout par clés d'expéditeur (Signal
/// sender keys) : le serveur refuse tout message en clair et ne stocke que
/// du chiffré. Les clés changent à chaque arrivée ou départ (crypto_epoch).
class GroupEncryptionNotice extends StatelessWidget {
  const GroupEncryptionNotice({super.key});

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 8),
    child: EncryptionNotice(text: L.of(context).groupNotEncryptedNotice),
  );
}

/// Un message système du fil, au centre : une communauté qui dit ce qui se
/// passe ici (COM-10, COM-22).
class _CommunityNote extends StatelessWidget {
  const _CommunityNote({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: AppColors.surface.withValues(alpha: 0.9),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, size: 14, color: AppColors.textSecondary),
            const SizedBox(width: 8),
            Flexible(
              child: Text(
                text,
                style: TextStyle(
                  fontSize: 12,
                  height: 1.35,
                  color: AppColors.textSecondary,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
