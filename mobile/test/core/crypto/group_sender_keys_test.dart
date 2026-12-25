import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:pokou/core/crypto/gsk2.dart';
import 'package:pokou/core/crypto/group_sender_keys.dart';
import 'package:pokou/core/crypto/legacy_sender_key.dart';

GroupSenderKeys _keys([InMemoryGroupKeyStorage? storage]) =>
    GroupSenderKeys(store: storage ?? InMemoryGroupKeyStorage());

/// Ce qu'une appli 1.42 rangeait dans le coffre, et ce qu'elle envoyait :
/// capturé par l'API publique de `libsignal_protocol_dart` 0.8.2 (groupe
/// 23, époque 4, expéditeur 8). L'enregistrement est celui d'un membre qui
/// avait reçu la clé, puis ouvert « pendant » (index 1) avant « avant »
/// (index 0) : la clé 0 y est gardée.
const _legacyStorageKey =
    'signal_sender_key_v1_cG9rb3UtZ3JvdXAtMjMtZXBvY2gtNDo6ODo6MQ==';
const _legacyRecord =
    'CncIhaTumQESJAgCEiDMl/hmdq4MgbFuM+8mOTywl5ii5+sBGrcYtPynHPp5kBojCiEF8cEi'
    'ncvjlKW/5xhalgYnkWKtcxKlxbP4RNrpt2Ljp2ciJAgAEiCx1Jg37/i+COCmJ+FgUbAYLlpz'
    'LIKMRYSExwqGRMTCog==';
const _legacyMessages = [
  'MwiFpO6ZARAAGnCXRlu0WlogeZ4GGD9Ljvo8ZFJVcWo1YL6VlgLcR7TEBrygJTOPXG1rgBsY'
      'UD9a1P1Og68kFFy+5kGy5o2/rQ2pzlFK1hLOTV5xoxm2sBsS7qawa44TIpjC4mouxIUisYR8'
      'I1PM2kfZlf7Xuzufb3M8NlGclSfZOWqN3Q+DJbqDXw0IzTJ1C6LM4jwOXaGgWxFs8NTcqlO7'
      'ETBrfpFotzrHgoaUxJaD6HglGd2tY76LiA==',
  'MwiFpO6ZARABGnAv+IImBz8AuyZyxgXtPSPEyBoy6q/i/zFMaBIvKrYkGSGx78Pny2n4d3iH'
      'AyRpXZMsqXVSUJDnYJY8nZe7Z+iLs4s5AP/4KEf0NSMfIcTJFxhf24Kcn76I9r1WKiRZ+bQe'
      'hQHJbBW9oaWxTVXobSu3YPE7zPhVhOrVAcZO8OEh38FMAnunX+MqEVQeuGeHmiT01irCkifh'
      'wDhz7uQVN7pzNqQHux4gz3KLlabXnyeShg==',
  'MwiFpO6ZARACGnAfu/JKFLTEaIrPh9e6JiKHLcBhk3n7XvEU6/MJTYxZF/s9d4DMqvLAQZvI'
      'rAMAFzQw+9ot5IopeP0h2udcFF6gYcz+TdqIZaasFqs1WITzUehp86+QJpJg6oBpltph3YyD'
      '6CXv6NVRYbsPoOEcIJ/kDqkHcYXYnJgzj+nOgLrOQlf+KBl8L6CGVU7idWhM6SYvntVhmUbM'
      '2mfn7O3kxDdBzGlFKnJK357on9ktfn/ygw==',
];

/// Une appli 1.42 simulée : sa distribution n'a que le champ
/// `distribution`, et ses messages l'enveloppe `pokou-group-message-v1`.
/// L'écriture 1.42 en salle blanche est vérifiée octet pour octet contre
/// la vraie 1.42 dans legacy_sender_key_test.dart.
class _OldApp {
  _OldApp(this.groupId, this.epoch, this.senderId);
  final int groupId, epoch, senderId;
  late LegacyChain chain;

  Future<String> distribution() async {
    chain = await LegacySenderKey.createOwn();
    return jsonEncode({
      'format': 'pokou-group-sender-key-v1',
      'group_id': groupId,
      'epoch': epoch,
      'sender_id': senderId,
      'distribution': base64.encode(
        LegacySenderKey.serializeDistribution(chain),
      ),
    });
  }

  Future<String> send(String body) async {
    final sent = await LegacySenderKey.encrypt(
      chain,
      utf8.encode(
        jsonEncode({
          'format': 'pokou-group-message-v1',
          'group_id': groupId,
          'epoch': epoch,
          'sender_id': senderId,
          'body': body,
        }),
      ),
    );
    chain = sent.chain;
    return base64.encode(sent.message);
  }

  /// Ce que fait une 1.42 d'une distribution reçue : elle lit le champ
  /// `distribution` et ignore le reste.
  static LegacyChain accept(String distribution) =>
      LegacySenderKey.parseDistribution(
        base64.decode(
          (jsonDecode(distribution) as Map)['distribution'] as String,
        ),
      );

  /// Et d'un message : clé 1.42, puis contrôle de l'enveloppe.
  static Future<String> read(LegacyChain chain, String ciphertext) async {
    final opened = await LegacySenderKey.decrypt(
      chain,
      base64.decode(ciphertext),
    );
    return (jsonDecode(utf8.decode(opened.plaintext)) as Map)['body'] as String;
  }
}

void main() {
  for (final format in GroupKeyFormat.values) {
    group('GroupSenderKeys (${format.name})', () {
      test(
        'distributes a sender key and decrypts sequential messages',
        () async {
          final alice = _keys();
          final bob = _keys();
          await bob.acceptDistribution(
            groupId: 23,
            epoch: 4,
            senderId: 8,
            distribution: await alice.createDistribution(
              groupId: 23,
              epoch: 4,
              senderId: 8,
            ),
          );
          for (final message in ['premier message', 'message suivant']) {
            final ciphertext = await alice.encrypt(
              groupId: 23,
              epoch: 4,
              senderId: 8,
              plaintext: message,
              format: format,
            );
            expect(GroupSenderKeys.formatOf(ciphertext), format);
            expect(
              await bob.decrypt(
                groupId: 23,
                epoch: 4,
                senderId: 8,
                ciphertext: ciphertext,
              ),
              message,
            );
          }
        },
      );

      test('isolates sender keys by group and epoch', () async {
        final alice = _keys();
        final bob = _keys();
        final distribution = await alice.createDistribution(
          groupId: 23,
          epoch: 4,
          senderId: 8,
        );
        await expectLater(
          bob.acceptDistribution(
            groupId: 23,
            epoch: 5,
            senderId: 8,
            distribution: distribution,
          ),
          throwsFormatException,
        );
        await bob.acceptDistribution(
          groupId: 23,
          epoch: 4,
          senderId: 8,
          distribution: distribution,
        );
        final ciphertext = await alice.encrypt(
          groupId: 23,
          epoch: 4,
          senderId: 8,
          plaintext: 'confidentiel',
          format: format,
        );
        for (final other in [(23, 5, 8), (24, 4, 8), (23, 4, 9)]) {
          await expectLater(
            bob.decrypt(
              groupId: other.$1,
              epoch: other.$2,
              senderId: other.$3,
              ciphertext: ciphertext,
            ),
            throwsA(isA<Exception>()),
          );
        }
      });

      test(
        'rotates to an independent chain for a new membership epoch',
        () async {
          final alice = _keys();
          final bob = _keys();
          await bob.acceptDistribution(
            groupId: 99,
            epoch: 1,
            senderId: 8,
            distribution: await alice.createDistribution(
              groupId: 99,
              epoch: 1,
              senderId: 8,
            ),
          );
          final epochTwo = await alice.createDistribution(
            groupId: 99,
            epoch: 2,
            senderId: 8,
          );
          final nextMessage = await alice.encrypt(
            groupId: 99,
            epoch: 2,
            senderId: 8,
            plaintext: 'nouvel epoch',
            format: format,
          );
          await expectLater(
            bob.decrypt(
              groupId: 99,
              epoch: 2,
              senderId: 8,
              ciphertext: nextMessage,
            ),
            throwsA(isA<MissingGroupSenderKey>()),
          );
          await bob.acceptDistribution(
            groupId: 99,
            epoch: 2,
            senderId: 8,
            distribution: epochTwo,
          );
          expect(
            await bob.decrypt(
              groupId: 99,
              epoch: 2,
              senderId: 8,
              ciphertext: nextMessage,
            ),
            'nouvel epoch',
          );
        },
      );

      test(
        'ajout puis retrait d’un membre : chaque époque a sa clé, '
        'le nouveau ne lit pas l’ancienne, le retiré ne lit pas la nouvelle',
        () async {
          final alice = _keys();
          final bob = _keys();
          final carol = _keys();
          // Époque 1 : Alice et Bob.
          await bob.acceptDistribution(
            groupId: 5,
            epoch: 1,
            senderId: 1,
            distribution: await alice.createDistribution(
              groupId: 5,
              epoch: 1,
              senderId: 1,
            ),
          );
          final before = await alice.encrypt(
            groupId: 5,
            epoch: 1,
            senderId: 1,
            plaintext: 'avant Carol',
            format: format,
          );
          // Époque 2 : Carol entre ; elle ne reçoit que la clé de l'époque 2.
          final e2 = await alice.createDistribution(
            groupId: 5,
            epoch: 2,
            senderId: 1,
          );
          await bob.acceptDistribution(
            groupId: 5,
            epoch: 2,
            senderId: 1,
            distribution: e2,
          );
          await carol.acceptDistribution(
            groupId: 5,
            epoch: 2,
            senderId: 1,
            distribution: e2,
          );
          await expectLater(
            carol.decrypt(
              groupId: 5,
              epoch: 1,
              senderId: 1,
              ciphertext: before,
            ),
            throwsA(isA<MissingGroupSenderKey>()),
          );
          // Époque 3 : Bob sort ; la nouvelle clé ne lui est pas remise.
          final e3 = await alice.createDistribution(
            groupId: 5,
            epoch: 3,
            senderId: 1,
          );
          expect(e3, isNot(e2));
          await carol.acceptDistribution(
            groupId: 5,
            epoch: 3,
            senderId: 1,
            distribution: e3,
          );
          final after = await alice.encrypt(
            groupId: 5,
            epoch: 3,
            senderId: 1,
            plaintext: 'sans Bob',
            format: format,
          );
          expect(
            await carol.decrypt(
              groupId: 5,
              epoch: 3,
              senderId: 1,
              ciphertext: after,
            ),
            'sans Bob',
          );
          await expectLater(
            bob.decrypt(groupId: 5, epoch: 3, senderId: 1, ciphertext: after),
            throwsA(isA<MissingGroupSenderKey>()),
          );
          // Même en se faisant passer pour l'époque 2, avec la clé qu'il a.
          await expectLater(
            bob.decrypt(groupId: 5, epoch: 2, senderId: 1, ciphertext: after),
            throwsA(isA<Exception>()),
          );
        },
      );

      test(
        'un expéditeur sur deux appareils reste lisible (clé neuve installée)',
        () async {
          final phone = _keys();
          final simulator = _keys();
          final bob = _keys();
          Future<void> give(GroupSenderKeys from, String id) async =>
              bob.acceptDistribution(
                groupId: 6,
                epoch: 4,
                senderId: 1,
                envelopeId: id,
                distribution: await from.createDistribution(
                  groupId: 6,
                  epoch: 4,
                  senderId: 1,
                ),
              );
          Future<String> roundTrip(GroupSenderKeys from, String text) async =>
              bob.decrypt(
                groupId: 6,
                epoch: 4,
                senderId: 1,
                ciphertext: await from.encrypt(
                  groupId: 6,
                  epoch: 4,
                  senderId: 1,
                  plaintext: text,
                  format: format,
                ),
              );

          await give(phone, 'a');
          expect(
            await roundTrip(phone, 'depuis le téléphone'),
            'depuis le téléphone',
          );
          await give(simulator, 'b');
          expect(
            await bob.hasOpened(
              groupId: 6,
              epoch: 4,
              senderId: 1,
              envelopeId: 'b',
            ),
            isTrue,
          );
          expect(
            await roundTrip(simulator, 'depuis le simulateur'),
            'depuis le simulateur',
          );
          // L'ancienne clé reste valable, et la même clé reçue deux fois ne
          // fait pas repartir la chaîne de zéro.
          await give(phone, 'c');
          expect(
            await roundTrip(phone, 'encore le téléphone'),
            'encore le téléphone',
          );
        },
      );

      test(
        'plusieurs membres, messages dans le désordre, puis rejeu refusé',
        () async {
          final alice = _keys();
          final members = [_keys(), _keys(), _keys()];
          final distribution = await alice.createDistribution(
            groupId: 3,
            epoch: 1,
            senderId: 1,
          );
          for (final m in members) {
            await m.acceptDistribution(
              groupId: 3,
              epoch: 1,
              senderId: 1,
              distribution: distribution,
            );
          }
          final sent = [
            for (var i = 0; i < 5; i++)
              await alice.encrypt(
                groupId: 3,
                epoch: 1,
                senderId: 1,
                plaintext: 'm$i',
                format: format,
              ),
          ];
          final orders = [
            [0, 1, 2, 3, 4],
            [4, 3, 2, 1, 0],
            [2, 0, 4, 1, 3],
          ];
          for (var k = 0; k < members.length; k++) {
            for (final i in orders[k]) {
              expect(
                await members[k].decrypt(
                  groupId: 3,
                  epoch: 1,
                  senderId: 1,
                  ciphertext: sent[i],
                ),
                'm$i',
              );
            }
          }
          await expectLater(
            members[0].decrypt(
              groupId: 3,
              epoch: 1,
              senderId: 1,
              ciphertext: sent[2],
            ),
            throwsA(isA<GroupMessageRejected>()),
          );
        },
      );
    });
  }

  group('transition depuis la 1.42', () {
    test(
      'une distribution contient les deux clés ; une 1.42 lit la sienne',
      () async {
        final alice = _keys();
        final distribution = await alice.createDistribution(
          groupId: 2,
          epoch: 7,
          senderId: 1,
        );
        final payload = jsonDecode(distribution) as Map<String, dynamic>;
        expect(payload['format'], 'pokou-group-sender-key-v1');
        expect(payload['distribution'], isA<String>());
        expect(payload['gsk2'], isA<String>());
        // Ce qu'une 1.42 en fait : la clé 1.42, puis nos messages 1.42.
        final old = _OldApp.accept(distribution);
        final ciphertext = await alice.encrypt(
          groupId: 2,
          epoch: 7,
          senderId: 1,
          plaintext: 'pour tout le monde',
          format: GroupKeyFormat.legacy,
        );
        expect(await _OldApp.read(old, ciphertext), 'pour tout le monde');
        // Un message gsk2, lui, ne s'ouvre pas avec la clé 1.42.
        final modern = await alice.encrypt(
          groupId: 2,
          epoch: 7,
          senderId: 1,
          plaintext: 'gsk2',
          format: GroupKeyFormat.gsk2,
        );
        await expectLater(_OldApp.read(old, modern), throwsFormatException);
      },
    );

    test(
      'groupe mixte : un membre 1.42 écrit, un membre récent le lit',
      () async {
        final oldMember = _OldApp(4, 2, 9);
        final bob = _keys();
        await bob.acceptDistribution(
          groupId: 4,
          epoch: 2,
          senderId: 9,
          distribution: await oldMember.distribution(),
        );
        final first = await oldMember.send('{"content":"un"}');
        final second = await oldMember.send('{"content":"deux"}');
        expect(GroupSenderKeys.formatOf(first), GroupKeyFormat.legacy);
        expect(
          await bob.decrypt(
            groupId: 4,
            epoch: 2,
            senderId: 9,
            ciphertext: second,
          ),
          '{"content":"deux"}',
        );
        expect(
          await bob.decrypt(
            groupId: 4,
            epoch: 2,
            senderId: 9,
            ciphertext: first,
          ),
          '{"content":"un"}',
        );
        await expectLater(
          bob.decrypt(groupId: 4, epoch: 2, senderId: 9, ciphertext: first),
          throwsA(isA<GroupMessageRejected>()),
        );
      },
    );

    test(
      'les clés reçues par la 1.42 sont reprises du coffre, puis effacées',
      () async {
        final storage = InMemoryGroupKeyStorage({
          _legacyStorageKey: _legacyRecord,
        });
        final bob = _keys(storage);
        // Message 0 (gardé par la 1.42, qui avait ouvert le 1) puis 2 (à venir).
        expect(
          await bob.decrypt(
            groupId: 23,
            epoch: 4,
            senderId: 8,
            ciphertext: _legacyMessages[0],
          ),
          '{"content":"avant"}',
        );
        expect(storage.values.containsKey(_legacyStorageKey), isFalse);
        expect(
          await bob.decrypt(
            groupId: 23,
            epoch: 4,
            senderId: 8,
            ciphertext: _legacyMessages[2],
          ),
          '{"content":"après"}',
        );
        // Le 1 avait déjà été ouvert par la 1.42 : sa clé n'existe plus.
        await expectLater(
          bob.decrypt(
            groupId: 23,
            epoch: 4,
            senderId: 8,
            ciphertext: _legacyMessages[1],
          ),
          throwsA(isA<GroupMessageRejected>()),
        );
      },
    );

    test(
      'ma clé de la 1.42 est remplacée, et tous les membres sont à resservir',
      () async {
        final storage = InMemoryGroupKeyStorage({
          'signal_group_distribution_v1_6_3_1':
              '{"format":"pokou-group-sender-key-v1"}',
          'signal_sender_key_v1_${base64Url.encode(utf8.encode('pokou-group-6-epoch-3::1::1'))}':
              'AA==',
        });
        final alice = _keys(storage);
        expect(
          await alice.recipientsToRefresh(
            groupId: 6,
            epoch: 3,
            senderId: 1,
            memberIds: [1, 2, 3],
          ),
          isEmpty,
        );
        await alice.createDistribution(groupId: 6, epoch: 3, senderId: 1);
        expect(
          storage.values.keys.where((k) => k.startsWith('signal_')),
          isEmpty,
        );
        expect(
          await alice.recipientsToRefresh(
            groupId: 6,
            epoch: 3,
            senderId: 1,
            memberIds: [1, 2, 3],
          ),
          {2, 3},
        );
        await alice.markRefreshed(
          groupId: 6,
          epoch: 3,
          senderId: 1,
          recipientIds: [2],
        );
        expect(
          await alice.recipientsToRefresh(
            groupId: 6,
            epoch: 3,
            senderId: 1,
            memberIds: [1, 2, 3],
          ),
          {3},
        );
        // La même distribution resservie ensuite : pas de nouvelle clé.
        final again = await alice.createDistribution(
          groupId: 6,
          epoch: 3,
          senderId: 1,
        );
        expect(
          await alice.createDistribution(groupId: 6, epoch: 3, senderId: 1),
          again,
        );
        expect(
          await alice.recipientsToRefresh(
            groupId: 6,
            epoch: 3,
            senderId: 1,
            memberIds: [1, 2, 3],
          ),
          {3},
        );
      },
    );

    test(
      'rien n’est rangé hors des préfixes effacés à la déconnexion',
      () async {
        final storage = InMemoryGroupKeyStorage();
        final alice = _keys(storage);
        final bob = _keys(storage);
        await bob.acceptDistribution(
          groupId: 1,
          epoch: 1,
          senderId: 1,
          envelopeId: 'e',
          distribution: await alice.createDistribution(
            groupId: 1,
            epoch: 1,
            senderId: 1,
          ),
        );
        for (final key in storage.values.keys) {
          expect(
            key.startsWith('e2ee_') || key.startsWith('signal_group_'),
            isTrue,
            reason: key,
          );
        }
      },
    );
  });
}
