import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:pokou/core/api/api_client.dart';
import 'package:pokou/core/api/api_exceptions.dart';
import 'package:pokou/core/crypto/e2ee_outcome.dart';
import 'package:pokou/core/crypto/e2ee_retry_service.dart';
import 'package:pokou/core/crypto/e2ee_service.dart';
import 'package:pokou/core/crypto/group_sender_keys.dart';
import 'package:pokou/core/crypto/legacy_sender_key.dart';
import 'package:pokou/core/storage/pokou_message_store.dart';
import 'package:pokou/features/groups/data/group_model.dart';
import 'package:pokou/features/groups/data/group_repository.dart';
import 'package:pokou/features/messaging/data/messaging_repository.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

const _v1 = E2EEService.groupCapability;
const _v2 = E2EEService.groupGsk2Capability;

/// Le serveur, réduit à ce que touchent les clés de groupe : il ne voit
/// que du chiffré et le range.
class _Server {
  _Server(this.groupId, this.epoch, this.memberIds);

  final int groupId;
  final int epoch;
  final List<int> memberIds;

  /// (expéditeur, destinataire) → enveloppe scellée.
  final rows = <(int, int), Map<String, dynamic>>{};
  final distributionPosts = <List<int>>[];
  final messages = <Map<String, dynamic>>[];
  final retries = <Map<String, dynamic>>[];
  var _next = 0;

  Map<String, dynamic> get groupJson => {
    'id': groupId,
    'name': 'Famille',
    'created_by': memberIds.first,
    'crypto_epoch': epoch,
    'members': [
      for (final id in memberIds)
        {'user_id': id, 'role': 'MEMBER', 'joined_at': '2026-01-01T00:00:00'},
    ],
  };

  Group get group => Group.fromJson(groupJson);
}

class _Api extends ApiClient {
  _Api(this.server, this.me) : super(baseUrl: 'https://inutilise');

  final _Server server;
  final int me;

  @override
  Future<dynamic> get(String path, {bool authenticated = true}) async {
    final g = server.groupId;
    if (path == '/groups/$g') return server.groupJson;
    if (path.startsWith('/groups/$g/sender-key-distributions/status')) {
      final have = {
        for (final key in server.rows.keys)
          if (key.$1 == me) key.$2,
      };
      return {
        'epoch': server.epoch,
        'missing': [
          for (final id in server.memberIds)
            if (id != me && !have.contains(id)) id,
        ],
      };
    }
    if (path.startsWith('/groups/$g/sender-key-distributions')) {
      return {
        'epoch': server.epoch,
        'items': [
          for (final e in server.rows.entries)
            if (e.key.$2 == me) e.value,
        ],
      };
    }
    if (path == '/e2ee/retries') {
      return {
        'to_fulfill': [
          for (final r in server.retries)
            if (r['sender_id'] == me && r['status'] == 'PENDING') r,
        ],
        'to_open': [
          for (final r in server.retries)
            if (r['requester_id'] == me && r['status'] == 'DELIVERED') r,
        ],
      };
    }
    throw ApiException(404, path);
  }

  @override
  Future<dynamic> post(
    String path, {
    Map<String, dynamic>? body,
    bool authenticated = true,
    Duration timeout = const Duration(seconds: 20),
  }) async {
    final g = server.groupId;
    if (path == '/groups/$g/sender-key-distributions') {
      final recipients = <int>[];
      for (final raw in body!['distributions'] as List) {
        final item = raw as Map<String, dynamic>;
        final to = item['recipient_id'] as int;
        recipients.add(to);
        server.rows[(me, to)] = {
          'sender_id': me,
          'recipient_id': to,
          'epoch': server.epoch,
          'encryption': item['encryption'],
          'ciphertext': item['ciphertext'],
          'envelope': item['envelope'],
        };
      }
      server.distributionPosts.add(recipients);
      return {'status': 'ok'};
    }
    if (path == '/groups/$g/messages') {
      final message = {
        'id': 'm${server._next++}',
        'group_id': g,
        'sender_id': me,
        'message_type': body!['message_type'],
        'encryption': body['encryption'],
        'ciphertext': body['ciphertext'],
        'crypto_epoch': body['crypto_epoch'],
        'created_at': '2026-12-25T10:00:00',
      };
      server.messages.add(message);
      return message;
    }
    if (path == '/e2ee/retries') {
      final message = server.messages.firstWhere(
        (m) => m['id'] == body!['message_id'],
      );
      server.retries.add({
        'id': 'r${server._next++}',
        'kind': body!['kind'],
        'message_id': body['message_id'],
        'requester_id': me,
        'sender_id': message['sender_id'],
        'status': 'PENDING',
        'message': message,
      });
      return {'status': 'PENDING'};
    }
    final fulfill = RegExp(r'^/e2ee/retries/(\w+)/fulfill$').firstMatch(path);
    if (fulfill != null) {
      final retry = server.retries.firstWhere((r) => r['id'] == fulfill[1]);
      retry
        ..['status'] = body!['unavailable'] == true
            ? 'UNAVAILABLE'
            : 'DELIVERED'
        ..['ciphertext'] = body['ciphertext']
        ..['envelope'] = body['envelope'];
      return {'status': retry['status']};
    }
    final ack = RegExp(r'^/e2ee/retries/(\w+)/ack$').firstMatch(path);
    if (ack != null) {
      server.retries.removeWhere((r) => r['id'] == ack[1]);
      return {};
    }
    throw ApiException(404, path);
  }
}

/// La session à deux n'est pas l'objet de ces tests : elle « scelle » en
/// laissant passer le clair, et chacun annonce ce qu'on lui fait annoncer.
class _E2EE extends E2EEService {
  _E2EE(ApiClient api, this.capabilities) : super(apiClient: api);

  final Map<int, Set<String>> capabilities;
  final Set<int> unreachable = {};
  final Set<int> cannotSealFor = {};

  @override
  Future<PeerCrypto> peerCrypto(int peerUserId, {bool fresh = false}) async {
    if (unreachable.contains(peerUserId)) {
      throw NetworkException('capacités indisponibles');
    }
    return PeerCrypto(
      capabilities: capabilities[peerUserId] ?? const {},
      identityKey: 'id-$peerUserId',
    );
  }

  @override
  Future<PeerSessionState> sessionState(
    int peerUserId, {
    required String? publishedIdentityKey,
  }) async => PeerSessionState.established;

  @override
  Future<SealOutcome> seal({
    required int peerUserId,
    required String plaintext,
  }) async => cannotSealFor.contains(peerUserId)
      ? const SealPeerHasNoKeys()
      : SealEncrypted(
          encryption: 'v1',
          ciphertext: plaintext,
          envelope: {'to': peerUserId},
        );

  @override
  Future<SealOutcome> sealFresh({
    required int peerUserId,
    required String plaintext,
  }) => seal(peerUserId: peerUserId, plaintext: plaintext);

  @override
  Future<String> open({
    required int peerUserId,
    required Map<String, dynamic> envelope,
    required String ciphertext,
  }) async => ciphertext;
}

/// Un membre : son API, ses clés, son cache SQLCipher (ici en mémoire).
class _Member {
  _Member._(this.id, this.api, this.e2ee, this.keys, this.store, this.db)
    : repo = GroupRepository(
        apiClient: api,
        e2ee: e2ee,
        senderKeys: keys,
        store: store,
      );

  static Future<_Member> join(
    _Server server,
    int id,
    Map<int, Set<String>> capabilities, {
    InMemoryGroupKeyStorage? storage,
  }) async {
    final db = await databaseFactoryFfi.openDatabase(
      inMemoryDatabasePath,
      options: OpenDatabaseOptions(singleInstance: false),
    );
    await PokouMessageStore.createSchema(db);
    final api = _Api(server, id);
    return _Member._(
      id,
      api,
      _E2EE(api, capabilities),
      GroupSenderKeys(store: storage ?? InMemoryGroupKeyStorage()),
      PokouMessageStore(database: db),
      db,
    );
  }

  final int id;
  final _Api api;
  final _E2EE e2ee;
  final GroupSenderKeys keys;
  final PokouMessageStore store;
  final Database db;
  final GroupRepository repo;

  late final retries = E2EERetryWorker(
    api: api,
    store: store,
    e2ee: e2ee,
    messaging: MessagingRepository(apiClient: api, e2ee: e2ee, store: store),
    groups: repo,
    me: () => id,
  );

  Future<GroupMessage> say(Group group, String text) =>
      repo.send(group: group, senderId: id, content: text, messageType: 'TEXT');

  Future<GroupMessage> read(Group group, Map<String, dynamic> message) async =>
      (await repo.decryptMessages(group, [
        GroupMessage.fromJson(message),
      ], id)).single;

  Future<void> close() async {
    retries.dispose();
    store.dispose();
    await db.close();
  }
}

/// Une 1.42 qui lit : la clé 1.42 du champ `distribution`, puis
/// l'enveloppe `pokou-group-message-v1`.
Future<String> _readAsOldApp(
  _Server server,
  int me,
  Map<String, dynamic> message,
) async {
  final row = server.rows[(message['sender_id'] as int, me)]!;
  final distribution = jsonDecode(row['ciphertext'] as String) as Map;
  final chain = LegacySenderKey.parseDistribution(
    base64.decode(distribution['distribution'] as String),
  );
  final opened = await LegacySenderKey.decrypt(
    chain,
    base64.decode(message['ciphertext'] as String),
  );
  final wrapper = jsonDecode(utf8.decode(opened.plaintext)) as Map;
  return (jsonDecode(wrapper['body'] as String) as Map)['content'] as String;
}

GroupKeyFormat? _formatOf(Map<String, dynamic> message) =>
    GroupSenderKeys.formatOf(message['ciphertext'] as String);

void main() {
  setUpAll(sqfliteFfiInit);
  final members = <_Member>[];
  tearDown(() async {
    for (final m in members) {
      await m.close();
    }
    members.clear();
  });

  Future<_Member> join(
    _Server server,
    int id,
    Map<int, Set<String>> capabilities, {
    InMemoryGroupKeyStorage? storage,
  }) async {
    final member = await _Member.join(
      server,
      id,
      capabilities,
      storage: storage,
    );
    members.add(member);
    return member;
  }

  test('groupe mixte : ancien format tant qu’un membre ne lit pas gsk2, '
      'puis gsk2 dès que tous l’annoncent', () async {
    final server = _Server(41, 1, [1, 2, 3]);
    final capabilities = {
      1: {_v1, _v2},
      2: {_v1, _v2},
      3: {_v1}, // Carol est encore en 1.42
    };
    final alice = await join(server, 1, capabilities);
    final bob = await join(server, 2, capabilities);
    final group = server.group;

    await alice.say(group, 'bonjour');
    final first = server.messages.last;
    expect(_formatOf(first), GroupKeyFormat.legacy);
    expect((await bob.read(group, first)).content, 'bonjour');
    expect(await _readAsOldApp(server, 3, first), 'bonjour');

    // Carol met à jour : la capacité suffit, sans changer d'époque.
    capabilities[3] = {_v1, _v2};
    final carol = await join(server, 3, capabilities);
    await alice.say(group, 'ensuite');
    final second = server.messages.last;
    expect(_formatOf(second), GroupKeyFormat.gsk2);
    expect((await bob.read(group, second)).content, 'ensuite');
    expect((await carol.read(group, second)).content, 'ensuite');
    // Une seule distribution, servie une fois à chacun.
    expect(server.distributionPosts, [
      [2, 3],
    ]);

    // Bob, à jour, écrit en gsk2 ; une 1.42 aurait refusé ce chiffré.
    await bob.say(group, 'reçu');
    final third = server.messages.last;
    expect(_formatOf(third), GroupKeyFormat.gsk2);
    expect((await alice.read(group, third)).content, 'reçu');
    await expectLater(_readAsOldApp(server, 3, third), throwsFormatException);
  });

  test('un membre sans clés de groupe ne retient pas l’ancien format, '
      'une capacité inconnue (réseau) si', () async {
    final server = _Server(42, 1, [1, 2, 4]);
    final capabilities = {
      2: {_v1, _v2},
      4: <String>{}, // version d'avant les groupes chiffrés
    };
    final alice = await join(server, 1, capabilities);
    expect(await alice.repo.formatFor(server.group, 1), GroupKeyFormat.gsk2);

    final other = _Server(43, 1, [1, 2, 5]);
    final carefulAlice = await join(other, 1, {
      2: {_v1, _v2},
    });
    carefulAlice.e2ee.unreachable.add(5);
    expect(
      await carefulAlice.repo.formatFor(other.group, 1),
      GroupKeyFormat.legacy,
    );
    carefulAlice.e2ee.unreachable.clear();
    carefulAlice.e2ee.capabilities[5] = {_v1, _v2};
    expect(
      await carefulAlice.repo.formatFor(other.group, 1),
      GroupKeyFormat.gsk2,
    );
  });

  test('après la mise à jour, ma clé de la 1.42 est remplacée chez tous, '
      'même ceux que le serveur croit servis', () async {
    final server = _Server(44, 3, [1, 2, 3]);
    // La 1.42 avait déjà servi Bob et Carol pour cette époque.
    server.rows[(1, 2)] = {
      'sender_id': 1,
      'recipient_id': 2,
      'ciphertext': 'ancienne',
    };
    server.rows[(1, 3)] = {
      'sender_id': 1,
      'recipient_id': 3,
      'ciphertext': 'ancienne',
    };
    final capabilities = {
      2: {_v1, _v2},
      3: {_v1, _v2},
    };
    final alice = await join(
      server,
      1,
      capabilities,
      storage: InMemoryGroupKeyStorage({
        'signal_group_distribution_v1_44_3_1':
            '{"format":"pokou-group-sender-key-v1"}',
      }),
    );
    final bob = await join(server, 2, capabilities);
    final group = server.group;

    await alice.say(group, 'après la mise à jour');
    expect(server.distributionPosts, [
      [2, 3],
    ]);
    expect(
      (await bob.read(group, server.messages.last)).content,
      'après la mise à jour',
    );
    await alice.say(group, 'et encore');
    expect(server.distributionPosts, hasLength(1));
  });

  test('re-livraison d’un message gsk2 que la clé n’a pas atteint', () async {
    final server = _Server(45, 1, [1, 2, 3]);
    final capabilities = {
      1: {_v1, _v2},
      2: {_v1, _v2},
      3: {_v1, _v2},
    };
    final alice = await join(server, 1, capabilities);
    final bob = await join(server, 2, capabilities);
    final group = server.group;
    alice.e2ee.cannotSealFor.add(2); // la clé n'a pas pu être scellée pour Bob

    final sent = await alice.say(group, 'tu me lis ?');
    await alice.store.saveGroup([sent]); // ce que fait le contrôleur
    final message = server.messages.last;
    expect(_formatOf(message), GroupKeyFormat.gsk2);

    final unread = await bob.read(group, message);
    expect(unread.isEncrypted, isTrue);
    await bob.retries.request('group', message['id'] as String, force: true);
    // La session à deux avec Bob refonctionne (le refus était passager).
    alice.e2ee.cannotSealFor.clear();
    await alice.retries
        .process(); // l'expéditeur re-livre par la session à deux
    await bob.retries.process(); // le destinataire ouvre
    final recovered = await bob.store.groupById(message['id'] as String);
    expect(recovered?.isEncrypted, isFalse);
    expect(recovered?.content, 'tu me lis ?');
    expect(server.retries, isEmpty);
  });
}
