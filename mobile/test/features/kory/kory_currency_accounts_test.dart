import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:pokou/features/auth/data/user_model.dart';
import 'package:pokou/features/auth/presentation/auth_controller.dart';
import 'package:pokou/features/kory/data/kory_model.dart';
import 'package:pokou/features/kory/presentation/kory_currency.dart';
import 'package:pokou/features/kory/presentation/kory_home_widgets.dart';
import 'package:pokou/features/kory/presentation/kory_pay_screens.dart';
import 'package:pokou/l10n/app_localizations.dart';

class _SignedIn extends StateNotifier<AuthState> implements AuthController {
  _SignedIn(String phone)
    : super(
        AuthState.authenticated(
          PokouUser(id: 7, fullName: 'Afi Mensah', phone: phone, plan: 'FREE'),
        ),
      );

  @override
  dynamic noSuchMethod(Invocation invocation) => null;
}

KoryPot _pot({bool relay = true}) => KoryPot.fromJson({
  'id': 1,
  'kind': 'CAGNOTTE',
  'title': 'Anniversaire de Papa',
  'status': 'OPEN',
  'collector_name': 'Edem K.',
  'collector_phone': '+22896000012',
  'collector_zone': 'UEMOA',
  'my_zone': 'EUROPE',
  'confirmed_total': 0,
  'my_confirmed_total': 0,
  'join_code': '4F7QK2MD',
  'reception_accounts': [
    if (relay)
      {
        'id': 1,
        'method': 'WERO',
        'identifier': '+33612345809',
        'masked': '+33 6 •• •• 58 09',
        'holder_name': 'Mawuli A.',
        'is_relay': true,
        'status': 'ACCEPTED',
      },
  ],
});

Widget _app(String phone, KoryPot pot, {KoryCurrency? currency}) =>
    ProviderScope(
      overrides: [
        authControllerProvider.overrideWith((ref) => _SignedIn(phone)),
        if (currency != null) koryCurrencyProvider.overrideWithValue(currency),
      ],
      child: MaterialApp(
        locale: const Locale('fr'),
        localizationsDelegates: L.localizationsDelegates,
        supportedLocales: L.supportedLocales,
        home: KoryContributeScreen(pot: pot, amount: 10000),
      ),
    );

void main() {
  setUpAll(() => initializeDateFormatting('fr'));

  test('la devise proposée suit l\'indicatif du numéro', () {
    expect(koryCurrencyForPhone('+22890112247'), KoryCurrency.xof);
    expect(koryCurrencyForPhone('+33612345678'), KoryCurrency.eur);
    expect(koryCurrencyForPhone('+237677000000'), KoryCurrency.xaf);
    expect(koryCurrencyForPhone('+447700900000'), KoryCurrency.gbp);
    expect(koryCurrencyForPhone('+12025550123'), KoryCurrency.usd);
    expect(koryCurrencyForPhone(null), KoryCurrency.xof);
  });

  testWidgets('depuis l\'Europe : le relais d\'abord, l\'équivalent en euros', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(420, 1500));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(_app('+33612345678', _pot()));
    await tester.pump();
    expect(find.text('Euro'), findsOneWidget);
    expect(find.textContaining('15,24'), findsOneWidget);
    expect(find.text('Le plus simple : verse au relais'), findsOneWidget);
    expect(find.text('Mawuli A.'), findsWidgets);
    expect(find.textContaining('Ou directement à Edem K.'), findsOneWidget);
    // Jamais de « solde » ni de portefeuille à l'écran (BM-01).
    expect(find.textContaining('solde'), findsNothing);
    expect(find.textContaining('USSD'), findsNothing);
  });

  testWidgets('au Togo : le compte Mobile Money, toute la zone UEMOA', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(420, 1500));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(_app('+22890112247', _pot()));
    await tester.pump();
    expect(find.text('Franc CFA (XOF)'), findsOneWidget);
    expect(find.text('Le plus simple : verse au relais'), findsNothing);
    expect(
      find.text('Accepte tous les opérateurs de la zone UEMOA'),
      findsOneWidget,
    );
  });

  testWidgets('un relais pas encore accepté n\'est jamais proposé', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(420, 1500));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    final pending = KoryPot.fromJson({
      ..._potJson(),
      'reception_accounts': [
        {
          'id': 1,
          'method': 'IBAN',
          'identifier': 'FR7630006000011234567890189',
          'masked': 'FR76 •• 0189',
          'holder_name': 'Mawuli A.',
          'is_relay': true,
          'status': 'PENDING',
        },
      ],
    });
    await tester.pumpWidget(_app('+33612345678', pending));
    await tester.pump();
    expect(find.text('Le plus simple : verse au relais'), findsNothing);
    expect(find.textContaining('FR76'), findsNothing);
  });

  testWidgets('les trois tuiles « Créer » ouvrent la formule choisie', (
    tester,
  ) async {
    final kinds = <String>[];
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('fr'),
        localizationsDelegates: L.localizationsDelegates,
        supportedLocales: L.supportedLocales,
        home: Scaffold(body: KoryCreateTiles(onCreate: kinds.add)),
      ),
    );
    expect(find.text('Sans frais'), findsNWidgets(2));
    expect(find.text('Kory Plus'), findsOneWidget);
    await tester.tap(find.text('Cotisation'));
    await tester.tap(find.text('Tontine Plus'));
    expect(kinds, ['COTISATION', 'TONTINE']);
  });
}

Map<String, dynamic> _potJson() => {
  'id': 1,
  'kind': 'CAGNOTTE',
  'title': 'Anniversaire de Papa',
  'status': 'OPEN',
  'collector_name': 'Edem K.',
  'collector_phone': '+22896000012',
  'confirmed_total': 0,
  'my_confirmed_total': 0,
  'join_code': '4F7QK2MD',
};
