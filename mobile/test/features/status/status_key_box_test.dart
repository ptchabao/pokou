import 'dart:convert';

import 'package:cryptography/cryptography.dart' show SimpleKeyPair;
import 'package:flutter_test/flutter_test.dart';
import 'package:pokou/core/api/api_client.dart';
import 'package:pokou/core/crypto/e2ee_outcome.dart';
import 'package:pokou/core/crypto/e2ee_primitives.dart';
import 'package:pokou/core/crypto/media_cipher.dart';
import 'package:pokou/core/crypto/status_key_box.dart';
import 'package:pokou/core/storage/pokou_message_store.dart';
import 'package:pokou/core/sync/queued_mutation.dart';
import 'package:pokou/features/status/data/status_content.dart';
import 'package:pokou/features/status/data/status_model.dart';
import 'package:pokou/features/status/data/status_repository.dart';

class _MemoryStore extends PokouMessageStore {
  final Map<String, List<dynamic>> values = {};

  @override
  Future<List<dynamic>?> cachedConversations(String scope) async =>
      values[scope];

  @override
  Future<void> saveConversations(String scope, List<dynamic> items) async {
    values[scope] = items;
  }

  final Map<String, String> retry = {};

  @override
  Future<String?> retryStateOf(String kind, String messageId) async =>
      retry['$kind:$messageId'];

  @override
  Future<void> setRetryState(
    String kind,
    String messageId,
    String state,
  ) async => retry['$kind:$messageId'] = state;

  @override
  Future<void> updateCachedConversations(
    String scope,
    List<dynamic> Function(List<dynamic> items) transform,
  ) async {
    final current = values[scope];
    if (current != null) values[scope] = transform(current);
  }
}

/// Un serveur minuscule : garde le dernier statut publié et rend à chacun
/// SA ligne, comme GET /status/feed.
class _Server {
  Map<String, dynamic>? posted;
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
        'recipient_ids': [2],
      };
    }
    if (path == '/status/feed') {
      final posted = server.posted!;
      final mine = (posted['recipients'] as List).cast<Map>().firstWhere(
        (r) => r['user_id'] == me,
      );
      return {
        'items': [
          {
            'user_id': 1,
            'display_name': 'Alice',
            'statuses': [
              {
                'id': 's1',
                'user_id': 1,
                'content_type': posted['content_type'],
                'text_content': null,
                'encrypted_content': {
                  'encryption': mine['encryption'],
                  'ciphertext': mine['ciphertext'],
                  'envelope': mine['envelope'],
                },
                'encrypted_body': posted['encrypted_body'],
                'media': posted['media_asset_id'] == null
                    ? null
                    : {
                        'id': posted['media_asset_id'],
                        'mime_type': 'application/octet-stream',
                        'size_bytes': 64,
                        'original_filename': 'pokou.bin',
                      },
                'audio': posted['audio_asset_id'] == null
                    ? null
                    : {
                        'id': posted['audio_asset_id'],
                        'mime_type': 'application/octet-stream',
                        'size_bytes': 64,
                        'original_filename': 'pokou.bin',
                      },
                'created_at': '2026-11-05T12:00:00',
                'expires_at': '2099-11-06T12:00:00',
                'viewed_by_me': false,
                'view_count': 0,
              },
            ],
          },
        ],
      };
    }
    throw StateError('Unexpected GET $path');
  }

  @override
  Future<dynamic> post(
    String path, {
    Map<String, dynamic>? body,
    bool authenticated = true,
    Duration timeout = const Duration(seconds: 20),
  }) async {
    // La demande de ré-enveloppe d'un appareil qui a changé d'identité
    // (voir status_rewrap_test.dart) ne remplace pas le statut publié.
    if (path.startsWith('/status/rewraps')) return {'items': []};
    server.posted = body;
    return {
      'id': 's1',
      'user_id': 1,
      'content_type': body?['content_type'] ?? 'TEXT',
      'text_content': null,
      'media': null,
      'created_at': '2026-11-05T12:00:00',
      'expires_at': '2099-11-06T12:00:00',
      'viewed_by_me': false,
      'view_count': 0,
    };
  }
}

/// Deux appareils, chacun avec SA clé d'identité ; l'annuaire publie les
/// clés publiques. Le cliquet n'est jamais appelé au format sk1.
class _Crypto implements StatusCrypto {
  _Crypto(this.identity, this.directory);

  final SimpleKeyPair identity;
  final Map<int, String> directory;
  int ratchetCalls = 0;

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
  }) async {
    ratchetCalls++;
    throw StateError('le cliquet ne doit pas servir au format sk1');
  }

  @override
  Future<SealOutcome> seal({
    required int peerUserId,
    required String plaintext,
  }) async {
    ratchetCalls++;
    throw StateError('le cliquet ne doit pas servir au format sk1');
  }
}

Future<String> _public(SimpleKeyPair pair) async =>
    base64.encode((await pair.extractPublicKey()).bytes);

void main() {
  group('StatusKeyBox', () {
    test('auteur et destinataire rouvrent la clé autant de fois', () async {
      final alice = await E2EEPrimitives.generateExchangeKeyPair();
      final bob = await E2EEPrimitives.generateExchangeKeyPair();
      final alicePublic = (await alice.extractPublicKey()).bytes;
      final bobPublic = (await bob.extractPublicKey()).bytes;

      final sealed = await StatusKeyBox.encryptBody('bonjour', authorId: 1);
      final forBob = await StatusKeyBox.wrapKey(
        sealed.key,
        authorIdentity: alice,
        authorId: 1,
        recipientIdentity: bobPublic,
      );
      final forAlice = await StatusKeyBox.wrapKey(
        sealed.key,
        authorIdentity: alice,
        authorId: 1,
        recipientIdentity: alicePublic,
      );

      for (var i = 0; i < 3; i++) {
        final bobKey = await StatusKeyBox.unwrapKey(
          envelope: forBob.envelope,
          ciphertext: forBob.ciphertext,
          myIdentity: bob,
          authorIdentity: alicePublic,
          authorId: 1,
        );
        expect(
          await StatusKeyBox.decryptBody(sealed.body, key: bobKey, authorId: 1),
          'bonjour',
        );
        final aliceKey = await StatusKeyBox.unwrapKey(
          envelope: forAlice.envelope,
          ciphertext: forAlice.ciphertext,
          myIdentity: alice,
          authorIdentity: alicePublic,
          authorId: 1,
        );
        expect(aliceKey, sealed.key);
      }
    });

    test(
      'refuse une autre identité, un autre auteur ou un corps altéré',
      () async {
        final alice = await E2EEPrimitives.generateExchangeKeyPair();
        final bob = await E2EEPrimitives.generateExchangeKeyPair();
        final mallory = await E2EEPrimitives.generateExchangeKeyPair();
        final alicePublic = (await alice.extractPublicKey()).bytes;
        final sealed = await StatusKeyBox.encryptBody('secret', authorId: 1);
        final forBob = await StatusKeyBox.wrapKey(
          sealed.key,
          authorIdentity: alice,
          authorId: 1,
          recipientIdentity: (await bob.extractPublicKey()).bytes,
        );

        await expectLater(
          StatusKeyBox.unwrapKey(
            envelope: forBob.envelope,
            ciphertext: forBob.ciphertext,
            myIdentity: mallory,
            authorIdentity: alicePublic,
            authorId: 1,
          ),
          throwsA(isA<StatusKeyBoxException>()),
        );
        // Un faux auteur (le serveur substituant une identité) n'ouvre rien.
        await expectLater(
          StatusKeyBox.unwrapKey(
            envelope: forBob.envelope,
            ciphertext: forBob.ciphertext,
            myIdentity: bob,
            authorIdentity: (await mallory.extractPublicKey()).bytes,
            authorId: 1,
          ),
          throwsA(isA<StatusKeyBoxException>()),
        );
        // Le corps est lié à son auteur.
        await expectLater(
          StatusKeyBox.decryptBody(sealed.body, key: sealed.key, authorId: 2),
          throwsA(isA<StatusKeyBoxException>()),
        );
      },
    );
  });

  group('StatusRepository au format sk1', () {
    late SimpleKeyPair alice;
    late SimpleKeyPair bob;
    late Map<int, String> directory;

    setUp(() async {
      alice = await E2EEPrimitives.generateExchangeKeyPair();
      bob = await E2EEPrimitives.generateExchangeKeyPair();
      directory = {1: await _public(alice), 2: await _public(bob)};
    });

    StatusRepository repo(_Server server, int me, SimpleKeyPair identity) =>
        StatusRepository(
          apiClient: _Api(server, me),
          crypto: _Crypto(identity, directory),
          store: _MemoryStore(),
          mutations: MutationQueue(api: _Api(server, me)),
          myUserId: () => me,
        );

    test(
      'destinataire et auteur relisent le statut même après la perte du cache',
      () async {
        final server = _Server();
        await repo(server, 1, alice).createText('Bonne journée');
        expect(server.posted.toString(), isNot(contains('Bonne journée')));

        // Bob, deux fois avec un cache neuf (réinstallation, cache vidé).
        for (var i = 0; i < 2; i++) {
          final feed = await repo(server, 2, bob).getFeed();
          final status = feed.single.statuses.single;
          expect(status.contentUnavailable, isFalse);
          expect(status.textContent, 'Bonne journée');
        }
        // Alice, sur un appareil dont le cache local est vide.
        final mine = await repo(server, 1, alice).getFeed();
        expect(mine.single.statuses.single.textContent, 'Bonne journée');
      },
    );

    test('les effets et la musique voyagent dans le contenu chiffré', () async {
      final server = _Server();
      final photo = await MediaCipher.encrypt(
        [1, 2, 3],
        mimeType: 'image/gif',
        filename: 'anim.gif',
        caption: 'légende',
      );
      final audio = await MediaCipher.encrypt(
        [4, 5, 6],
        mimeType: 'audio/mpeg',
        filename: 'son.mp3',
      );
      await repo(server, 1, alice).createMedia(
        contentType: 'IMAGE',
        mediaAssetId: 7,
        mediaKey: photo.key.withAssetId(7),
        audio: StatusAudioClip(
          key: audio.key.withAssetId(8),
          start: const Duration(seconds: 5),
          duration: const Duration(seconds: 30),
        ),
        effects: const StatusEffects(
          filter: StatusFilter.sepia,
          overlay: StatusOverlay(text: 'Promo', x: 0.3, y: 0.7),
          aspectRatio: 0.75,
        ),
      );
      final posted = server.posted!;
      expect(posted['audio_asset_id'], 8);
      expect(posted.toString(), isNot(contains('Promo')));
      expect(posted.toString(), isNot(contains('légende')));

      final PokouStatus status = (await repo(
        server,
        2,
        bob,
      ).getFeed()).single.statuses.single;
      expect(status.textContent, 'légende');
      expect(status.media?.mimeType, 'image/gif');
      expect(status.audio?.id, 8);
      expect(status.audioStart, const Duration(seconds: 5));
      expect(status.effects?.filter, StatusFilter.sepia);
      expect(status.effects?.overlay?.text, 'Promo');
      expect(status.effects?.overlay?.x, 0.3);
      expect(status.effects?.aspectRatio, 0.75);
    });

    test('un appareil à la clé d\'identité changée voit un cadenas', () async {
      final server = _Server();
      await repo(server, 1, alice).createText('avant réinstallation');
      final reinstalled = await E2EEPrimitives.generateExchangeKeyPair();
      final feed = await repo(server, 2, reinstalled).getFeed();
      expect(feed.single.statuses.single.contentUnavailable, isTrue);
      // Et l'écran dit qu'il attend l'auteur, au lieu d'un cadenas muet.
      expect(feed.single.statuses.single.rewrapPending, isTrue);
    });
  });
}
