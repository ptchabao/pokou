import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/devices/linking/desktop_linking_service.dart';
import '../core/devices/linking/fake_desktop_linking_service.dart';
import '../core/devices/linking/linking_flags.dart';
import '../core/devices/linking/linking_providers.dart';

/// Où en est l'ordinateur.
enum DesktopSessionMode {
  /// Pas associé : l'écran du QR code.
  unlinked,

  /// Données de démonstration, marquées « démo ». Jamais en release.
  demo,

  /// Associé à un compte par le protocole d'association.
  linked,
}

class DesktopSessionController extends StateNotifier<DesktopSessionMode> {
  DesktopSessionController(this._ref, {DesktopSessionMode? initial})
    : super(
        initial ??
            (LinkingFlags.desktopDemo
                ? DesktopSessionMode.demo
                : DesktopSessionMode.unlinked),
      );

  final Ref _ref;

  /// Ouvre la démo. Sans effet en release, quoi qu'on appelle.
  void enterDemo() {
    if (kReleaseMode) return;
    state = DesktopSessionMode.demo;
  }

  /// Le service d'association est arrivé à [LinkReady].
  void onReady(LinkReady ready) {
    if (_ref.read(desktopLinkingServiceProvider) is FakeDesktopLinkingService) {
      // Une session factice ne mène qu'à la démo — et jamais en release,
      // où le service factice n'existe de toute façon pas.
      if (!kReleaseMode) state = DesktopSessionMode.demo;
      return;
    }
    state = DesktopSessionMode.linked;
  }

  /// L'ordinateur a été déconnecté (depuis le téléphone, par inactivité…).
  void onUnlinked() => state = DesktopSessionMode.unlinked;

  /// « Déconnecter cet ordinateur ».
  Future<void> logout() async {
    state = DesktopSessionMode.unlinked;
    await _ref.read(desktopLinkingServiceProvider).unlink();
  }
}

final desktopSessionProvider =
    StateNotifierProvider<DesktopSessionController, DesktopSessionMode>(
      (ref) => DesktopSessionController(ref),
    );

/// La case « Rester connecté » de l'écran du QR. Le contrat §13 ne la
/// porte pas : c'est une préférence locale de l'ordinateur — décochée, la
/// session sera effacée à la fermeture de l'application (à brancher avec la
/// vraie implémentation, qui détient les clés et la base locale).
final desktopStayConnectedProvider = StateProvider<bool>((ref) => true);

/// Vrai quand l'interface affiche des données de démonstration.
final desktopDemoModeProvider = Provider<bool>(
  (ref) => ref.watch(desktopSessionProvider) == DesktopSessionMode.demo,
);
