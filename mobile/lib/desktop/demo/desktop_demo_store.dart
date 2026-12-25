import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../features/contacts/data/conversation_summary.dart';
import '../data/desktop_sources.dart';
import '../shell/desktop_shell_state.dart';

/// Les données de démonstration de la version ordinateur.
///
/// Tout est fictif, en mémoire, et rien ne part sur le réseau. Le mode démo
/// n'existe qu'en debug (voir `LinkingFlags.desktopDemo`) et l'interface le
/// signale en permanence (bandeau et badge « DÉMO »).

enum DemoMessageKind { text, photo, voice, call }

enum DemoReceipt { sent, delivered, read }

class DemoMessage {
  const DemoMessage({
    required this.id,
    required this.mine,
    required this.at,
    this.kind = DemoMessageKind.text,
    this.text,
    this.author,
    this.authorId = 0,
    this.photoAsset,
    this.callPayload,
    this.voiceSeconds = 0,
    this.receipt = DemoReceipt.read,
    this.replyTo,
    this.reaction,
    this.starred = false,
  });

  final String id;
  final bool mine;
  final DateTime at;
  final DemoMessageKind kind;
  final String? text;

  /// Dans un groupe : qui écrit (et sa couleur, par [authorId]).
  final String? author;
  final int authorId;
  final String? photoAsset;

  /// La même charge utile qu'un message `CALL` du serveur : c'est ce que lit
  /// `CallEventRow`, réutilisé tel quel.
  final Map<String, dynamic>? callPayload;
  final int voiceSeconds;
  final DemoReceipt receipt;
  final DemoMessage? replyTo;
  final String? reaction;
  final bool starred;

  DemoMessage copyWith({
    DemoReceipt? receipt,
    String? reaction,
    bool clearReaction = false,
    bool? starred,
  }) => DemoMessage(
    id: id,
    mine: mine,
    at: at,
    kind: kind,
    text: text,
    author: author,
    authorId: authorId,
    photoAsset: photoAsset,
    callPayload: callPayload,
    voiceSeconds: voiceSeconds,
    receipt: receipt ?? this.receipt,
    replyTo: replyTo,
    reaction: clearReaction ? null : (reaction ?? this.reaction),
    starred: starred ?? this.starred,
  );
}

class DemoStatus {
  const DemoStatus({
    required this.name,
    required this.at,
    required this.text,
    required this.colorValue,
    this.count = 1,
    this.seen = false,
  });

  final String name;
  final DateTime at;
  final String text;
  final int colorValue;
  final int count;
  final bool seen;
}

enum DemoCallDirection { incoming, outgoing, missed }

class DemoCall {
  const DemoCall({
    required this.name,
    required this.at,
    required this.direction,
    this.video = false,
    this.durationSeconds = 0,
  });

  final String name;
  final DateTime at;
  final DemoCallDirection direction;
  final bool video;
  final int durationSeconds;
}

class DesktopDemoState {
  const DesktopDemoState({
    required this.chats,
    required this.messages,
    required this.communities,
    required this.contacts,
    required this.statuses,
    required this.calls,
    required this.profile,
    required this.missedCalls,
    required this.babaThread,
  });

  final List<ConversationSummary> chats;

  /// Par clé de discussion (voir [desktopChatKey]).
  final Map<String, List<DemoMessage>> messages;
  final List<DesktopCommunityEntry> communities;
  final List<DesktopContactEntry> contacts;
  final List<DemoStatus> statuses;
  final List<DemoCall> calls;
  final DesktopProfile profile;
  final int missedCalls;
  final List<DemoMessage> babaThread;

  DesktopDemoState copyWith({
    List<ConversationSummary>? chats,
    Map<String, List<DemoMessage>>? messages,
    List<DemoMessage>? babaThread,
  }) => DesktopDemoState(
    chats: chats ?? this.chats,
    messages: messages ?? this.messages,
    communities: communities,
    contacts: contacts,
    statuses: statuses,
    calls: calls,
    profile: profile,
    missedCalls: missedCalls,
    babaThread: babaThread ?? this.babaThread,
  );

  /// Les messages marqués importants, du plus récent au plus ancien.
  List<(ConversationSummary, DemoMessage)> get starred => [
    for (final chat in chats)
      for (final message in messages[desktopChatKey(chat)] ?? const [])
        if (message.starred) (chat, message),
  ]..sort((a, b) => b.$2.at.compareTo(a.$2.at));
}

/// Copie d'un résumé avec quelques champs changés (le modèle du téléphone
/// n'a pas de `copyWith`, et n'en a pas besoin).
ConversationSummary _copy(
  ConversationSummary c, {
  bool? isPinned,
  bool? isMuted,
  bool? isFavorite,
  int? unreadCount,
  ConversationPreview? lastMessage,
}) => ConversationSummary(
  kind: c.kind,
  id: c.id,
  name: c.name,
  communityName: c.communityName,
  communityId: c.communityId,
  communityAvatar: c.communityAvatar,
  isAnnouncement: c.isAnnouncement,
  avatar: c.avatar,
  isPinned: isPinned ?? c.isPinned,
  isMuted: isMuted ?? c.isMuted,
  isArchived: c.isArchived,
  isFavorite: isFavorite ?? c.isFavorite,
  proofMode: c.proofMode,
  priorityTag: c.priorityTag,
  isUnknownContact: c.isUnknownContact,
  contactUserId: c.contactUserId,
  lastMessage: lastMessage ?? c.lastMessage,
  unreadCount: unreadCount ?? c.unreadCount,
  groupCount: c.groupCount,
  isVerified: c.isVerified,
  badge: c.badge,
  isBot: c.isBot,
);

/// Épinglées d'abord, puis la plus récente activité — l'ordre du serveur.
List<ConversationSummary> _sorted(List<ConversationSummary> chats) {
  final list = [...chats];
  list.sort((a, b) {
    if (a.isPinned != b.isPinned) return a.isPinned ? -1 : 1;
    final at = a.lastMessage?.createdAt;
    final bt = b.lastMessage?.createdAt;
    if (at == null || bt == null) return at == null ? 1 : -1;
    return bt.compareTo(at);
  });
  return list;
}

class DesktopDemoStore extends StateNotifier<DesktopDemoState>
    implements DesktopChatActions {
  DesktopDemoStore({DateTime? now}) : super(buildDesktopDemoState(now: now));

  final _timers = <Timer>[];
  int _seq = 0;

  @override
  void dispose() {
    for (final timer in _timers) {
      timer.cancel();
    }
    super.dispose();
  }

  void _replaceChat(
    String key,
    ConversationSummary Function(ConversationSummary) change,
  ) {
    state = state.copyWith(
      chats: _sorted([
        for (final chat in state.chats)
          desktopChatKey(chat) == key ? change(chat) : chat,
      ]),
    );
  }

  ConversationSummary? chatByKey(String key) =>
      state.chats.where((chat) => desktopChatKey(chat) == key).firstOrNull;

  @override
  bool get canMarkUnread => true;

  @override
  Future<void> setPinned(ConversationSummary chat, bool pinned) async =>
      _replaceChat(desktopChatKey(chat), (c) => _copy(c, isPinned: pinned));

  @override
  Future<void> setMuted(ConversationSummary chat, bool muted) async =>
      _replaceChat(desktopChatKey(chat), (c) => _copy(c, isMuted: muted));

  @override
  Future<void> setFavorite(ConversationSummary chat, bool favorite) async =>
      _replaceChat(desktopChatKey(chat), (c) => _copy(c, isFavorite: favorite));

  @override
  Future<void> setUnread(ConversationSummary chat, bool unread) async =>
      _replaceChat(
        desktopChatKey(chat),
        (c) => _copy(
          c,
          unreadCount: unread ? (c.unreadCount == 0 ? 1 : c.unreadCount) : 0,
        ),
      );

  @override
  Future<void> archive(ConversationSummary chat) async {
    final key = desktopChatKey(chat);
    state = state.copyWith(
      chats: [
        for (final c in state.chats)
          if (desktopChatKey(c) != key) c,
      ],
    );
  }

  /// Ouvrir une discussion la marque lue.
  void markOpened(String key) {
    final chat = chatByKey(key);
    if (chat == null || chat.unreadCount == 0) return;
    _replaceChat(key, (c) => _copy(c, unreadCount: 0));
  }

  @override
  ConversationSummary openWith(DesktopContactEntry contact) {
    final existing = state.chats
        .where((chat) => chat.kind == 'contact' && chat.name == contact.name)
        .firstOrNull;
    if (existing != null) return existing;
    final created = ConversationSummary.fromJson({
      'kind': 'contact',
      'id': 900 + state.chats.length,
      'name': contact.name,
      'contact_user_id': contact.userId,
      'unread_count': 0,
    });
    state = state.copyWith(chats: [created, ...state.chats]);
    return created;
  }

  String _id() => 'demo-local-${_seq++}';

  /// Envoie un message (fictif) : il passe de « envoyé » à « remis » puis
  /// « lu », pour que les coches se voient changer.
  void send(String key, String text, {DemoMessage? replyTo}) {
    final trimmed = text.trim();
    if (trimmed.isEmpty) return;
    final now = DateTime.now();
    final message = DemoMessage(
      id: _id(),
      mine: true,
      at: now,
      text: trimmed,
      receipt: DemoReceipt.sent,
      replyTo: replyTo,
    );
    _append(key, message);
    _replaceChat(
      key,
      (c) => _copy(
        c,
        lastMessage: ConversationPreview(
          messageId: message.id,
          messageType: 'TEXT',
          content: trimmed,
          createdAt: now,
          senderId: 0,
          senderName: null,
          isMine: true,
        ),
      ),
    );
    void later(Duration delay, DemoReceipt receipt) {
      _timers.add(
        Timer(delay, () {
          if (!mounted) return;
          _updateMessage(key, message.id, (m) => m.copyWith(receipt: receipt));
        }),
      );
    }

    later(const Duration(milliseconds: 700), DemoReceipt.delivered);
    later(const Duration(milliseconds: 1800), DemoReceipt.read);
  }

  void _append(String key, DemoMessage message) {
    state = state.copyWith(
      messages: {
        ...state.messages,
        key: [...?state.messages[key], message],
      },
    );
  }

  void _updateMessage(
    String key,
    String id,
    DemoMessage Function(DemoMessage) change,
  ) {
    final list = state.messages[key];
    if (list == null) return;
    state = state.copyWith(
      messages: {
        ...state.messages,
        key: [for (final m in list) m.id == id ? change(m) : m],
      },
    );
  }

  void react(String key, String id, String emoji) => _updateMessage(
    key,
    id,
    (m) => m.reaction == emoji
        ? m.copyWith(clearReaction: true)
        : m.copyWith(reaction: emoji),
  );

  void toggleStar(String key, String id) =>
      _updateMessage(key, id, (m) => m.copyWith(starred: !m.starred));

  void delete(String key, String id) {
    final list = state.messages[key];
    if (list == null) return;
    state = state.copyWith(
      messages: {
        ...state.messages,
        key: [
          for (final m in list)
            if (m.id != id) m,
        ],
      },
    );
  }

  /// Une question à Baba, et une réponse de démonstration (le texte de la
  /// réponse vient des traductions : [answer]).
  void askBaba(String question, String answer) {
    final q = question.trim();
    if (q.isEmpty) return;
    final now = DateTime.now();
    state = state.copyWith(
      babaThread: [
        ...state.babaThread,
        DemoMessage(id: _id(), mine: true, at: now, text: q),
      ],
    );
    _timers.add(
      Timer(const Duration(milliseconds: 900), () {
        if (!mounted) return;
        state = state.copyWith(
          babaThread: [
            ...state.babaThread,
            DemoMessage(
              id: _id(),
              mine: false,
              at: DateTime.now(),
              text: answer,
              author: 'Baba',
            ),
          ],
        );
      }),
    );
  }
}

final desktopDemoStoreProvider =
    StateNotifierProvider<DesktopDemoStore, DesktopDemoState>(
      (ref) => DesktopDemoStore(),
    );

// ── Les données ─────────────────────────────────────────────────────────

/// Construit l'état de démonstration, daté par rapport à [now].
DesktopDemoState buildDesktopDemoState({DateTime? now}) {
  final today = now ?? DateTime.now();
  DateTime at(int daysAgo, int hour, int minute) {
    final d = today.subtract(Duration(days: daysAgo));
    return DateTime(d.year, d.month, d.day, hour, minute);
  }

  String iso(DateTime t) => t.toUtc().toIso8601String();

  Map<String, dynamic> preview(
    String id,
    DateTime t, {
    String type = 'TEXT',
    String? content,
    bool mine = false,
    String? sender,
  }) => {
    'id': id,
    'message_type': type,
    'content': content,
    'created_at': iso(t),
    'sender_id': mine ? 0 : 1,
    'sender_name': sender,
    'is_mine': mine,
  };

  final chats = [
    ConversationSummary.fromJson({
      'kind': 'group',
      'id': 1,
      'name': 'Famille Koffi',
      'is_pinned': true,
      'unread_count': 2,
      'last_message': preview(
        'p1',
        at(0, 8, 12),
        content: 'On se retrouve dimanche chez Tantie ?',
        sender: 'Maman',
      ),
    }),
    ConversationSummary.fromJson({
      'kind': 'contact',
      'id': 2,
      'name': 'Awa Traoré',
      'contact_user_id': 102,
      'is_pinned': true,
      'last_message': preview('p2', at(0, 7, 45), type: 'IMAGE', mine: true),
    }),
    ConversationSummary.fromJson({
      'kind': 'contact',
      'id': 3,
      'name': 'Yao Kouassi',
      'contact_user_id': 103,
      'unread_count': 1,
      'last_message': preview(
        'p3',
        at(1, 19, 4),
        type: 'CALL',
        content: 'missed',
      ),
    }),
    ConversationSummary.fromJson({
      'kind': 'group',
      'id': 4,
      'name': 'Équipe Abidjan Tech',
      'is_favorite': true,
      'unread_count': 3,
      'last_message': preview(
        'p4',
        at(1, 17, 30),
        content: 'La réunion est décalée à 15 h',
        sender: 'Kader',
      ),
    }),
    ConversationSummary.fromJson({
      'kind': 'group',
      'id': 5,
      'name': 'Annonces',
      'community_name': 'Parents des Flamboyants',
      'community_id': 1,
      'is_announcement': true,
      'last_message': preview(
        'p5',
        at(2, 12, 0),
        content: 'Réunion des parents samedi à 10 h, salle polyvalente.',
        sender: 'Direction',
      ),
    }),
    ConversationSummary.fromJson({
      'kind': 'contact',
      'id': 6,
      'name': 'Aminata Diallo',
      'contact_user_id': 106,
      'is_muted': true,
      'last_message': preview(
        'p6',
        at(3, 21, 15),
        content: 'Merci pour hier 🙏',
      ),
    }),
    ConversationSummary.fromJson({
      'kind': 'contact',
      'id': 7,
      'name': 'Boutique Mariam',
      'contact_user_id': 107,
      'is_verified': true,
      'badge': 'PRO',
      'last_message': preview(
        'p7',
        at(4, 10, 20),
        content: 'Votre commande est prête, passez quand vous voulez.',
      ),
    }),
    ConversationSummary.fromJson({
      'kind': 'contact',
      'id': 8,
      'name': 'Serge Bamba',
      'contact_user_id': 108,
      'last_message': preview('p8', at(5, 9, 2), type: 'AUDIO'),
    }),
    ConversationSummary.fromJson({
      'kind': 'group',
      'id': 9,
      'name': 'Club de lecture',
      'last_message': preview(
        'p9',
        at(9, 18, 45),
        content: 'Prochain livre : « Allah n\'est pas obligé »',
        sender: 'Fatou',
      ),
    }),
    ConversationSummary.fromJson({
      'kind': 'contact',
      'id': 10,
      'name': 'Fatou Cissé',
      'contact_user_id': 110,
      'last_message': preview(
        'p10',
        at(12, 22, 10),
        content: 'À demain !',
        mine: true,
      ),
    }),
  ];

  String key(int index) => desktopChatKey(chats[index]);
  var n = 0;
  String id() => 'demo-${n++}';

  Map<String, dynamic> call({
    required String status,
    int? seconds,
    bool video = false,
  }) => {
    'status': status,
    'is_video': video,
    'call_type': 'direct',
    'duration_seconds': ?seconds,
  };

  final messages = <String, List<DemoMessage>>{
    // Awa : la discussion la plus complète, celle de la capture de référence
    // — séparateurs de jour, appels manqué et abouti, photos, coches bleues.
    key(1): [
      DemoMessage(
        id: id(),
        mine: false,
        at: at(3, 18, 2),
        text: 'Bonsoir ! Tu es bien arrivée à Yamoussoukro ?',
      ),
      DemoMessage(
        id: id(),
        mine: true,
        at: at(3, 18, 5),
        text: 'Oui, ce matin. Le voyage s\'est très bien passé 😊',
      ),
      DemoMessage(
        id: id(),
        mine: false,
        at: at(3, 18, 40),
        kind: DemoMessageKind.call,
        callPayload: call(status: 'missed'),
      ),
      DemoMessage(
        id: id(),
        mine: true,
        at: at(1, 20, 11),
        kind: DemoMessageKind.call,
        callPayload: call(status: 'ended', seconds: 184),
      ),
      DemoMessage(
        id: id(),
        mine: false,
        at: at(1, 20, 16),
        text: 'Je t\'envoie les photos du mariage ce soir',
        starred: true,
      ),
      DemoMessage(
        id: id(),
        mine: false,
        at: at(1, 21, 3),
        kind: DemoMessageKind.photo,
        photoAsset: 'assets/wallpapers/scenes/ci.webp',
        text: 'La famille au complet 🎉',
      ),
      DemoMessage(
        id: id(),
        mine: true,
        at: at(0, 7, 30),
        text: 'Elles sont magnifiques ! Merci 🙏',
        reaction: '❤️',
      ),
      DemoMessage(
        id: id(),
        mine: false,
        at: at(0, 7, 38),
        text: 'On se voit samedi au marché de Cocody ?',
      ),
      DemoMessage(
        id: id(),
        mine: true,
        at: at(0, 7, 45),
        kind: DemoMessageKind.photo,
        photoAsset: 'assets/wallpapers/scenes/tabaski.webp',
        text: 'Comme la dernière fois ?',
      ),
    ],
    key(0): [
      DemoMessage(
        id: id(),
        mine: false,
        at: at(1, 19, 0),
        author: 'Papa',
        authorId: 11,
        text: 'Le poulet braisé était excellent hier 👌',
      ),
      DemoMessage(
        id: id(),
        mine: true,
        at: at(1, 19, 8),
        text: 'C\'est la recette de Tantie Adjoua !',
      ),
      DemoMessage(
        id: id(),
        mine: false,
        at: at(0, 8, 2),
        author: 'Kofi',
        authorId: 12,
        text: 'Bonjour la famille ☀️',
      ),
      DemoMessage(
        id: id(),
        mine: false,
        at: at(0, 8, 12),
        author: 'Maman',
        authorId: 13,
        text: 'On se retrouve dimanche chez Tantie ?',
      ),
    ],
    key(2): [
      DemoMessage(
        id: id(),
        mine: true,
        at: at(2, 14, 20),
        text: 'Yao, tu as reçu le devis ?',
      ),
      DemoMessage(
        id: id(),
        mine: false,
        at: at(2, 15, 1),
        text: 'Oui, je regarde ça ce soir.',
      ),
      DemoMessage(
        id: id(),
        mine: false,
        at: at(1, 19, 4),
        kind: DemoMessageKind.call,
        callPayload: call(status: 'missed'),
      ),
    ],
    key(3): [
      DemoMessage(
        id: id(),
        mine: false,
        at: at(1, 16, 50),
        author: 'Mariam',
        authorId: 21,
        text: 'Le client a validé la maquette 🎉',
      ),
      DemoMessage(
        id: id(),
        mine: true,
        at: at(1, 17, 2),
        text: 'Excellent, bravo à toute l\'équipe !',
      ),
      DemoMessage(
        id: id(),
        mine: false,
        at: at(1, 17, 25),
        author: 'Ibrahim',
        authorId: 22,
        kind: DemoMessageKind.voice,
        voiceSeconds: 42,
      ),
      DemoMessage(
        id: id(),
        mine: false,
        at: at(1, 17, 30),
        author: 'Kader',
        authorId: 23,
        text: 'La réunion est décalée à 15 h',
      ),
    ],
    key(4): [
      DemoMessage(
        id: id(),
        mine: false,
        at: at(2, 12, 0),
        author: 'Direction',
        authorId: 31,
        text: 'Réunion des parents samedi à 10 h, salle polyvalente.',
      ),
    ],
    key(5): [
      DemoMessage(
        id: id(),
        mine: true,
        at: at(3, 20, 58),
        text: 'Bonne soirée Aminata !',
      ),
      DemoMessage(
        id: id(),
        mine: false,
        at: at(3, 21, 15),
        text: 'Merci pour hier 🙏',
      ),
    ],
    key(6): [
      DemoMessage(
        id: id(),
        mine: true,
        at: at(4, 9, 40),
        text: 'Bonjour, ma commande de pagnes est-elle arrivée ?',
      ),
      DemoMessage(
        id: id(),
        mine: false,
        at: at(4, 10, 20),
        text: 'Votre commande est prête, passez quand vous voulez.',
      ),
    ],
    key(7): [
      DemoMessage(
        id: id(),
        mine: true,
        at: at(5, 8, 55),
        text: 'Serge, on part à quelle heure ?',
      ),
      DemoMessage(
        id: id(),
        mine: false,
        at: at(5, 9, 2),
        kind: DemoMessageKind.voice,
        voiceSeconds: 18,
      ),
    ],
    key(8): [
      DemoMessage(
        id: id(),
        mine: false,
        at: at(9, 18, 45),
        author: 'Fatou',
        authorId: 41,
        text: 'Prochain livre : « Allah n\'est pas obligé »',
      ),
    ],
    key(9): [
      DemoMessage(
        id: id(),
        mine: false,
        at: at(12, 22, 0),
        text: 'On se voit demain au bureau ?',
      ),
      DemoMessage(id: id(), mine: true, at: at(12, 22, 10), text: 'À demain !'),
    ],
  };

  return DesktopDemoState(
    chats: chats,
    messages: messages,
    communities: const [
      DesktopCommunityEntry(
        id: 1,
        name: 'Parents des Flamboyants',
        description: 'Les parents d\'élèves de l\'école Les Flamboyants.',
        unread: 4,
        groupCount: 4,
      ),
      DesktopCommunityEntry(
        id: 2,
        name: 'Quartier Riviera 3',
        description: 'Entraide, sécurité et annonces du quartier.',
        unread: 12,
        groupCount: 6,
      ),
      DesktopCommunityEntry(
        id: 3,
        name: 'Anciens du lycée classique',
        description: 'Promotion 2008.',
        unread: 0,
        groupCount: 3,
      ),
    ],
    contacts: const [
      DesktopContactEntry(
        name: 'Adama Ouattara',
        userId: 201,
        about: 'Disponible',
      ),
      DesktopContactEntry(
        name: 'Aminata Diallo',
        userId: 106,
        about: 'Au travail',
      ),
      DesktopContactEntry(name: 'Awa Traoré', userId: 102, about: '☀️'),
      DesktopContactEntry(
        name: 'Christelle N\'Guessan',
        userId: 202,
        about: 'Pokou, c\'est chez nous',
      ),
      DesktopContactEntry(name: 'Fatou Cissé', userId: 110),
      DesktopContactEntry(
        name: 'Koné Ibrahim',
        userId: 203,
        about: 'En réunion',
      ),
      DesktopContactEntry(name: 'Serge Bamba', userId: 108),
      DesktopContactEntry(
        name: 'Yao Kouassi',
        userId: 103,
        about: 'Disponible',
      ),
    ],
    statuses: [
      DemoStatus(
        name: 'Awa Traoré',
        at: at(0, 7, 2),
        text: 'Bonne fête à toutes les mamans 💐',
        colorValue: 0xFFA4512A,
        count: 2,
      ),
      DemoStatus(
        name: 'Boutique Mariam',
        at: at(0, 6, 30),
        text: 'Nouveaux pagnes wax arrivés ce matin !',
        colorValue: 0xFF245C9E,
      ),
      DemoStatus(
        name: 'Yao Kouassi',
        at: at(1, 22, 14),
        text: 'Match ce soir 🇨🇮⚽️',
        colorValue: 0xFF1E7A46,
        count: 3,
      ),
      DemoStatus(
        name: 'Aminata Diallo',
        at: at(1, 9, 40),
        text: 'Lundi, on recommence 💪',
        colorValue: 0xFF7B1FA2,
        seen: true,
      ),
      DemoStatus(
        name: 'Serge Bamba',
        at: at(1, 8, 5),
        text: 'Coucher de soleil à Grand-Bassam',
        colorValue: 0xFFD84315,
        seen: true,
      ),
    ],
    calls: [
      DemoCall(
        name: 'Yao Kouassi',
        at: at(1, 19, 4),
        direction: DemoCallDirection.missed,
      ),
      DemoCall(
        name: 'Awa Traoré',
        at: at(1, 20, 11),
        direction: DemoCallDirection.outgoing,
        durationSeconds: 184,
      ),
      DemoCall(
        name: 'Famille Koffi',
        at: at(2, 13, 0),
        direction: DemoCallDirection.incoming,
        video: true,
        durationSeconds: 1260,
      ),
      DemoCall(
        name: 'Awa Traoré',
        at: at(3, 18, 40),
        direction: DemoCallDirection.missed,
      ),
      DemoCall(
        name: 'Boutique Mariam',
        at: at(4, 10, 2),
        direction: DemoCallDirection.outgoing,
        durationSeconds: 95,
      ),
    ],
    profile: const DesktopProfile(name: 'Adjoua Konan'),
    missedCalls: 2,
    babaThread: const [],
  );
}
