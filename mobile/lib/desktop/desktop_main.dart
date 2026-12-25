import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'desktop_app.dart';

/// Le démarrage de la version ordinateur (macOS, Windows, Linux).
///
/// Ce qui est VOLONTAIREMENT absent, comparé à `main()` du téléphone :
///
/// - **Firebase et les notifications push (FCM)** : pas de configuration
///   Firebase pour l'ordinateur, et `firebase_messaging` n'existe pas sous
///   Windows ni Linux. Les notifications de bureau viendront du socket de
///   la session associée.
/// - **Les barres système** (`SystemChrome`) : propres au téléphone.
/// - **Les services globaux** (pont d'appel natif, carnet d'adresses,
///   publication du trousseau de chiffrement…) : l'ordinateur ne publie
///   AUCUN trousseau tant que le protocole d'association n'existe pas (voir
///   core/devices/linking/desktop_linking_service.dart).
///
/// La taille de la fenêtre (1280 × 820 par défaut, 960 × 640 au minimum) est
/// réglée dans le code natif de chaque plateforme : macos/Runner/
/// MainFlutterWindow.swift, windows/runner/, linux/runner/.
Future<void> runDesktopApp() async {
  runApp(const ProviderScope(child: DesktopPokouApp()));
}
