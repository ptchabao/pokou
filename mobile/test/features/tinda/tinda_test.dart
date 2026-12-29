import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pokou/features/tinda/data/tinda_models.dart';
import 'package:pokou/features/tinda/presentation/tinda_entry.dart';
import 'package:pokou/features/tinda/presentation/tinda_providers.dart';
import 'package:pokou/features/tinda/presentation/tinda_traveler_screens.dart';
import 'package:pokou/features/tinda/presentation/tinda_ui.dart';
import 'package:pokou/l10n/app_localizations.dart';

TindaStatus _status({Map<String, dynamic>? carrier, bool certified = false}) =>
    TindaStatus.fromJson({
      'enabled': true,
      'pro_enabled': true,
      'certified': certified,
      'identity_status': certified ? 'APPROVED' : 'NONE',
      'badge': null,
      'badge_active': false,
      'carrier': carrier,
      'suspended': false,
      'warned': false,
      'fees_due': const [],
      'currency': 'EUR',
    });

Future<void> _pump(
  WidgetTester tester,
  Widget child,
  TindaStatus? status,
) async {
  await tester.pumpWidget(
    ProviderScope(
      key: UniqueKey(),
      overrides: [tindaStatusProvider.overrideWith((ref) async => status)],
      child: MaterialApp(
        locale: const Locale('fr'),
        supportedLocales: L.supportedLocales,
        localizationsDelegates: L.localizationsDelegates,
        home: Scaffold(body: SingleChildScrollView(child: child)),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  test('montants dans la devise de l\'offre, unités mineures', () {
    expect(tindaMoney(14760, 'EUR'), contains('147,60'));
    expect(tindaMoney(14760, 'EUR'), contains('€'));
    expect(tindaMoney(96819, 'XOF'), contains('FCFA'));
    expect(tindaParseMinor('7,50', 'EUR'), 750);
    expect(tindaParseMinor('3000', 'XOF'), 3000);
    expect(tindaParseMinor('0', 'EUR'), isNull);
    expect(tindaQrData('TND-48271'), 'pokou-tinda:TND-48271');
  });

  test('un colis se lit avec son décompte et son code', () {
    final b = TindaBooking.fromJson({
      'id': 1,
      'code': 'TNK-20519',
      'status': 'PAID',
      'sender_id': 2,
      'sender_name': 'Sika D.',
      'recipient_name': 'Atelier Délali',
      'content': 'Vêtements',
      'declared_value': 40000,
      'currency': 'EUR',
      'escrow_status': 'HELD',
      'customs_status': 'HELD',
      'recipient_code': '123456',
      'settlement': {
        'commission': 1882,
        'commission_vat': 376,
        'payment_fee': 260,
        'net': 13162,
        'final': true,
      },
      'events': [
        {'status': 'RESERVED', 'at': '2026-12-17T09:00:00'},
      ],
    });
    expect(b.isTraveler, isTrue);
    expect(b.settlement!.net, 13162);
    expect(b.events.single.status, 'RESERVED');
  });

  testWidgets('Tinda fermé : aucune carte dans Plus (règle des stores)', (
    tester,
  ) async {
    await _pump(tester, const TindaPlusCards(), null);
    expect(find.text('Tinda'), findsNothing);
    expect(find.textContaining('bientôt', findRichText: true), findsNothing);
  });

  testWidgets(
    'Tinda ouvert : la carte, et Tinda Pro seulement sur un compte activé',
    (tester) async {
      await _pump(tester, const TindaPlusCards(), _status());
      expect(find.text('Tinda'), findsOneWidget);
      expect(find.text('Espace Tinda Pro'), findsNothing);

      await _pump(
        tester,
        const TindaPlusCards(),
        _status(
          carrier: {
            'id': 1,
            'company_name': 'Fret Démo',
            'status': 'ACTIVE',
            'opened': true,
          },
        ),
      );
      expect(find.text('Espace Tinda Pro'), findsOneWidget);
      expect(find.textContaining('Fret Démo'), findsOneWidget);
    },
  );

  testWidgets('K1 : Pokou certifié exigé, sans prix ni lien vers pokou.app', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        locale: Locale('fr'),
        supportedLocales: L.supportedLocales,
        localizationsDelegates: L.localizationsDelegates,
        home: TindaBuyerCertifiedScreen(),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Réservé aux comptes certifiés'), findsOneWidget);
    expect(find.textContaining('pokou.app'), findsNothing);
    expect(find.textContaining('FCFA'), findsNothing);
    expect(find.textContaining('€'), findsNothing);
  });
}
