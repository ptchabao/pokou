// Connexion du compte de démonstration, jusqu'à l'accueil (revue App Store 2.1a).
// ignore_for_file: avoid_print
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:pokou/main.dart' as app;

Future<void> wait(WidgetTester t, int ms) async {
  final end = DateTime.now().add(Duration(milliseconds: ms));
  while (DateTime.now().isBefore(end)) {
    await t.pump(const Duration(milliseconds: 50));
  }
}

void dump(WidgetTester t, String step) {
  final texts = t
      .widgetList<Text>(find.byType(Text))
      .map((w) => w.data ?? w.textSpan?.toPlainText() ?? '')
      .where((s) => s.trim().isNotEmpty)
      .join(' | ');
  final fields = t.widgetList<TextField>(find.byType(TextField)).map((f) => f.controller?.text).join(' / ');
  print('== $step: $texts\n   champs: $fields');
}

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  testWidgets('connexion démo', (t) async {
    app.main();
    await wait(t, 7000);
    dump(t, 'lancement');
    final phone = find.byType(TextField).last;
    await t.tap(phone);
    await wait(t, 800);
    await t.enterText(phone, '+22890000000');
    await wait(t, 1500);
    dump(t, 'numéro saisi');
    FocusManager.instance.primaryFocus?.unfocus();
    await wait(t, 1000);
    final accept = find.text('Accept and continue');
    print('   bouton trouvé : ${accept.evaluate().length}');
    await t.ensureVisible(accept.last);
    await wait(t, 800);
    await t.tap(accept.last);
    await wait(t, 6000);
    dump(t, 'écran du code');
    await t.enterText(find.byType(TextField).first, '000000');
    final start = DateTime.now();
    for (var i = 0; i < 40; i++) {
      await wait(t, 1000);
      if (find.byType(TextField).evaluate().isEmpty) break;
    }
    await wait(t, 3000);
    print('== durée après le code : ${DateTime.now().difference(start).inSeconds} s');
    dump(t, 'après le code');
  });
}
