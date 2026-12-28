import 'package:flutter_test/flutter_test.dart';
import 'package:pokou/core/api/api_exceptions.dart';
import 'package:pokou/core/crypto/e2ee_outcome.dart';
import 'package:pokou/core/sharing/incoming/share_sender.dart';
import 'package:pokou/core/storage/pokou_message_store.dart';
import 'package:pokou/core/sync/media_sender.dart';
import 'package:pokou/features/groups/data/group_model.dart';
import 'package:pokou/features/groups/data/group_repository.dart';
import 'package:pokou/features/messaging/data/direct_message_model.dart';
import 'package:pokou/features/messaging/data/messaging_repository.dart';
import 'package:pokou/features/messaging/presentation/forward_screen.dart'
    show ForwardTarget;
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

/// L'envoi d'un partage passe par le MÊME pipeline que la conversation :
/// `MessagingRepository.send` (qui scelle de bout en bout ou refuse),
/// `MediaSender` (chiffrement avant téléversement, file hors ligne), la
/// ligne en attente du magasin local (reprise par OutboxService).
void main() {
  const awa = ForwardTarget.contact(42, 'Awa');
  const quartier = ForwardTarget.group(7, 'Quartier');

  group('ShareDispatcher', () {
    test('un texte part une fois vers chaque discussion', () async {
      final pipeline = _RecordingPipeline();
      final summary = await ShareDispatcher(pipeline).dispatch(
        [awa, quartier],
        const ShareOutgoing(text: 'https://exemple.ci'),
      );
      expect(pipeline.calls, ['text c42', 'text g7']);
      expect(summary.delivered, 2);
      expect(summary.failed, 0);
    });

    test('avec des fichiers, le texte n\'est pas renvoyé à part (il est légende)', () async {
      final pipeline = _RecordingPipeline();
      await ShareDispatcher(pipeline).dispatch(
        [awa],
        const ShareOutgoing(
          text: 'ignoré',
          files: [
            PreparedShareFile(
              path: '/a.jpg',
              filename: 'a.jpg',
              mimeType: 'image/jpeg',
              messageType: 'IMAGE',
              caption: 'Le titre',
            ),
            PreparedShareFile(
              path: '/b.pdf',
              filename: 'b.pdf',
              mimeType: 'application/pdf',
              messageType: 'DOCUMENT',
            ),
          ],
        ),
      );
      expect(pipeline.calls, ['file c42 a.jpg', 'file c42 b.pdf']);
    });

    test('une fiche contact ne part jamais dans un groupe', () async {
      final pipeline = _RecordingPipeline();
      final summary = await ShareDispatcher(pipeline).dispatch(
        [awa, quartier],
        const ShareOutgoing(
          contacts: [(displayName: 'Moussa', phone: '0102030405')],
        ),
      );
      expect(pipeline.calls, ['contacts c42']);
      expect(summary.byTarget['g7'], ShareSendStatus.failed);
      expect(summary.failed, 1);
    });

    test('chiffrement impossible : on s\'arrête pour cette discussion', () async {
      final pipeline = _RecordingPipeline(
        fileStatus: ShareSendStatus.encryptionBlocked,
      );
      final summary = await ShareDispatcher(pipeline).dispatch(
        [awa],
        const ShareOutgoing(
          files: [
            PreparedShareFile(path: '/1', filename: '1', mimeType: 'x/y', messageType: 'DOCUMENT'),
            PreparedShareFile(path: '/2', filename: '2', mimeType: 'x/y', messageType: 'DOCUMENT'),
          ],
        ),
      );
      expect(pipeline.calls, ['file c42 1']);
      expect(summary.encryptionBlocked, isTrue);
      expect(summary.delivered, 0);
    });

    test('en file (hors ligne) compte comme envoyé', () async {
      final pipeline = _RecordingPipeline(textStatus: ShareSendStatus.queued);
      final summary = await ShareDispatcher(pipeline).dispatch(
        [awa],
        const ShareOutgoing(text: 'plus tard'),
      );
      expect(summary.delivered, 1);
    });
  });

  group('PokouShareSendPipeline', () {
    late Database db;
    late PokouMessageStore store;
    late _FakeMessaging messaging;
    late _FakeGroups groups;
    late _FakeMediaSender media;
    late PokouShareSendPipeline pipeline;

    setUpAll(sqfliteFfiInit);

    setUp(() async {
      db = await databaseFactoryFfi.openDatabase(
        inMemoryDatabasePath,
        options: OpenDatabaseOptions(singleInstance: false),
      );
      await PokouMessageStore.createSchema(db);
      store = PokouMessageStore(database: db);
      messaging = _FakeMessaging();
      groups = _FakeGroups();
      media = _FakeMediaSender();
      pipeline = PokouShareSendPipeline(
        myUserId: 1,
        store: store,
        messaging: messaging,
        groups: groups,
        mediaSender: media,
      );
    });

    tearDown(() async {
      store.dispose();
      await db.close();
    });

    test('un texte passe par MessagingRepository.send (qui scelle)', () async {
      final status = await pipeline.sendText(awa, 'Salut');
      expect(status, ShareSendStatus.sent);
      expect(messaging.sent, [(42, 'Salut')]);
      expect(await store.pendingDirect(), isEmpty);
    });

    test('hors ligne : la ligne reste en attente pour la file', () async {
      messaging.failWith = NetworkException('coupé');
      final status = await pipeline.sendText(awa, 'Plus tard');
      expect(status, ShareSendStatus.queued);
      final pending = await store.pendingDirect();
      expect(pending.single.content, 'Plus tard');
      expect(pending.single.recipientId, 42);
    });

    test('chiffrement impossible : rien ne reste, rien ne repartira en clair', () async {
      messaging.failWith = const EncryptionUnavailableException(
        SealFailure.identityChanged,
      );
      final status = await pipeline.sendText(awa, 'Secret');
      expect(status, ShareSendStatus.encryptionBlocked);
      expect(await store.pendingDirect(), isEmpty);
    });

    test('un fichier : ligne en attente, puis MediaSender (chiffrement, file)', () async {
      final status = await pipeline.sendFile(
        awa,
        const PreparedShareFile(
          path: '/partages/a.jpg',
          filename: 'a.jpg',
          mimeType: 'image/jpeg',
          messageType: 'IMAGE',
          caption: 'Regarde',
        ),
      );
      expect(status, ShareSendStatus.queued);
      final pending = await store.pendingDirect();
      expect(pending.single.pendingMedia!.path, '/partages/a.jpg');
      expect(pending.single.pendingMedia!.caption, 'Regarde');
      await pumpEventQueue();
      expect(media.direct.single.id, pending.single.id);
      expect(media.direct.single.messageType, 'IMAGE');
    });

    test('un fichier vers un groupe passe par envoyerGroupe', () async {
      await pipeline.sendFile(
        quartier,
        const PreparedShareFile(
          path: '/partages/b.mp4',
          filename: 'b.mp4',
          mimeType: 'video/mp4',
          messageType: 'VIDEO',
        ),
      );
      await pumpEventQueue();
      expect(media.group.single.groupId, 7);
      expect((await store.pendingGroup()).single.pendingMedia!.filename, 'b.mp4');
    });

    test('une fiche contact vers un groupe est refusée sans appel', () async {
      final status = await pipeline.sendContacts(quartier, [
        (displayName: 'Moussa', phone: '0102030405'),
      ]);
      expect(status, ShareSendStatus.failed);
      expect(messaging.rich, isEmpty);
    });
  });
}

class _RecordingPipeline implements ShareSendPipeline {
  _RecordingPipeline({
    this.textStatus = ShareSendStatus.sent,
    this.fileStatus = ShareSendStatus.queued,
  });

  final ShareSendStatus textStatus;
  final ShareSendStatus fileStatus;
  final calls = <String>[];

  @override
  Future<ShareSendStatus> sendText(ForwardTarget target, String text) async {
    calls.add('text ${target.key}');
    return textStatus;
  }

  @override
  Future<ShareSendStatus> sendFile(
    ForwardTarget target,
    PreparedShareFile file,
  ) async {
    calls.add('file ${target.key} ${file.filename}');
    return fileStatus;
  }

  @override
  Future<ShareSendStatus> sendContacts(
    ForwardTarget target,
    List<({String displayName, String phone})> cards,
  ) async {
    calls.add('contacts ${target.key}');
    return ShareSendStatus.sent;
  }
}

class _FakeMessaging extends Fake implements MessagingRepository {
  Object? failWith;
  final sent = <(int, String)>[];
  final rich = <int>[];

  @override
  Future<DirectMessage> send({
    required int recipientId,
    required String content,
    String? recipientPhone,
    String? replyToId,
    int forwardScore = 0,
    Map<String, dynamic>? pokoumoji,
  }) async {
    final failure = failWith;
    if (failure != null) throw failure;
    sent.add((recipientId, content));
    return DirectMessage(
      id: 'srv-${sent.length}',
      senderId: 1,
      recipientId: recipientId,
      messageType: 'TEXT',
      content: content,
      mediaAssetId: null,
      media: null,
      status: DirectMessageStatus.sent,
      createdAt: DateTime.now(),
    );
  }

  @override
  Future<DirectMessage> sendRich({
    required int recipientId,
    required String messageType,
    required Map<String, dynamic> payload,
    String? recipientPhone,
  }) async {
    rich.add(recipientId);
    throw UnimplementedError();
  }
}

class _FakeGroups extends Fake implements GroupRepository {}

class _FakeMediaSender extends Fake implements MediaSender {
  final direct = <DirectMessage>[];
  final group = <GroupMessage>[];

  @override
  Future<bool> envoyer(DirectMessage enAttente) async {
    direct.add(enAttente);
    return false;
  }

  @override
  Future<bool> envoyerGroupe(GroupMessage enAttente) async {
    group.add(enAttente);
    return false;
  }
}
