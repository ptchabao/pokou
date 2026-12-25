import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pokou/core/devices/linking/desktop_linking_service.dart';
import 'package:pokou/core/devices/linking/fake_desktop_linking_service.dart';
import 'package:pokou/core/devices/linking/linking_providers.dart';
import 'package:pokou/core/devices/linking/unavailable_linking.dart';
import 'package:pokou/core/platform/desktop_platform.dart';
import 'package:pokou/core/theme/app_theme.dart';
import 'package:pokou/desktop/desktop_app.dart';
import 'package:pokou/desktop/desktop_session.dart';
import 'package:pokou/l10n/app_localizations.dart';

/// La coquille ordinateur, en démo ou sur l'écran du QR, dans une fenêtre
/// de la taille donnée.
Future<ProviderContainer> pumpDesktop(
  WidgetTester tester, {
  required Size size,
  DesktopSessionMode mode = DesktopSessionMode.demo,
  DesktopLinkingService? linking,
}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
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
      child: MaterialApp(
        theme: AppTheme.light,
        locale: const Locale('fr'),
        localizationsDelegates: L.localizationsDelegates,
        supportedLocales: L.supportedLocales,
        home: const DesktopRoot(),
      ),
    ),
  );
  await tester.pump(const Duration(milliseconds: 300));
  return container;
}

double _width(WidgetTester tester, String key) =>
    tester.getSize(find.byKey(Key(key))).width;

Future<void> _press(
  WidgetTester tester,
  LogicalKeyboardKey key, {
  bool control = false,
  bool shift = false,
}) async {
  if (control) await tester.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
  if (shift) await tester.sendKeyDownEvent(LogicalKeyboardKey.shiftLeft);
  await tester.sendKeyEvent(key);
  if (shift) await tester.sendKeyUpEvent(LogicalKeyboardKey.shiftLeft);
  if (control) await tester.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
  await tester.pump(const Duration(milliseconds: 100));
}

void main() {
  test('les tests tournent sur l’interface téléphone par défaut', () {
    // Garde-fou : si ceci devenait vrai, toute la suite existante
    // basculerait sur la coquille ordinateur.
    expect(isDesktopPlatform, isFalse);
    debugDefaultTargetPlatformOverride = TargetPlatform.macOS;
    expect(isDesktopPlatform, isTrue);
    debugDefaultTargetPlatformOverride = null;
  });

  group('coquille en trois colonnes', () {
    testWidgets('1440×900 : barre latérale dépliée, liste, discussion', (
      tester,
    ) async {
      await pumpDesktop(tester, size: const Size(1440, 900));

      expect(find.byKey(const Key('desktop-demo-banner')), findsOneWidget);
      expect(_width(tester, 'desktop-column-sidebar'), 260);
      expect(_width(tester, 'desktop-column-list'), 420);
      expect(
        _width(tester, 'desktop-column-conversation'),
        greaterThanOrEqualTo(700),
      );
      for (final label in [
        'Statuts',
        'Communautés',
        'Appels',
        'Médias',
        'Baba',
        'Favoris',
        'Parents des Flamboyants',
      ]) {
        expect(find.text(label), findsWidgets, reason: label);
      }
      // Kory, Honam, Assimé : pas au lot ordinateur.
      expect(find.text('Kory'), findsNothing);
      expect(find.text('Honam'), findsNothing);
      expect(find.text('Demander à Baba ou rechercher'), findsOneWidget);
      expect(find.byKey(const Key('desktop-empty-pane')), findsOneWidget);
      expect(find.text('Awa Traoré'), findsOneWidget);
      expect(find.text('Appel vocal manqué'), findsOneWidget);
    });

    testWidgets('1024×700 : barre réduite aux icônes, discussion ≥ 400', (
      tester,
    ) async {
      await pumpDesktop(tester, size: const Size(1024, 700));

      expect(_width(tester, 'desktop-column-sidebar'), 68);
      expect(_width(tester, 'desktop-column-list'), greaterThanOrEqualTo(320));
      expect(
        _width(tester, 'desktop-column-conversation'),
        greaterThanOrEqualTo(400),
      );
      expect(tester.takeException(), isNull);
    });

    testWidgets('choisir une discussion l’affiche à droite, sans route', (
      tester,
    ) async {
      await pumpDesktop(tester, size: const Size(1440, 900));
      final navigator = tester.state<NavigatorState>(find.byType(Navigator));
      expect(navigator.canPop(), isFalse);

      await tester.tap(find.text('Awa Traoré'));
      await tester.pump(const Duration(milliseconds: 300));

      expect(
        find.byKey(const Key('desktop-demo-conversation')),
        findsOneWidget,
      );
      expect(find.byKey(const Key('desktop-empty-pane')), findsNothing);
      // Séparateurs de jour, cartes d'appel, bulles.
      expect(find.textContaining('AUJOURD'), findsOneWidget);
      expect(
        find.text('On se voit samedi au marché de Cocody ?'),
        findsOneWidget,
      );
      expect(find.textContaining('Appel'), findsWidgets);
      // Toujours une seule page : la discussion est DANS la colonne.
      expect(navigator.canPop(), isFalse);
    });

    testWidgets('Entrée envoie, Maj+Entrée va à la ligne', (tester) async {
      await pumpDesktop(tester, size: const Size(1440, 900));
      await tester.tap(find.text('Fatou Cissé'));
      await tester.pump(const Duration(milliseconds: 300));

      final composer = find.byKey(const Key('desktop-composer'));
      await tester.tap(composer);
      await tester.enterText(composer, 'Bonjour');
      await _press(tester, LogicalKeyboardKey.enter, shift: true);
      final field = tester.widget<TextField>(composer);
      expect(field.controller!.text, 'Bonjour\n');

      await tester.enterText(composer, 'Bonjour Fatou');
      await _press(tester, LogicalKeyboardKey.enter);
      expect(field.controller!.text, isEmpty);
      expect(find.text('Bonjour Fatou'), findsWidgets);
      // Les coches passent à « lu ».
      await tester.pump(const Duration(seconds: 2));
    });

    testWidgets('Ctrl+F, Ctrl+N et Échap', (tester) async {
      await pumpDesktop(tester, size: const Size(1440, 900));

      await _press(tester, LogicalKeyboardKey.keyF, control: true);
      await tester.pump();
      final search = find.byKey(const Key('desktop-search'));
      expect(tester.widget<TextField>(search).focusNode!.hasFocus, isTrue);
      await tester.enterText(search, 'Yao');
      await tester.pump();
      expect(find.text('Yao Kouassi'), findsOneWidget);
      expect(find.text('Awa Traoré'), findsNothing);
      expect(find.byKey(const Key('desktop-ask-baba')), findsOneWidget);

      await _press(tester, LogicalKeyboardKey.escape);
      expect(tester.widget<TextField>(search).controller!.text, isEmpty);
      expect(find.text('Awa Traoré'), findsOneWidget);

      await _press(tester, LogicalKeyboardKey.keyN, control: true);
      await tester.pump(const Duration(milliseconds: 300));
      expect(find.byKey(const Key('desktop-new-chat-dialog')), findsOneWidget);
      await _press(tester, LogicalKeyboardKey.escape);
      await tester.pump(const Duration(milliseconds: 300));
      expect(find.byKey(const Key('desktop-new-chat-dialog')), findsNothing);

      // Échap ferme la discussion ouverte.
      await tester.tap(find.text('Awa Traoré'));
      await tester.pump(const Duration(milliseconds: 300));
      expect(
        find.byKey(const Key('desktop-demo-conversation')),
        findsOneWidget,
      );
      // Le focus est dans la barre de saisie : Échap remonte jusqu'à la
      // coquille, qui ferme la discussion.
      await _press(tester, LogicalKeyboardKey.escape);
      expect(find.byKey(const Key('desktop-demo-conversation')), findsNothing);
      expect(find.byKey(const Key('desktop-empty-pane')), findsOneWidget);
    });

    testWidgets('⌘F sur Mac', (tester) async {
      debugDefaultTargetPlatformOverride = TargetPlatform.macOS;
      addTearDown(() => debugDefaultTargetPlatformOverride = null);
      await pumpDesktop(tester, size: const Size(1440, 900));
      await tester.sendKeyDownEvent(LogicalKeyboardKey.metaLeft);
      await tester.sendKeyEvent(LogicalKeyboardKey.keyF);
      await tester.sendKeyUpEvent(LogicalKeyboardKey.metaLeft);
      await tester.pump();
      await tester.pump();
      final search = find.byKey(const Key('desktop-search'));
      expect(tester.widget<TextField>(search).focusNode!.hasFocus, isTrue);
      debugDefaultTargetPlatformOverride = null;
    });

    testWidgets('clic droit : menu de la discussion, épingler', (tester) async {
      await pumpDesktop(tester, size: const Size(1440, 900));
      final row = find.text('Aminata Diallo');
      final gesture = await tester.startGesture(
        tester.getCenter(row),
        kind: PointerDeviceKind.mouse,
        buttons: kSecondaryMouseButton,
      );
      await gesture.up();
      await tester.pump(const Duration(milliseconds: 300));
      await tester.pump(const Duration(milliseconds: 300));
      expect(find.text('Épingler'), findsOneWidget);
      expect(find.text('Réactiver les notifications'), findsOneWidget);
      await tester.tap(find.text('Épingler'));
      await tester.pumpAndSettle(
        const Duration(milliseconds: 100),
        EnginePhase.sendSemanticsUpdate,
        const Duration(seconds: 5),
      );
      expect(find.text('Épingler'), findsNothing);
      // La ligne porte désormais l'épingle (Aminata est déjà épinglée en
      // plus de Famille Koffi et Awa).
      expect(find.byIcon(Icons.push_pin), findsNWidgets(3));
    });

    testWidgets('sections : statuts, appels, communauté de la barre', (
      tester,
    ) async {
      await pumpDesktop(tester, size: const Size(1440, 900));
      await tester.tap(find.byKey(const Key('desktop-nav-statuses')));
      await tester.pump(const Duration(milliseconds: 300));
      expect(find.byKey(const Key('desktop-demo-statuses')), findsOneWidget);
      expect(find.text('Mon statut'), findsOneWidget);

      await tester.tap(find.byKey(const Key('desktop-nav-calls')));
      await tester.pump(const Duration(milliseconds: 300));
      expect(find.byKey(const Key('desktop-demo-calls')), findsOneWidget);

      await tester.tap(find.byKey(const Key('desktop-community-1')));
      await tester.pump(const Duration(milliseconds: 300));
      expect(
        find.byKey(const Key('desktop-demo-community-detail')),
        findsOneWidget,
      );
    });
  });

  group('écran de connexion par QR', () {
    testWidgets('QR, étapes, « Rester connecté », puis association', (
      tester,
    ) async {
      final service = FakeDesktopLinkingService(
        stepDelay: const Duration(milliseconds: 300),
      );
      final container = await pumpDesktop(
        tester,
        size: const Size(1440, 900),
        mode: DesktopSessionMode.unlinked,
        linking: service,
      );
      await tester.pump(const Duration(milliseconds: 100));

      expect(find.byKey(const Key('desktop-link-qr')), findsOneWidget);
      expect(find.text('Ouvre Pokou sur ton téléphone'), findsOneWidget);
      expect(
        find.text('Va dans Réglages > Appareils connectés'),
        findsOneWidget,
      );
      expect(find.text('Touche « Connecter un appareil »'), findsOneWidget);
      expect(find.text('Scanne ce code avec ton téléphone'), findsOneWidget);
      expect(find.text('Rester connecté'), findsOneWidget);
      expect(find.text('Besoin d\'aide pour te connecter ?'), findsOneWidget);
      expect(find.textContaining('Nouveau code dans'), findsOneWidget);
      // Aucune connexion par numéro sur l'ordinateur.
      expect(find.byType(TextField), findsNothing);

      // Le QR (format pokou://link?v=1) se renouvelle.
      final first = service.current as LinkShowingCode;
      expect(parseLinkQr(first.qrPayload), isNotNull);
      expect(first.rotation, 1);
      await tester.pump(const Duration(seconds: 26));
      final second = service.current as LinkShowingCode;
      expect(second.qrPayload, isNot(first.qrPayload));
      expect(second.rotation, 2);

      await tester.tap(find.byKey(const Key('desktop-stay-connected')));
      await tester.pump();
      expect(container.read(desktopStayConnectedProvider), isFalse);

      unawaited(service.simulateScan());
      await tester.pump(const Duration(milliseconds: 50));
      expect(find.text('Code scanné'), findsOneWidget);
      await tester.pump(const Duration(milliseconds: 300));
      expect(find.text('Connexion de cet ordinateur…'), findsOneWidget);
      await tester.pump(const Duration(milliseconds: 300));
      expect(
        find.textContaining('Récupération de tes messages'),
        findsOneWidget,
      );
      for (var i = 0; i < 6; i++) {
        await tester.pump(const Duration(milliseconds: 100));
      }
      await tester.pump(const Duration(milliseconds: 300));
      // Session factice → la démo.
      expect(service.current, isA<LinkReady>());
      expect(find.byKey(const Key('desktop-demo-banner')), findsOneWidget);
    });

    testWidgets('le QR expire après plusieurs renouvellements', (tester) async {
      final service = FakeDesktopLinkingService(
        qrLifetime: const Duration(seconds: 20),
        maxRotations: 2,
      );
      await pumpDesktop(
        tester,
        size: const Size(1024, 700),
        mode: DesktopSessionMode.unlinked,
        linking: service,
      );
      await tester.pump(const Duration(seconds: 41));
      expect(find.byKey(const Key('desktop-link-expired')), findsOneWidget);
      expect(find.text('Clique pour recharger le code'), findsOneWidget);
      await tester.tap(find.byIcon(Icons.refresh));
      await tester.pump(const Duration(milliseconds: 100));
      expect(find.byKey(const Key('desktop-link-qr')), findsOneWidget);
      // Un service injecté n'est pas libéré par le provider : ses
      // minuteries s'arrêtent ici.
      service.dispose();
    });

    testWidgets('sans protocole : « Bientôt disponible », aucun QR', (
      tester,
    ) async {
      await pumpDesktop(
        tester,
        size: const Size(1440, 900),
        mode: DesktopSessionMode.unlinked,
        linking: UnavailableDesktopLinkingService(),
      );
      await tester.pump(const Duration(milliseconds: 100));
      expect(find.byKey(const Key('desktop-link-unavailable')), findsOneWidget);
      expect(find.byKey(const Key('desktop-link-qr')), findsNothing);
      expect(find.byKey(const Key('desktop-link-simulate')), findsNothing);
      expect(find.byType(TextField), findsNothing);
    });

    testWidgets(
      'déconnecté depuis le téléphone : retour au QR, avec la raison',
      (tester) async {
        final service = FakeDesktopLinkingService();
        final container = await pumpDesktop(
          tester,
          size: const Size(1440, 900),
          linking: service,
        );
        expect(find.byKey(const Key('desktop-demo-banner')), findsOneWidget);
        // Ce qu'émettrait la vraie implémentation sur un 401 « révoqué ».
        service.simulateRevokedFromPhone();
        for (var i = 0; i < 5; i++) {
          await tester.pump(const Duration(milliseconds: 100));
        }
        expect(
          find.text('Cet ordinateur a été déconnecté depuis ton téléphone.'),
          findsOneWidget,
        );
        expect(
          container.read(desktopSessionProvider),
          DesktopSessionMode.unlinked,
        );
        expect(find.byKey(const Key('desktop-link-qr')), findsOneWidget);
        service.dispose();
      },
    );
  });
}
