import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:pokou/core/crypto/gsk2.dart';
import 'package:pokou/core/crypto/legacy_sender_key.dart';

Uint8List unhex(String s) => Uint8List.fromList([
  for (var i = 0; i < s.length; i += 2)
    int.parse(s.substring(i, i + 2), radix: 16),
]);

String hex(List<int> b) =>
    b.map((x) => x.toRadixString(16).padLeft(2, '0')).join();

// ── Octets produits par l'appli 1.42 ─────────────────────────────────────
//
// Capturés le 25 décembre 2026 en boîte noire, par l'API publique de
// `libsignal_protocol_dart` 0.8.2 (ce que faisait group_sender_keys.dart
// en 1.42), avant le retrait de la dépendance. Le code de la bibliothèque
// n'a pas été lu. Voir docs/e2ee-group-messages.md §4.

/// Distribution d'Alice (groupe 23, époque 4, expéditeur 8), puis ses quatre
/// premiers messages « message 0 » … « message 3 ».
const _distribution =
    '3308fec8baed0510001a204aba862872a648d6e7def0fe03a8da944b9a690e5d10e107'
    '48d4a61911c170fd222105a262888aa131dcd293864c38b11050736198555dbab9a5de'
    'f226aecb81408b19';
const _messages = [
  '3308fec8baed0510001a105c41332eeef450d56e73bb5bb421a784daacf429aa384381'
      '6700e1571e60faafdb92e33f6d3f82843e9c85f517947f75e81779020fc6a7fc4117'
      '09b20ef008b844a2493cad2bbcb854999c44c7fd8481',
  '3308fec8baed0510011a1036011c139ef3f82f5f328d39dfe2aff0886d1d6963bcf74f'
      '105c2041d6ef675fb9400c3557385751be596384f4fd08c6fad42314385fe2a64721'
      '006d00890d8797dfab647d35055c973f6064869ae180',
  '3308fec8baed0510021a108bd7555d5075c2117e812a1a59f941afa748882f6d27895c'
      '64b8eae4c41ac476bb7a38e2b3e64f8b9924356d14c695d11114c47af54611bda2b4'
      'a83f8ec8f9a947f6ec2d8f5d28167712d6f8f035a586',
  '3308fec8baed0510031a1053a5a4c406226473e7f696bec0486c57342d2c1253571b64'
      'e4d07a3df0e1d25b032d6adc2d0f517ec7e6139a88647aed942428bacc4f12afd0a5'
      '5a360f7d30f7efefb430e7eeb7d70a2b52f5f4ff8e8a',
];

/// L'enregistrement de Bob après avoir ouvert « message 2 » en premier :
/// les clés 0 et 1 y sont gardées.
const _bobRecordAfterTwo =
    '0a9d0108fec8baed05122408031220873240bfc6064960d4e08a5fdbfaf25807e3d1b4'
    'ab888aaff4f05fcb9964cee91a230a2105a262888aa131dcd293864c38b11050736198'
    '555dbab9a5def226aecb81408b1922240800122073c334ac072e19a6364fd805642104'
    '8f74e47ee27739eea5ba97f82625a57093222408011220e4023b0cadf77078864edb60'
    'addc6bacfaba0f803c434e18f41b5758506e1206';

/// L'enregistrement d'Alice (le sien) : il porte aussi sa clé privée.
const _aliceOwnRecord =
    '0a7308fec8baed051224080012204aba862872a648d6e7def0fe03a8da944b9a690e5d'
    '10e10748d4a61911c170fd1a450a2105a262888aa131dcd293864c38b1105073619855'
    '5dbab9a5def226aecb81408b191220085abcb75e20844d16fe2a431462d095508e1571'
    '94c83aad88e01b97b445da76';

/// Deux clés 1.42 de plus : l'une signe avec le bit de poids fort de la
/// signature à 0, l'autre à 1 (il porte le signe du point d'Edwards).
const _signBit0 = (
  distribution:
      '3308c6d69dce0210001a20a881aa3a1744d87dc9e0a2448e762f514c0f347d74210107'
      '65dd41b369f72f692221057bd9baedc2ad98932f5f4f55fe3aefdfb2b8bcdbdb22a072'
      'a2b4c2837895fa44',
  message:
      '3308c6d69dce0210001a102ccb3a79caf73564b4f7be90eb3ac5ba7fa708fdf9374d55'
      'e47a05ff71eb8cdca4f2770350b8f7c3298630863db42af815782ed61374d21cb5a7f3'
      'd5c4c375fd43e702e4c1ebafa62f1aed1e510ee405',
  plaintext: '{"k":1}',
);
const _signBit1 = (
  distribution:
      '3308c6cdf71b10001a209e66cce8bd61263630bd38c8b5f3954f3313f11d559c3c58fb'
      'c5525394de96d322210518949ecd4621bd16a7c7ac0fc6ece716e3f129d9f25cf252f5'
      'a27c842d26581a',
  message:
      '3308c6cdf71b10001a100a04236cebe899f75c53be618ffcf406dd638c662c985b51eb'
      '741ecc7c03871cf7e0c7f0cc5ce324847c29987a30171e20648efd7a4daa5cf6734f17'
      '7b8096ed3ea04591441b9ad672c5e7ee0390a58d',
  plaintext: '{"k":0}',
);

// ── Octets produits par l'écriture en salle blanche ──────────────────────
//
// Avec un aléa figé (voir [_fixedRandom]). Ces octets ont été OUVERTS par
// `libsignal_protocol_dart` 0.8.2, c'est-à-dire par une appli 1.42, au
// moment du développement : tant que ce test passe, l'écriture reste
// lisible par les 1.42.
const _writerDistribution =
    '33089aeac3de0210001a203f6489aed3f81d42678cb1d6fb20456a8fb4d9fe23486d92'
    'b7dc01264b7095ba2221056da689c866a6ae8b99545aacac06cba0a72943cc74eeecc5'
    'b434347dcfa19b43';
const _writerMessages = [
  '33089aeac3de0210001a10d0bbad7db3c81579b5f9171e8f362eb347f66c742047048b'
      '6c1929055c29d7a796b696d12a23fc2a3838593ececab6b2e90b3197b6186fc5325a'
      '3037603d49994b98e93f476b67ba7ff283b685382f0e',
  '33089aeac3de0210011a10961ffde4dbce1b8daea8b3a55ff2bc25de4cf120d3634c0c'
      'ccca2ce0810a0b154d874234ac4c80e83a7662988bd1f4504c152fc92489473a0208'
      'ec6a1f022a76863d07f74a3221a7e9f66c3477ae9308',
];

Uint8List Function(int) _fixedRandom() {
  var counter = 0;
  return (n) =>
      Uint8List.fromList(List.generate(n, (_) => (counter++ * 37 + 11) & 0xff));
}

void main() {
  group('lecture du format 1.42', () {
    test('ouvre les messages d’une 1.42, dans le désordre', () async {
      var chain = LegacySenderKey.parseDistribution(unhex(_distribution));
      for (final i in [2, 0, 3, 1]) {
        final opened = await LegacySenderKey.decrypt(
          chain,
          unhex(_messages[i]),
        );
        expect(utf8.decode(opened.plaintext), 'message $i');
        chain = opened.chain;
      }
      expect(chain.skipped, isEmpty);
    });

    test('refuse un message rejoué ou altéré', () async {
      final chain = LegacySenderKey.parseDistribution(unhex(_distribution));
      final opened = await LegacySenderKey.decrypt(chain, unhex(_messages[0]));
      await expectLater(
        LegacySenderKey.decrypt(opened.chain, unhex(_messages[0])),
        throwsA(isA<GroupMessageRejected>()),
      );
      final forged = unhex(_messages[1])..[12] ^= 1;
      await expectLater(
        LegacySenderKey.decrypt(chain, forged),
        throwsA(
          isA<GroupMessageRejected>().having(
            (e) => e.reason,
            'reason',
            'signature',
          ),
        ),
      );
    });

    test('vérifie les deux conventions du bit de signe', () async {
      for (final v in [_signBit0, _signBit1]) {
        final chain = LegacySenderKey.parseDistribution(unhex(v.distribution));
        final opened = await LegacySenderKey.decrypt(chain, unhex(v.message));
        expect(utf8.decode(opened.plaintext), v.plaintext);
      }
      // La clé de l'un ne vérifie pas le message de l'autre.
      final wrong = LegacySenderKey.parseDistribution(
        unhex(_signBit0.distribution),
      );
      expect(
        LegacySenderKey.keyIdOf(unhex(_signBit1.message)),
        isNot(wrong.keyId),
      );
    });

    test(
      'reprend l’enregistrement rangé par la 1.42, clés sautées comprises',
      () async {
        final chains = LegacySenderKey.parseRecord(unhex(_bobRecordAfterTwo));
        expect(chains, hasLength(1));
        var chain = chains.single;
        expect(chain.iteration, 3);
        expect(chain.skipped.keys.toSet(), {0, 1});
        for (final i in [1, 3, 0]) {
          final opened = await LegacySenderKey.decrypt(
            chain,
            unhex(_messages[i]),
          );
          expect(utf8.decode(opened.plaintext), 'message $i');
          chain = opened.chain;
        }
        // Sa propre chaîne 1.42 : seule la partie publique est reprise.
        final own = LegacySenderKey.parseRecord(unhex(_aliceOwnRecord)).single;
        expect(own.signingSeed, isNull);
        expect(own.iteration, 0);
      },
    );
  });

  group('écriture du format 1.42', () {
    test('produit exactement les octets vérifiés par une 1.42', () async {
      var own = await LegacySenderKey.createOwn(randomBytes: _fixedRandom());
      expect(
        hex(LegacySenderKey.serializeDistribution(own)),
        _writerDistribution,
      );
      for (var i = 0; i < 2; i++) {
        final sent = await LegacySenderKey.encrypt(
          own,
          utf8.encode('écrit $i'),
        );
        expect(hex(sent.message), _writerMessages[i]);
        own = sent.chain;
      }
    });

    test(
      'se relit, et sa clé publique se convertit dans les deux sens',
      () async {
        final own = await LegacySenderKey.createOwn();
        var receiver = LegacySenderKey.parseDistribution(
          LegacySenderKey.serializeDistribution(own),
        );
        final sent = await LegacySenderKey.encrypt(own, [1, 2, 3]);
        final opened = await LegacySenderKey.decrypt(receiver, sent.message);
        expect(opened.plaintext, [1, 2, 3]);
        receiver = opened.chain;
        expect(receiver.iteration, 1);
        final edwards = LegacySenderKey.montgomeryToEdwards(own.signingKey);
        expect(LegacySenderKey.edwardsToMontgomery(edwards), own.signingKey);
      },
    );
  });
}
