import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'desktop_linking_service.dart';
import 'fake_desktop_linking_service.dart';
import 'linked_devices_service.dart';
import 'linking_flags.dart';
import 'unavailable_linking.dart';

/// Le service d'association de l'ordinateur (docs/multi-appareil.md §13).
///
/// Le jour où le protocole existe, c'est CETTE ligne qui change : la vraie
/// implémentation remplace `UnavailableDesktopLinkingService`, et aucun
/// écran ne bouge.
final desktopLinkingServiceProvider = Provider<DesktopLinkingService>((ref) {
  final DesktopLinkingService service = LinkingFlags.fakeLinking
      ? FakeDesktopLinkingService()
      : UnavailableDesktopLinkingService();
  ref.onDispose(service.dispose);
  return service;
});

/// L'état de l'association, pour les écrans (dernier état rejoué).
final desktopLinkStateProvider = StreamProvider<DesktopLinkState>(
  (ref) => ref.watch(desktopLinkingServiceProvider).states,
);

/// Le service du téléphone (Réglages > Appareils connectés). Même règle :
/// la vraie implémentation remplacera `UnavailableLinkedDevicesService`.
final linkedDevicesServiceProvider = Provider<LinkedDevicesService>((ref) {
  if (LinkingFlags.fakeLinking) return FakeLinkedDevicesService();
  return const UnavailableLinkedDevicesService();
});
