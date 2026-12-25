import 'package:emoji_picker_flutter/emoji_picker_flutter.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pokou/core/widgets/keyboard_height.dart';
import 'package:pokou/features/messaging/presentation/composer/composer_panel.dart';
import 'package:pokou/l10n/app_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';

// Retour du propriétaire (1.42.0, Galaxy S21 Ultra, navigation à trois
// boutons) : le panneau emoji ne montrait que sa barre d'onglets et le haut
// des catégories, la grille passait sous la barre de navigation.
//
// Cause : la hauteur retenue du clavier était la dernière image de son
// animation de DESCENTE (≈ 130 points), pas sa hauteur réelle. Le panneau
// s'ouvre précisément pendant cette descente.
//
// Le banc ci-dessous reprend la mise en page des deux écrans de discussion
// (Scaffold qui se redimensionne, SafeArea dont le bas tombe quand le
// panneau s'ouvre, liste extensible, barre de saisie, panneau) et le vrai
// `ComposerPanel`, et rejoue l'encart du clavier image par image.

const _dpr = 2.625;
const _screen = Size(1080 / _dpr, 2400 / _dpr); // ≈ 411 × 914
const _navBar = 48.0; // trois boutons
const _composerKey = Key('composer');

class _Bench extends StatefulWidget {
  const _Bench();

  @override
  State<_Bench> createState() => _BenchState();
}

class _BenchState extends State<_Bench> {
  bool open = false;
  final _controller = TextEditingController();
  ComposerPanelTab _tab = ComposerPanelTab.emoji;

  void openPanel() => setState(() => open = true);

  void rebuild() => setState(() {});

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Comme les écrans : à chaque reconstruction, donc à chaque image de
    // l'animation du clavier.
    KeyboardHeight.observe(context);
    return Scaffold(
      body: SafeArea(
        top: false,
        bottom: !open,
        child: Column(
          children: [
            Expanded(
              child: ListView(
                children: [
                  for (var i = 0; i < 30; i++)
                    SizedBox(height: 40, child: Text('message $i')),
                ],
              ),
            ),
            const SizedBox(key: _composerKey, height: 64),
            if (open)
              ComposerPanel(
                controller: _controller,
                height: KeyboardHeight.of(context),
                onBackspace: () {},
                onStickerSelected: (_) {},
                tab: _tab,
                onTabChanged: (tab) => setState(() => _tab = tab),
                onGifRequested: () {},
              ),
          ],
        ),
      ),
    );
  }
}

Future<_BenchState> _pumpBench(WidgetTester tester) async {
  tester.view.physicalSize = _screen * _dpr;
  tester.view.devicePixelRatio = _dpr;
  tester.view.padding = const FakeViewPadding(
    top: 24 * _dpr,
    bottom: _navBar * _dpr,
  );
  tester.view.viewPadding = const FakeViewPadding(
    top: 24 * _dpr,
    bottom: _navBar * _dpr,
  );
  tester.view.viewInsets = FakeViewPadding.zero;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    ProviderScope(
      child: MaterialApp(
        locale: const Locale('fr'),
        localizationsDelegates: L.localizationsDelegates,
        supportedLocales: L.supportedLocales,
        home: const _Bench(),
      ),
    ),
  );
  return tester.state<_BenchState>(find.byType(_Bench));
}

/// Pose l'encart du clavier (en points) et rend une image.
Future<void> _keyboard(WidgetTester tester, double dp) async {
  // Sur Android, l'encart du clavier couvre aussi la barre de navigation ;
  // le `padding` (et non le `viewPadding`) tombe alors à zéro.
  tester.view.viewInsets = FakeViewPadding(bottom: dp * _dpr);
  tester.view.padding = FakeViewPadding(
    top: 24 * _dpr,
    bottom: dp > _navBar ? 0 : _navBar * _dpr,
  );
  await tester.pump(const Duration(milliseconds: 16));
}

/// L'animation du clavier de [from] à [to] points, image par image.
Future<void> _animateKeyboard(
  WidgetTester tester, {
  required double from,
  required double to,
}) async {
  const frames = 16;
  for (var i = 1; i <= frames; i++) {
    final t = Curves.easeOutCubic.transform(i / frames);
    await _keyboard(tester, from + (to - from) * t);
  }
}

Future<void> _openPanel(WidgetTester tester, _BenchState bench) async {
  bench.openPanel();
  await tester.pump();
}

/// Le panneau est utilisable : la rangée des catégories et au moins deux
/// rangées d'emojis sont ENTIÈREMENT visibles au-dessus de la barre de
/// navigation, et rien ne sort de l'écran.
void _expectUsable(WidgetTester tester) {
  expect(tester.takeException(), isNull, reason: 'aucun débordement');
  final panel = tester.getRect(find.byType(ComposerPanel));
  final screen = Offset.zero & _screen;
  expect(
    panel.bottom,
    moreOrLessEquals(screen.bottom, epsilon: 0.5),
    reason: 'le panneau descend jusqu\'au bord, derrière la barre du bas',
  );
  final navTop = screen.bottom - _navBar;
  final visibleBottom = panel.bottom < navTop ? panel.bottom : navTop;

  final tabBar = tester.getRect(
    find.descendant(
      of: find.byType(EmojiPicker),
      matching: find.byType(TabBar),
    ),
  );
  expect(tabBar.top, greaterThanOrEqualTo(panel.top));
  expect(
    tabBar.bottom,
    lessThanOrEqualTo(visibleBottom + 0.01),
    reason: 'rangée des catégories entière, au-dessus de la barre du bas',
  );

  final rows = <double>{};
  for (final element in find.byType(EmojiCell).evaluate()) {
    final box = element.renderObject! as RenderBox;
    final rect = box.localToGlobal(Offset.zero) & box.size;
    if (rect.top >= tabBar.bottom - 0.01 &&
        rect.bottom <= visibleBottom + 0.01) {
      rows.add(rect.top.roundToDouble());
    }
  }
  expect(
    rows.length,
    greaterThanOrEqualTo(2),
    reason: 'au moins deux rangées d\'emojis entières (panneau $panel)',
  );

  final composer = tester.getRect(find.byKey(_composerKey));
  expect(composer.bottom, lessThanOrEqualTo(panel.top + 0.01));
  expect(
    composer.top,
    greaterThan(0),
    reason: 'la conversation garde sa place',
  );
}

void main() {
  setUp(() {
    KeyboardHeight.reset();
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('clavier ouvert, puis bouton emoji : le clavier descend', (
    tester,
  ) async {
    final bench = await _pumpBench(tester);
    // Clavier Samsung avec sa bande de suggestions, barre du bas comprise.
    await _animateKeyboard(tester, from: 0, to: 388);
    await tester.pump(const Duration(milliseconds: 100));

    await _openPanel(tester, bench);
    await _animateKeyboard(tester, from: 388, to: 0);
    await tester.pump(const Duration(milliseconds: 500));

    final panel = tester.getRect(find.byType(ComposerPanel));
    expect(
      panel.height,
      moreOrLessEquals(388, epsilon: 0.5),
      reason: 'la hauteur du clavier, pas celle d\'une image de sa descente',
    );
    _expectUsable(tester);
  });

  testWidgets('la barre de saisie ne saute pas pendant le relais', (
    tester,
  ) async {
    final bench = await _pumpBench(tester);
    await _animateKeyboard(tester, from: 0, to: 388);
    await tester.pump(const Duration(milliseconds: 300));
    // Une première séance : la hauteur du clavier est connue.
    await _animateKeyboard(tester, from: 388, to: 0);
    await _animateKeyboard(tester, from: 0, to: 388);
    await tester.pump(const Duration(milliseconds: 300));
    final before = tester.getRect(find.byKey(_composerKey)).bottom;

    await _openPanel(tester, bench);
    // Laisse au panneau le temps de monter (180 ms) avant que le clavier
    // ne parte, comme sur un vrai téléphone où l'ordre de masquage part
    // vers la plateforme.
    await tester.pump(const Duration(milliseconds: 200));
    var lowest = before;
    for (var i = 1; i <= 16; i++) {
      final t = Curves.easeOutCubic.transform(i / 16);
      await _keyboard(tester, 388 * (1 - t));
      final bottom = tester.getRect(find.byKey(_composerKey)).bottom;
      if (bottom > lowest) lowest = bottom;
    }
    await tester.pump(const Duration(milliseconds: 500));
    expect(
      lowest - before,
      lessThan(1),
      reason: 'clavier + panneau gardent la même hauteur à chaque image',
    );
    expect(
      tester.getRect(find.byKey(_composerKey)).bottom,
      moreOrLessEquals(before, epsilon: 0.5),
    );
    _expectUsable(tester);
  });

  testWidgets('ouvert directement, sans clavier vu', (tester) async {
    final bench = await _pumpBench(tester);
    await _openPanel(tester, bench);
    await tester.pump(const Duration(milliseconds: 500));
    _expectUsable(tester);
  });

  testWidgets('un encart de clavier qui reste signalé après la fermeture', (
    tester,
  ) async {
    final bench = await _pumpBench(tester);
    await _animateKeyboard(tester, from: 0, to: 388);
    await _openPanel(tester, bench);
    // Le téléphone ne ramène jamais l'encart à zéro.
    await _animateKeyboard(tester, from: 388, to: 160);
    await tester.pump(const Duration(milliseconds: 500));
    expect(tester.takeException(), isNull);
    final panel = tester.getRect(find.byType(ComposerPanel));
    expect(panel.height, moreOrLessEquals(388, epsilon: 0.5));
    expect(panel.bottom, lessThanOrEqualTo(_screen.height - 160 + 0.5));
    // Une fois l'encart retombé, le panneau rejoint le bas.
    await _keyboard(tester, 0);
    await tester.pump(const Duration(milliseconds: 100));
    _expectUsable(tester);
  });

  testWidgets('un encart mémorisé de 340 points', (tester) async {
    KeyboardHeight.remember(340);
    KeyboardHeight.remember(0);
    final bench = await _pumpBench(tester);
    await _openPanel(tester, bench);
    await tester.pump(const Duration(milliseconds: 500));
    expect(
      tester.getRect(find.byType(ComposerPanel)).height,
      moreOrLessEquals(340, epsilon: 0.5),
    );
    _expectUsable(tester);
  });

  testWidgets('un encart mémorisé absurde est borné', (tester) async {
    KeyboardHeight.remember(130);
    KeyboardHeight.remember(0);
    final bench = await _pumpBench(tester);
    await _openPanel(tester, bench);
    await tester.pump(const Duration(milliseconds: 500));
    _expectUsable(tester);

    KeyboardHeight.remember(860);
    KeyboardHeight.remember(0);
    bench.rebuild();
    // Le sélecteur recharge ses emojis quand sa hauteur change.
    for (var i = 0; i < 5; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
    expect(
      tester.getRect(find.byType(ComposerPanel)).height,
      lessThanOrEqualTo(_screen.height * 0.55 + 0.5),
    );
    _expectUsable(tester);
  });

  test('la hauteur retenue est le sommet du clavier, pas sa descente', () {
    for (final inset in <double>[0, 90, 200, 330, 388, 388]) {
      KeyboardHeight.remember(inset);
    }
    for (final inset in <double>[380, 300, 200, 150, 126, 80, 0]) {
      KeyboardHeight.remember(inset);
    }
    // Lu sans contexte : la valeur brute.
    expect(KeyboardHeight.debugMeasured, 388);
  });
}
