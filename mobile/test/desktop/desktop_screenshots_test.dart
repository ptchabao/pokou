// Captures de la version ordinateur, rendues par Flutter avec les vraies
// polices (Inter, Outfit, icônes Material).
//
// Ne tourne que sur demande — ce n'est pas un test de non-régression :
//
//   POKOU_SCREENSHOTS=1 flutter test test/desktop/desktop_screenshots_test.dart
//
// Les PNG sont écrits dans build-desktop/screenshots/ (ignoré par git).
// Les emoji n'y apparaissent pas : la police emoji du système n'est pas
// chargeable dans le moteur de test.
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pokou/core/devices/linking/desktop_linking_service.dart';
import 'package:pokou/core/devices/linking/fake_desktop_linking_service.dart';
import 'package:pokou/core/devices/linking/linking_providers.dart';
import 'package:pokou/core/devices/linking/unavailable_linking.dart';
import 'package:pokou/core/theme/app_colors.dart';
import 'package:pokou/core/theme/app_theme.dart';
import 'package:pokou/desktop/desktop_app.dart';
import 'package:pokou/desktop/desktop_session.dart';
import 'package:pokou/l10n/app_localizations.dart';

final _enabled = Platform.environment['POKOU_SCREENSHOTS'] != null;
const _outDir = 'build-desktop/screenshots';

Future<void> _loadFonts() async {
  Future<void> family(String name, List<String> assets) async {
    final loader = FontLoader(name);
    for (final asset in assets) {
      loader.addFont(rootBundle.load(asset));
    }
    await loader.load();
  }

  await family('Inter', [
    'assets/fonts/Inter-Regular.ttf',
    'assets/fonts/Inter-Medium.ttf',
    'assets/fonts/Inter-SemiBold.ttf',
    'assets/fonts/Inter-Bold.ttf',
  ]);
  await family('Outfit', [
    'assets/fonts/Outfit-SemiBold.ttf',
    'assets/fonts/Outfit-Bold.ttf',
  ]);
  final flutterRoot = Platform.environment['FLUTTER_ROOT'] ?? '';
  final icons = File(
    '$flutterRoot/bin/cache/artifacts/material_fonts/MaterialIcons-Regular.otf',
  );
  if (icons.existsSync()) {
    final loader = FontLoader('MaterialIcons')
      ..addFont(Future.value(ByteData.sublistView(icons.readAsBytesSync())));
    await loader.load();
  }
}

Future<void> _shoot(
  WidgetTester tester,
  String name, {
  required Size size,
  required Brightness brightness,
  required DesktopSessionMode mode,
  DesktopLinkingService? linking,
  Future<void> Function(WidgetTester tester)? before,
}) async {
  tester.view.physicalSize = size * 2;
  tester.view.devicePixelRatio = 2;
  addTearDown(tester.view.reset);
  AppColors.applyBrightness(brightness);
  final boundary = GlobalKey();
  final container = ProviderContainer(
    overrides: [
      desktopSessionProvider.overrideWith(
        (ref) => DesktopSessionController(ref, initial: mode),
      ),
      if (linking != null)
        desktopLinkingServiceProvider.overrideWithValue(linking),
    ],
  );
  addTearDown(container.dispose);
  await tester.pumpWidget(
    UncontrolledProviderScope(
      container: container,
      child: RepaintBoundary(
        key: boundary,
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: brightness == Brightness.dark ? AppTheme.dark : AppTheme.light,
          locale: const Locale('fr'),
          localizationsDelegates: L.localizationsDelegates,
          supportedLocales: L.supportedLocales,
          home: const DesktopRoot(),
        ),
      ),
    ),
  );
  for (var i = 0; i < 5; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
  if (before != null) await before(tester);
  // Les images (papier peint, photos de démo) se décodent hors de l'horloge
  // simulée.
  await tester.runAsync(() async {
    for (final element in find.byType(Image).evaluate()) {
      final image = element.widget as Image;
      await precacheImage(image.image, element);
    }
    await Future<void>.delayed(const Duration(milliseconds: 300));
  });
  for (var i = 0; i < 3; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
  await tester.runAsync(() async {
    final render =
        boundary.currentContext!.findRenderObject()! as RenderRepaintBoundary;
    final image = await render.toImage(pixelRatio: 2);
    final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
    final file = File('$_outDir/$name.png')..createSync(recursive: true);
    file.writeAsBytesSync(bytes!.buffer.asUint8List());
  });
  linking?.dispose();
  AppColors.applyBrightness(Brightness.light);
}

Future<void> _openAwa(WidgetTester tester) async {
  await tester.tap(find.text('Awa Traoré'));
  for (var i = 0; i < 4; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

void main() {
  setUpAll(() async {
    if (_enabled) await _loadFonts();
  });

  const big = Size(1440, 900);

  testWidgets('captures', skip: !_enabled, (tester) async {
    await _shoot(
      tester,
      '01-connexion-qr-clair',
      size: big,
      brightness: Brightness.light,
      mode: DesktopSessionMode.unlinked,
      linking: FakeDesktopLinkingService(),
    );
    await _shoot(
      tester,
      '02-connexion-release-bientot-disponible',
      size: big,
      brightness: Brightness.light,
      mode: DesktopSessionMode.unlinked,
      linking: UnavailableDesktopLinkingService(),
    );
    await _shoot(
      tester,
      '03-discussions-clair',
      size: big,
      brightness: Brightness.light,
      mode: DesktopSessionMode.demo,
      before: _openAwa,
    );
    await _shoot(
      tester,
      '04-discussions-sombre',
      size: big,
      brightness: Brightness.dark,
      mode: DesktopSessionMode.demo,
      before: _openAwa,
    );
    await _shoot(
      tester,
      '05-groupe-sombre',
      size: big,
      brightness: Brightness.dark,
      mode: DesktopSessionMode.demo,
      before: (tester) async {
        await tester.tap(find.text('Équipe Abidjan Tech'));
        for (var i = 0; i < 4; i++) {
          await tester.pump(const Duration(milliseconds: 100));
        }
      },
    );
    await _shoot(
      tester,
      '06-statuts-clair',
      size: big,
      brightness: Brightness.light,
      mode: DesktopSessionMode.demo,
      before: (tester) async {
        await tester.tap(find.byKey(const Key('desktop-nav-statuses')));
        await tester.pump(const Duration(milliseconds: 200));
        await tester.tap(find.text('Awa Traoré'));
        await tester.pump(const Duration(milliseconds: 200));
      },
    );
    await _shoot(
      tester,
      '07-compact-1024x700-clair',
      size: const Size(1024, 700),
      brightness: Brightness.light,
      mode: DesktopSessionMode.demo,
      before: _openAwa,
    );
    await _shoot(
      tester,
      '08-menu-clic-droit-sombre',
      size: big,
      brightness: Brightness.dark,
      mode: DesktopSessionMode.demo,
      before: (tester) async {
        final gesture = await tester.startGesture(
          tester.getCenter(find.text('Aminata Diallo')),
          kind: ui.PointerDeviceKind.mouse,
          buttons: 2,
        );
        await gesture.up();
        await tester.pump(const Duration(milliseconds: 400));
      },
    );
  });
}
