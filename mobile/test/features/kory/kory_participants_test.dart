import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:pokou/features/auth/data/user_model.dart';
import 'package:pokou/features/auth/presentation/auth_controller.dart';
import 'package:pokou/features/kory/presentation/kory_activity_row.dart';
import 'package:pokou/features/kory/presentation/kory_draft.dart';
import 'package:pokou/features/kory/presentation/kory_participants_screen.dart';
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

void main() {
  setUpAll(() => initializeDateFormatting('fr'));

  group('indicatif et masque (KORY-15)', () {
    test('l\'indicatif est celui du pays de l\'utilisateur', () {
      expect(koryDialPrefix('+22890112247'), '+228 ');
      expect(koryDialPrefix('+33612345678'), '+33 ');
      expect(koryDialPrefix('+2250102030405'), '+225 ');
      expect(koryDialPrefix(null), '+');
    });

    test('le numéro est masqué avec son propre indicatif', () {
      expect(koryMaskPhone('+22891000007'), '+228 91 •• •• 07');
      expect(koryMaskPhone('+33612345678'), '+33 61 •• •• 78');
    });
  });

  group('KoryOutsider', () {
    test('deux ajouts du même numéro ne font qu\'un', () {
      const a = KoryOutsider.phone('+22891000007', 'Mensah Yawa');
      const b = KoryOutsider.phone('+22891000007', 'Yawa');
      expect(a, b);
      expect({a, b}.length, 1);
      expect(const KoryOutsider.user(5, 'Ama'), isNot(a));
    });
  });

  testWidgets('le champ numéro s\'ouvre sur l\'indicatif de l\'utilisateur', (
    tester,
  ) async {
    Future<void> open(String phone) => tester.pumpWidget(
      ProviderScope(
        overrides: [
          authControllerProvider.overrideWith((ref) => _SignedIn(phone)),
        ],
        child: const MaterialApp(
          locale: Locale('fr'),
          localizationsDelegates: L.localizationsDelegates,
          supportedLocales: L.supportedLocales,
          home: KoryParticipantsScreen(title: 'Cotisation'),
        ),
      ),
    );

    await open('+33612345678');
    await tester.pump();
    expect(find.widgetWithText(TextField, '+33 '), findsOneWidget);
    expect(find.textContaining('+228'), findsNothing);

    // Une autre session : l'écran repart de zéro.
    await tester.pumpWidget(const SizedBox());
    await open('+22890112247');
    await tester.pump();
    expect(find.widgetWithText(TextField, '+228 '), findsOneWidget);
  });

  testWidgets('ajouter par numéro liste la personne, masquée, « Invité·e »', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(400, 900));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          authControllerProvider.overrideWith(
            (ref) => _SignedIn('+33612345678'),
          ),
        ],
        child: const MaterialApp(
          locale: Locale('fr'),
          localizationsDelegates: L.localizationsDelegates,
          supportedLocales: L.supportedLocales,
          home: KoryParticipantsScreen(title: 'Cotisation'),
        ),
      ),
    );
    await tester.pump();
    final fields = find.byType(TextField);
    await tester.enterText(fields.at(0), 'Mensah');
    await tester.enterText(fields.at(1), 'Yawa');
    await tester.enterText(fields.at(2), '+33 7 00 00 00 07');
    await tester.tap(find.byIcon(Icons.person_add_alt_1_outlined));
    await tester.pump();
    expect(find.text('Mensah Yawa'), findsOneWidget);
    expect(find.text('+33 70 •• •• 07'), findsOneWidget);
    expect(find.text('Invité·e'), findsOneWidget);
  });

  testWidgets('prolonger se lit dans la discussion avec la nouvelle date', (
    tester,
  ) async {
    late String text;
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('fr'),
        localizationsDelegates: L.localizationsDelegates,
        supportedLocales: L.supportedLocales,
        home: Builder(
          builder: (context) {
            text = koryActivityText(L.of(context), {
              'event': 'extended',
              'title': 'Anniversaire de Papa',
              'due_at': '2026-11-09T12:00:00',
            });
            return const SizedBox();
          },
        ),
      ),
    );
    expect(text, contains('Anniversaire de Papa'));
    expect(text, contains('prolongée'));
    expect(text, contains('2026'));
  });
}
