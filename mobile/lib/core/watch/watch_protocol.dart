import 'dart:convert';

import 'package:characters/characters.dart';
import 'package:flutter/foundation.dart';

/// Le protocole entre le téléphone et la montre.
///
/// La montre est un COMPAGNON : elle n'a pas de clés, ne parle jamais à
/// l'API, et ne voit que ce que le téléphone lui confie, déjà déchiffré, par
/// la liaison sécurisée du système (Data Layer sur Wear OS,
/// WatchConnectivity sur Apple Watch). Voir docs/montres.md.
///
/// ── Téléphone → montre : un instantané ─────────────────────────────────
///
/// Un seul document JSON, remplacé en entier à chaque changement :
///
/// ```json
/// {
///   "v": 1, "at": 1735200000000, "preview": true,
///   "replies": ["J'arrive", "…"],
///   "chats": [{"k": "contact:12", "n": "Awa", "i": "AW", "g": false,
///              "t": "À ce soir", "me": false, "ts": 1735…, "u": 2, "m": false}],
///   "threads": {"contact:12": [{"id": "…", "me": false, "s": "Awa",
///                               "t": "À ce soir", "ts": 1735…}]},
///   "call": {"id": "room", "n": "Awa", "video": false}
/// }
/// ```
///
/// Remplacer plutôt que patcher : la liaison peut perdre ou réordonner des
/// envois (montre hors de portée), et un document complet se répare tout
/// seul au suivant.
///
/// ── Montre → téléphone : des actions ───────────────────────────────────
///
/// `{"a": "reply", "k": "contact:12", "t": "J'arrive"}` — voir [WatchAction].
/// Le téléphone les exécute par ses dépôts habituels : c'est LUI qui
/// chiffre et envoie.

/// Version du format. La montre ignore un instantané d'une version
/// qu'elle ne connaît pas plutôt que de l'afficher de travers.
const kWatchProtocolVersion = 1;

/// Au plus 20 discussions…
const kWatchMaxChats = 20;

/// … 30 messages par discussion ouverte…
const kWatchMaxMessages = 30;

/// … et 3 discussions ouvertes à la fois sur la montre.
const kWatchMaxOpenThreads = 3;

/// Un message ne dépasse pas 300 caractères, un aperçu de liste 120.
const kWatchMaxTextChars = 300;
const kWatchMaxPreviewChars = 120;
const kWatchMaxNameChars = 48;

/// Les réponses rapides : 8 au plus, de 60 caractères.
const kWatchMaxQuickReplies = 8;
const kWatchMaxQuickReplyChars = 60;

/// La taille maximale de l'instantané encodé. La Data Layer accepte 100 Ko
/// par élément, WatchConnectivity environ 64 Ko par message : 60 000
/// octets passent partout, avec de la marge.
const kWatchMaxSnapshotBytes = 60000;

/// Les types d'action envoyés par la montre.
abstract final class WatchActionType {
  /// L'appli montre vient de s'ouvrir : un instantané frais, maintenant.
  static const hello = 'hello';

  /// Une discussion ouverte sur la montre : ses derniers messages entrent
  /// dans l'instantané.
  static const open = 'open';
  static const close = 'close';
  static const reply = 'reply';
  static const react = 'react';
  static const read = 'read';
  static const callAnswer = 'call_answer';
  static const callDecline = 'call_decline';
}

/// Une action reçue de la montre. `null` pour un document illisible ou
/// incomplet — on n'exécute jamais une action à moitié comprise.
@immutable
class WatchAction {
  const WatchAction({
    required this.type,
    this.conversationKey,
    this.text,
    this.messageId,
    this.emoji,
    this.callId,
  });

  final String type;
  final String? conversationKey;
  final String? text;
  final String? messageId;
  final String? emoji;
  final String? callId;

  static WatchAction? tryParse(Object? raw) {
    Map<String, dynamic>? json;
    if (raw is String) {
      try {
        json = jsonDecode(raw) as Map<String, dynamic>;
      } catch (_) {
        return null;
      }
    } else if (raw is Map) {
      json = Map<String, dynamic>.from(raw);
    }
    if (json == null) return null;
    final type = json['a'];
    if (type is! String) return null;
    final key = json['k'] as String?;
    final action = WatchAction(
      type: type,
      conversationKey: key != null && WatchConversationKey.tryParse(key) != null
          ? key
          : null,
      text: (json['t'] as String?)?.trim(),
      messageId: json['m'] as String?,
      emoji: json['e'] as String?,
      callId: json['c'] as String?,
    );
    final needsKey = {
      WatchActionType.open,
      WatchActionType.close,
      WatchActionType.reply,
      WatchActionType.react,
      WatchActionType.read,
    };
    if (needsKey.contains(type) && action.conversationKey == null) return null;
    if (type == WatchActionType.reply && (action.text?.isEmpty ?? true)) {
      return null;
    }
    if (type == WatchActionType.react &&
        (action.messageId == null || (action.emoji?.isEmpty ?? true))) {
      return null;
    }
    return action;
  }

  Map<String, dynamic> toJson() => {
    'a': type,
    'k': ?conversationKey,
    't': ?text,
    'm': ?messageId,
    'e': ?emoji,
    'c': ?callId,
  };
}

/// `contact:12` ou `group:7` — la même clé que les notifications.
@immutable
class WatchConversationKey {
  const WatchConversationKey.contact(int this.contactUserId) : groupId = null;
  const WatchConversationKey.group(int this.groupId) : contactUserId = null;

  final int? contactUserId;
  final int? groupId;

  bool get isGroup => groupId != null;

  static WatchConversationKey? tryParse(String raw) {
    final parts = raw.split(':');
    if (parts.length != 2) return null;
    final id = int.tryParse(parts[1]);
    if (id == null) return null;
    return switch (parts[0]) {
      'contact' => WatchConversationKey.contact(id),
      'group' => WatchConversationKey.group(id),
      _ => null,
    };
  }

  @override
  String toString() =>
      isGroup ? 'group:$groupId' : 'contact:$contactUserId';

  @override
  bool operator ==(Object other) =>
      other is WatchConversationKey && other.toString() == toString();

  @override
  int get hashCode => toString().hashCode;
}

/// Une ligne de la liste des discussions, telle que la montre la montre.
@immutable
class WatchConversation {
  const WatchConversation({
    required this.key,
    required this.name,
    required this.isGroup,
    this.preview,
    this.lastFromMe = false,
    this.lastSender,
    this.at,
    this.unread = 0,
    this.muted = false,
  });

  final String key;
  final String name;
  final bool isGroup;

  /// Le texte du dernier message, ou son libellé (« 📷 Photo »).
  final String? preview;
  final bool lastFromMe;

  /// Dans un groupe, qui a écrit le dernier message.
  final String? lastSender;
  final DateTime? at;
  final int unread;
  final bool muted;
}

/// Un message d'une discussion ouverte sur la montre.
@immutable
class WatchMessage {
  const WatchMessage({
    required this.id,
    required this.fromMe,
    required this.sender,
    required this.text,
    required this.at,
  });

  final String id;
  final bool fromMe;
  final String sender;

  /// Le texte, ou le libellé d'un média (« 🎤 Message vocal ») : la montre
  /// ne télécharge aucun fichier.
  final String text;
  final DateTime at;
}

/// L'appel qui sonne sur le téléphone.
@immutable
class WatchCall {
  const WatchCall({
    required this.id,
    required this.callerName,
    this.isVideo = false,
    this.groupName,
  });

  final String id;
  final String callerName;
  final bool isVideo;
  final String? groupName;

  Map<String, dynamic> toJson() => {
    'id': id,
    'n': _clip(callerName, kWatchMaxNameChars),
    'video': isVideo,
    if (groupName != null) 'gn': _clip(groupName!, kWatchMaxNameChars),
  };
}

/// Les initiales d'un nom : « Awa Traoré » → « AT », « Bénin » → « BÉ ».
/// Les emojis et les chiffres tiennent comme une lettre.
String watchInitials(String name) {
  final words = name
      .trim()
      .split(RegExp(r'\s+'))
      .where((word) => word.isNotEmpty)
      .toList();
  if (words.isEmpty) return '?';
  String first(String word) => word.characters.first.toUpperCase();
  if (words.length == 1) {
    final chars = words.first.characters;
    return chars.take(2).toString().toUpperCase();
  }
  return '${first(words.first)}${first(words.last)}';
}

String _clip(String text, int max) {
  final single = text.replaceAll(RegExp(r'\s+'), ' ').trim();
  final chars = single.characters;
  if (chars.length <= max) return single;
  return '${chars.take(max - 1)}…';
}

String _clipMultiline(String text, int max) {
  final trimmed = text.trim();
  final chars = trimmed.characters;
  if (chars.length <= max) return trimmed;
  return '${chars.take(max - 1)}…';
}

/// Nettoie les réponses rapides : sans vide, sans doublon, bornées.
List<String> normalizeQuickReplies(Iterable<String> replies) {
  final seen = <String>{};
  final result = <String>[];
  for (final reply in replies) {
    final clean = _clip(reply, kWatchMaxQuickReplyChars);
    if (clean.isEmpty || !seen.add(clean)) continue;
    result.add(clean);
    if (result.length == kWatchMaxQuickReplies) break;
  }
  return result;
}

/// Construit l'instantané envoyé à la montre, et le BORNE.
///
/// `showContent` coupé : ni aperçu ni message — seulement les noms, les
/// heures et les non-lus, comme une notification sans aperçu. La montre
/// peut toujours répondre.
///
/// La taille encodée ne dépasse jamais [maxBytes] : on retire d'abord les
/// messages les plus anciens des discussions ouvertes, puis ces
/// discussions, puis des lignes de la liste.
Map<String, dynamic> buildWatchSnapshot({
  required List<WatchConversation> conversations,
  required Map<String, List<WatchMessage>> threads,
  required List<String> quickReplies,
  required bool showContent,
  required DateTime now,
  WatchCall? call,
  int maxBytes = kWatchMaxSnapshotBytes,
}) {
  final chats = <Map<String, dynamic>>[
    for (final chat in conversations.take(kWatchMaxChats))
      {
        'k': chat.key,
        'n': _clip(chat.name, kWatchMaxNameChars),
        'i': watchInitials(chat.name),
        'g': chat.isGroup,
        if (showContent && chat.preview != null)
          't': _clip(chat.preview!, kWatchMaxPreviewChars),
        if (showContent && chat.isGroup && chat.lastSender != null)
          's': _clip(chat.lastSender!, kWatchMaxNameChars),
        'me': chat.lastFromMe,
        if (chat.at != null) 'ts': chat.at!.millisecondsSinceEpoch,
        'u': chat.unread,
        'm': chat.muted,
      },
  ];

  final keptThreads = <String, List<Map<String, dynamic>>>{};
  if (showContent) {
    for (final entry in threads.entries.take(kWatchMaxOpenThreads)) {
      final messages = [...entry.value]..sort((a, b) => a.at.compareTo(b.at));
      final recent = messages.length > kWatchMaxMessages
          ? messages.sublist(messages.length - kWatchMaxMessages)
          : messages;
      keptThreads[entry.key] = [
        for (final message in recent)
          {
            'id': message.id,
            'me': message.fromMe,
            's': _clip(message.sender, kWatchMaxNameChars),
            't': _clipMultiline(message.text, kWatchMaxTextChars),
            'ts': message.at.millisecondsSinceEpoch,
          },
      ];
    }
  }

  Map<String, dynamic> assemble() => {
    'v': kWatchProtocolVersion,
    'at': now.millisecondsSinceEpoch,
    'preview': showContent,
    'replies': normalizeQuickReplies(quickReplies),
    'chats': chats,
    'threads': keptThreads,
    'call': ?call?.toJson(),
  };

  int sizeOf(Map<String, dynamic> snapshot) =>
      utf8.encode(jsonEncode(snapshot)).length;

  var snapshot = assemble();
  // Trop gros : les plus vieux messages partent d'abord, discussion par
  // discussion, en commençant par la plus chargée.
  while (sizeOf(snapshot) > maxBytes) {
    final fullest = keptThreads.entries
        .where((entry) => entry.value.isNotEmpty)
        .fold<MapEntry<String, List<Map<String, dynamic>>>?>(
          null,
          (best, entry) =>
              best == null || entry.value.length > best.value.length
              ? entry
              : best,
        );
    if (fullest != null && fullest.value.length > 5) {
      fullest.value.removeAt(0);
    } else if (keptThreads.isNotEmpty) {
      keptThreads.remove(keptThreads.keys.last);
    } else if (chats.length > 1) {
      chats.removeLast();
    } else {
      break;
    }
    snapshot = assemble();
  }
  return snapshot;
}
