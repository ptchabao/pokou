import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/linking/device_linking.dart';
import '../core/linking/linking_flags.dart';
import '../core/linking/linking_providers.dart';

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

  /// Le service d'association a rendu une session.
  void onLinked(LinkedSession session) {
    if (session.isDemo) {
      // Une session factice ne mène qu'à la démo — et jamais en release,
      // où le service factice n'existe de toute façon pas.
      if (!kReleaseMode) state = DesktopSessionMode.demo;
      return;
    }
    state = DesktopSessionMode.linked;
  }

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

/// Vrai quand l'interface affiche des données de démonstration.
final desktopDemoModeProvider = Provider<bool>(
  (ref) => ref.watch(desktopSessionProvider) == DesktopSessionMode.demo,
);
