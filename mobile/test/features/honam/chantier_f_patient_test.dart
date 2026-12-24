import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pokou/features/honam/data/honam_models.dart';
import 'package:pokou/features/honam/data/honam_repository.dart';
import 'package:pokou/features/honam/presentation/honam_controller.dart';
import 'package:pokou/features/honam/presentation/honam_emergency_screen.dart';
import 'package:pokou/features/honam/presentation/honam_pay_screen.dart';
import 'package:pokou/features/honam/presentation/honam_search_screen.dart';

import '../../helpers/localized_harness.dart';

Pharmacy _pharmacy(int id, String name, double km, {bool duty = false}) =>
    Pharmacy(
      id: id,
      name: name,
      address: 'Bè',
      phone: '+22890000000',
      isOnDuty: duty,
      distanceKm: km,
    );

class _Repository implements HonamRepository {
  final queries = <(String?, bool)>[];
  String? emergencyCountry;

  @override
  Future<List<Pharmacy>> pharmacies({
    double? lat,
    double? lng,
    String? country,
    String? query,
    bool onDuty = false,
  }) async {
    queries.add((query, onDuty));
    return [
      _pharmacy(1, 'Pharmacie Démo', 0.4),
      if (!onDuty) _pharmacy(2, 'Pharmacie Bè-Kpota', 0.9),
      _pharmacy(3, 'Pharmacie du Marché', 2.4, duty: true),
    ];
  }

  @override
  Future<EmergencyInfo> emergencyFor(String? country) async {
    emergencyCountry = country;
    return EmergencyInfo.fromConfig({
      'emergency': {
        'country': country ?? 'TG',
        'country_name': country == 'CI' ? 'Côte d’Ivoire' : 'Togo',
        'services': [
          {'key': 'police', 'number': country == 'CI' ? '170' : '117'},
          {'key': 'pompiers', 'number': country == 'CI' ? '180' : '118'},
          {'key': 'samu', 'number': country == 'CI' ? '185' : '8200'},
        ],
        'others': [
          {'label': 'Protection civile', 'number': '170'},
        ],
      },
    });
  }

  @override
  Future<List<({String code, String name})>> emergencyCountries() async => [
    (code: 'CI', name: 'Côte d’Ivoire'),
    (code: 'TG', name: 'Togo'),
  ];

  @override
  Future<HonamAbroad> abroad(int orderId) async => const HonamAbroad(
    amount: 5600,
    currency: 'EUR',
    amountLocal: 8.54,
    dial: '+33',
    payToPhone: '+22896000012',
    pharmacyName: 'Pharmacie Démo',
    abroad: true,
  );

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

Widget _app(_Repository repository, Widget child) => ProviderScope(
  overrides: [honamRepositoryProvider.overrideWithValue(repository)],
  child: localizedHarness(child),
);

void main() {
  testWidgets('Honam patient 9 : recherche, de garde, pharmacie écartée', (
    tester,
  ) async {
    final repository = _Repository();
    await tester.pumpWidget(
      _app(
        repository,
        const HonamPharmacySearchScreen(
          latitude: 6.13,
          longitude: 1.22,
          place: 'Bè-Kpota',
          excludeId: 1,
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Chercher une pharmacie'), findsOneWidget);
    expect(
      find.text('Autour de Bè-Kpota, du plus proche au plus loin'),
      findsOneWidget,
    );
    // La pharmacie à qui le produit manque n'est pas proposée.
    expect(find.text('Pharmacie Démo'), findsNothing);
    expect(find.text('Envoyer à Pharmacie Bè-Kpota'), findsOneWidget);

    await tester.tap(find.text('De garde'));
    await tester.pumpAndSettle();
    expect(repository.queries.last.$2, isTrue);
    expect(find.text('Pharmacie Bè-Kpota'), findsNothing);
    expect(find.text('Envoyer à Pharmacie du Marché'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'marché');
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pumpAndSettle();
    expect(repository.queries.last.$1, 'marché');
  });

  testWidgets('Honam patient 10 : numéros du pays, puis un autre pays', (
    tester,
  ) async {
    final repository = _Repository();
    await tester.pumpWidget(
      _app(repository, const HonamEmergencyScreen(useLocation: false)),
    );
    await tester.pumpAndSettle();
    expect(find.text('Togo'), findsOneWidget);
    expect(find.text('D’après ton numéro'), findsOneWidget);
    expect(find.text('117'), findsOneWidget);
    expect(find.text('8200'), findsOneWidget);
    expect(find.text('Protection civile'), findsOneWidget);

    await tester.tap(find.text('Changer'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Côte d’Ivoire'));
    await tester.pumpAndSettle();
    expect(repository.emergencyCountry, 'CI');
    expect(find.text('Choisi par toi'), findsOneWidget);
    expect(find.text('185'), findsOneWidget);
  });

  testWidgets('Honam patient 4b : montant en FCFA et contre-valeur en euros', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(900, 2200);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final order = HonamOrder.fromJson({
      'id': 9,
      'status': 'ACCEPTED',
      'delivery_address': 'Tokoin',
      'pharmacy': {'id': 1, 'name': 'Pharmacie Démo'},
      'medicines_total': 4600,
      'delivery_price': 1000,
      'pay_to_phone': '+22896000012',
    });
    await tester.pumpWidget(
      _app(_Repository(), HonamAbroadPayScreen(order: order)),
    );
    await tester.pumpAndSettle();
    expect(find.text('Payer depuis l’étranger'), findsOneWidget);
    expect(find.text('Euro'), findsOneWidget);
    expect(find.text('Ta devise · d’après ton numéro +33'), findsOneWidget);
    expect(find.textContaining('taux fixe'), findsOneWidget);
    expect(find.text('Ouvre ton appli de transfert'), findsOneWidget);
    expect(find.text('J’ai envoyé le paiement'), findsOneWidget);
  });
}
