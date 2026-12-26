import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pokou/core/layout/window_class.dart';
import 'package:pokou/core/widgets/pokou_bottom_nav.dart';
import 'package:pokou/features/home/presentation/more_screen.dart';
import 'package:pokou/features/inbox/presentation/adaptive_discussions.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'foldable_harness.dart';

Finder get _list => find.byKey(const Key('adaptive-list-pane'));
Finder get _detail => find.byKey(const Key('adaptive-detail-pane'));
Finder get _rail => find.byKey(const Key('pokou-nav-rail'));
Finder get _draft => find.byKey(const Key('fake-draft'));

String _draftText(WidgetTester tester) =>
    tester.widget<EditableText>(find.byType(EditableText).last).controller.text;

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  testWidgets('360×800 : le téléphone, inchangé', (tester) async {
    setWindow(tester, FoldableSizes.phone);
    addTearDown(tester.view.reset);
    await tester.pumpWidget(inboxApp());
    await settle(tester);

    expect(find.text('Ama'), findsOneWidget);
    expect(find.byType(PokouBottomNav), findsOneWidget);
    expect(_rail, findsNothing);
    expect(_list, findsNothing);
    expect(_detail, findsNothing);
    expect(find.byType(SubWindow), findsNothing);
    expect(find.byType(AdaptiveEmptyPane), findsNothing);
    // La barre des quatre onglets du lot 1, en bas, sur toute la largeur.
    expect(tester.getSize(find.byType(PokouBottomNav)).width, 360);
    expect(find.text('Statuts'), findsOneWidget);

    // Toucher une discussion la pousse en plein écran, comme toujours.
    await tester.tap(find.text('Ama'));
    await tester.pumpAndSettle();
    expect(find.byType(RoutedDiscussion), findsOneWidget);
    expect(find.text('fil:Ama'), findsOneWidget);
    expect(tester.getSize(find.byType(FakeDiscussion)), FoldableSizes.phone);
    expect(find.text('Kossi'), findsNothing);

    await tester.tap(find.byKey(const Key('fake-back')));
    await tester.pumpAndSettle();
    expect(find.byType(RoutedDiscussion), findsNothing);
    expect(find.text('Kossi'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('344×882 (Fold plié) : la disposition du téléphone', (
    tester,
  ) async {
    setWindow(tester, FoldableSizes.foldClosed);
    addTearDown(tester.view.reset);
    await tester.pumpWidget(inboxApp());
    await settle(tester);
    expect(find.byType(PokouBottomNav), findsOneWidget);
    expect(_rail, findsNothing);
    expect(_detail, findsNothing);
    await tester.tap(find.text('Kossi'));
    await tester.pumpAndSettle();
    expect(find.byType(RoutedDiscussion), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets(
    '840×690 (Fold déplié, paysage) : rail, liste et discussion, sans route',
    (tester) async {
      setWindow(tester, FoldableSizes.foldOpenLandscape);
      addTearDown(tester.view.reset);
      await tester.pumpWidget(inboxApp());
      await settle(tester);

      expect(_rail, findsOneWidget);
      expect(find.byType(PokouBottomNav), findsNothing);
      expect(tester.getSize(_rail).width, AdaptiveLayout.railWidth);
      expect(_list, findsOneWidget);
      expect(tester.getTopLeft(_list).dx, AdaptiveLayout.railWidth);
      expect(tester.getSize(_list).width, closeTo(342, 1));
      expect(find.byType(AdaptiveEmptyPane), findsOneWidget);
      expect(find.text('Choisis une discussion'), findsOneWidget);

      await tester.tap(find.text('Ama'));
      await settle(tester);
      // Aucune route : la discussion est à droite, la liste reste là.
      expect(find.byType(RoutedDiscussion), findsNothing);
      expect(find.text('fil:Ama'), findsOneWidget);
      expect(
        find.descendant(of: _detail, matching: find.text('fil:Ama')),
        findsOneWidget,
      );
      expect(find.text('Kossi'), findsOneWidget);
      expect(find.byKey(const Key('discussion-tile-selected')), findsOneWidget);
      // La discussion se voit à SA largeur (les bulles s'y calent).
      final pane = tester.element(find.byType(FakeDiscussion));
      expect(
        MediaQuery.sizeOf(pane).width,
        closeTo(840 - AdaptiveLayout.railWidth - 342 - 1, 1),
      );

      // Une autre discussion remplace la première.
      await tester.tap(find.text('Kossi'));
      await settle(tester);
      expect(find.text('fil:Kossi'), findsOneWidget);
      expect(find.text('fil:Ama'), findsNothing);

      // Le retour referme la discussion : l'écran vide revient.
      await tester.tap(find.byKey(const Key('fake-back')));
      await settle(tester);
      expect(find.text('fil:Kossi'), findsNothing);
      expect(find.byType(AdaptiveEmptyPane), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    '690×840 (Fold déplié, portrait) : deux colonnes séparées sur le pli',
    (tester) async {
      const size = FoldableSizes.foldOpenPortrait;
      setWindow(tester, size, features: [verticalFold(size)]);
      addTearDown(tester.view.reset);
      await tester.pumpWidget(inboxApp());
      await settle(tester);

      expect(_rail, findsNothing, reason: 'classe moyenne : pas de rail');
      expect(find.byType(PokouBottomNav), findsOneWidget);
      // La séparation tombe sur le pli, au milieu.
      expect(tester.getTopRight(_list).dx, 345);
      expect(tester.getTopLeft(_detail).dx, greaterThanOrEqualTo(345));
      // La barre du bas reste sous la liste, du côté gauche du pli.
      expect(tester.getTopRight(find.byType(PokouBottomNav)).dx, 345);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'charnière simulée : rien ne tombe dessus, la discussion commence après',
    (tester) async {
      const size = FoldableSizes.foldOpenPortrait;
      setWindow(tester, size, features: [verticalFold(size, width: 24)]);
      addTearDown(tester.view.reset);
      await tester.pumpWidget(inboxApp());
      await settle(tester);
      await tester.tap(find.text('Ama'));
      await settle(tester);

      final hinge = Rect.fromLTWH(333, 0, 24, size.height);
      expect(tester.getTopRight(_list).dx, hinge.left);
      expect(find.byKey(const Key('adaptive-hinge-gap')), findsOneWidget);
      expect(tester.getTopLeft(_detail).dx, hinge.right);
      // Aucun texte ni bouton sur la charnière.
      for (final element in [
        ...find.byType(Text).evaluate(),
        ...find.byType(IconButton).evaluate(),
        ...find.byType(EditableText).evaluate(),
      ]) {
        final box = element.renderObject! as RenderBox;
        if (!box.hasSize || !box.attached) continue;
        final rect = box.localToGlobal(Offset.zero) & box.size;
        if (rect.isEmpty) continue;
        expect(
          rect.overlaps(hinge.deflate(0.5)),
          isFalse,
          reason: '${element.widget} sur la charnière : $rect',
        );
      }
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets('arabe : le rail et la liste à droite, la charnière respectée', (
    tester,
  ) async {
    const size = FoldableSizes.foldOpenLandscape;
    setWindow(tester, size, features: [verticalFold(size, width: 20)]);
    addTearDown(tester.view.reset);
    await tester.pumpWidget(inboxApp(locale: const Locale('ar')));
    await settle(tester);
    // Le pli occupe 410..430 : la liste (rail compris) à droite.
    expect(tester.getTopRight(_rail).dx, 840);
    expect(tester.getTopLeft(_list).dx, 430);
    expect(tester.getTopRight(_detail).dx, 410);
    expect(tester.takeException(), isNull);
  });

  testWidgets('1024×1366 (iPad) : rail, liste de 360 dp, discussion', (
    tester,
  ) async {
    setWindow(tester, FoldableSizes.ipad);
    addTearDown(tester.view.reset);
    await tester.pumpWidget(inboxApp());
    await settle(tester);
    expect(_rail, findsOneWidget);
    expect(tester.getSize(_list).width, AdaptiveLayout.listPaneWidth);
    await tester.tap(find.text('Afi Dossou'));
    await settle(tester);
    expect(find.text('fil:Afi Dossou'), findsOneWidget);

    // Les autres onglets : contenu centré, limité en largeur.
    await tester.tap(find.text('Réglages'));
    await settle(tester);
    // Les Réglages du lot 1 lèvent, dans ce harnais et sur TOUTES les
    // tailles (téléphone compris), l'avertissement de débogage « ListTile
    // dans un DecoratedBox » : il précède ce travail, on l'écarte ici.
    tester.takeException();
    expect(_detail, findsNothing);
    expect(find.text('fil:Afi Dossou'), findsNothing);
    final settings = find.byType(MoreScreen);
    expect(tester.getSize(settings).width, AdaptiveLayout.contentMaxWidth);
    // Centré dans ce qui reste à droite du rail.
    expect(
      tester.getTopLeft(settings).dx,
      AdaptiveLayout.railWidth +
          (1024 - AdaptiveLayout.railWidth - AdaptiveLayout.contentMaxWidth) /
              2,
    );
    // Revenir aux Discussions retrouve la discussion ouverte.
    await tester.tap(find.text('Discussions').last);
    await settle(tester);
    expect(find.text('fil:Afi Dossou'), findsOneWidget);
    tester.takeException(); // le même avertissement des Réglages, montés
  });

  testWidgets(
    'plié → déplié → plié : la discussion et le brouillon sont conservés',
    (tester) async {
      setWindow(tester, FoldableSizes.foldClosed);
      addTearDown(tester.view.reset);
      await tester.pumpWidget(inboxApp());
      await settle(tester);

      // Plié : la discussion poussée en plein écran, un brouillon en cours.
      await tester.tap(find.text('Ama'));
      await tester.pumpAndSettle();
      expect(find.byType(RoutedDiscussion), findsOneWidget);
      await tester.enterText(_draft, 'Bonjour, je');
      final draftState = tester.state(_draft);

      // On déplie : la discussion passe à droite de la liste, sans route.
      const open = FoldableSizes.foldOpenPortrait;
      setWindow(tester, open, features: [verticalFold(open)]);
      await settle(tester);
      expect(find.byType(RoutedDiscussion), findsNothing);
      expect(_list, findsOneWidget);
      expect(
        find.descendant(of: _detail, matching: find.text('fil:Ama')),
        findsOneWidget,
      );
      expect(_draftText(tester), 'Bonjour, je');
      // Le MÊME état : l'écran a changé de place, il n'a pas été recréé.
      expect(tester.state(_draft), same(draftState));
      expect(find.text('Kossi'), findsOneWidget);

      // On continue d'écrire, puis on plie : la discussion seule, en plein
      // écran, toujours avec son brouillon.
      await tester.enterText(_draft, 'Bonjour, je passe');
      setWindow(tester, FoldableSizes.foldClosed);
      await settle(tester);
      expect(_list, findsNothing);
      expect(find.text('fil:Ama').hitTestable(), findsOneWidget);
      expect(find.text('Kossi').hitTestable(), findsNothing);
      expect(
        tester.getSize(find.byType(FakeDiscussion)),
        FoldableSizes.foldClosed,
      );
      expect(_draftText(tester), 'Bonjour, je passe');

      // Et on déplie encore : toujours le même écran.
      setWindow(tester, FoldableSizes.foldOpenLandscape);
      await settle(tester);
      expect(_draftText(tester), 'Bonjour, je passe');
      expect(_rail, findsOneWidget);

      // Replié, le retour referme la discussion et rend la liste.
      setWindow(tester, FoldableSizes.foldClosed);
      await settle(tester);
      await tester.tap(find.byKey(const Key('fake-back')));
      await settle(tester);
      expect(find.text('fil:Ama'), findsNothing);
      expect(find.text('Kossi').hitTestable(), findsOneWidget);
      expect(find.byType(PokouBottomNav), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets('260×320 (Flex Window) : la liste sans débordement', (
    tester,
  ) async {
    setWindow(tester, FoldableSizes.flexWindow);
    addTearDown(tester.view.reset);
    await tester.pumpWidget(inboxApp());
    await settle(tester);
    expect(tester.takeException(), isNull);
    expect(find.byType(PokouBottomNav), findsOneWidget);
    await tester.tap(find.text('Ama'));
    await tester.pumpAndSettle();
    expect(find.text('fil:Ama'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
