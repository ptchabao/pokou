import 'package:flutter_test/flutter_test.dart';
import 'package:pokou/features/settings/presentation/about_screen.dart';

import '../../helpers/localized_harness.dart';

void main() {
  testWidgets('À propos affiche le texte complet, les noms, l’engagement et les contacts', (
    tester,
  ) async {
    await tester.pumpWidget(localizedHarness(const AboutScreen()));
    await tester.pumpAndSettle();

    expect(find.text('La super app panafricaine'), findsOneWidget);
    expect(find.textContaining('Abla Pokou'), findsOneWidget);
    expect(find.text('ABLAVI 1er'), findsOneWidget);
    expect(find.text('Nana ohemaa'), findsOneWidget);

    await tester.scrollUntilVisible(find.text('Notre engagement'), 300);
    expect(find.text('Notre engagement'), findsOneWidget);
    expect(find.textContaining('P & ASSOCIÉS'), findsOneWidget);

    await tester.scrollUntilVisible(find.text('+228 97 87 53 53'), 300);
    expect(find.text('hotline@pokou.app'), findsOneWidget);
    expect(find.text('contact@pokou.app'), findsOneWidget);
    expect(find.text('legalite@pokou.app'), findsOneWidget);
    expect(find.text('+228 97 87 53 53'), findsOneWidget);
  });
}
