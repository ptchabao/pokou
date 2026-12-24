// Rendus des écrans Pokou certifié (fin d'essai, badge arrêté, pause) en PNG, hors
// simulateur, pour relire le design :
//
//
// Sans la variable, le test ne fait rien : ce n'est pas une vérification,
// c'est un outil (voir preview_test.dart, dont les aides sont reprises ici).
// ignore_for_file: avoid_print, depend_on_referenced_packages
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pokou/core/theme/app_colors.dart';
import 'package:pokou/core/theme/app_theme.dart';
import 'package:pokou/features/home/presentation/certified_identity_screens.dart';
import 'package:pokou/features/home/presentation/certified_screen.dart';
import 'package:pokou/features/home/presentation/certified_status_screens.dart';
import 'package:pokou/l10n/app_localizations.dart';

final _out = Platform.environment['POKOU_PREVIEW'];

/// Échelle des rendus (POKOU_PREVIEW_SCALE=2 pour le site) ; 1 par défaut.
final _scale =
    double.tryParse(Platform.environment['POKOU_PREVIEW_SCALE'] ?? '') ?? 1;
final _key = GlobalKey();

Future<void> _loadFonts() async {
  Future<void> family(String name, List<String> files) async {
    final loader = FontLoader(name);
    for (final f in files) {
      loader.addFont(
        File(f).readAsBytes().then((b) => ByteData.view(b.buffer)),
      );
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
  final flutterRoot = Platform.environment['FLUTTER_ROOT'];
  final icons = File(
    '$flutterRoot/bin/cache/artifacts/material_fonts/MaterialIcons-Regular.otf',
  );
  if (icons.existsSync()) {
    await family('MaterialIcons', [icons.path]);
  }
}

/// Les débordements (« RenderFlex overflowed ») relevés pendant un rendu.
final _problems = <String>[];

Future<void> _shot(
  WidgetTester tester,
  String name,
  Widget Function() build, {
  Brightness brightness = Brightness.light,
  Locale locale = const Locale('fr'),
  List<Override> overrides = const [],
  Future<void> Function()? after,
}) async {
  tester.view.physicalSize = const Size(1170, 2532);
  tester.view.devicePixelRatio = 3;
  tester.view.padding = const FakeViewPadding(top: 141, bottom: 102);
  tester.view.viewPadding = const FakeViewPadding(top: 141, bottom: 102);
  // La palette se pose AVANT de construire l'écran : ses couleurs sont
  // lues à la construction.
  AppColors.applyBrightness(brightness);
  final screen = build();
  await tester.pumpWidget(
    RepaintBoundary(
      key: _key,
      child: ProviderScope(
        overrides: overrides,
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          locale: locale,
          localizationsDelegates: L.localizationsDelegates,
          supportedLocales: L.supportedLocales,
          theme: brightness == Brightness.dark ? AppTheme.dark : AppTheme.light,
          home: screen,
        ),
      ),
    ),
  );
  for (var i = 0; i < 8; i++) {
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 60)),
    );
    await tester.pump(const Duration(milliseconds: 300));
  }
  if (after != null) {
    await after();
    // Deux images : la première lance les animations, la seconde les finit.
    await tester.pump(const Duration(milliseconds: 50));
    await tester.pump(const Duration(milliseconds: 600));
  }
  final boundary =
      _key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
  final bytes = await tester.runAsync(() async {
    final image = await boundary.toImage(pixelRatio: _scale);
    final data = await image.toByteData(format: ui.ImageByteFormat.png);
    return data!.buffer.asUint8List();
  });
  File('$_out/$name.png').writeAsBytesSync(bytes!);
  print('PREVIEW $name');
  // Un débordement ne fait pas échouer l'outil : il est relevé, et listé
  // à la fin.
  final problem = tester.takeException();
  if (problem != null) {
    _problems.add('$name: ${problem.toString().split('\n').first}');
  }
  await tester.pumpWidget(const SizedBox());
  await tester.pump(const Duration(seconds: 1));
}
// ── Données factices ─────────────────────────────────────────────────────

final _now = DateTime.now().toUtc();

Map<String, dynamic> _status(
  String status, {
  Map<String, dynamic> extra = const {},
}) => {
  'status': status,
  'plan': 'PARTICULIER_MONTHLY',
  'trial_available': false,
  'trial_ends_at': _now.add(const Duration(days: 3)).toIso8601String(),
  'current_period_end': _now.add(const Duration(days: 20)).toIso8601String(),
  'paused_since': _now.subtract(const Duration(days: 20)).toIso8601String(),
  'grace_days': 7,
  'verified_name': 'Afi Koffi',
  'profile_name': 'Afi',
  'badge_display': 'NAME',
  'invoice_available': true,
  'identity': {
    'status': 'APPROVED',
    'review_hours': 48,
    'document_type': 'CNI',
    'reviewed_at': '2026-10-27T09:00:00Z',
  },
  ...extra,
};

void main() {
  if (_out == null) return;
  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    await _loadFonts();
  });

  testWidgets('certifié', (tester) async {
    await _shot(
      tester,
      'cert_trial_ending',
      () => CertifiedTrialEndingScreen(
        status: _status('TRIAL'),
        onChanged: () {},
      ),
    );
    await _shot(
      tester,
      'cert_stopped',
      () => CertifiedStoppedScreen(status: _status('PAUSED'), onChanged: () {}),
    );
    await _shot(
      tester,
      'cert_pause',
      () => CertifiedPauseScreen(status: _status('ACTIVE')),
    );
    await _shot(
      tester,
      'cert_held',
      () => CertifiedHeldScreen(
        status: _status('ON_HOLD', extra: {'held_at': _now.toIso8601String()}),
        onChanged: () {},
      ),
    );
    await _shot(
      tester,
      'cert_display',
      () => CertifiedDisplayScreen(status: _status('ACTIVE')),
    );
    await _shot(
      tester,
      'cert_identity_pending',
      () => CertifiedIdentityStatusScreen(
        identity: {
          'status': 'PENDING',
          'document_type': 'CNI',
          'submitted_at': _now.toIso8601String(),
          'review_due_at': _now
              .add(const Duration(hours: 48))
              .toIso8601String(),
          'review_hours': 48,
        },
        onChanged: () {},
      ),
    );
    await _shot(
      tester,
      'cert_identity_form',
      () => const CertifiedIdentityScreen(),
    );
    for (final p in _problems) {
      print('PROBLEME $p');
    }
  });
}
