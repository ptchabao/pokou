import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'device_linking.dart';
import 'fake_device_linking.dart';
import 'linking_flags.dart';
import 'unavailable_device_linking.dart';

/// Le service d'association de l'ordinateur.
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

/// L'état de l'association, pour les écrans.
final desktopLinkingStateProvider = StreamProvider<LinkingState>((ref) async* {
  final service = ref.watch(desktopLinkingServiceProvider);
  yield service.current;
  yield* service.states;
});

/// Le service d'association du téléphone. Même règle : la vraie
/// implémentation remplacera `UnavailablePhoneLinkingService` ici.
final phoneLinkingServiceProvider = Provider<PhoneLinkingService>((ref) {
  if (LinkingFlags.fakeLinking) return FakePhoneLinkingService();
  return const UnavailablePhoneLinkingService();
});
