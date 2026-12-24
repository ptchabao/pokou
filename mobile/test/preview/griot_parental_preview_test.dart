import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pokou/features/griot/data/griot_models.dart';
import 'package:pokou/features/griot/data/griot_providers.dart';
import 'package:pokou/features/griot/presentation/griot_screen.dart';
import 'package:pokou/features/parental/application/age_gate.dart';
import 'package:pokou/features/parental/data/parental_models.dart';
import 'package:pokou/features/parental/presentation/age_reserved_screen.dart';
import 'package:pokou/features/parental/presentation/birth_date_screen.dart';
import 'package:pokou/features/parental/presentation/parent_link_screens.dart';
import 'package:pokou/features/parental/presentation/parental_settings_form.dart';
import 'package:pokou/features/parental/presentation/qr_view.dart';
import 'package:pokou/l10n/app_localizations.dart';

// Rendu des écrans Griot et contrôle parental :
// POKOU_PREVIEW=<dossier> flutter test test/preview/griot_parental_preview_test.dart
final _out = Platform.environment['POKOU_PREVIEW'];
final _key = GlobalKey();

Future<void> _shot(WidgetTester tester, Widget screen, String name) async {
  tester.view.physicalSize = const Size(1080, 2100);
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        ageGateProvider.overrideWithValue(const AgeGate(group: AgeGroup.teen)),
        griotCatalogProvider.overrideWith(
          (ref) async => GriotCatalog.fromJson({
            'series': [
              {'id': 1, 'title': 'Grandes figures', 'episodes_count': 1},
              {'id': 2, 'title': 'Nos langues', 'episodes_count': 1},
              {'id': 3, 'title': 'Contes', 'episodes_count': 1},
            ],
            'episodes': [
              {
                'id': 1, 'series_id': 1, 'series_title': 'Grandes figures',
                'number': 1, 'title': 'La reine Abla Pokou',
                'duration_seconds': 480,
              },
              {
                'id': 2, 'series_id': 2, 'series_title': 'Nos langues',
                'number': 1, 'title': 'Pourquoi nos noms ont un sens',
                'duration_seconds': 360,
              },
              {
                'id': 3, 'series_id': 3, 'series_title': 'Contes',
                'number': 3, 'title': 'Le lièvre et l’hyène',
                'duration_seconds': 300,
              },
            ],
          }),
        ),
      ],
      child: RepaintBoundary(
        key: _key,
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          locale: const Locale('fr'),
          localizationsDelegates: L.localizationsDelegates,
          supportedLocales: L.supportedLocales,
          home: screen,
        ),
      ),
    ),
  );
  await tester.pump(const Duration(milliseconds: 300));
  final boundary =
      _key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
  final bytes = await tester.runAsync(() async {
    final image = await boundary.toImage(pixelRatio: 1);
    return (await image.toByteData(
      format: ui.ImageByteFormat.png,
    ))!.buffer.asUint8List();
  });
  Directory(_out!).createSync(recursive: true);
  File('$_out/$name.png').writeAsBytesSync(bytes!);
}

void main() {
  testWidgets('Kory réservé aux 18 ans', (tester) async {
    if (_out == null) return;
    await _shot(
      tester,
      const AgeReservedScreen(module: AgeModule.kory),
      'age_reserved',
    );
  });

  testWidgets('Griot : les séries', (tester) async {
    if (_out == null) return;
    await _shot(tester, const GriotScreen(), 'griot');
  });

  testWidgets('Le parent confirme et crée son PIN', (tester) async {
    if (_out == null) return;
    await _shot(
      tester,
      const ParentConfirmScreen(
        code: 'ABCD2345',
        preview: PairingPreview(childName: 'Elom K.', age: 14, ageGroup: 'teen'),
      ),
      'parent_confirm',
    );
  });

  testWidgets('Les réglages protégés par le PIN', (tester) async {
    if (_out == null) return;
    await _shot(
      tester,
      Scaffold(
        body: SafeArea(
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              ParentalSettingsForm(
                value: const ParentalSettings(),
                onChanged: (_) {},
                isChild: false,
              ),
            ],
          ),
        ),
      ),
      'parent_settings',
    );
  });

  testWidgets('Inscription : date de naissance et mineur', (tester) async {
    if (_out == null) return;
    await _shot(
      tester,
      Scaffold(
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                BirthDateField(value: DateTime(2012, 3, 12), onChanged: (_) {}),
                const SizedBox(height: 14),
                const MinorNotice(age: 14),
                const SizedBox(height: 20),
                const PairingQr(data: 'pokou-parent:ABCD2345', size: 200),
              ],
            ),
          ),
        ),
      ),
      'birth_and_qr',
    );
  });
}
