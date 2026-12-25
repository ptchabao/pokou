import 'dart:convert';

import 'package:cryptography/cryptography.dart' show SimpleKeyPair;
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:pokou/core/api/api_client.dart';
import 'package:pokou/core/api/api_exceptions.dart';
import 'package:pokou/core/crypto/e2ee_outcome.dart';
import 'package:pokou/core/crypto/e2ee_primitives.dart';
import 'package:pokou/core/crypto/status_key_box.dart';
import 'package:pokou/core/storage/pokou_message_store.dart';
import 'package:pokou/core/sync/queued_mutation.dart';
import 'package:pokou/features/status/data/status_repository.dart';
import 'package:pokou/features/status/data/status_rewrap.dart';
import 'package:pokou/features/status/presentation/story_viewer_screen.dart';
import 'package:pokou/l10n/app_localizations.dart';

/// Un serveur minuscule qui suit les mêmes règles que
/// app/api/v1/media/status_rewrap.py : une demande par (statut,
/// destinataire), liée à l'identité publiée ; seul l'auteur dépose, et
/// l'enveloppe déposée remplace l'ancienne dans le fil.
class _Server {
  _Server(this.directory);

  final Map<int, String> directory;
  Map<String, dynamic>? posted;
  final requests = <int, Map<String, dynamic>>{};
  final bodies = <String>[];
  int rewrapPosts = 0;

  List<Map<String, dynamic>> get recipients =>
      (posted!['recipients'] as List).cast<Map<String, dynamic>>();

  Map<String, dynamic> feedFor(int me) {
    final mine = recipients.firstWhere((r) => r['user_id'] == me);
    return {
      'items': [
        {
          'user_id': 1,
          'display_name': 'Alice',
          'statuses': [
            {
              'id': 's1',
              'user_id': 1,
              'content_type': 'TEXT',
              'text_content': null,
              'encrypted_content': {
                'encryption': mine['encryption'],
                'ciphertext': mine['ciphertext'],
                'envelope': mine['envelope'],
              },
              'encrypted_body': posted!['encrypted_body'],
              'media': null,
              'audio': null,
              'created_at': '2026-12-25T08:00:00',
              'expires_at': '2099-12-26T08:00:00',
              'viewed_by_me': false,
              'view_count': 0,
              'rewrap': requests[me]?['state'],
            },
          ],
        },
      ],
    };
  }

  Map<String, dynamic> askRewrap(int me, Map<String, dynamic> body) {
    rewrapPosts++;
    if (body['identity_key'] != directory[me]) {
      throw ApiException(409, 'Clé pas encore publiée');
    }
    final existing = requests[me];
    if (existing == null || existing['identity_key'] != body['identity_key']) {
      requests[me] = {
        'id': 'r$me',
        'requester_id': me,
        'identity_key': body['identity_key'],
        'state': 'PENDING',
      };
    }
    return {
      'items': [
        for (final id in (body['status_ids'] as List))
          {'status_id': id, 'state': requests[me]!['state']},
      ],
    };
  }

  Map<String, dynamic> retriesFor(int me) {
    final own = recipients.firstWhere((r) => r['user_id'] == 1);
    return {
      'to_fulfill': [],
      'to_open': [],
      'status_rewraps': [
        if (me == 1)
          for (final r in requests.values)
            if (r['state'] == 'PENDING')
              {
                'id': r['id'],
                'status_id': 's1',
                'requester_id': r['requester_id'],
                'identity_key': r['identity_key'],
                'encrypted_body': posted!['encrypted_body'],
                'author_envelope': {
                  'encryption': own['encryption'],
                  'ciphertext': own['ciphertext'],
                  'envelope': own['envelope'],
                },
              },
      ],
    };
  }

  Map<String, dynamic> fulfill(int me, String id, Map<String, dynamic> body) {
    final request = requests.values.firstWhere((r) => r['id'] == id);
    if (me != 1) throw ApiException(404, 'Demande introuvable');
    if (body['unavailable'] == true) {
      request['state'] = 'UNAVAILABLE';
      return {'state': 'UNAVAILABLE'};
    }
    expect(body.keys.toSet(), {
      'encryption',
      'ciphertext',
      'envelope',
      'recipient_identity',
    });
    if (body['recipient_identity'] != request['identity_key'] ||
        directory[request['requester_id']] != request['identity_key']) {
      throw ApiException(409, 'Identité changée');
    }
    final row = recipients.firstWhere(
      (r) => r['user_id'] == request['requester_id'],
    );
    row['ciphertext'] = body['ciphertext'];
    row['envelope'] = body['envelope'];
    request['state'] = 'DELIVERED';
    return {'state': 'DELIVERED'};
  }
}

class _Api extends ApiClient {
  _Api(this.server, this.me) : super(baseUrl: 'https://unused');

  final _Server server;
  final int me;

  @override
  Future<dynamic> get(String path, {bool authenticated = true}) async {
    if (path == '/status/audience') {
      return {
        'author_id': me,
        'recipient_ids': [2, 3],
      };
    }
    if (path == '/status/feed') return server.feedFor(me);
    if (path == '/e2ee/retries') return server.retriesFor(me);
    throw StateError('GET inattendu $path');
  }

  @override
  Future<dynamic> post(
    String path, {
    Map<String, dynamic>? body,
    bool authenticated = true,
    Duration timeout = const Duration(seconds: 20),
  }) async {
    server.bodies.add(jsonEncode(body));
    if (path == '/status') {
      server.posted = body;
      return {
        'id': 's1',
        'user_id': 1,
        'content_type': 'TEXT',
        'text_content': null,
        'media': null,
        'created_at': '2026-12-25T08:00:00',
        'expires_at': '2099-12-26T08:00:00',
        'viewed_by_me': false,
        'view_count': 0,
      };
    }
    if (path == '/status/rewraps') return server.askRewrap(me, body!);
    final fulfill = RegExp(r'^/status/rewraps/(\w+)/fulfill$').firstMatch(path);
    if (fulfill != null) return server.fulfill(me, fulfill.group(1)!, body!);
    throw StateError('POST inattendu $path');
  }
}

class _Crypto implements StatusCrypto {
  _Crypto(this.identity, this.directory);

  final SimpleKeyPair identity;
  final Map<int, String> directory;

  @override
  Future<Set<String>> capabilitiesOf(int peerUserId) async => {
    'media-v1',
    StatusRepository.statusKeyCapability,
  };

  @override
  Future<SimpleKeyPair> identityKeyPair() async => identity;

  @override
  Future<String?> publishedIdentityKey(int userId) async => directory[userId];

  @override
  Future<String> open({
    required int peerUserId,
    required Map<String, dynamic> envelope,
    required String ciphertext,
  }) => throw StateError('pas de cliquet au format sk1');

  @override
  Future<SealOutcome> seal({
    required int peerUserId,
    required String plaintext,
  }) => throw StateError('pas de cliquet au format sk1');
}

class _RewrapCrypto implements StatusRewrapCrypto {
  _RewrapCrypto(this.identity, this.directory);

  final SimpleKeyPair identity;
  final Map<int, String> directory;
  bool unconfirmedChange = false;

  @override
  Future<SimpleKeyPair> identityKeyPair() async => identity;

  @override
  Future<({Set<String> capabilities, String? identityKey})> freshPeer(
    int userId,
  ) async => (
    capabilities: {StatusRewrapWorker.statusKeyCapability},
    identityKey: directory[userId],
  );

  @override
  Future<bool> identityChangeUnconfirmed(
    int userId,
    String publishedIdentityKey,
  ) async => unconfirmedChange;
}

Future<String> _public(SimpleKeyPair pair) async =>
    base64.encode((await pair.extractPublicKey()).bytes);

void main() {
  sqfliteFfiInit();

  final databases = <Database>[];

  Future<PokouMessageStore> newStore() async {
    final db = await databaseFactoryFfi.openDatabase(
      inMemoryDatabasePath,
      options: OpenDatabaseOptions(singleInstance: false),
    );
    await PokouMessageStore.createSchema(db);
    databases.add(db);
    return PokouMessageStore(database: db);
  }

  late SimpleKeyPair alice;
  late SimpleKeyPair bob;
  late Map<int, String> directory;
  late _Server server;

  setUp(() async {
    StatusRewrapRequester.resetThrottle();
    alice = await E2EEPrimitives.generateExchangeKeyPair();
    bob = await E2EEPrimitives.generateExchangeKeyPair();
    final carol = await E2EEPrimitives.generateExchangeKeyPair();
    directory = {
      1: await _public(alice),
      2: await _public(bob),
      3: await _public(carol),
    };
    server = _Server(directory);
  });

  tearDown(() async {
    for (final db in databases) {
      await db.close();
    }
    databases.clear();
  });

  StatusRepository repo(int me, SimpleKeyPair identity, PokouMessageStore s) =>
      StatusRepository(
        apiClient: _Api(server, me),
        crypto: _Crypto(identity, directory),
        store: s,
        mutations: MutationQueue(api: _Api(server, me)),
        myUserId: () => me,
      );

  StatusRewrapWorker authorWorker(SimpleKeyPair identity, {bool? hold}) =>
      StatusRewrapWorker(
        api: _Api(server, 1),
        crypto: _RewrapCrypto(identity, directory)
          ..unconfirmedChange = hold ?? false,
        me: () => 1,
      );

  Future<void> authorProcesses(StatusRewrapWorker worker) async {
    final pending = server.retriesFor(1)['status_rewraps'] as List;
    await worker.fulfillAll(pending);
  }

  test(
    'nouveau téléphone : échec, demande, ré-enveloppe chez l\'auteur, ouverture',
    () async {
      await repo(1, alice, await newStore()).createText('avant le changement');

      // Bob change de téléphone : nouvelle identité, publiée.
      final newBob = await E2EEPrimitives.generateExchangeKeyPair();
      directory[2] = await _public(newBob);
      final bobStore = await newStore();

      var status = (await repo(
        2,
        newBob,
        bobStore,
      ).getFeed()).single.statuses.single;
      expect(status.contentUnavailable, isTrue);
      expect(status.rewrapPending, isTrue);
      expect(server.requests[2]?['identity_key'], directory[2]);

      // Une seule demande par statut et par appareil : recharger le fil ne
      // redemande pas, même hors de la limite de fréquence.
      StatusRewrapRequester.resetThrottle();
      status = (await repo(
        2,
        newBob,
        bobStore,
      ).getFeed()).single.statuses.single;
      expect(status.rewrapPending, isTrue);
      expect(server.rewrapPosts, 1);

      // L'auteur ouvre Pokou : son téléphone ré-enveloppe pour Bob seul.
      final carolEnvelope = Map.of(server.recipients[2]);
      await authorProcesses(authorWorker(alice));
      expect(server.requests[2]!['state'], 'DELIVERED');
      expect(server.recipients[2], carolEnvelope);

      // Rien de clair n'est parti vers le serveur : ni le texte, ni la clé
      // du statut.
      final own = server.recipients.firstWhere((r) => r['user_id'] == 1);
      final statusKey = await StatusKeyBox.unwrapKey(
        envelope: Map<String, dynamic>.from(own['envelope'] as Map),
        ciphertext: own['ciphertext'] as String,
        myIdentity: alice,
        authorIdentity: base64.decode(directory[1]!),
        authorId: 1,
      );
      final everything = server.bodies.join('\n');
      expect(everything, isNot(contains('avant le changement')));
      expect(everything, isNot(contains(base64.encode(statusKey))));

      // Au prochain chargement du fil, le statut s'ouvre normalement.
      status = (await repo(
        2,
        newBob,
        bobStore,
      ).getFeed()).single.statuses.single;
      expect(status.contentUnavailable, isFalse);
      expect(status.textContent, 'avant le changement');

      // L'ancien téléphone de Bob, lui, n'ouvre plus rien.
      final old = (await repo(
        2,
        bob,
        await newStore(),
      ).getFeed()).single.statuses.single;
      expect(old.contentUnavailable, isTrue);
    },
  );

  test(
    'l\'auteur qui a lui-même changé de téléphone close la demande',
    () async {
      await repo(1, alice, await newStore()).createText('statut');
      final newBob = await E2EEPrimitives.generateExchangeKeyPair();
      directory[2] = await _public(newBob);
      final bobStore = await newStore();
      await repo(2, newBob, bobStore).getFeed();

      // Alice aussi a un nouveau téléphone : sa propre enveloppe ne s'ouvre
      // plus, elle n'a plus la clé.
      final newAlice = await E2EEPrimitives.generateExchangeKeyPair();
      await authorProcesses(authorWorker(newAlice));
      expect(server.requests[2]!['state'], 'UNAVAILABLE');

      final status = (await repo(
        2,
        newBob,
        bobStore,
      ).getFeed()).single.statuses.single;
      expect(status.contentUnavailable, isTrue);
      expect(status.rewrapPending, isFalse);
    },
  );

  test(
    'une identité changée que l\'auteur n\'a pas acceptée ne reçoit rien',
    () async {
      await repo(1, alice, await newStore()).createText('statut');
      final newBob = await E2EEPrimitives.generateExchangeKeyPair();
      directory[2] = await _public(newBob);
      await repo(2, newBob, await newStore()).getFeed();

      await authorProcesses(authorWorker(alice, hold: true));
      expect(server.requests[2]!['state'], 'PENDING');
      expect(
        server.bodies.where((b) => b.contains('recipient_identity')),
        isEmpty,
      );

      // Acceptée (ou nouvelle session établie) : la demande est servie.
      await authorProcesses(authorWorker(alice));
      expect(server.requests[2]!['state'], 'DELIVERED');
    },
  );

  test(
    'l\'auteur n\'enveloppe que pour l\'identité publiée de la demande',
    () async {
      await repo(1, alice, await newStore()).createText('statut');
      final newBob = await E2EEPrimitives.generateExchangeKeyPair();
      directory[2] = await _public(newBob);
      await repo(2, newBob, await newStore()).getFeed();

      // Bob rechange de téléphone avant que l'auteur ne traite la demande :
      // rien n'est déposé pour une clé qu'il n'a plus.
      final third = await E2EEPrimitives.generateExchangeKeyPair();
      directory[2] = await _public(third);
      await authorProcesses(authorWorker(alice));
      expect(server.requests[2]!['state'], 'PENDING');
    },
  );

  group('StatusRewrapRequester', () {
    late _Server fake;
    late DateTime now;
    late StatusRewrapRequester requester;

    setUp(() async {
      fake = _Server(directory);
      fake.posted = {'recipients': []};
      now = DateTime(2026, 12, 25, 12);
      requester = StatusRewrapRequester(
        api: _Api(fake, 2),
        store: await newStore(),
        clock: () => now,
      );
    });

    test('limite de fréquence, puis une seule demande par statut', () async {
      final key = directory[2]!;
      var asked = await requester.request(['a'], identityKey: key);
      expect(asked.states, {'a': 'PENDING'});
      expect(asked.fresh, {'a'});

      // Un autre statut dans la foulée : pas avant 30 secondes.
      asked = await requester.request(['a', 'b'], identityKey: key);
      expect(asked.states, {'a': 'PENDING'});
      expect(asked.fresh, isEmpty);
      expect(fake.rewrapPosts, 1);

      now = now.add(const Duration(seconds: 31));
      asked = await requester.request(['a', 'b'], identityKey: key);
      expect(asked.fresh, {'b'});
      expect(fake.rewrapPosts, 2);
    });

    test('une nouvelle identité redemande', () async {
      await requester.request(['a'], identityKey: directory[2]!);
      final next = await E2EEPrimitives.generateExchangeKeyPair();
      directory[2] = await _public(next);
      now = now.add(const Duration(minutes: 1));
      final asked = await requester.request(['a'], identityKey: directory[2]!);
      expect(asked.fresh, {'a'});
      expect(fake.rewrapPosts, 2);
    });

    test('un trousseau pas encore publié : on redemandera', () async {
      final asked = await requester.request([
        'a',
      ], identityKey: base64.encode(List.filled(32, 9)));
      expect(asked.states, isEmpty);
      now = now.add(const Duration(minutes: 1));
      await requester.request(['a'], identityKey: directory[2]!);
      expect(fake.rewrapPosts, 2);
    });
  });

  test('ce que dit l\'écran selon l\'état de la demande', () {
    String state(String? server, String? local, {bool now = false}) =>
        StatusRepository.rewrapDisplayState(
          server: server,
          local: local,
          askedNow: now,
        );
    expect(state(null, 'PENDING', now: true), 'PENDING');
    expect(state(null, null), 'PENDING');
    expect(state(null, 'UNAVAILABLE', now: true), 'UNAVAILABLE');
    expect(state('PENDING', 'PENDING'), 'PENDING');
    expect(state('UNAVAILABLE', 'PENDING'), 'UNAVAILABLE');
    expect(state('UNAVAILABLE', 'PENDING', now: true), 'PENDING');
    expect(state('DELIVERED', 'DELIVERED'), 'UNAVAILABLE');
    expect(state('DELIVERED', 'PENDING', now: true), 'PENDING');
  });

  group('StatusLockedNotice', () {
    Future<void> pump(WidgetTester tester, Widget child, String lang) =>
        tester.pumpWidget(
          MaterialApp(
            locale: Locale(lang),
            localizationsDelegates: L.localizationsDelegates,
            supportedLocales: L.supportedLocales,
            home: Scaffold(body: child),
          ),
        );

    testWidgets('en attente de l\'auteur, avec son nom', (tester) async {
      await pump(
        tester,
        const StatusLockedNotice(pending: true, authorName: 'Awa'),
        'fr',
      );
      expect(
        find.text(
          'Ce statut a été publié avant ton changement de téléphone. '
          'Il s\'affichera dès que Awa ouvrira Pokou.',
        ),
        findsOneWidget,
      );
    });

    testWidgets('plus disponible', (tester) async {
      await pump(
        tester,
        const StatusLockedNotice(pending: false, authorName: 'Awa'),
        'fr',
      );
      expect(
        find.text('Ce statut n\'est plus disponible sur ce téléphone.'),
        findsOneWidget,
      );
    });

    testWidgets('traduit', (tester) async {
      await pump(
        tester,
        const StatusLockedNotice(pending: true, authorName: 'Awa'),
        'en',
      );
      expect(find.textContaining('as soon as Awa opens Pokou'), findsOneWidget);
    });
  });
}
