/// Le téléphone qui associe un ordinateur (Réglages > Appareils connectés)
/// — le contrat de docs/multi-appareil.md §13.2.
library;

import 'dart:async';

abstract interface class LinkedDevicesService {
  /// Les appareils du compte (GET /devices/linked), rafraîchis par
  /// évènements.
  Stream<List<LinkedDevice>> watch();

  /// Analyse du QR + réservation (claim). Lève [LinkScanException].
  Future<PhoneLinkRequest> beginLink(String qrRaw);

  /// Déverrouillage local exigé avant l'appel.
  Future<void> approve(PhoneLinkRequest request);
  Future<void> reject(PhoneLinkRequest request);

  /// Liste re-signée + révocation.
  Future<void> revoke(int deviceIndex);

  /// Principal, et association activée. Faux tant que le serveur ne sait
  /// pas associer un appareil : l'écran le dit, sans bouton « Connecter ».
  bool get canLink;
}

class PhoneLinkRequest {
  const PhoneLinkRequest({
    required this.linkId,
    required this.platform,
    required this.appVersion,
    required this.expiresAt,
    this.ipCountry,
  });

  final String linkId;

  /// macos | windows | linux
  final String platform;
  final String? ipCountry;
  final String appVersion;
  final DateTime expiresAt;
}

class LinkedDevice {
  const LinkedDevice({
    required this.deviceIndex,
    required this.role,
    required this.platform,
    required this.linkedAt,
    this.label,
    this.lastSeenAt,
    this.current = false,
  });

  final int deviceIndex;

  /// primary | companion
  final String role;
  final String platform;
  final String? label;
  final DateTime linkedAt;
  final DateTime? lastSeenAt;
  final bool current;

  bool get isPrimary => role == 'primary';
}

enum LinkScanError {
  invalidCode,
  expired,
  alreadyUsed,
  tooManyDevices,
  notPrimary,
  network,
}

class LinkScanException implements Exception {
  const LinkScanException(this.error);

  final LinkScanError error;

  @override
  String toString() => 'LinkScanException($error)';
}
