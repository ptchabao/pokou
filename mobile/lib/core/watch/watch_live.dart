import 'package:flutter/foundation.dart';

import '../../features/contacts/data/conversation_summary.dart';
import '../../features/contacts/data/conversations_repository.dart';
import '../../features/groups/data/group_model.dart';
import '../../features/groups/data/group_repository.dart';
import '../../features/messaging/data/direct_message_model.dart';
import '../../features/messaging/data/messaging_repository.dart';
import '../../l10n/app_localizations.dart';
import '../notifications/message_notifications.dart';
import '../storage/pokou_message_store.dart';
import 'watch_bridge.dart';
import 'watch_call.dart';
import 'watch_protocol.dart';

/// Les discussions et les messages de la montre, lus par les dépôts du
/// téléphone — les MÊMES que l'application, avec le même cache déchiffré.
///
/// Construit avec des objets simples, sans Riverpod : l'isolat
/// d'arrière-plan (watch_background.dart) s'en sert aussi.
class RepositoryWatchDataSource implements WatchDataSource {
  RepositoryWatchDataSource({
    required this.conversationsRepository,
    required this.messaging,
    required this.groups,
    required this.store,
    required this.myUserId,
    required this.l,
  });

  final ConversationsRepository conversationsRepository;
  final MessagingRepository messaging;
  final GroupRepository groups;
  final PokouMessageStore store;
  final int? Function() myUserId;
  final L Function() l;

  /// Le nom de chaque discussion, pour signer les messages d'une
  /// conversation à deux.
  final Map<String, String> _names = {};

  @override
  Future<List<WatchConversation>> conversations() async {
    final summaries = await withWatchLocalPreviews(
      store,
      await conversationsRepository.list(),
    );
    final strings = l();
    final result = <WatchConversation>[];
    for (final summary in summaries) {
      final key = _keyOf(summary);
      if (key == null) continue;
      _names[key.toString()] = summary.displayName;
      final last = summary.lastMessage;
      result.add(
        WatchConversation(
          key: key.toString(),
          name: summary.displayName,
          isGroup: key.isGroup,
          preview: last?.displayTextOf(strings),
          lastFromMe: last?.isMine ?? false,
          lastSender: last?.senderName,
          at: last?.createdAt,
          unread: summary.unreadCount,
          muted: summary.isMuted,
        ),
      );
      if (result.length == kWatchMaxChats) break;
    }
    return result;
  }

  /// Une communauté s'ouvre sur ses groupes : la montre ne montre que des
  /// discussions où l'on peut écrire.
  static WatchConversationKey? _keyOf(ConversationSummary summary) {
    if (summary.kind == 'group' && summary.id != null) {
      return WatchConversationKey.group(summary.id!);
    }
    if (summary.kind == 'contact' && summary.contactUserId != null) {
      return WatchConversationKey.contact(summary.contactUserId!);
    }
    return null;
  }

  @override
  Future<List<WatchMessage>> messages(WatchConversationKey key) async {
    final me = myUserId();
    if (me == null) return const [];
    final strings = l();
    if (key.isGroup) return _groupMessages(key.groupId!, me, strings);
    return _directMessages(key.contactUserId!, me, strings);
  }

  Future<List<WatchMessage>> _directMessages(
    int contactUserId,
    int me,
    L strings,
  ) async {
    List<DirectMessage> items;
    try {
      // La page d'historique du dépôt : elle ouvre ce qui ne l'a jamais été
      // et range le clair dans le cache, comme l'écran de conversation.
      items = (await messaging.getConversationPage(
        contactUserId,
        limit: kWatchMaxMessages,
      )).items;
    } catch (exc) {
      debugPrint('[Watch] Historique hors ligne pour $contactUserId: $exc');
      items = (await store.directConversation(
        myUserId: me,
        contactUserId: contactUserId,
      )).messages;
    }
    final name = _names['contact:$contactUserId'] ?? strings.commonUnknownName;
    final result = [
      for (final message in items)
        if (!message.isTombstone)
          WatchMessage(
            id: message.id,
            fromMe: message.senderId == me,
            sender: message.senderId == me ? strings.notifMe : name,
            text: _directText(message, strings),
            at: message.createdAt,
          ),
    ]..sort((a, b) => a.at.compareTo(b.at));
    return _lastOf(result);
  }

  static String _directText(DirectMessage message, L strings) {
    if (message.viewOnce) return strings.watchViewOnce;
    if (message.isEncrypted) return strings.watchMessageLocked;
    return messagePreviewLabel(strings, message.messageType, message.content);
  }

  Future<List<WatchMessage>> _groupMessages(
    int groupId,
    int me,
    L strings,
  ) async {
    List<GroupMessage> items;
    try {
      final page = await groups.getMessagesPage(
        groupId,
        limit: kWatchMaxMessages,
      );
      items = await _openGroup(groupId, page.items, me);
    } catch (exc) {
      debugPrint('[Watch] Historique hors ligne pour le groupe $groupId: $exc');
      items = (await store.groupConversation(groupId)).messages;
    }
    final result = [
      for (final message in items)
        if (!message.tombstone && message.deletedAt == null)
          WatchMessage(
            id: message.id,
            fromMe: message.senderId == me,
            sender: message.senderId == me
                ? strings.notifMe
                : (message.senderCertifiedName ?? message.senderName),
            text: _groupText(message, strings),
            at: message.createdAt,
          ),
    ]..sort((a, b) => a.at.compareTo(b.at));
    return _lastOf(result);
  }

  /// Le clair de chaque message : le cache d'abord (mes propres messages ne
  /// s'ouvrent que par lui), puis le dépôt, qui range ce qu'il ouvre.
  Future<List<GroupMessage>> _openGroup(
    int groupId,
    List<GroupMessage> items,
    int me,
  ) async {
    final cached = {
      for (final message in (await store.groupConversation(groupId)).messages)
        if (!message.isEncrypted) message.id: message,
    };
    final toOpen = [
      for (final message in items)
        if (message.isEncrypted && !cached.containsKey(message.id)) message,
    ];
    final opened = <String, GroupMessage>{};
    if (toOpen.isNotEmpty) {
      final group = await groups.getGroup(groupId);
      final results = await groups.decryptMessages(group, toOpen, me);
      final fresh = [
        for (final message in results)
          if (!message.isEncrypted) message,
      ];
      if (fresh.isNotEmpty) await store.saveGroup(fresh);
      for (final message in fresh) {
        opened[message.id] = message;
      }
    }
    return [
      for (final message in items)
        opened[message.id] ?? cached[message.id] ?? message,
    ];
  }

  static String _groupText(GroupMessage message, L strings) {
    if (message.viewOnce) return strings.watchViewOnce;
    if (message.isEncrypted) return strings.watchMessageLocked;
    return messagePreviewLabel(strings, message.messageType, message.content);
  }

  static List<WatchMessage> _lastOf(List<WatchMessage> messages) =>
      messages.length > kWatchMaxMessages
      ? messages.sublist(messages.length - kWatchMaxMessages)
      : messages;
}

/// Les aperçus chiffrés de la liste, complétés par le clair du cache local
/// — la même règle que la liste d'accueil (discussions_controller.dart).
Future<List<ConversationSummary>> withWatchLocalPreviews(
  PokouMessageStore store,
  List<ConversationSummary> summaries,
) async {
  final encryptedIds = [
    for (final summary in summaries)
      if (summary.lastMessage?.encrypted == true)
        summary.lastMessage!.messageId,
  ];
  if (encryptedIds.isEmpty) return summaries;
  final plaintext = await store.plaintextFor(encryptedIds);
  for (final summary in summaries) {
    final preview = summary.lastMessage;
    if (preview == null || !preview.encrypted) continue;
    preview.localContent = plaintext[preview.messageId];
  }
  return summaries;
}

/// Les actions de la montre, exécutées par les dépôts du téléphone. Toute
/// réponse passe par le chiffrement de bout en bout du dépôt : aucune n'a de
/// chemin en clair.
class RepositoryWatchActions implements WatchActionSink {
  RepositoryWatchActions({
    required this.messaging,
    required this.groups,
    required this.store,
    required this.myUserId,
    this.onChanged,
    this.clearNotification,
  });

  final MessagingRepository messaging;
  final GroupRepository groups;
  final PokouMessageStore store;
  final int? Function() myUserId;

  /// La liste des discussions doit se relire (réponse envoyée, lu).
  final VoidCallback? onChanged;

  /// Retire la notification de la discussion lue depuis la montre.
  final Future<void> Function(String conversationKey)? clearNotification;

  @override
  Future<void> reply(WatchConversationKey key, String text) async {
    if (key.isGroup) {
      final me = myUserId();
      if (me == null) throw StateError('Aucun compte connecté');
      final group = await groups.getGroup(key.groupId!);
      final sent = await groups.send(
        group: group,
        senderId: me,
        content: text,
        messageType: 'TEXT',
      );
      // Le serveur n'a que le chiffré : la copie lisible de l'expéditeur
      // est celle du cache.
      await store.saveGroup([sent]);
      store.announceSent(group: sent);
    } else {
      final saved = await messaging.send(
        recipientId: key.contactUserId!,
        content: text,
      );
      await store.saveDirect([saved]);
      store.announceSent(direct: saved);
    }
    // Répondre, c'est avoir lu — comme depuis une notification.
    await clearNotification?.call(key.toString());
    onChanged?.call();
  }

  @override
  Future<void> react(
    WatchConversationKey key,
    String messageId,
    String emoji,
  ) async {
    if (key.isGroup) {
      await groups.setReaction(
        groupId: key.groupId!,
        messageId: messageId,
        emoji: emoji,
      );
    } else {
      await messaging.setReaction(messageId: messageId, emoji: emoji);
    }
    onChanged?.call();
  }

  @override
  Future<void> markRead(
    WatchConversationKey key, {
    String? lastMessageId,
  }) async {
    // Un groupe n'a pas d'accusé de lecture : retirer la notification suffit.
    if (!key.isGroup) {
      final upTo = lastMessageId ?? await _lastIncomingId(key.contactUserId!);
      if (upTo != null) {
        await messaging.markReadBatch([upTo], upToMessageId: upTo);
      }
    }
    await clearNotification?.call(key.toString());
    onChanged?.call();
  }

  Future<String?> _lastIncomingId(int contactUserId) async {
    final me = myUserId();
    if (me == null) return null;
    final cached = await store.directConversation(
      myUserId: me,
      contactUserId: contactUserId,
    );
    return cached.messages
        .where((message) => message.senderId == contactUserId)
        .lastOrNull
        ?.id;
  }

  @override
  Future<void> answerCall(String callId) async {
    final ringing = watchRingingCall.value;
    if (ringing == null || ringing.call.id != callId) return;
    await ringing.answer();
  }

  @override
  Future<void> declineCall(String callId) async {
    final ringing = watchRingingCall.value;
    if (ringing == null || ringing.call.id != callId) return;
    await ringing.decline();
  }
}
