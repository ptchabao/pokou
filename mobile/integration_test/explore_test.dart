// ignore_for_file: avoid_print
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:pokou/main.dart' as app;

Future<void> wait(WidgetTester t, int ms) async {
  final end = DateTime.now().add(Duration(milliseconds: ms));
  while (DateTime.now().isBefore(end)) {
    await t.pump(const Duration(milliseconds: 100));
  }
}

void dump(WidgetTester t, String step) {
  final texts = t
      .widgetList<Text>(find.byType(Text))
      .map((w) => w.data ?? w.textSpan?.toPlainText() ?? '')
      .where((s) => s.trim().isNotEmpty)
      .take(40)
      .toList();
  print('== $step: ${texts.join(' | ')}');
  print(
    '   champs: ${find.byType(TextField).evaluate().length} boutons: ${find.byType(FilledButton).evaluate().length}',
  );
}

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  testWidgets('explore', (t) async {
    app.main();
    await wait(t, 8000);
    dump(t, 'départ');
    if (find.text('Accepter et continuer').evaluate().isNotEmpty) {
      await t.enterText(find.byType(TextField).first, '+22890000000');
      await wait(t, 1500);
      dump(t, 'numéro saisi');
      await t.tap(find.text('Accepter et continuer'));
      await wait(t, 8000);
      dump(t, 'après numéro');
      final f = find.byType(TextField);
      print('   champs OTP: ${f.evaluate().length}');
      if (f.evaluate().isNotEmpty) {
        await t.enterText(f.first, '000000');
        await wait(t, 2000);
        await t.tap(find.text('Vérifier'));
        await wait(t, 10000);
        dump(t, 'après code');
      }
    }
    Future<void> go(String label) async {
      final f = find.text(label);
      if (f.evaluate().isEmpty) { print('   !! absent: $label'); return; }
      await t.tap(f.last, warnIfMissed: false);
      await wait(t, 4000);
      dump(t, label);
    }
    await go('Discussions');
    await go('Accueil');
    await go('Assimé · Petites annonces');
    await t.pageBack(); await wait(t, 2000);
    await go('Plus');
  });
}
