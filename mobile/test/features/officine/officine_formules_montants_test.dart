import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pokou/core/api/api_client.dart';
import 'package:pokou/core/theme/app_theme.dart';
import 'package:pokou/features/kory/presentation/kory_controller.dart'
    show formatFcfa;
import 'package:pokou/features/officine/data/officine_models.dart';
import 'package:pokou/features/officine/data/officine_repository.dart';
import 'package:pokou/features/officine/presentation/officine_controller.dart';
import 'package:pokou/features/officine/presentation/officine_registration_screens.dart';
import 'package:pokou/features/officine/presentation/officine_subscription_tab.dart';
import 'package:pokou/l10n/app_localizations.dart';

/// Pharmacie 5 (Abonnement) et 15 (Choisir la formule), maquette du 21 déc. :
/// les montants des formules s'affichent à titre d'information, sans HT ni
/// TTC, sans bouton ni lien de paiement ; la ligne « puis … » disparaît
/// quand le pays n'a pas fixé le prix d'après (Côte d'Ivoire).

OfficineMe _me({
  Map<String, Object?> prices = const {'WETRI': 5000, 'EPE': 50000},
  Map<String, Object?> after = const {'WETRI': 10000, 'EPE': 100000},
  Object? launchMonths = 6,
  String? launchEndsOn,
  String plan = 'WETRI',
}) => OfficineMe.fromJson({
  'pharmacy': {
    'id': 1,
    'name': 'Pharmacie Démo',
    'address': 'Tokoin, Lomé',
    'phone': '+22890000000',
    'status': 'ACTIVE',
    'wallet_verified': true,
  },
  'visible': true,
  'subscription': {
    'plan': plan,
    'until': '2099-11-27T00:00:00',
    'prices_ht': prices,
    'prices_after_ht': after,
    'launch_months': launchMonths,
    'launch_ends_on': launchEndsOn,
    'vat_rate': 0.18,
  },
  'credit': {'balance_ht': 4200, 'orders_left': 42},
  'stats_month': {'received': 0, 'paid': 0, 'delivered': 0, 'rejected': 0},
});

Widget _app(Widget home, {List<Override> overrides = const []}) =>
    ProviderScope(
      overrides: overrides,
      child: MaterialApp(
        theme: AppTheme.light,
        localizationsDelegates: L.localizationsDelegates,
        supportedLocales: L.supportedLocales,
        locale: const Locale('fr'),
        home: Scaffold(body: home),
      ),
    );

/// Aucun bouton, ni texte, qui invite à payer dans l'application.
void _noPayment(WidgetTester tester) {
  expect(find.byType(ElevatedButton), findsNothing);
  expect(find.byType(OutlinedButton), findsNothing);
  expect(find.byType(FilledButton), findsNothing);
  expect(
    find.textContaining(
      RegExp(
        r'payer|souscrire|choisir cette formule|renouveler|cashpay',
        caseSensitive: false,
      ),
    ),
    findsNothing,
  );
  expect(find.textContaining('TTC'), findsNothing);
}

class _FakeRepository extends OfficineRepository {
  _FakeRepository(this.state)
    : super(apiClient: ApiClient(baseUrl: 'https://unused'));

  final OfficineRegistration state;

  @override
  Future<OfficineMe?> me() async => null;

  @override
  Future<OfficineRegistration?> registration() async => state;
}

void main() {
  test('les prix d\'après, la durée et la fin de l\'offre lus du serveur', () {
    final me = _me(launchEndsOn: '2027-04-27');
    expect(me.pricesHt, {'WETRI': 5000, 'EPE': 50000});
    expect(me.pricesAfterHt, {'WETRI': 10000, 'EPE': 100000});
    expect(me.launchMonths, 6);
    expect(me.launchEndsOn, DateTime(2027, 4, 27));
    // Un prix non fixé est absent, jamais 0.
    final ci = _me(
      prices: const {'WETRI': 7500, 'EPE': null},
      after: const {'WETRI': null, 'EPE': null},
    );
    expect(ci.pricesHt, {'WETRI': 7500});
    expect(ci.pricesAfterHt, isEmpty);
    expect(ci.launchEndsOn, isNull);
  });

  testWidgets('Abonnement : montants de lancement, d\'après et date de fin', (
    tester,
  ) async {
    await tester.pumpWidget(
      _app(OfficineSubscriptionTab(me: _me(launchEndsOn: '2027-04-27'))),
    );
    await tester.pumpAndSettle();
    expect(find.text('Wétri HONAM'), findsOneWidget);
    expect(find.text('Actif'), findsOneWidget);
    expect(
      find.text('${formatFcfa(5000)} par mois · offre de lancement'),
      findsOneWidget,
    );
    expect(
      find.text(
        'Pendant 6 mois, puis ${formatFcfa(10000)} par mois à partir du '
        '27 avril 2027',
      ),
      findsOneWidget,
    );
    expect(find.text('ÉPÉ HONAM'), findsOneWidget);
    expect(find.text('à l’année'), findsOneWidget);
    expect(
      find.text(
        '${formatFcfa(50000)} pour les 12 premiers mois, puis '
        '${formatFcfa(100000)} par an au renouvellement',
      ),
      findsOneWidget,
    );
    expect(find.textContaining('Prochain paiement le'), findsOneWidget);
    _noPayment(tester);
  });

  testWidgets(
    'Abonnement : sans date de fin calculable, pas de « à partir du »',
    (tester) async {
      await tester.pumpWidget(_app(OfficineSubscriptionTab(me: _me())));
      await tester.pumpAndSettle();
      expect(
        find.text('Pendant 6 mois, puis ${formatFcfa(10000)} par mois'),
        findsOneWidget,
      );
      expect(find.textContaining('à partir du'), findsNothing);
      _noPayment(tester);
    },
  );

  testWidgets('Abonnement : prix d\'après non fixés, pas de ligne « puis … »', (
    tester,
  ) async {
    await tester.pumpWidget(
      _app(
        OfficineSubscriptionTab(
          me: _me(
            prices: const {'WETRI': 7500, 'EPE': 75000},
            after: const {'WETRI': null, 'EPE': null},
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(
      find.text('${formatFcfa(7500)} par mois · offre de lancement'),
      findsOneWidget,
    );
    expect(find.text('${formatFcfa(75000)} par an'), findsOneWidget);
    expect(find.textContaining('puis'), findsNothing);
    _noPayment(tester);
  });

  testWidgets('Abonnement : aucun montant fixé, aucun montant affiché', (
    tester,
  ) async {
    await tester.pumpWidget(
      _app(
        OfficineSubscriptionTab(
          me: _me(prices: const {}, after: const {}, launchMonths: null),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Wétri HONAM'), findsOneWidget);
    expect(find.text('ÉPÉ HONAM'), findsOneWidget);
    expect(find.textContaining('par mois'), findsNothing);
    expect(find.textContaining('par an'), findsNothing);
    expect(find.textContaining('puis'), findsNothing);
    _noPayment(tester);
  });

  testWidgets(
    'Choisir la formule : prix d\'après non fixés, pas de « puis … »',
    (tester) async {
      final registration = OfficineRegistration.fromJson({
        'status': 'NONE',
        'has_pharmacy': false,
        'prices_ht': {'WETRI': 7500, 'EPE': 75000},
        'prices_after_ht': {'WETRI': null, 'EPE': null},
        'launch_months': 6,
        'vat_rate': 0.18,
        'review_hours': 48,
      });
      await tester.pumpWidget(
        _app(
          const OfficineRegistrationPlanScreen(
            draft: OfficineRegistrationDraft(
              name: 'Pharmacie Démo',
              address: 'Cocody, Abidjan',
              licenseNumber: 'ARR-2019-0412',
              walletPhone: '+2250700000012',
            ),
          ),
          overrides: [
            officineRepositoryProvider.overrideWithValue(
              _FakeRepository(registration),
            ),
          ],
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('${formatFcfa(7500)} par mois'), findsOneWidget);
      expect(find.text('${formatFcfa(75000)} par an'), findsOneWidget);
      expect(find.textContaining('puis'), findsNothing);
      expect(find.textContaining('la 1re année'), findsNothing);
      expect(find.textContaining(' HT'), findsNothing);
      expect(find.textContaining('TTC'), findsNothing);
    },
  );
}
