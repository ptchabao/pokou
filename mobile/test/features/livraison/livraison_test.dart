// Honam Livraison (chantier 28C) : l'interrupteur côté appli (fermé :
// aucune tuile, aucun écran), les montants dans la devise du payeur, la
// lecture des envois, et les écrans qui ne dépendent pas du réseau.
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pokou/core/country/country_config.dart';
import 'package:pokou/features/honam/data/honam_models.dart';
import 'package:pokou/features/honam/medecin/presentation/medecin_entry_widgets.dart';
import 'package:pokou/features/livraison/data/livraison_models.dart';
import 'package:pokou/features/livraison/presentation/livraison_assime.dart';
import 'package:pokou/features/livraison/presentation/livraison_controller.dart';
import 'package:pokou/features/livraison/presentation/livraison_courier.dart';
import 'package:pokou/features/livraison/presentation/livraison_honam.dart';
import 'package:pokou/features/livraison/presentation/livraison_send_screen.dart';
import 'package:pokou/features/livraison/presentation/livraison_shipment_screen.dart';
import 'package:pokou/l10n/app_localizations.dart';

const _tgModules = {'discussions', 'kory', 'honam', 'assime'};

CountryConfig _country({required bool livraison}) => CountryConfig(
  country: 'TG',
  modules: {..._tgModules, if (livraison) livraisonModule},
);

Widget _app(
  Widget home, {
  required bool livraison,
  List<Override> extra = const [],
}) => ProviderScope(
  overrides: [
    currentCountryConfigProvider.overrideWithValue(
      _country(livraison: livraison),
    ),
    livraisonShipmentsProvider.overrideWith((ref) async => const []),
    livraisonConfigProvider.overrideWith((ref) async => null),
    ...extra,
  ],
  child: MaterialApp(
    locale: const Locale('fr'),
    localizationsDelegates: L.localizationsDelegates,
    supportedLocales: L.supportedLocales,
    home: Scaffold(body: home),
  ),
);

Map<String, dynamic> _shipmentJson({String status = 'DELIVERED'}) => {
  'id': 7,
  'kind': 'ASSIME',
  'status': status,
  'roles': ['seller'],
  'currency': 'XOF',
  'item_price': 11500,
  'course_price': 1500,
  'service_fee': 200,
  'total': 13200,
  'tier': {'from_km': 5, 'to_km': 10},
  'credits': 1,
  'escrow_status': 'HELD',
  'seller_receives': 10028,
  'commission': 1150,
  'payment_fee': 322,
  'pickup_code': '428',
  'courier': {'user_id': 3, 'name': 'Kodjo A.', 'verified': true},
};

void main() {
  test('montants dans la devise du payeur', () {
    expect(
      livraisonMoney(1200, 'XOF'),
      '1 200 FCFA'.replaceAll(' ', livraisonMoney(1200, 'XOF')[1]),
    );
    expect(livraisonMoney(1200, 'XOF'), endsWith('FCFA'));
    expect(livraisonMoney(1.83, 'EUR'), contains('€'));
    expect(livraisonMoney(1.83, 'EUR'), contains('1,83'));
  });

  test("lecture d'un envoi Assimé vu par la vendeuse", () {
    final s = Shipment.fromJson(_shipmentJson(status: 'SEARCHING'));
    expect(s.isAssime, isTrue);
    expect(s.isSeller, isTrue);
    expect(s.isRecipient, isFalse);
    expect(s.pickupCode, '428');
    expect(s.deliveryCode, isNull);
    expect(s.sellerReceives, 10028);
    expect(s.tierFrom, 5);
    expect(s.tierTo, 10);
    expect(s.courier?.verified, isTrue);
    expect(s.step, 1);
    expect(s.isFinished, isFalse);
    expect(Shipment.fromJson(_shipmentJson()).isFinished, isTrue);
  });

  test('lecture des courses proposées au coursier', () {
    final rides = LivraisonCourierRides.fromJson({
      'available': [
        {
          'id': 4,
          'kind': 'COLIS',
          'size': 'MEDIUM',
          'earns': 2000,
          'credits': 2,
          'tier': {'from_km': 10, 'to_km': 15},
        },
      ],
      'mine': [],
      'types': ['PHARMACIE', 'COLIS'],
      'earnings': {
        'total': 6500,
        'colis': {'rides': 2, 'amount': 2000},
        'assime': {'rides': 1, 'amount': 1500},
      },
    });
    expect(rides.available.single.credits, 2);
    expect(rides.available.single.tierFrom, 10);
    expect(rides.types, {'PHARMACIE', 'COLIS'});
    expect(rides.colisRides, 2);
    expect(rides.monthTotal, 6500);
  });

  testWidgets(
    'fermé : la tuile Livraison et les envois en cours n’apparaissent pas',
    (tester) async {
      await tester.pumpWidget(
        _app(
          Column(
            children: [
              Consumer(
                builder: (context, ref, _) => Text(
                  honamShowsServiceTiles(ref) ? 'tuiles' : 'en-tête lot 1',
                ),
              ),
              const LivraisonCurrentCards(),
              LivraisonAgreedCard(
                threadId: 1,
                price: 11500,
                isBuyer: true,
                fallback: const Text('bulle'),
              ),
            ],
          ),
          livraison: false,
        ),
      );
      await tester.pump();
      expect(find.text('en-tête lot 1'), findsOneWidget);
      expect(find.text('Livraison'), findsNothing);
      expect(find.text('Faire livrer'), findsNothing);
      // Assimé reste tel quel : la bulle de texte d'origine.
      expect(find.text('bulle'), findsOneWidget);
    },
  );

  testWidgets('ouvert : tuiles Pharmacie et Livraison', (tester) async {
    await tester.pumpWidget(
      _app(
        HonamServiceTiles(pharmacyOpen: true, onPharmacy: () {}),
        livraison: true,
      ),
    );
    await tester.pump();
    expect(find.text('Pharmacie'), findsOneWidget);
    expect(find.text('Livraison'), findsOneWidget);
    expect(find.text('Faire livrer un colis'), findsOneWidget);
  });

  testWidgets('fermé : rien dans le mode coursier', (tester) async {
    const status = CourierStatus(
      status: 'TRIAL',
      ridesLeft: 5,
      unlimited: false,
      membershipPriceHt: 1000,
      packs: [],
      available: true,
    );
    await tester.pumpWidget(
      _app(
        const LivraisonCourierSection(status: status, ended: false),
        livraison: false,
      ),
    );
    await tester.pump();
    expect(find.byType(ListTile), findsNothing);
    expect(find.textContaining('colis'), findsNothing);
  });

  testWidgets("ce qu'on ne livre pas", (tester) async {
    await tester.pumpWidget(
      _app(const LivraisonForbiddenScreen(), livraison: true),
    );
    await tester.pump();
    expect(find.text('Médicaments'), findsOneWidget);
    expect(find.text('Animaux vivants'), findsOneWidget);
    expect(find.text('Tout ce que la loi interdit'), findsOneWidget);
  });

  testWidgets('la vendeuse voit son code de retrait et ce qu’elle recevra', (
    tester,
  ) async {
    await tester.pumpWidget(
      _app(
        const LivraisonShipmentScreen(shipmentId: 7),
        livraison: true,
        extra: [
          livraisonShipmentProvider(7).overrideWith(
            (ref) async =>
                Shipment.fromJson(_shipmentJson(status: 'SEARCHING')),
          ),
        ],
      ),
    );
    await tester.pump();
    await tester.pump();
    expect(find.text('Livraison payée'), findsOneWidget);
    expect(find.text('4'), findsOneWidget);
    expect(find.text('2'), findsOneWidget);
    expect(find.text('8'), findsOneWidget);
    expect(find.textContaining('10'), findsWidgets);
    expect(find.text('Article prêt'), findsOneWidget);
  });
}
