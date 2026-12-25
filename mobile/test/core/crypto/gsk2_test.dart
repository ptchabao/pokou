import 'dart:convert';
import 'dart:typed_data';

import 'package:cryptography/cryptography.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pokou/core/crypto/e2ee_primitives.dart';
import 'package:pokou/core/crypto/gsk2.dart';

String hex(List<int> b) =>
    b.map((x) => x.toRadixString(16).padLeft(2, '0')).join();

Uint8List unhex(String s) => Uint8List.fromList([
  for (var i = 0; i < s.length; i += 2)
    int.parse(s.substring(i, i + 2), radix: 16),
]);

/// Vecteurs de docs/e2ee-group-messages.md §3.6. Ils ont été calculés par
/// une implémentation de référence INDÉPENDANTE (Python, `hmac`/`hashlib`
/// et `cryptography` de PyCA) écrite d'après la seule spécification : si
/// ce test échoue, c'est la construction qui a changé, pas le vecteur.
const _distribution =
    '0200000102030400000000000102030405060708090a0b0c0d0e0f1011121314151617'
    '18191a1b1c1d1e1f29acbae141bccaf0b22e1a94d34d0bc7361e526d0bfe12c89794bc'
    '9322966dd7';
const _ad0 =
    '706f6b6f752d67736b32020000000000000017000000000000000400000000000000'
    '0800000102030400000000';
const _message0 =
    '0200000102030400000000a0a1a2a3a4a5a6a7a8a9aaab19e0aaf2d46b01c5bad2f377'
    'cc41e1110ff74491c6834c4422349afdd08483a7f3719530dd93e7b80b4740f1c1ea8c'
    '119ecb518731087443d2b58b004e4c130d25c55223d8762fb92f30a835ea82e90b517b'
    'd80101591c5480db3cad10aff12103';
const _message1 =
    '0200000102030400000001b0b1b2b3b4b5b6b7b8b9babbf6df1845fe803e422be8a16e'
    '23ae8a5f057f13d73a748431da1fe4231d6850d9fbaf6199cdaec2f6cab31230a8b002'
    '75f8e2c209ded0dbdc725bce0d35d67980cd6c62cf6dfd023e478e316d50d3d4c360db'
    '1fb854405514b68fdfde3e74d0e504';
const _chainAfterTwo =
    '26fc86b9b1303ea2e66f53ed0f1de753407e5428caf5e440e6b51c48d4bd4949';

const _context = Gsk2Context(groupId: 23, epoch: 4, senderId: 8);

Future<Gsk2Chain> _vectorChain() async {
  final seed = List<int>.generate(32, (i) => 32 + i);
  final pair = await Ed25519().newKeyPairFromSeed(seed);
  return Gsk2Chain(
    deviceIndex: 0,
    keyId: 0x01020304,
    index: 0,
    chainKey: List<int>.generate(32, (i) => i),
    signingKey: (await pair.extractPublicKey()).bytes,
    signingSeed: seed,
  );
}

List<int> _nonce(int start) => List<int>.generate(12, (i) => start + i);

/// Re-signe [body] avec la bonne clé : simule un attaquant qui aurait la
/// clé de signature mais altère le chiffré ou ses données associées.
Future<Uint8List> _resign(
  Gsk2Chain own,
  Gsk2Context context,
  List<int> body,
) async {
  final header = Gsk2.headerOf([...body, ...List.filled(64, 0)]);
  final ad = Gsk2.associatedData(
    context,
    deviceIndex: header.deviceIndex,
    keyId: header.keyId,
    index: header.index,
  );
  final signature = await Ed25519().sign([
    ...utf8.encode('pokou-gsk2/signature'),
    ...ad,
    ...body,
  ], keyPair: await Ed25519().newKeyPairFromSeed(own.signingSeed!));
  return Uint8List.fromList([...body, ...signature.bytes]);
}

void main() {
  group('gsk2 — vecteurs déterministes', () {
    test('distribution, données associées et messages', () async {
      var own = await _vectorChain();
      expect(hex(Gsk2.serializeDistribution(own)), _distribution);
      expect(
        hex(
          Gsk2.associatedData(
            _context,
            deviceIndex: 0,
            keyId: 0x01020304,
            index: 0,
          ),
        ),
        _ad0,
      );
      final first = await Gsk2.encrypt(
        own,
        _context,
        utf8.encode('Bonjour le groupe'),
        nonce: _nonce(0xa0),
      );
      expect(hex(first.message), _message0);
      own = first.chain;
      final second = await Gsk2.encrypt(
        own,
        _context,
        utf8.encode('Deuxième message'),
        nonce: _nonce(0xb0),
      );
      expect(hex(second.message), _message1);
      expect(second.chain.index, 2);
      expect(hex(second.chain.chainKey), _chainAfterTwo);
    });

    test('la distribution relue redonne la même chaîne, sans graine', () {
      final chain = Gsk2.parseDistribution(unhex(_distribution));
      expect(chain.keyId, 0x01020304);
      expect(chain.deviceIndex, 0);
      expect(chain.index, 0);
      expect(chain.signingSeed, isNull);
      expect(hex(Gsk2.serializeDistribution(chain)), _distribution);
      final json = Gsk2Chain.fromJson(
        jsonDecode(jsonEncode(chain.toJson())) as Map<String, dynamic>,
      );
      expect(hex(Gsk2.serializeDistribution(json)), _distribution);
    });

    test('un membre déchiffre les vecteurs, dans le désordre', () async {
      var chain = Gsk2.parseDistribution(unhex(_distribution));
      final late = await Gsk2.decrypt(chain, _context, unhex(_message1));
      expect(utf8.decode(late.plaintext), 'Deuxième message');
      chain = late.chain;
      expect(chain.skipped.keys, [0]);
      final early = await Gsk2.decrypt(chain, _context, unhex(_message0));
      expect(utf8.decode(early.plaintext), 'Bonjour le groupe');
      expect(early.chain.skipped, isEmpty);
    });
  });

  group('gsk2 — refus', () {
    late Gsk2Chain receiver;
    late Uint8List message0;

    setUp(() {
      receiver = Gsk2.parseDistribution(unhex(_distribution));
      message0 = unhex(_message0);
    });

    test('mauvaise signature', () async {
      final forged = Uint8List.fromList(message0)..[message0.length - 1] ^= 1;
      await expectLater(
        Gsk2.decrypt(receiver, _context, forged),
        throwsA(isA<GroupMessageRejected>()),
      );
    });

    test('signé par une autre clé que celle de la distribution', () async {
      final other = await Gsk2.createOwn();
      final impostor = await Gsk2.encrypt(
        Gsk2Chain(
          deviceIndex: 0,
          keyId: receiver.keyId,
          index: 0,
          chainKey: receiver.chainKey,
          signingKey: other.signingKey,
          signingSeed: other.signingSeed,
        ),
        _context,
        utf8.encode('usurpation'),
      );
      await expectLater(
        Gsk2.decrypt(receiver, _context, impostor.message),
        throwsA(
          isA<GroupMessageRejected>().having(
            (e) => e.reason,
            'reason',
            'signature',
          ),
        ),
      );
    });

    test(
      'mauvaises données associées : autre groupe, époque ou expéditeur',
      () async {
        for (final context in const [
          Gsk2Context(groupId: 24, epoch: 4, senderId: 8),
          Gsk2Context(groupId: 23, epoch: 5, senderId: 8),
          Gsk2Context(groupId: 23, epoch: 4, senderId: 9),
        ]) {
          await expectLater(
            Gsk2.decrypt(receiver, context, message0),
            throwsA(isA<GroupMessageRejected>()),
          );
        }
      },
    );

    test('index changé : refusé même re-signé par l’expéditeur', () async {
      final own = await _vectorChain();
      final body = message0.sublist(0, message0.length - 64);
      body[10] = 1; // index 0 → 1 : la clé et les données associées changent
      final resigned = await _resign(own, _context, body);
      await expectLater(
        Gsk2.decrypt(receiver, _context, resigned),
        throwsA(
          isA<GroupMessageRejected>().having(
            (e) => e.reason,
            'reason',
            'ciphertext',
          ),
        ),
      );
    });

    test(
      'chiffré altéré et re-signé : l’AEAD refuse, la chaîne n’avance pas',
      () async {
        final own = await _vectorChain();
        final body = message0.sublist(0, message0.length - 64);
        body[Gsk2.headerLength] ^= 0x80;
        final resigned = await _resign(own, _context, body);
        await expectLater(
          Gsk2.decrypt(receiver, _context, resigned),
          throwsA(
            isA<GroupMessageRejected>().having(
              (e) => e.reason,
              'reason',
              'ciphertext',
            ),
          ),
        );
        // Le vrai message passe encore : rien n'a été consommé.
        final ok = await Gsk2.decrypt(receiver, _context, message0);
        expect(utf8.decode(ok.plaintext), 'Bonjour le groupe');
      },
    );

    test('index rejoué', () async {
      final first = await Gsk2.decrypt(receiver, _context, message0);
      await expectLater(
        Gsk2.decrypt(first.chain, _context, message0),
        throwsA(
          isA<GroupMessageRejected>().having(
            (e) => e.reason,
            'reason',
            'replayed',
          ),
        ),
      );
      // Rejoué après un message sauté puis rattrapé : refusé aussi.
      final late = await Gsk2.decrypt(receiver, _context, unhex(_message1));
      final caught = await Gsk2.decrypt(late.chain, _context, message0);
      await expectLater(
        Gsk2.decrypt(caught.chain, _context, message0),
        throwsA(isA<GroupMessageRejected>()),
      );
    });

    test('format inconnu ou tronqué', () async {
      expect(
        () => Gsk2.headerOf([0x33, ...message0.sublist(1)]),
        throwsFormatException,
      );
      expect(
        () => Gsk2.headerOf(message0.sublist(0, 60)),
        throwsFormatException,
      );
      expect(
        () => Gsk2.parseDistribution(unhex(_distribution).sublist(1)),
        throwsFormatException,
      );
    });
  });

  group('gsk2 — clés sautées bornées', () {
    /// La chaîne propre avancée de [steps] crans sans rien chiffrer.
    Future<Gsk2Chain> advanced(Gsk2Chain own, int steps) async {
      var key = own.chainKey;
      for (var i = 0; i < steps; i++) {
        key = Uint8List.fromList(
          (await E2EEPrimitives.ratchet(key)).nextChainKey,
        );
      }
      return own.copyWith(index: own.index + steps, chainKey: key);
    }

    test('un saut de 2000 passe, 2001 est refusé', () async {
      final own = await _vectorChain();
      final receiver = Gsk2.parseDistribution(Gsk2.serializeDistribution(own));
      final tooFar = await Gsk2.encrypt(await advanced(own, 2001), _context, [
        1,
      ]);
      await expectLater(
        Gsk2.decrypt(receiver, _context, tooFar.message),
        throwsA(
          isA<GroupMessageRejected>().having(
            (e) => e.reason,
            'reason',
            'too far ahead',
          ),
        ),
      );
      final farthest = await Gsk2.encrypt(await advanced(own, 2000), _context, [
        2,
      ]);
      final opened = await Gsk2.decrypt(receiver, _context, farthest.message);
      expect(opened.plaintext, [2]);
      expect(opened.chain.skipped.length, 2000);
      expect(opened.chain.index, 2001);
    });

    test(
      'au-delà de 2000 clés gardées, les plus anciennes sont oubliées',
      () async {
        final own = await _vectorChain();
        var receiver = Gsk2.parseDistribution(Gsk2.serializeDistribution(own));
        final early = await Gsk2.encrypt(own, _context, [0]);
        final middle = await Gsk2.encrypt(await advanced(own, 1500), _context, [
          15,
        ]);
        receiver = (await Gsk2.decrypt(
          receiver,
          _context,
          (await Gsk2.encrypt(await advanced(own, 2000), _context, [
            20,
          ])).message,
        )).chain;
        receiver = (await Gsk2.decrypt(
          receiver,
          _context,
          (await Gsk2.encrypt(await advanced(own, 3000), _context, [
            30,
          ])).message,
        )).chain;
        expect(receiver.skipped.length, Gsk2.maxSkippedKeys);
        expect(receiver.skipped.containsKey(0), isFalse);
        await expectLater(
          Gsk2.decrypt(receiver, _context, early.message),
          throwsA(isA<GroupMessageRejected>()),
        );
        expect(
          (await Gsk2.decrypt(receiver, _context, middle.message)).plaintext,
          [15],
        );
      },
    );
  });
}
