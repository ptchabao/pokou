import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pokou/features/livraison/presentation/livraison_controller.dart';
import 'package:pokou/core/country/service_modules.dart';
import 'package:pokou/features/honam/medecin/data/medecin_models.dart';
import 'package:pokou/features/honam/medecin/presentation/medecin_entry_widgets.dart';
import 'package:pokou/features/honam/medecin/presentation/medecin_providers.dart';
import 'package:pokou/features/honam/medecin/presentation/medecin_ui.dart';
import 'package:pokou/features/parental/application/age_gate.dart';

import '../../helpers/localized_harness.dart';

const _doctorJson = {
  'id': 7,
  'name': 'Dr Sélom Agbéko',
  'specialty': 'GENERALIST',
  'cabinet': 'Cabinet de Bè-Klikamé',
  'address': 'Rue des Cocotiers',
  'quarter': 'Bè-Klikamé',
  'city': 'Lomé',
  'distance_km': 1.2,
  'consultation_price': 10000,
  'currency': 'XOF',
  'online_booking_open': true,
  'next_slots': ['2026-12-15T09:30', '2026-12-15T11:30'],
};

MedecinAppointments _appointments() => MedecinAppointments.fromJson({
  'upcoming': [
    {
      'id': 3,
      'status': 'BOOKED',
      'date': '2026-12-15',
      'time': '09:30',
      'duration_minutes': 30,
      'doctor': _doctorJson,
      'can_change': true,
      'is_past': false,
    },
  ],
  'past': [],
});

List<Override> _open({
  Set<String> services = const {'honam_medecin'},
  AgeGroup age = AgeGroup.adult,
  bool doctor = false,
}) => [
  openServicesProvider.overrideWith((ref) async => services),
  ageGateProvider.overrideWithValue(AgeGate(group: age)),
  medecinStatusProvider.overrideWith(
    (ref) async => ref.watch(medecinOpenProvider)
        ? MedecinStatus(consent: true, isDoctor: doctor, specialties: const [])
        : null,
  ),
  myAppointmentsProvider.overrideWith((ref) async => _appointments()),
];

void main() {
  group('modèles et formats', () {
    test('un rendez-vous garde l’heure du cabinet', () {
      final a = _appointments().upcoming.single;
      expect(a.local, DateTime(2026, 12, 15, 9, 30));
      expect(a.doctor.price, 10000);
      expect(a.doctor.nextSlots, hasLength(2));
      expect(medecinSlotKey(a.local), '2026-12-15T09:30');
    });

    test('initiales, prix en FCFA', () {
      expect(medecinInitials('Dr Sélom Agbéko'), 'SA');
      expect(medecinPrice(10000, 'XOF'), contains('FCFA'));
      expect(medecinPrice(15, 'GHS'), endsWith('GHS'));
    });

    test('l’agenda du médecin : un nom, un numéro masqué, pas de motif', () {
      final day = AgendaDay.fromJson({
        'date': '2026-12-15',
        'appointments': 1,
        'free': 1,
        'new_online': 1,
        'entries': [
          {'kind': 'FREE', 'time': '08:30', 'bookable': true},
          {
            'kind': 'APPOINTMENT',
            'time': '09:30',
            'appointment': {
              'id': 1,
              'source': 'ONLINE',
              'status': 'BOOKED',
              'date': '2026-12-15',
              'time': '09:30',
              'end_time': '10:00',
              'name': 'Afi K.',
              'phone': '+228 •• •• •• 34',
              'first_visit': true,
              'is_new': true,
              'patient_user_id': 42,
            },
          },
        ],
      });
      final a = day.entries.last.appointment!;
      expect(a.name, 'Afi K.');
      expect(a.phone, isNot(contains('90')));
      expect(a.firstVisit, isTrue);
    });
  });

  group('interrupteur : fermé, rien ne se montre', () {
    test('service fermé ou mineur : Honam Médecin fermé', () async {
      for (final overrides in [
        _open(services: const {}),
        _open(age: AgeGroup.teen),
      ]) {
        final container = ProviderContainer(overrides: overrides);
        addTearDown(container.dispose);
        await container.read(openServicesProvider.future);
        expect(container.read(medecinOpenProvider), isFalse);
        expect(container.read(nextAppointmentProvider), isNull);
      }
    });

    testWidgets('onglet Honam : la tuile Médecin seulement quand le service '
        'est ouvert', (tester) async {
      await tester.pumpWidget(
        ProviderScope(
          key: UniqueKey(),
          overrides: _open(),
          child: localizedHarness(
            HonamServiceTiles(pharmacyOpen: true, onPharmacy: () {}),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('Pharmacie'), findsOneWidget);
      expect(find.text('Médecin'), findsOneWidget);
      // Livraison : module fermé.
      expect(find.text('Livraison'), findsNothing);

      await tester.pumpWidget(
        ProviderScope(
          key: UniqueKey(),
          overrides: _open(services: const {}),
          child: localizedHarness(
            HonamServiceTiles(pharmacyOpen: true, onPharmacy: () {}),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('Médecin'), findsNothing);
    });

    testWidgets('la tuile Livraison suit le module honam_livraison', (
      tester,
    ) async {
      await tester.pumpWidget(
        ProviderScope(
          key: UniqueKey(),
          overrides: [
            ..._open(services: const {}),
            livraisonOpenProvider.overrideWithValue(true),
          ],
          child: localizedHarness(
            HonamServiceTiles(pharmacyOpen: true, onPharmacy: () {}),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('Livraison'), findsOneWidget);
      expect(find.text('Médecin'), findsNothing);
    });

    testWidgets('« Espace médecin » seulement sur un compte de médecin', (
      tester,
    ) async {
      await tester.pumpWidget(
        ProviderScope(
          key: UniqueKey(),
          overrides: _open(),
          child: localizedHarness(const DoctorSpacePlusCard()),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('Espace médecin'), findsNothing);

      await tester.pumpWidget(
        ProviderScope(
          key: UniqueKey(),
          overrides: _open(doctor: true),
          child: localizedHarness(const DoctorSpacePlusCard()),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('Espace médecin'), findsOneWidget);
    });
  });

  testWidgets('carte d’accueil : prochain rendez-vous, « Prendre rendez-vous » '
      'puis « Ordonnance »', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        key: UniqueKey(),
        overrides: _open(),
        child: localizedHarness(MedecinHomeCard(onPrescription: () {})),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Honam · Médecins'), findsOneWidget);
    expect(find.textContaining('9 h 30'), findsOneWidget);
    expect(find.text('Prendre rendez-vous'), findsOneWidget);
    expect(find.text('Ordonnance'), findsOneWidget);
    // Aucun prix d'abonnement, aucun paiement.
    expect(find.textContaining('10 000'), findsNothing);
  });
}
