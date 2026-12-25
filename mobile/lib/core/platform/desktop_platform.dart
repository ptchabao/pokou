import 'package:flutter/foundation.dart';

/// Vrai sur macOS, Windows et Linux — l'application pour ordinateur.
///
/// Lu sur `defaultTargetPlatform`, et non sur `dart:io` `Platform` : les
/// tests tournent sur le Mac du développeur, où `Platform.isMacOS` vaut
/// `true`, alors que Flutter y simule un Android. Lire `Platform` aurait
/// basculé toute la suite de tests existante sur l'interface ordinateur.
/// `defaultTargetPlatform` suit la simulation, et un test peut la changer
/// (`debugDefaultTargetPlatformOverride`).
bool get isDesktopPlatform {
  if (kIsWeb) return false;
  return switch (defaultTargetPlatform) {
    TargetPlatform.macOS ||
    TargetPlatform.windows ||
    TargetPlatform.linux => true,
    _ => false,
  };
}

/// La touche de commande des raccourcis : ⌘ sur Mac, Ctrl ailleurs.
bool get usesMetaForShortcuts =>
    !kIsWeb && defaultTargetPlatform == TargetPlatform.macOS;
