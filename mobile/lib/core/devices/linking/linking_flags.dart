import 'package:flutter/foundation.dart';

/// Les drapeaux de compilation de l'association d'appareils et de la
/// version ordinateur.
///
/// Tous passent par `--dart-define`, et tous sont FORCÉS à `false` dans un
/// build release tant que le protocole n'est pas livré : aucun bouton
/// factice, aucune donnée de démonstration ne peut atteindre un utilisateur.
///
/// ```sh
/// # L'ordinateur, avec des données de démonstration marquées « démo » :
/// flutter run -d macos --dart-define=POKOU_DESKTOP_DEMO=true
///
/// # Le parcours QR complet, avec un service d'association factice :
/// flutter run -d macos --dart-define=POKOU_FAKE_LINKING=true
///
/// # L'entrée « Ordinateurs associés » des Réglages, sur le téléphone :
/// flutter run --dart-define=POKOU_LINKED_DEVICES=true
/// ```
abstract final class LinkingFlags {
  /// Passe à `true` le jour où le serveur sait associer un appareil. C'est
  /// le SEUL interrupteur qui ouvre l'entrée des Réglages en release.
  static const protocolShipped = false;

  static const _fakeRequested = bool.fromEnvironment('POKOU_FAKE_LINKING');
  static const _demoRequested = bool.fromEnvironment('POKOU_DESKTOP_DEMO');
  static const _entryRequested = bool.fromEnvironment('POKOU_LINKED_DEVICES');

  /// Service d'association factice (QR qui tourne, scan simulé).
  static bool get fakeLinking => _fakeRequested && !kReleaseMode;

  /// L'ordinateur s'ouvre directement sur des données de démonstration.
  static bool get desktopDemo => _demoRequested && !kReleaseMode;

  /// L'entrée « Ordinateurs associés » des Réglages du téléphone.
  static bool get linkedDevicesEntry =>
      protocolShipped || ((_entryRequested || _fakeRequested) && !kReleaseMode);
}
