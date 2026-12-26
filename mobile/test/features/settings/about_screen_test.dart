import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pokou/l10n/app_localizations.dart';
import 'package:pokou/features/settings/presentation/about_screen.dart';

import '../../helpers/localized_harness.dart';

void main() {
  testWidgets(
    'À propos : présentation, contacts, puis deux pages (noms, engagement)',
    (tester) async {
      await tester.pumpWidget(localizedHarness(const AboutScreen()));
      await tester.pumpAndSettle();

      expect(find.text('La super app panafricaine'), findsOneWidget);
      expect(find.text('Le sens de nos noms'), findsOneWidget);
      expect(find.text('Notre engagement'), findsOneWidget);
      // Les noms et l'engagement vivent sur leurs pages, pas sur celle-ci.
      expect(find.text('ABLAVI 1er'), findsNothing);

      await tester.scrollUntilVisible(find.text('+228 97 87 53 53'), 300);
      expect(find.text('hotline@pokou.app'), findsOneWidget);
      expect(find.text('contact@pokou.app'), findsOneWidget);
      expect(find.text('legalite@pokou.app'), findsOneWidget);
      await tester.drag(find.byType(ListView), const Offset(0, -600));
      await tester.pumpAndSettle();
      expect(find.textContaining('P & ASSOCIÉS'), findsOneWidget);
    },
  );

  testWidgets('Le sens de nos noms : tous les noms, un début seulement', (
    tester,
  ) async {
    await tester.pumpWidget(localizedHarness(const AboutScreen()));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Le sens de nos noms'));
    await tester.pumpAndSettle();

    expect(find.textContaining('Abla Pokou'), findsOneWidget);
    // ABLAVI 1er n'est plus dans « Le sens de nos noms » (26 déc. 2026).
    expect(find.text('ABLAVI 1er'), findsNothing);
    await tester.scrollUntilVisible(find.text('Nana'), 300);
    expect(find.text('Nana Ohemaa'), findsOneWidget);
    await tester.drag(find.byType(ListView), const Offset(0, -800));
    await tester.pumpAndSettle();
    expect(find.textContaining('un début'), findsOneWidget);
  });

  testWidgets('Notre engagement : le texte, puis les documents', (
    tester,
  ) async {
    await tester.pumpWidget(localizedHarness(const AboutScreen()));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Notre engagement'));
    await tester.pumpAndSettle();

    expect(find.textContaining('exploité par P & ASSOCIÉS'), findsOneWidget);
    expect(find.textContaining('ne conserve aucun fonds'), findsOneWidget);
    expect(find.textContaining('ne vend pas de médicaments'), findsOneWidget);
    expect(
      find.text(L.of(tester.element(find.byType(Scaffold).last)).legalTerms),
      findsOneWidget,
    );
    expect(find.text('Licences des logiciels libres'), findsOneWidget);
  });
}
