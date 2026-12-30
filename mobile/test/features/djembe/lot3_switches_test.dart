import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pokou/core/country/country_config.dart';
import 'package:pokou/features/djembe/data/djembe_repository.dart';
import 'package:pokou/features/grocery/data/grocery_repository.dart';
import 'package:pokou/features/home/presentation/plus_services.dart';
import 'package:pokou/features/officine/data/officine_models.dart';
import 'package:pokou/features/officine/presentation/officine_controller.dart';
import 'package:pokou/features/officine/presentation/officine_order_screen.dart';
import 'package:pokou/features/officine/presentation/officine_tablet_shell.dart';
import 'package:pokou/l10n/app_localizations.dart';

/// Chantier 28E : les interrupteurs du lot 3, côté appli.
/// Fermés : aucune tuile, aucun écran, aucune mention (règle des stores).
/// L'espace pharmacie sur tablette : seulement avec l'interrupteur ET une
/// fenêtre à deux colonnes.
void main() {
  Widget app(Widget child, List<Override> overrides) => ProviderScope(
    overrides: overrides,
    child: MaterialApp(
      locale: const Locale('fr'),
      localizationsDelegates: L.localizationsDelegates,
      supportedLocales: L.supportedLocales,
      home: Scaffold(body: child),
    ),
  );

  CountryConfig config(Set<String> modules) => CountryConfig(
    country: 'TG',
    modules: {'discussions', 'honam', ...modules},
  );

  List<Override> plus(Set<String> modules) => [
    currentCountryConfigProvider.overrideWithValue(config(modules)),
    djembeOrganizerProvider.overrideWith((ref) async => null),
    groceryStoreMeProvider.overrideWith((ref) async => null),
  ];

  testWidgets('Plus : rien tant que Djembé et Grocery sont fermés', (
    tester,
  ) async {
    await tester.pumpWidget(app(const PlusServices(), plus({})));
    await tester.pump();
    expect(find.byKey(const Key('plus-tile-djembe')), findsNothing);
    expect(find.byKey(const Key('plus-tile-grocery')), findsNothing);
    expect(find.text('Djembé'), findsNothing);
    expect(find.text('Grocery'), findsNothing);
  });

  testWidgets(
    'Plus : les tuiles des services ouverts, sans espace pro non ouvert',
    (tester) async {
      await tester.pumpWidget(app(const PlusServices(), plus({'djembe'})));
      await tester.pump();
      expect(find.byKey(const Key('plus-tile-djembe')), findsOneWidget);
      expect(find.byKey(const Key('plus-tile-grocery')), findsNothing);
      expect(find.textContaining('Espace organisateur'), findsNothing);

      await tester.pumpWidget(
        app(const PlusServices(), plus({'djembe', 'grocery'})),
      );
      await tester.pump();
      expect(find.byKey(const Key('plus-tile-grocery')), findsOneWidget);
    },
  );

  testWidgets(
    'Plus : l\'espace magasin pour un compte ouvert par un commercial',
    (tester) async {
      await tester.pumpWidget(
        app(const PlusServices(), [
          currentCountryConfigProvider.overrideWithValue(config({'grocery'})),
          groceryStoreMeProvider.overrideWith(
            (ref) async => {'name': 'Supermarché Démo'},
          ),
        ]),
      );
      await tester.pump();
      await tester.pump();
      expect(find.text('Espace magasin · Supermarché Démo'), findsOneWidget);
    },
  );

  // ── Espace pharmacie sur tablette ──

  Future<String> layoutFor(
    WidgetTester tester,
    Size size,
    Set<String> modules,
  ) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    String? decision;
    await tester.pumpWidget(
      app(
        Consumer(
          builder: (context, ref, _) {
            decision = officineUsesTabletLayout(context, ref)
                ? 'tablet'
                : 'phone';
            return const SizedBox();
          },
        ),
        [currentCountryConfigProvider.overrideWithValue(config(modules))],
      ),
    );
    return decision!;
  }

  testWidgets('tablette : fermée par défaut, et jamais sur un téléphone', (
    tester,
  ) async {
    expect(await layoutFor(tester, const Size(1280, 800), {}), 'phone');
    expect(
      await layoutFor(tester, const Size(400, 800), {'pharmacie_tablette'}),
      'phone',
    );
    expect(
      await layoutFor(tester, const Size(700, 1000), {'pharmacie_tablette'}),
      'tablet',
    );
    expect(
      await layoutFor(tester, const Size(1280, 800), {'pharmacie_tablette'}),
      'tablet',
    );
  });

  final me = OfficineMe.fromJson({
    'pharmacy': {
      'id': 1,
      'name': 'Pharmacie Démo',
      'address': 'Tokoin, Lomé',
      'phone': '+22822000000',
      'status': 'ACTIVE',
    },
    'staff': {'role': 'TITULAIRE'},
    'visible': true,
  });
  final order = OfficineOrder.fromJson({
    'id': 42,
    'status': 'SUBMITTED',
    'delivery_address': 'Bè-Kpota',
    'patient_name': 'Afi K.',
    'patient_note': 'À livrer avant 13 h, merci',
    'created_at': DateTime.now().toUtc().toIso8601String(),
  });

  testWidgets(
    'tablette : menu, commandes à gauche, la commande choisie à droite',
    (tester) async {
      // La police des tests (Ahem) dessine chaque lettre en carré : les
      // cartes de la liste débordent de quelques points, ce qu'une vraie
      // police ne fait pas. Seuls ces débordements-là sont tolérés ici.
      final previous = FlutterError.onError;
      FlutterError.onError = (details) {
        if (details.exceptionAsString().contains('RenderFlex overflowed')) {
          return;
        }
        previous?.call(details);
      };
      addTearDown(() => FlutterError.onError = previous);
      tester.view.physicalSize = const Size(1366, 1024);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            currentCountryConfigProvider.overrideWithValue(
              config({'pharmacie_tablette'}),
            ),
            officineQueueProvider.overrideWith((ref) async => [order]),
            officineOrdersByStatusProvider.overrideWith(
              (ref, status) async => const <OfficineOrder>[],
            ),
            officineOrderProvider.overrideWith(
              (ref, id) => Completer<OfficineOrder>().future,
            ),
          ],
          child: MaterialApp(
            locale: const Locale('fr'),
            localizationsDelegates: L.localizationsDelegates,
            supportedLocales: L.supportedLocales,
            home: OfficineTabletShell(me: me),
          ),
        ),
      );
      await tester.pump();
      await tester.pump();
      expect(find.byKey(const Key('pharma-tablet-sidebar')), findsOneWidget);
      expect(find.text('Coursiers'), findsOneWidget);
      expect(find.text('Pharmacie ouverte'), findsOneWidget);
      expect(find.byKey(const Key('pharma-tablet-list')), findsOneWidget);
      expect(find.text('Choisissez une commande'), findsOneWidget);
      expect(find.byType(OfficineOrderScreen), findsNothing);

      // Toucher une commande la montre à droite, sans quitter la liste.
      await tester.tap(find.text('Afi K.').first);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 400));
      expect(
        find.descendant(
          of: find.byKey(const Key('pharma-tablet-detail')),
          matching: find.byType(OfficineOrderScreen),
        ),
        findsOneWidget,
      );
      expect(find.byKey(const Key('pharma-tablet-list')), findsOneWidget);
    },
  );
}
