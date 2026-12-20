import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pokou/core/api/api_client.dart';
import 'package:pokou/core/identity/identity_providers.dart';
import 'package:pokou/core/theme/app_colors.dart';
import 'package:pokou/features/groups/presentation/group_receipts.dart';

class _FakeApi extends ApiClient {
  _FakeApi() : super(baseUrl: 'https://inutilise');

  final posts = <String, Map<String, dynamic>?>{};
  final postCalls = <String>[];
  Map<String, dynamic> summary = {'items': []};

  @override
  Future<dynamic> post(
    String path, {
    Map<String, dynamic>? body,
    bool authenticated = true,
    Duration timeout = const Duration(seconds: 20),
  }) async {
    postCalls.add(path);
    posts[path] = body;
    return {};
  }

  @override
  Future<dynamic> get(
    String path, {
    Map<String, dynamic>? query,
    bool authenticated = true,
    Duration timeout = const Duration(seconds: 20),
  }) async => summary;
}

void main() {
  group('GroupReceiptsController', () {
    late _FakeApi api;
    late StreamController<Map<String, dynamic>> events;

    setUp(() {
      api = _FakeApi();
      events = StreamController<Map<String, dynamic>>.broadcast();
    });
    tearDown(() => events.close());

    test(
      'charge le statut agrégé à l\'ouverture puis suit les événements',
      () async {
        api.summary = {
          'items': [
            {'message_id': 'a', 'status': 'delivered'},
          ],
        };
        final controller = GroupReceiptsController(api, events.stream, 7);
        await Future<void>.delayed(Duration.zero);
        expect(controller.state, {'a': 'delivered'});

        events.add({
          'type': 'group:receipts',
          'group_id': 7,
          'updates': [
            {'message_id': 'a', 'status': 'read'},
            {'message_id': 'b', 'status': 'delivered'},
          ],
        });
        await Future<void>.delayed(Duration.zero);
        expect(controller.state, {'a': 'read', 'b': 'delivered'});

        // Un autre groupe ne touche pas celui-ci.
        events.add({
          'type': 'group:receipts',
          'group_id': 8,
          'updates': [
            {'message_id': 'a', 'status': 'sent'},
          ],
        });
        await Future<void>.delayed(Duration.zero);
        expect(controller.state['a'], 'read');
        controller.dispose();
      },
    );

    test('la lecture part en un seul appel, sans répétition', () async {
      final controller = GroupReceiptsController(api, events.stream, 7);
      controller.reportRead('m1');
      controller.reportRead('m2');
      controller.reportRead('m3');
      await Future<void>.delayed(const Duration(milliseconds: 700));
      expect(api.postCalls, ['/groups/7/receipts/read']);
      expect(api.posts['/groups/7/receipts/read'], {'up_to_message_id': 'm3'});

      // Déjà déclaré : rien de plus.
      controller.reportRead('m3');
      await Future<void>.delayed(const Duration(milliseconds: 700));
      expect(api.postCalls.length, 1);

      // Un identifiant local (pas encore parti) n'est jamais déclaré.
      controller.reportRead('local-1');
      await Future<void>.delayed(const Duration(milliseconds: 700));
      expect(api.postCalls.length, 1);
      controller.dispose();
    });
  });

  testWidgets('les coches de groupe reprennent celles du tête-à-tête', (
    tester,
  ) async {
    Icon iconFor(String status) {
      return tester.widget<Icon>(find.byType(Icon));
    }

    for (final entry in {
      'sent': (Icons.done, AppColors.deliveredGray),
      'delivered': (Icons.done_all, AppColors.deliveredGray),
      'read': (Icons.done_all, AppColors.readReceiptBlue),
    }.entries) {
      await tester.pumpWidget(MaterialApp(home: GroupTicks(status: entry.key)));
      final icon = iconFor(entry.key);
      expect(icon.icon, entry.value.$1);
      expect(icon.color, entry.value.$2);
    }
  });

  test('presence:update met la présence à jour sans interroger', () async {
    final events = StreamController<Map<String, dynamic>>.broadcast();
    final notifier = PresenceNotifier(_FakeApi(), events.stream);
    events.add({
      'type': 'presence:update',
      'user_id': 5,
      'is_online': true,
      'last_seen_at': null,
    });
    await Future<void>.delayed(Duration.zero);
    expect(notifier.state[5]?.isOnline, true);

    events.add({
      'type': 'presence:update',
      'user_id': 5,
      'is_online': false,
      'last_seen_at': '2026-12-20T10:00:00',
    });
    await Future<void>.delayed(Duration.zero);
    expect(notifier.state[5]?.isOnline, false);
    expect(notifier.state[5]?.lastSeenAt, isNotNull);

    // Masqué par le serveur : `null` reste « ne le dit pas ».
    events.add({'type': 'presence:update', 'user_id': 6});
    await Future<void>.delayed(Duration.zero);
    expect(notifier.state[6]?.isOnline, isNull);
    notifier.dispose();
    await events.close();
  });
}
