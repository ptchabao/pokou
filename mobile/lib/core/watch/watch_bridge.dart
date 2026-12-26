import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';

import 'watch_platform.dart';
import 'watch_protocol.dart';
import 'watch_settings.dart';

/// D'où viennent les discussions et les messages montrés sur la montre —
/// les dépôts du téléphone, déjà déchiffrés (voir watch_live.dart).
abstract class WatchDataSource {
  Future<List<WatchConversation>> conversations();

  /// Les derniers messages d'une discussion, du plus ancien au plus récent.
  Future<List<WatchMessage>> messages(WatchConversationKey key);
}

/// Ce que la montre demande, exécuté par les dépôts du téléphone comme si
/// l'utilisateur agissait dans l'application. Le chiffrement se fait ici,
/// sur le téléphone : la montre n'a pas de clé.
abstract class WatchActionSink {
  Future<void> reply(WatchConversationKey key, String text);

  Future<void> react(WatchConversationKey key, String messageId, String emoji);

  /// [lastMessageId] : le dernier message reçu que la montre affichait.
  Future<void> markRead(WatchConversationKey key, {String? lastMessageId});

  Future<void> answerCall(String callId);

  Future<void> declineCall(String callId);
}

/// Le pont téléphone → montre.
///
/// - Il ne travaille que si une montre est appairée et que Pokou y est
///   installé ([WatchStatus.active]).
/// - Il pousse un instantané complet et borné (voir [buildWatchSnapshot]),
///   au plus une fois par [debounce] : dix messages qui arrivent ensemble
///   font un seul envoi.
/// - Un appel entrant part tout de suite.
/// - Il exécute les actions de la montre par [WatchActionSink].
class WatchBridge {
  WatchBridge({
    required this.platform,
    required this.data,
    required this.actions,
    required this.settings,
    required this.quickReplies,
    this.debounce = const Duration(milliseconds: 1500),
    DateTime Function()? clock,
  }) : _clock = clock ?? DateTime.now;

  final WatchPlatform platform;
  final WatchDataSource data;
  final WatchActionSink actions;

  /// Les réglages « Montre » en vigueur.
  final WatchSettings Function() settings;

  /// Les réponses rapides effectives (celles de l'utilisateur, ou celles de
  /// Pokou dans la langue de l'application).
  final List<String> Function() quickReplies;

  final Duration debounce;
  final DateTime Function() _clock;

  WatchStatus _status = WatchStatus.none;
  WatchStatus get status => _status;

  /// Les discussions ouvertes sur la montre, la plus récente en dernier.
  final List<WatchConversationKey> _openThreads = [];
  List<WatchConversationKey> get openThreads => List.unmodifiable(_openThreads);

  WatchCall? _call;
  Timer? _timer;
  bool _pushing = false;
  bool _pushAgain = false;
  final List<StreamSubscription<Object?>> _subscriptions = [];

  /// Branche le pont : l'état de la montre, ses actions, et celles reçues
  /// pendant que Dart ne tournait pas.
  Future<void> start() async {
    _subscriptions
      ..add(platform.actions.listen((raw) => unawaited(handleRaw(raw))))
      ..add(platform.statusChanges.listen(_onStatus));
    await refreshStatus();
    final pending = await platform.attach();
    for (final raw in pending) {
      await handleRaw(raw);
    }
  }

  Future<void> refreshStatus() async => _onStatus(await platform.status());

  void _onStatus(WatchStatus next) {
    final wasActive = _status.active;
    _status = next;
    if (next.active && !wasActive) schedulePush();
  }

  /// Quelque chose a changé : un instantané partira après [debounce].
  void schedulePush() {
    if (!_status.active) return;
    _timer?.cancel();
    _timer = Timer(debounce, () => unawaited(pushNow()));
  }

  /// Envoie l'instantané maintenant. Deux envois ne se chevauchent pas : un
  /// changement survenu pendant le calcul en relance un à la fin.
  Future<void> pushNow() async {
    _timer?.cancel();
    if (!_status.active) return;
    if (_pushing) {
      _pushAgain = true;
      return;
    }
    _pushing = true;
    try {
      final snapshot = await buildSnapshot();
      await platform.send(jsonEncode(snapshot));
    } catch (exc) {
      debugPrint('[Watch] Instantané non envoyé: $exc');
    } finally {
      _pushing = false;
      if (_pushAgain) {
        _pushAgain = false;
        unawaited(pushNow());
      }
    }
  }

  /// L'instantané tel qu'il partirait maintenant.
  @visibleForTesting
  Future<Map<String, dynamic>> buildSnapshot() async {
    final current = settings();
    List<WatchConversation> conversations;
    try {
      conversations = await data.conversations();
    } catch (exc) {
      debugPrint('[Watch] Discussions indisponibles: $exc');
      conversations = const [];
    }
    final threads = <String, List<WatchMessage>>{};
    // Aperçu coupé : aucun message n'est même lu pour la montre.
    if (current.showContent) {
      // La plus récemment ouverte d'abord : c'est elle que l'on garde si
      // l'instantané doit maigrir.
      for (final key in _openThreads.reversed) {
        try {
          threads[key.toString()] = await data.messages(key);
        } catch (exc) {
          debugPrint('[Watch] Messages de $key indisponibles: $exc');
        }
      }
    }
    return buildWatchSnapshot(
      conversations: conversations,
      threads: threads,
      quickReplies: quickReplies(),
      showContent: current.showContent,
      call: _call,
      now: _clock(),
    );
  }

  /// L'appel qui sonne sur le téléphone (ou `null` quand il s'arrête) :
  /// envoyé sans attendre.
  void setCall(WatchCall? call) {
    if (_call?.id == call?.id) return;
    _call = call;
    unawaited(pushNow());
  }

  Future<void> handleRaw(String raw) async {
    final action = WatchAction.tryParse(raw);
    if (action == null) {
      debugPrint('[Watch] Action illisible ignorée');
      return;
    }
    await handleAction(action);
  }

  /// Exécute une action de la montre. Une montre qui parle est forcément
  /// appairée et équipée : le pont s'active même si l'état n'était pas
  /// encore connu.
  Future<void> handleAction(WatchAction action) async {
    if (!_status.active) {
      _status = const WatchStatus(paired: true, installed: true);
    }
    final key = action.conversationKey == null
        ? null
        : WatchConversationKey.tryParse(action.conversationKey!);
    try {
      switch (action.type) {
        case WatchActionType.hello:
          break;
        case WatchActionType.open:
          _openThreads
            ..remove(key)
            ..add(key!);
          while (_openThreads.length > kWatchMaxOpenThreads) {
            _openThreads.removeAt(0);
          }
        case WatchActionType.close:
          _openThreads.remove(key);
        case WatchActionType.reply:
          await actions.reply(key!, action.text!);
        case WatchActionType.react:
          await actions.react(key!, action.messageId!, action.emoji!);
        case WatchActionType.read:
          await actions.markRead(key!, lastMessageId: action.messageId);
        case WatchActionType.callAnswer:
          final id = action.callId ?? _call?.id;
          if (id != null) await actions.answerCall(id);
        case WatchActionType.callDecline:
          final id = action.callId ?? _call?.id;
          if (id != null) await actions.declineCall(id);
          _call = null;
        default:
          debugPrint('[Watch] Action inconnue: ${action.type}');
          return;
      }
    } catch (exc) {
      // L'échec ne doit pas laisser la montre sur un écran figé : elle
      // reçoit quand même l'état à jour, qui ne montre pas la réponse.
      debugPrint('[Watch] Action ${action.type} échouée: $exc');
    }
    // La montre voit le résultat (sa réponse dans la discussion, le compteur
    // de non-lus à zéro) tout de suite, sans attendre le délai.
    await pushNow();
  }

  /// Efface tout ce que la montre garde de Pokou : instantané, discussions
  /// ouvertes. Réglages › Montre › « Effacer les données de la montre », et
  /// à la déconnexion du compte.
  Future<void> purge() async {
    _timer?.cancel();
    _openThreads.clear();
    _call = null;
    await platform.purge();
  }

  void dispose() {
    _timer?.cancel();
    for (final subscription in _subscriptions) {
      unawaited(subscription.cancel());
    }
    _subscriptions.clear();
  }
}
