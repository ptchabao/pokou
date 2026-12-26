import 'dart:async';
import 'dart:convert';

import 'package:fake_async/fake_async.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pokou/core/watch/watch_bridge.dart';
import 'package:pokou/core/watch/watch_platform.dart';
import 'package:pokou/core/watch/watch_protocol.dart';
import 'package:pokou/core/watch/watch_settings.dart';

class _FakePlatform implements WatchPlatform {
  _FakePlatform({this.current = const WatchStatus(paired: true, installed: true)});

  WatchStatus current;
  final sent = <Map<String, dynamic>>[];
  final pending = <String>[];
  int purges = 0;
  final actionsController = StreamController<String>.broadcast();
  final statusController = StreamController<WatchStatus>.broadcast();

  @override
  Future<WatchStatus> status() async => current;

  @override
  Future<void> send(String snapshotJson) async {
    expect(
      utf8.encode(snapshotJson).length,
      lessThanOrEqualTo(kWatchMaxSnapshotBytes),
    );
    sent.add(jsonDecode(snapshotJson) as Map<String, dynamic>);
  }

  @override
  Future<void> purge() async => purges++;

  @override
  Future<List<String>> attach() async {
    final copy = [...pending];
    pending.clear();
    return copy;
  }

  @override
  Stream<String> get actions => actionsController.stream;

  @override
  Stream<WatchStatus> get statusChanges => statusController.stream;

  @override
  Future<void> finished() async {}
}

class _FakeData implements WatchDataSource {
  _FakeData({this.chatCount = 3, this.messageCount = 5, this.textLength = 20});

  final int chatCount;
  final int messageCount;
  final int textLength;
  final requested = <WatchConversationKey>[];

  @override
  Future<List<WatchConversation>> conversations() async => [
    for (var i = 0; i < chatCount; i++)
      WatchConversation(
        key: i.isEven ? 'contact:$i' : 'group:$i',
        name: 'Personne $i',
        isGroup: i.isOdd,
        preview: 'SECRET-PREVIEW-$i ${'x' * textLength}',
        lastSender: 'Auteur $i',
        at: DateTime(2026, 12, 25, 10, i),
        unread: i,
      ),
  ];

  @override
  Future<List<WatchMessage>> messages(WatchConversationKey key) async {
    requested.add(key);
    return [
      for (var i = 0; i < messageCount; i++)
        WatchMessage(
          id: '$key-$i',
          fromMe: i.isEven,
          sender: i.isEven ? 'Moi' : 'Awa',
          text: 'SECRET-MESSAGE-$i ${'y' * textLength}',
          at: DateTime(2026, 12, 25, 9).add(Duration(minutes: i)),
        ),
    ];
  }
}

class _FakeActions implements WatchActionSink {
  final calls = <String>[];

  @override
  Future<void> reply(WatchConversationKey key, String text) async =>
      calls.add('reply $key $text');

  @override
  Future<void> react(
    WatchConversationKey key,
    String messageId,
    String emoji,
  ) async => calls.add('react $key $messageId $emoji');

  @override
  Future<void> markRead(
    WatchConversationKey key, {
    String? lastMessageId,
  }) async => calls.add('read $key $lastMessageId');

  @override
  Future<void> answerCall(String callId) async => calls.add('answer $callId');

  @override
  Future<void> declineCall(String callId) async =>
      calls.add('decline $callId');
}

WatchBridge _bridge({
  required _FakePlatform platform,
  _FakeData? data,
  _FakeActions? actions,
  WatchSettings settings = const WatchSettings(),
}) => WatchBridge(
  platform: platform,
  data: data ?? _FakeData(),
  actions: actions ?? _FakeActions(),
  settings: () => settings,
  quickReplies: () => settings.quickReplies ?? const ['Oui', 'Non'],
  clock: () => DateTime(2026, 12, 25, 12),
);

void main() {
  group('instantané', () {
    test('borné : 20 discussions, 30 messages, 3 discussions ouvertes, '
        'taille maximale', () async {
      final platform = _FakePlatform();
      final data = _FakeData(chatCount: 40, messageCount: 80, textLength: 900);
      final bridge = _bridge(platform: platform, data: data);
      await bridge.start();
      for (var i = 0; i < 5; i++) {
        await bridge.handleAction(
          WatchAction(type: WatchActionType.open, conversationKey: 'contact:${i * 2}'),
        );
      }
      final snapshot = platform.sent.last;
      final chats = snapshot['chats'] as List;
      final threads = snapshot['threads'] as Map;
      expect(chats.length, lessThanOrEqualTo(kWatchMaxChats));
      expect(threads.length, lessThanOrEqualTo(kWatchMaxOpenThreads));
      for (final messages in threads.values) {
        expect((messages as List).length, lessThanOrEqualTo(kWatchMaxMessages));
        for (final message in messages) {
          expect(
            (message['t'] as String).length,
            lessThanOrEqualTo(kWatchMaxTextChars),
          );
        }
      }
      expect(
        utf8.encode(jsonEncode(snapshot)).length,
        lessThanOrEqualTo(kWatchMaxSnapshotBytes),
      );
      // Seules les trois dernières discussions ouvertes restent.
      expect(bridge.openThreads.map((k) => '$k'), [
        'contact:4',
        'contact:6',
        'contact:8',
      ]);
    });

    test('un instantané trop gros maigrit sous la limite', () {
      final snapshot = buildWatchSnapshot(
        conversations: [
          for (var i = 0; i < 20; i++)
            WatchConversation(
              key: 'contact:$i',
              name: 'N' * 200,
              isGroup: false,
              preview: 'p' * 500,
            ),
        ],
        threads: {
          for (var t = 0; t < 3; t++)
            'contact:$t': [
              for (var i = 0; i < 30; i++)
                WatchMessage(
                  id: 'id-$t-$i',
                  fromMe: false,
                  sender: 'S',
                  text: '€' * 400,
                  at: DateTime(2026, 1, 1, 0, i),
                ),
            ],
        },
        quickReplies: const ['Oui'],
        showContent: true,
        now: DateTime(2026),
        maxBytes: 20000,
      );
      expect(utf8.encode(jsonEncode(snapshot)).length, lessThanOrEqualTo(20000));
      expect(snapshot['v'], kWatchProtocolVersion);
    });

    test('aperçu coupé : aucun contenu de message ne part', () async {
      final platform = _FakePlatform();
      final data = _FakeData();
      final bridge = _bridge(
        platform: platform,
        data: data,
        settings: const WatchSettings(showContent: false),
      );
      await bridge.start();
      await bridge.handleAction(
        const WatchAction(type: WatchActionType.open, conversationKey: 'contact:0'),
      );
      final raw = jsonEncode(platform.sent.last);
      expect(raw, isNot(contains('SECRET')));
      expect(platform.sent.last['preview'], isFalse);
      expect(platform.sent.last['threads'], isEmpty);
      // Aucun message n'est même lu pour la montre.
      expect(data.requested, isEmpty);
      // Les noms et les non-lus restent.
      expect((platform.sent.last['chats'] as List).first['n'], 'Personne 0');
    });

    test('réponses rapides normalisées', () {
      expect(
        normalizeQuickReplies(['Oui', ' Oui ', '', 'Non', for (var i = 0; i < 20; i++) 'R$i']),
        hasLength(kWatchMaxQuickReplies),
      );
      expect(normalizeQuickReplies(['Oui', ' Oui ', '']), ['Oui']);
    });
  });

  group('envois', () {
    test('regroupés par le délai', () {
      fakeAsync((async) {
        final platform = _FakePlatform();
        final bridge = _bridge(platform: platform);
        bridge.start();
        async.flushMicrotasks();
        platform.sent.clear();
        for (var i = 0; i < 10; i++) {
          bridge.schedulePush();
          async.elapse(const Duration(milliseconds: 200));
        }
        expect(platform.sent, isEmpty);
        async.elapse(const Duration(seconds: 2));
        expect(platform.sent, hasLength(1));
      });
    });

    test('rien sans montre équipée de Pokou', () {
      fakeAsync((async) {
        final platform = _FakePlatform(
          current: const WatchStatus(paired: true, installed: false),
        );
        final bridge = _bridge(platform: platform);
        bridge.start();
        async.flushMicrotasks();
        bridge.schedulePush();
        async.elapse(const Duration(seconds: 5));
        expect(platform.sent, isEmpty);
      });
    });

    test('un appel part tout de suite', () async {
      final platform = _FakePlatform();
      final bridge = _bridge(platform: platform);
      await bridge.start();
      platform.sent.clear();
      bridge.setCall(const WatchCall(id: 'room-1', callerName: 'Awa'));
      await Future<void>.delayed(Duration.zero);
      await Future<void>.delayed(Duration.zero);
      expect(platform.sent.last['call']['n'], 'Awa');
    });
  });

  group('actions', () {
    test('exécutées par les dépôts, y compris celles en attente', () async {
      final platform = _FakePlatform()
        ..pending.add(jsonEncode({'a': 'reply', 'k': 'contact:4', 't': "J'arrive"}));
      final actions = _FakeActions();
      final bridge = _bridge(platform: platform, actions: actions);
      await bridge.start();
      platform.actionsController.add(
        jsonEncode({'a': 'react', 'k': 'group:7', 'm': 'm1', 'e': '👍'}),
      );
      await Future<void>.delayed(Duration.zero);
      await bridge.handleRaw(jsonEncode({'a': 'read', 'k': 'contact:4', 'm': 'm9'}));
      bridge.setCall(const WatchCall(id: 'room-1', callerName: 'Awa'));
      await bridge.handleRaw(jsonEncode({'a': 'call_decline'}));
      await bridge.handleRaw(jsonEncode({'a': 'call_answer', 'c': 'room-2'}));
      expect(actions.calls, [
        "reply contact:4 J'arrive",
        'react group:7 m1 👍',
        'read contact:4 m9',
        'decline room-1',
        'answer room-2',
      ]);
    });

    test('une action incomplète ou inconnue est ignorée', () async {
      final actions = _FakeActions();
      final bridge = _bridge(platform: _FakePlatform(), actions: actions);
      await bridge.start();
      await bridge.handleRaw('pas du json');
      await bridge.handleRaw(jsonEncode({'a': 'reply', 'k': 'contact:1', 't': '  '}));
      await bridge.handleRaw(jsonEncode({'a': 'reply', 'k': 'salon:1', 't': 'x'}));
      await bridge.handleRaw(jsonEncode({'a': 'react', 'k': 'contact:1', 'e': '👍'}));
      expect(actions.calls, isEmpty);
    });
  });

  test('purge : la montre efface tout, les discussions ouvertes aussi', () async {
    final platform = _FakePlatform();
    final bridge = _bridge(platform: platform);
    await bridge.start();
    await bridge.handleAction(
      const WatchAction(type: WatchActionType.open, conversationKey: 'contact:2'),
    );
    await bridge.purge();
    expect(platform.purges, 1);
    expect(bridge.openThreads, isEmpty);
  });
}
