import 'dart:ui' show DisplayFeature, DisplayFeatureState, DisplayFeatureType;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pokou/core/layout/wide_page_frame.dart';
import 'package:pokou/core/layout/window_class.dart';
import 'package:pokou/core/theme/app_theme.dart';
import 'package:pokou/features/griot/data/griot_models.dart';
import 'package:pokou/features/griot/presentation/griot_player_screen.dart';
import 'package:pokou/l10n/app_localizations.dart';

import '../../features/inbox/foldable_harness.dart';

WindowLayout _layout(Size size, [List<DisplayFeature> features = const []]) =>
    WindowLayout(size: size, displayFeatures: features);

void main() {
  group('classes de taille (Material 3)', () {
    test('seuils 600 et 840 dp', () {
      expect(WindowClass.ofWidth(599.9), WindowClass.compact);
      expect(WindowClass.ofWidth(600), WindowClass.medium);
      expect(WindowClass.ofWidth(839.9), WindowClass.medium);
      expect(WindowClass.ofWidth(840), WindowClass.expanded);
    });

    test('les appareils visés', () {
      expect(_layout(FoldableSizes.phone).windowClass, WindowClass.compact);
      expect(
        _layout(FoldableSizes.foldClosed).windowClass,
        WindowClass.compact,
      );
      expect(
        _layout(FoldableSizes.foldOpenPortrait).windowClass,
        WindowClass.medium,
      );
      expect(
        _layout(FoldableSizes.foldOpenLandscape).windowClass,
        WindowClass.expanded,
      );
      expect(_layout(FoldableSizes.ipad).windowClass, WindowClass.expanded);
      expect(_layout(FoldableSizes.flexWindow).isCoverScreen, isTrue);
      expect(_layout(FoldableSizes.phone).isCoverScreen, isFalse);
      expect(_layout(FoldableSizes.foldOpenLandscape).usesRail, isTrue);
      expect(_layout(FoldableSizes.foldOpenPortrait).usesRail, isFalse);
    });
  });

  group('plis et charnières', () {
    test('un pli vertical au milieu aligne la séparation', () {
      const size = FoldableSizes.foldOpenPortrait;
      final layout = _layout(size, [verticalFold(size)]);
      expect(layout.verticalFold, isNotNull);
      expect(layout.horizontalFold, isNull);
      final geometry = layout.twoPane();
      expect(geometry.alignedOnFold, isTrue);
      expect(geometry.listWidth, 345);
      expect(geometry.gap, 0);
    });

    test('une charnière large : la liste s’arrête avant, le détail après', () {
      const size = FoldableSizes.foldOpenLandscape;
      final layout = _layout(size, [verticalFold(size, width: 20)]);
      final geometry = layout.twoPane(leading: AdaptiveLayout.railWidth);
      expect(geometry.listWidth, 410 - AdaptiveLayout.railWidth);
      expect(geometry.gap, 20);
      final rtl = layout.twoPane(
        leading: AdaptiveLayout.railWidth,
        direction: TextDirection.rtl,
      );
      expect(rtl.listWidth, 840 - 430 - AdaptiveLayout.railWidth);
    });

    test('sans pli : environ 360 dp, le détail jamais sous 320', () {
      expect(_layout(FoldableSizes.ipad).twoPane().listWidth, 360);
      final medium = _layout(const Size(600, 900)).twoPane();
      expect(medium.listWidth, AdaptiveLayout.listPaneMin);
      expect(600 - medium.listWidth, greaterThanOrEqualTo(320));
    });

    test('une encoche de caméra n’est pas un pli', () {
      final layout = _layout(FoldableSizes.foldOpenPortrait, [
        const DisplayFeature(
          bounds: Rect.fromLTWH(300, 0, 90, 30),
          type: DisplayFeatureType.cutout,
          state: DisplayFeatureState.unknown,
        ),
      ]);
      expect(layout.verticalFold, isNull);
      expect(layout.twoPane().alignedOnFold, isFalse);
    });

    test('mode « table » : pli horizontal à moitié ouvert seulement', () {
      const size = FoldableSizes.foldOpenLandscape;
      expect(_layout(size, [tabletopFold(size)]).isTabletop, isTrue);
      final flat = DisplayFeature(
        bounds: Rect.fromLTWH(0, 345, 840, 0),
        type: DisplayFeatureType.fold,
        state: DisplayFeatureState.postureFlat,
      );
      expect(_layout(size, [flat]).isTabletop, isFalse);
      expect(_layout(size, [flat]).horizontalFold, isNotNull);
    });
  });

  group('TabletopLayout', () {
    testWidgets('le haut au-dessus de la charnière, le bas en dessous', (
      tester,
    ) async {
      const size = FoldableSizes.foldOpenLandscape;
      setWindow(tester, size, features: [tabletopFold(size)]);
      addTearDown(tester.view.reset);
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: TabletopLayout(
              top: ColoredBox(color: Colors.black, child: Text('vidéo')),
              bottom: Center(child: Text('commandes')),
              child: Text('une colonne'),
            ),
          ),
        ),
      );
      expect(find.text('une colonne'), findsNothing);
      expect(
        tester.getBottomLeft(find.byKey(const Key('tabletop-top'))).dy,
        345,
      );
      expect(
        tester.getTopLeft(find.byKey(const Key('tabletop-bottom'))).dy,
        345,
      );
      expect(tester.getCenter(find.text('vidéo')).dy, lessThan(345));
      expect(tester.getCenter(find.text('commandes')).dy, greaterThan(345));
    });

    testWidgets('à plat : la mise en page habituelle', (tester) async {
      setWindow(tester, FoldableSizes.foldOpenLandscape);
      addTearDown(tester.view.reset);
      await tester.pumpWidget(
        const MaterialApp(
          home: TabletopLayout(
            top: Text('vidéo'),
            bottom: Text('commandes'),
            child: Text('une colonne'),
          ),
        ),
      );
      expect(find.text('une colonne'), findsOneWidget);
      expect(find.text('vidéo'), findsNothing);
    });

    testWidgets('lecteur Griot : vidéo en haut, commandes en bas', (
      tester,
    ) async {
      const size = FoldableSizes.foldOpenLandscape;
      setWindow(tester, size, features: [tabletopFold(size)]);
      addTearDown(tester.view.reset);
      await tester.pumpWidget(
        ProviderScope(
          child: MaterialApp(
            locale: const Locale('fr'),
            localizationsDelegates: L.localizationsDelegates,
            supportedLocales: L.supportedLocales,
            theme: AppTheme.light,
            home: GriotPlayerScreen(
              episode: GriotEpisode.fromJson({
                'id': 1,
                'series_id': 1,
                'series_title': 'Grandes figures',
                'number': 1,
                'title': 'La reine Abla Pokou',
                'youtube_url': 'https://youtu.be/Xv4O_RhYu1k',
              }),
            ),
          ),
        ),
      );
      await tester.pump();
      final controls = find.byKey(const Key('griot-tabletop-controls'));
      expect(controls, findsOneWidget);
      expect(tester.getTopLeft(controls).dy, greaterThanOrEqualTo(345));
      expect(
        tester.getBottomLeft(find.byKey(const Key('griot-open-youtube'))).dy,
        lessThanOrEqualTo(345),
      );
      expect(tester.takeException(), isNull);
    });
  });

  group('cadre des pages poussées', () {
    Future<void> push(WidgetTester tester, Size size, Widget page) async {
      setWindow(tester, size);
      addTearDown(tester.view.reset);
      await tester.pumpWidget(const SizedBox());
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: Builder(
            builder: (context) => TextButton(
              onPressed: () => Navigator.of(
                context,
              ).push(MaterialPageRoute<void>(builder: (_) => page)),
              child: const Text('ouvrir'),
            ),
          ),
        ),
      );
      await tester.tap(find.text('ouvrir'));
      await tester.pumpAndSettle();
    }

    const page = Scaffold(body: SizedBox.expand(key: Key('page')));

    testWidgets('téléphone et Fold portrait : aucune différence', (
      tester,
    ) async {
      for (final size in [
        FoldableSizes.phone,
        FoldableSizes.foldOpenPortrait,
      ]) {
        await push(tester, size, page);
        expect(tester.getSize(find.byKey(const Key('page'))).width, size.width);
      }
    });

    testWidgets('iPad : une page à une colonne, centrée, 720 dp', (
      tester,
    ) async {
      await push(tester, FoldableSizes.ipad, page);
      final box = find.byKey(const Key('page'));
      expect(tester.getSize(box).width, AdaptiveLayout.contentMaxWidth);
      expect(tester.getTopLeft(box).dx, (1024 - 720) / 2);
      final inner = tester.element(box);
      expect(MediaQuery.sizeOf(inner).width, AdaptiveLayout.contentMaxWidth);
    });

    testWidgets('un écran plein cadre (appel, statut) retire le cadre', (
      tester,
    ) async {
      await push(tester, FoldableSizes.ipad, const FullBleedPage(child: page));
      await tester.pump();
      final box = find.byKey(const Key('page'));
      expect(tester.getSize(box).width, 1024);
    });
  });
}
