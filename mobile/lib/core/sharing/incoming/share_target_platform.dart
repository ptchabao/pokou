import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:receive_sharing_intent/receive_sharing_intent.dart';

import 'shared_content.dart';

/// Un raccourci de partage direct : une discussion récente, avec son nom et
/// son avatar — JAMAIS le contenu d'un message.
class ShareShortcut {
  const ShareShortcut({
    required this.key,
    required this.name,
    required this.isGroup,
    this.avatarPath,
    this.lastSentMessageId,
  });

  /// `c<id de la personne>` ou `g<id du groupe>` — même clé que
  /// `ForwardTarget.key`.
  final String key;
  final String name;
  final bool isGroup;

  /// Le fichier de l'avatar s'il est déjà sur l'appareil ; sinon le natif
  /// dessine l'initiale.
  final String? avatarPath;

  /// Le dernier message de la discussion, quand c'est MOI qui l'ai envoyé
  /// (sur ce téléphone ou un autre). iOS en fait une « donation »
  /// `INSendMessageIntent` — une seule par message — pour proposer la
  /// discussion en tête de sa feuille de partage. Jamais le contenu : un
  /// identifiant.
  final String? lastSentMessageId;

  Map<String, Object?> toMap() => {
    'key': key,
    'name': name,
    'isGroup': isGroup,
    'avatarPath': avatarPath,
    'lastSentMessageId': lastSentMessageId,
  };

  @override
  bool operator ==(Object other) =>
      other is ShareShortcut &&
      other.key == key &&
      other.name == name &&
      other.isGroup == isGroup &&
      other.avatarPath == avatarPath &&
      other.lastSentMessageId == lastSentMessageId;

  @override
  int get hashCode =>
      Object.hash(key, name, isGroup, avatarPath, lastSentMessageId);
}

/// Ce qui accompagne un partage et que le greffon ne transmet pas : la
/// discussion visée (raccourci de partage Android, suggestion iOS), le
/// texte joint à un fichier, et ce que le natif a écarté AVANT copie
/// (fichiers de plus de 25 Mo, au-delà de trente).
class ShareExtras {
  const ShareExtras({
    this.targetKey,
    this.text,
    this.tooLarge = const [],
    this.dropped = 0,
  });

  factory ShareExtras.fromMap(Map<Object?, Object?>? map) {
    if (map == null) return const ShareExtras();
    final target = map['target'];
    final text = map['text'];
    final tooLarge = map['tooLarge'];
    final dropped = map['dropped'];
    return ShareExtras(
      targetKey: target is String && target.isNotEmpty ? target : null,
      text: text is String && text.trim().isNotEmpty ? text : null,
      tooLarge: tooLarge is List ? tooLarge.whereType<String>().toList() : const [],
      dropped: dropped is int ? dropped : 0,
    );
  }

  final String? targetKey;
  final String? text;
  final List<String> tooLarge;
  final int dropped;
}

/// La plateforme vue par Pokou : ce qui arrive par la feuille de partage,
/// et les raccourcis qu'on y publie.
///
/// Une interface plutôt que des appels directs au greffon : le contrôleur et
/// les raccourcis se testent avec une fausse plateforme, et l'ordinateur
/// (macOS, Windows, Linux) reçoit une plateforme muette — le partage entrant
/// n'y existe pas.
abstract class ShareTargetPlatform {
  /// Le partage qui a LANCÉ l'application (démarrage à froid), s'il y en a.
  Future<List<RawSharedItem>> initialItems();

  /// Les partages reçus pendant que l'application tourne.
  Stream<List<RawSharedItem>> get itemStream;

  /// Oublie le partage de démarrage, une fois pris en charge.
  Future<void> reset();

  /// Ce qui accompagne le dernier partage reçu, puis l'oublie.
  Future<ShareExtras> takeShareExtras();

  /// La discussion qu'un raccourci de lanceur demande d'ouvrir (appui long
  /// sur l'icône de Pokou, Android) au démarrage, puis l'oublie.
  Future<String?> takeLaunchConversationKey();

  /// Les mêmes demandes, application déjà ouverte.
  Stream<String> get launchConversations;

  /// Remplace les raccourcis de partage publiés (Android), ou signale les
  /// derniers envois (iOS).
  Future<void> publishShortcuts(List<ShareShortcut> shortcuts);

  /// Retire tous les raccourcis et suggestions (déconnexion).
  Future<void> clearShortcuts();

  /// Signale un envoi vers une discussion : classe le raccourci sur Android,
  /// alimente les suggestions de partage sur iOS.
  Future<void> reportSent(ShareShortcut target);

  /// `true` quand les liens `url` du greffon sont des partages (iOS), et non
  /// les App Links qui ouvrent l'application (Android).
  bool get urlItemsAreShares;
}

/// Ordinateur, web, tests : rien n'arrive, rien ne se publie.
class SilentShareTargetPlatform implements ShareTargetPlatform {
  const SilentShareTargetPlatform();

  @override
  Future<List<RawSharedItem>> initialItems() async => const [];

  @override
  Stream<List<RawSharedItem>> get itemStream => const Stream.empty();

  @override
  Future<void> reset() async {}

  @override
  Future<ShareExtras> takeShareExtras() async => const ShareExtras();

  @override
  Future<String?> takeLaunchConversationKey() async => null;

  @override
  Stream<String> get launchConversations => const Stream.empty();

  @override
  Future<void> publishShortcuts(List<ShareShortcut> shortcuts) async {}

  @override
  Future<void> clearShortcuts() async {}

  @override
  Future<void> reportSent(ShareShortcut target) async {}

  @override
  bool get urlItemsAreShares => false;
}

/// Android et iOS : `receive_sharing_intent` pour le contenu reçu, et un
/// petit canal à nous (`com.pokou.pokou/share_target`) pour ce que le
/// greffon ne fait pas — la discussion visée par un raccourci, ce que le
/// natif a écarté, et la publication des raccourcis (voir
/// share/ShareTargetBridge.kt et ShareTargetBridge.swift).
class PluginShareTargetPlatform implements ShareTargetPlatform {
  PluginShareTargetPlatform({required this.isIOS});

  final bool isIOS;

  static const _channel = MethodChannel('com.pokou.pokou/share_target');

  ReceiveSharingIntent get _plugin => ReceiveSharingIntent.instance;

  static List<RawSharedItem> _map(List<SharedMediaFile> files) => [
    for (final f in files)
      RawSharedItem(
        path: f.path,
        type: f.type.value,
        mimeType: f.mimeType,
        thumbnail: f.thumbnail,
      ),
  ];

  @override
  Future<List<RawSharedItem>> initialItems() async {
    try {
      return _map(await _plugin.getInitialMedia());
    } catch (error) {
      debugPrint('[Pokou/partage] partage de démarrage illisible : $error');
      return const [];
    }
  }

  Stream<List<RawSharedItem>>? _stream;

  @override
  Stream<List<RawSharedItem>> get itemStream => _stream ??= _plugin
      .getMediaStream()
      .map(_map)
      .handleError(
        (Object error) =>
            debugPrint('[Pokou/partage] flux de partage en erreur : $error'),
      );

  @override
  Future<void> reset() async {
    try {
      await _plugin.reset();
    } catch (_) {}
  }

  Future<T?> _invoke<T>(String method, [Object? arguments]) async {
    try {
      return await _channel.invokeMethod<T>(method, arguments);
    } on MissingPluginException {
      return null;
    } on PlatformException catch (error) {
      debugPrint('[Pokou/partage] $method : ${error.message}');
      return null;
    }
  }

  @override
  Future<ShareExtras> takeShareExtras() async => ShareExtras.fromMap(
    await _invoke<Map<Object?, Object?>>('takeShareExtras'),
  );

  @override
  Future<String?> takeLaunchConversationKey() =>
      _invoke<String>('takeLaunchConversation');

  StreamController<String>? _launches;

  @override
  Stream<String> get launchConversations {
    final existing = _launches;
    if (existing != null) return existing.stream;
    final controller = StreamController<String>.broadcast();
    _launches = controller;
    _channel.setMethodCallHandler((call) async {
      if (call.method == 'onLaunchConversation' && call.arguments is String) {
        controller.add(call.arguments as String);
      }
      return null;
    });
    return controller.stream;
  }

  @override
  Future<void> publishShortcuts(List<ShareShortcut> shortcuts) async {
    // Android : des raccourcis de partage (ShortcutManagerCompat). iOS : pas
    // de raccourcis, mais une donation par message envoyé — c'est d'elles
    // que viennent ses suggestions de partage.
    await _invoke<void>('publishShortcuts', [
      for (final s in shortcuts) s.toMap(),
    ]);
  }

  @override
  Future<void> clearShortcuts() => _invoke<void>('clearShortcuts');

  @override
  Future<void> reportSent(ShareShortcut target) =>
      _invoke<void>('reportSent', target.toMap());

  @override
  bool get urlItemsAreShares => isIOS;
}

/// La plateforme de CE téléphone.
ShareTargetPlatform defaultShareTargetPlatform() {
  if (kIsWeb) return const SilentShareTargetPlatform();
  return switch (defaultTargetPlatform) {
    TargetPlatform.android => PluginShareTargetPlatform(isIOS: false),
    TargetPlatform.iOS => PluginShareTargetPlatform(isIOS: true),
    _ => const SilentShareTargetPlatform(),
  };
}
