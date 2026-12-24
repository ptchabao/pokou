import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pokou/features/auth/data/user_model.dart';
import 'package:pokou/features/parental/application/age_gate.dart';
import 'package:pokou/features/parental/presentation/age_reserved_screen.dart';
import 'package:pokou/features/parental/presentation/birth_date_screen.dart';
import 'package:pokou/features/parental/presentation/qr_view.dart';

import '../../helpers/localized_harness.dart';

Widget _gated(AgeGate gate) => ProviderScope(
  overrides: [ageGateProvider.overrideWithValue(gate)],
  child: localizedHarness(
    const AgeGated(
      module: AgeModule.kory,
      child: Text('contenu de Kory', key: Key('kory-content')),
    ),
  ),
);

void main() {
  group('AgeGated (Kory, Assimé, Honam, Pokou certifié)', () {
    testWidgets('un adulte entre dans le module', (tester) async {
      await tester.pumpWidget(_gated(const AgeGate(group: AgeGroup.adult)));
      expect(find.byKey(const Key('kory-content')), findsOneWidget);
      expect(find.byType(AgeReservedScreen), findsNothing);
    });

    testWidgets('un mineur voit « Kory s’ouvre à tes 18 ans »', (tester) async {
      await tester.pumpWidget(_gated(const AgeGate(group: AgeGroup.teen)));
      expect(find.byKey(const Key('kory-content')), findsNothing);
      expect(find.byType(AgeReservedScreen), findsOneWidget);
      expect(find.text('Kory s’ouvre à tes 18 ans'), findsOneWidget);
      expect(find.text('Retour aux discussions'), findsOneWidget);
      expect(find.textContaining('regarder Griot'), findsOneWidget);
    });

    testWidgets('moins de 13 ans : pas de statuts ni de Griot dans le texte', (
      tester,
    ) async {
      await tester.pumpWidget(_gated(const AgeGate(group: AgeGroup.child)));
      expect(find.byType(AgeReservedScreen), findsOneWidget);
      expect(find.textContaining('statuts'), findsNothing);
    });

    testWidgets('un compte sans date de naissance la donne d’abord', (
      tester,
    ) async {
      await tester.pumpWidget(
        _gated(const AgeGate(group: AgeGroup.unknown, needsBirthDate: true)),
      );
      expect(find.byKey(const Key('kory-content')), findsNothing);
      expect(find.byType(BirthDateScreen), findsOneWidget);
      expect(find.byKey(const Key('birth-date-field')), findsOneWidget);
    });
  });

  test('le modèle utilisateur ne retient que la tranche d’âge', () {
    final user = PokouUser.fromJson({
      'id': 1,
      'plan': 'free',
      'age_group': 'teen',
      'needs_birth_date': false,
      'can_correct_birth_date': true,
      'birth_date': '2012-03-12',
    });
    expect(user.ageGroup, 'teen');
    expect(user.canCorrectBirthDate, isTrue);
    expect(user.toJson().containsKey('birth_date'), isFalse);
    expect(AgeGate.parse(user.ageGroup), AgeGroup.teen);
  });

  test('ageFromBirth compte les années révolues', () {
    final today = DateTime(2026, 12, 24);
    expect(ageFromBirth(DateTime(2012, 3, 12), today), 14);
    expect(ageFromBirth(DateTime(2008, 12, 25), today), 17);
    expect(ageFromBirth(DateTime(2008, 12, 24), today), 18);
  });

  test('le QR ne transporte qu’un code Pokou', () {
    expect(parsePairingQr(pairingQrData('ABCD2345')), 'ABCD2345');
    expect(parsePairingQr('https://exemple.org'), isNull);
    expect(parsePairingQr('pokou-parent:<script>'), isNull);
  });
}
