import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pokou/core/devices/linking/desktop_linking_service.dart';
import 'package:pokou/core/devices/linking/fake_desktop_linking_service.dart';
import 'package:pokou/core/devices/linking/linked_devices_service.dart';
import 'package:pokou/core/devices/linking/linking_flags.dart';
import 'package:pokou/core/devices/linking/linking_providers.dart';
import 'package:pokou/core/devices/linking/unavailable_linking.dart';
import 'package:pokou/features/settings/presentation/linked_devices_screen.dart';

import '../../helpers/localized_harness.dart';

Future<void> _pump(WidgetTester tester, LinkedDevicesService service) async {
  await tester.pumpWidget(
    ProviderScope(
      overrides: [linkedDevicesServiceProvider.overrideWithValue(service)],
      child: localizedHarness(const LinkedDevicesScreen()),
    ),
  );
  await tester.pump();
  await tester.pump();
}

void main() {
  test('l’entrée des Réglages est masquée sans drapeau', () {
    // Ni POKOU_LINKED_DEVICES ni POKOU_FAKE_LINKING dans les tests, et le
    // protocole n'est pas livré : l'entrée n'apparaît pas.
    expect(LinkingFlags.protocolShipped, isFalse);
    expect(LinkingFlags.linkedDevicesEntry, isFalse);
    expect(LinkingFlags.fakeLinking, isFalse);
    expect(LinkingFlags.desktopDemo, isFalse);
  });

  test('QR d’association (docs/multi-appareil.md §3.2)', () {
    final payload = linkQrData(id: 'abc', k: 'KEY', s: 'SECRET');
    expect(payload, startsWith('pokou://link?v=1&'));
    expect(parseLinkQr(payload), (id: 'abc', k: 'KEY', s: 'SECRET'));
    expect(parseLinkQr('pokou-parent:ABCD'), isNull);
    expect(parseLinkQr('https://example.com'), isNull);
    expect(parseLinkQr('pokou://link?v=2&id=a&k=b&s=c'), isNull);
    expect(parseLinkQr('pokou://link?v=1&id=a&k=b'), isNull);
  });

  testWidgets('serveur pas prêt : message honnête, aucun bouton', (
    tester,
  ) async {
    await _pump(tester, const UnavailableLinkedDevicesService());
    expect(find.byKey(const Key('linked-devices-not-ready')), findsOneWidget);
    expect(find.text('Pas encore disponible'), findsOneWidget);
    expect(find.byKey(const Key('linked-devices-connect')), findsNothing);
    expect(
      find.text('Appareils qui reçoivent les notifications'),
      findsOneWidget,
    );
  });

  testWidgets('service factice : liste, bouton, déconnexion', (tester) async {
    final service = FakeLinkedDevicesService(
      initial: [
        LinkedDevice(
          deviceIndex: 0,
          role: 'primary',
          platform: 'android',
          linkedAt: DateTime(2026, 1, 1),
          current: true,
        ),
        LinkedDevice(
          deviceIndex: 1,
          role: 'companion',
          platform: 'macos',
          label: 'Pokou sur macOS',
          linkedAt: DateTime(2026, 12, 20),
          lastSeenAt: DateTime(2026, 12, 24, 9, 30),
        ),
      ],
    );
    await _pump(tester, service);
    expect(find.byKey(const Key('linked-devices-connect')), findsOneWidget);
    expect(find.text('Connecter un appareil'), findsOneWidget);
    expect(find.text('Pokou sur macOS'), findsOneWidget);
    expect(find.text('Actif le 24/12/2026 09:30'), findsOneWidget);

    await tester.tap(find.text('Déconnecter'));
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text('Déconnecter cet appareil ?'), findsOneWidget);
    await tester.tap(find.text('Déconnecter').last);
    await tester.pump(const Duration(milliseconds: 300));
    await tester.pump();
    expect(find.text('Pokou sur macOS'), findsNothing);
    expect(find.text('Aucun ordinateur associé.'), findsOneWidget);
  });

  test('le téléphone factice n’accepte que les QR Pokou', () async {
    final service = FakeLinkedDevicesService();
    await expectLater(
      service.beginLink('https://example.com'),
      throwsA(
        isA<LinkScanException>().having(
          (e) => e.error,
          'error',
          LinkScanError.invalidCode,
        ),
      ),
    );
    final desktop = FakeDesktopLinkingService();
    await desktop.start();
    final code = desktop.current as LinkShowingCode;
    final request = await service.beginLink(code.qrPayload);
    expect(request.platform, 'macos');
    await service.approve(request);
    final devices = await service.watch().first;
    expect(devices.where((d) => d.role == 'companion'), hasLength(1));
    desktop.dispose();
  });
}
