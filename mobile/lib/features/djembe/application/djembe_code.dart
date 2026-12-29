import 'dart:convert';

import 'package:crypto/crypto.dart';

/// Le code tournant d'un billet Djembé (DJB-03), calculé SANS réseau.
///
/// Le même calcul que le serveur (backend/app/services/djembe/rules.py) :
/// `DJB1:{billet}:{fenêtre}:{HMAC-SHA256(secret, "billet:fenêtre")[0:12]}`,
/// une fenêtre de 30 secondes. Le secret n'est connu que du serveur, du
/// détenteur actuel du billet et du contrôle des entrées du spectacle : une
/// capture d'écran ne passe plus à la fenêtre suivante, et un billet donné
/// change de secret.
abstract final class DjembeCode {
  static const prefix = 'DJB1';
  static const windowSeconds = 30;
  static const tolerance = 1;

  static final _pattern = RegExp(
    r'^DJB1:(\d{1,12}):(\d{1,12}):([0-9a-f]{12})$',
  );

  static int windowAt(DateTime at) =>
      at.toUtc().millisecondsSinceEpoch ~/ 1000 ~/ windowSeconds;

  static String otp(String secretHex, int ticketId, int window) {
    final key = _hexBytes(secretHex);
    final digest = Hmac(sha256, key).convert(utf8.encode('$ticketId:$window'));
    return digest.toString().substring(0, 12);
  }

  static String codeAt(String secretHex, int ticketId, DateTime at) {
    final window = windowAt(at);
    return '$prefix:$ticketId:$window:${otp(secretHex, ticketId, window)}';
  }

  /// Les secondes qui restent avant le prochain code.
  static int secondsLeft(DateTime at) =>
      windowSeconds -
      (at.toUtc().millisecondsSinceEpoch ~/ 1000) % windowSeconds;

  static ({int ticketId, int window, String otp})? parse(String raw) {
    final match = _pattern.firstMatch(raw.trim());
    if (match == null) return null;
    return (
      ticketId: int.parse(match.group(1)!),
      window: int.parse(match.group(2)!),
      otp: match.group(3)!,
    );
  }

  /// Vrai si [raw] est le code du billet pour la fenêtre en cours (à une
  /// fenêtre près) : c'est la vérification du contrôle hors ligne.
  static bool matches(String secretHex, String raw, DateTime now) {
    final parsed = parse(raw);
    if (parsed == null) return false;
    if ((windowAt(now) - parsed.window).abs() > tolerance) return false;
    return otp(secretHex, parsed.ticketId, parsed.window) == parsed.otp;
  }

  static List<int> _hexBytes(String hex) => [
    for (var i = 0; i + 1 < hex.length; i += 2)
      int.parse(hex.substring(i, i + 2), radix: 16),
  ];
}
