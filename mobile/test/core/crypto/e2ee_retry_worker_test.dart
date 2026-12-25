import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:pokou/core/api/api_client.dart';
import 'package:pokou/core/api/api_exceptions.dart';
import 'package:pokou/core/crypto/e2ee_retry_service.dart';
import 'package:pokou/core/crypto/e2ee_service.dart';
import 'package:pokou/core/crypto/group_sender_keys.dart';
import 'package:pokou/core/storage/pokou_message_store.dart';
import 'package:pokou/features/groups/data/group_repository.dart';
import 'package:pokou/features/messaging/data/messaging_repository.dart';
import 'package:pokou/features/status/data/status_rewrap.dart';

/// Retient ce que la file des reçus de nouvel essai lui confie.
class _StatusRewraps extends StatusRewrapWorker {
  _StatusRewraps(ApiClient api)
    : super(api: api, crypto: _NoCrypto(), me: () => 7);

  final received = <dynamic>[];

  @override
  Future<void> fulfillAll(List<dynamic> items) async => received.addAll(items);
}

class _NoCrypto implements StatusRewrapCrypto {
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

/// Un serveur de re-livraisons qui ne sort pas de la machine.
class _FakeApi extends ApiClient {
  _FakeApi() : super(baseUrl: 'https://inutilise');

  final posts = <String>[];
  Object? failure;
  Map<String, dynamic> retries = {'to_fulfill': [], 'to_open': []};

  @override
  Future<dynamic> post(
    String path, {
    Map<String, dynamic>? body,
    bool authenticated = true,
    Duration timeout = const Duration(seconds: 20),
  }) async {
    final error = failure;
    if (error != null && path == '/e2ee/retries') throw error;
    posts.add(path);
    return {'status': 'PENDING'};
  }

  @override
  Future<dynamic> get(
    String path, {
    Map<String, dynamic>? query,
    bool authenticated = true,
    Duration timeout = const Duration(seconds: 20),
  }) async => retries;
}

/// La re-livraison d'un message illisible ne doit pas se perdre (hors
/// ligne), ni attendre pour toujours (expéditeur qui n'a plus le clair).
void main() {
  sqfliteFfiInit();

  late Database db;
  late PokouMessageStore store;
  late _FakeApi api;
  late E2EERetryWorker worker;
  late _StatusRewraps statusRewraps;

  setUp(() async {
    db = await databaseFactoryFfi.openDatabase(
      inMemoryDatabasePath,
      options: OpenDatabaseOptions(singleInstance: false),
    );
    await PokouMessageStore.createSchema(db);
    store = PokouMessageStore(database: db);
    api = _FakeApi();
    final e2ee = E2EEService(apiClient: api);
    statusRewraps = _StatusRewraps(api);
    worker = E2EERetryWorker(
      api: api,
      store: store,
      e2ee: e2ee,
      messaging: MessagingRepository(apiClient: api, e2ee: e2ee, store: store),
      groups: GroupRepository(
        apiClient: api,
        e2ee: e2ee,
        senderKeys: GroupSenderKeys(),
        store: store,
      ),
      me: () => 7,
      statusRewraps: statusRewraps,
    );
  });

  tearDown(() async {
    worker.dispose();
    store.dispose();
    await db.close();
  });

  test(
    'les statuts à ré-envelopper passent par la même file et le même réveil',
    () async {
      api.retries = {
        'to_fulfill': [],
        'to_open': [],
        'status_rewraps': [
          {'id': 'sr1', 'status_id': 's1', 'requester_id': 9},
        ],
      };
      await worker.process();
      expect(statusRewraps.received, hasLength(1));
      expect((statusRewraps.received.single as Map)['id'], 'sr1');
    },
  );

  test('une demande partie hors ligne repart au retour du réseau', () async {
    api.failure = Exception('hors ligne');
    await worker.request('direct', 'm1');
    expect(await store.retryStates(kRetryAsk), hasLength(1));

    // Le réseau revient (même après un redémarrage : c'est le stockage
    // local qui garde la demande, pas la mémoire).
    api.failure = null;
    await worker.flushRequests();
    expect(api.posts, ['/e2ee/retries']);
    expect(await store.retryStates(kRetryAsk), isEmpty);
  });

  test(
    'un message qui ne peut pas être re-livré ne reste pas en attente',
    () async {
      api.failure = ApiException(404, 'Message introuvable');
      await worker.request('group', 'g1');
      expect(await store.retryStateOf('group', 'g1'), kRetryUnavailable);

      // Relire la conversation ne relance pas une attente sans fin…
      api.failure = null;
      await worker.request('group', 'g1');
      expect(api.posts, isEmpty);

      // … sauf si la personne redemande elle-même.
      await worker.request('group', 'g1', force: true);
      expect(api.posts, ['/e2ee/retries']);
    },
  );

  test(
    '« indisponible » côté expéditeur : la bulle le dit, et la demande est close',
    () async {
      api.retries = {
        'to_fulfill': [],
        'to_open': [
          {
            'id': 'r1',
            'kind': 'direct',
            'message_id': 'm2',
            'status': 'UNAVAILABLE',
            'message': null,
          },
        ],
      };
      final changed = worker.unavailableChanges.first;
      await worker.process();
      await changed;
      expect(await store.retryStateOf('direct', 'm2'), kRetryUnavailable);
      expect(api.posts, ['/e2ee/retries/r1/ack']);
    },
  );
}
