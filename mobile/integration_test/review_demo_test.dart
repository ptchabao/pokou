// Parcours de démonstration pour l'équipe de vérification d'Apple, joué
// sur le simulateur pendant que l'écran est enregistré :
//
//   flutter test integration_test/review_demo_test.dart -d <simulateur> \
//     --dart-define=POKOUMOJI_PROD=true
//
// Rythme lent et pauses : la vidéo doit pouvoir se suivre à l'œil.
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
      .take(30)
      .join(' | ');
  print('== $step: $texts');
}

Future<bool> tapAny(WidgetTester t, List<String> labels, {int pause = 2500, bool contains = false}) async {
  for (final l in labels) {
    final f = contains ? find.textContaining(l) : find.text(l);
    if (f.evaluate().isNotEmpty) {
      await t.tap(f.last, warnIfMissed: false);
      await wait(t, pause);
      print('   -> $l');
      return true;
    }
  }
  print('   !! aucun de $labels');
  return false;
}

Future<void> back(WidgetTester t) async {
  final b = find.byTooltip('Back');
  if (b.evaluate().isNotEmpty) {
    await t.tap(b.first, warnIfMissed: false);
  } else {
    await t.pageBack();
  }
  await wait(t, 1800);
}

Future<void> scroll(WidgetTester t, {double dy = -350}) async {
  final s = find.byType(Scrollable);
  if (s.evaluate().isEmpty) return;
  await t.drag(s.first, Offset(0, dy), warnIfMissed: false);
  await wait(t, 1500);
}

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  testWidgets('démonstration', (t) async {
    app.main();
    await wait(t, 7000);
    dump(t, 'lancement');

    // Langue : anglais, pour l'équipe de vérification.
    if (await tapAny(t, ['Français'])) {
      await tapAny(t, ['English']);
      await wait(t, 1500);
      if (find.text('Phone language').evaluate().isNotEmpty) await back(t);
    }
    dump(t, 'langue');

    // Connexion avec le compte de démonstration.
    if (find.text('Accept and continue').evaluate().isNotEmpty ||
        find.text('Accepter et continuer').evaluate().isNotEmpty) {
      await t.tap(find.byType(TextField).first);
      await wait(t, 800);
      await t.enterText(find.byType(TextField).first, '+22890000000');
      await wait(t, 2500);
      await tapAny(t, ['Accept and continue', 'Accepter et continuer'], pause: 6000);
      dump(t, 'code');
      await t.enterText(find.byType(TextField).first, '000000');
      await wait(t, 1500);
      // Saisi par l'outil, le code ne déclenche pas la vérification
      // automatique : on touche « Verify » (une seule vérification à la fois).
      await tapAny(t, ['Verify'], pause: 1000);
      for (var i = 0; i < 90; i++) {
        await wait(t, 1000);
        if (find.text('Enter the code').evaluate().isEmpty) break;
      }
      await wait(t, 3000);
    }
    dump(t, 'après connexion');
    for (var i = 0; i < 4; i++) {
      if (!await tapAny(t, ['Later', 'Skip', 'Not now', 'Go to chats', 'Continue', 'Plus tard'], pause: 3000)) break;
    }
    dump(t, 'accueil');
    await wait(t, 2500);
    await scroll(t);
    await scroll(t, dy: 350);

    // Discussions.
    await tapAny(t, ['Chats', 'Discussions'], pause: 3500);
    dump(t, 'discussions');
    await wait(t, 2000);
    await back(t);

    // Kory.
    await tapAny(t, ['Kory'], pause: 3500);
    dump(t, 'kory');
    await tapAny(t, ['Create a pot', 'Create'], pause: 3000, contains: true);
    dump(t, 'kory créer');
    await wait(t, 2000);
    await back(t);

    // Assimé.
    await tapAny(t, ['Home', 'Accueil'], pause: 2500);
    await tapAny(t, ['Browse listings', 'Assimé'], pause: 4000, contains: true);
    dump(t, 'assimé');
    await scroll(t);
    await back(t);

    // Plus › Compte et sécurité › Supprimer mon compte (sans valider).
    await tapAny(t, ['More', 'Plus'], pause: 3000);
    dump(t, 'plus');
    await scroll(t);
    await tapAny(t, ['Help and support'], pause: 3500);
    dump(t, 'aide');
    await back(t);
    await tapAny(t, ['Account and security'], pause: 3000);
    await scroll(t, dy: -600);
    dump(t, 'compte');
    await tapAny(t, ['Delete my account'], pause: 4000);
    dump(t, 'suppression');
    await wait(t, 3000);
    await back(t);
    await back(t);
    await wait(t, 2000);
  });
}
