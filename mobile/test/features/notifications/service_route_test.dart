import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pokou/features/auth/presentation/legal_screen.dart';
import 'package:pokou/features/notifications/presentation/notifications_center_screen.dart';

void main() {
  testWidgets('une notification Discussions ouvre l\'onglet Discussions', (
    tester,
  ) async {
    var opened = 0;
    final key = GlobalKey<NavigatorState>();
    await tester.pumpWidget(
      ProviderScope(
        child: MaterialApp(navigatorKey: key, home: const SizedBox()),
      ),
    );
    openServiceRoute(
      key.currentState!,
      null,
      service: 'groups',
      openDiscussions: () => opened++,
    );
    expect(opened, 1);
    // Une route inconnue sans service connu ne fait rien.
    openServiceRoute(
      key.currentState!,
      'inconnu/1',
      openDiscussions: () => opened++,
    );
    expect(opened, 1);
  });

  test('les chapitres lettrés des conditions de vente gardent leur lettre', () {
    final parsed = parseLegal(
      '# T\n\n## A. Dispositions communes\n\ntexte\n\n## Ton compte\n\nx',
      lot1: false,
    );
    expect(parsed.chapters[0].label(0), 'A. Dispositions communes');
    expect(parsed.chapters[1].label(1), '2. Ton compte');
  });
}
