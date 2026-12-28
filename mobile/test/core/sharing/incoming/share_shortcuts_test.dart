import 'package:fake_async/fake_async.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pokou/core/sharing/incoming/share_shortcuts.dart';
import 'package:pokou/core/sharing/incoming/share_target_platform.dart';
import 'package:pokou/features/contacts/data/conversation_summary.dart';

import 'fake_share_platform.dart';

ConversationSummary _summary({
  required String kind,
  int? id,
  int? contactUserId,
  required String name,
  DateTime? lastAt,
  bool mine = false,
  bool archived = false,
  bool unknown = false,
  bool bot = false,
  String content = 'Le code secret est 1234',
}) => ConversationSummary(
  kind: kind,
  id: id,
  name: name,
  avatar: null,
  isPinned: false,
  isMuted: false,
  isArchived: archived,
  isUnknownContact: unknown,
  isBot: bot,
  contactUserId: contactUserId,
  lastMessage: lastAt == null
      ? null
      : ConversationPreview(
          messageId: 'm-$name',
          messageType: 'TEXT',
          content: content,
          createdAt: lastAt,
          senderId: mine ? 1 : 2,
          senderName: null,
          isMine: mine,
        ),
  unreadCount: 0,
);

/// Les raccourcis de partage : les discussions récentes, leur nom et leur
/// avatar — jamais le contenu d'un message ; retirés à la déconnexion.
void main() {
  final t0 = DateTime(2026, 12, 1);

  group('buildShareShortcuts', () {
    test('les plus récentes d\'abord, sans archivées, inconnus, bots ni communautés', () {
      final shortcuts = buildShareShortcuts([
        _summary(kind: 'contact', id: 1, contactUserId: 10, name: 'Ancien', lastAt: t0),
        _summary(kind: 'group', id: 5, name: 'Quartier', lastAt: t0.add(const Duration(hours: 2))),
        _summary(kind: 'contact', id: 2, contactUserId: 20, name: 'Awa', lastAt: t0.add(const Duration(hours: 3))),
        _summary(kind: 'contact', id: 3, contactUserId: 30, name: 'Archivé', lastAt: t0.add(const Duration(days: 1)), archived: true),
        _summary(kind: 'contact', contactUserId: 40, name: 'Inconnu', lastAt: t0.add(const Duration(days: 1)), unknown: true),
        _summary(kind: 'contact', id: 6, contactUserId: 50, name: 'Bot', lastAt: t0.add(const Duration(days: 1)), bot: true),
        _summary(kind: 'community', id: 9, name: 'Communauté', lastAt: t0.add(const Duration(days: 1))),
        _summary(kind: 'contact', id: 7, contactUserId: 60, name: 'Muet', lastAt: null),
      ]);
      expect(shortcuts.map((s) => s.key), ['c20', 'g5', 'c10', 'c60']);
      expect(shortcuts[1].isGroup, isTrue);
      expect(shortcuts.first.name, 'Awa');
    });

    test('plafonné au maximum demandé', () {
      final many = [
        for (var i = 0; i < 12; i++)
          _summary(
            kind: 'contact',
            id: i,
            contactUserId: 100 + i,
            name: 'C$i',
            lastAt: t0.add(Duration(minutes: i)),
          ),
      ];
      expect(buildShareShortcuts(many), hasLength(kMaxShareShortcuts));
      expect(buildShareShortcuts(many, max: 4), hasLength(4));
      expect(buildShareShortcuts(many).first.key, 'c111');
    });

    test('aucun contenu de message ne part vers le système', () {
      final shortcuts = buildShareShortcuts([
        _summary(kind: 'contact', id: 1, contactUserId: 10, name: 'Awa', lastAt: t0, mine: true),
        _summary(kind: 'contact', id: 2, contactUserId: 20, name: 'Moussa', lastAt: t0),
      ]);
      for (final s in shortcuts) {
        final map = s.toMap().toString();
        expect(map, isNot(contains('1234')));
        expect(map, isNot(contains('secret')));
      }
      // Seul MON dernier envoi est signalé (donation iOS), par identifiant.
      expect(shortcuts.firstWhere((s) => s.key == 'c10').lastSentMessageId, 'm-Awa');
      expect(shortcuts.firstWhere((s) => s.key == 'c20').lastSentMessageId, isNull);
    });

    test('l\'avatar n\'est passé que s\'il est sur l\'appareil', () {
      final shortcuts = buildShareShortcuts(
        [_summary(kind: 'contact', id: 1, contactUserId: 10, name: 'Awa', lastAt: t0)],
        avatarPathOf: (_) => '/cache/1.jpg',
      );
      // Pas d'avatar dans le résumé : rien à chercher.
      expect(shortcuts.single.avatarPath, isNull);
    });
  });

  group('ShareShortcutPublisher', () {
    const a = ShareShortcut(key: 'c1', name: 'Awa', isGroup: false);
    const b = ShareShortcut(key: 'g2', name: 'Quartier', isGroup: true);

    test('regroupe les mises à jour et ne republie pas une liste identique', () {
      fakeAsync((async) {
        final platform = FakeSharePlatform();
        final publisher = ShareShortcutPublisher(platform);
        publisher.update([a]);
        publisher.update([a, b]);
        async.elapse(const Duration(seconds: 3));
        expect(platform.published, [
          [a, b],
        ]);
        publisher.update([a, b]);
        async.elapse(const Duration(seconds: 3));
        expect(platform.published, hasLength(1));
        publisher.update([b]);
        async.elapse(const Duration(seconds: 3));
        expect(platform.published.last, [b]);
        publisher.dispose();
      });
    });

    test('déconnexion : tout est retiré, et la liste suivante republiée', () {
      fakeAsync((async) {
        final platform = FakeSharePlatform();
        final publisher = ShareShortcutPublisher(platform);
        publisher.update([a]);
        async.elapse(const Duration(seconds: 3));
        publisher.clear();
        async.flushMicrotasks();
        expect(platform.clears, 1);
        publisher.update([a]);
        async.elapse(const Duration(seconds: 3));
        expect(platform.published, hasLength(2));
      });
    });

    test('une mise à jour en attente est annulée par la déconnexion', () {
      fakeAsync((async) {
        final platform = FakeSharePlatform();
        final publisher = ShareShortcutPublisher(platform);
        publisher.update([a]);
        publisher.clear();
        async.elapse(const Duration(seconds: 3));
        expect(platform.published, isEmpty);
        expect(platform.clears, 1);
      });
    });
  });
}
