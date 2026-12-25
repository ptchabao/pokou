import 'dart:convert';
import 'dart:typed_data';

import 'package:cryptography/cryptography.dart';

import 'e2ee_primitives.dart';

/// Le chiffrement des statuts au format « sk1 » : une clé par statut.
///
/// ── Pourquoi pas le cliquet des messages directs ─────────────────────────
///
/// Les statuts étaient scellés destinataire par destinataire avec la session
/// Double Ratchet. Une clé de cliquet ne sert qu'UNE fois : le clair n'était
/// gardé que dans le cache local, et dès que ce cache disparaissait
/// (réinstallation, cache vidé, autre appareil) le statut restait sous
/// cadenas pour toujours. L'auteur lui-même n'avait aucune copie.
///
/// ── Le principe ──────────────────────────────────────────────────────────
///
/// 1. Le contenu (texte, clés des médias, réglages d'affichage) est chiffré
///    UNE fois en AES-256-GCM avec une clé tirée pour ce statut seul.
/// 2. Cette clé de 32 octets est enveloppée pour chaque destinataire ET pour
///    l'auteur, avec la clé d'IDENTITÉ X25519 publiée (qui ne s'use pas) :
///    une clé éphémère + un second échange avec l'identité de l'auteur, qui
///    authentifie l'origine (seul l'auteur, ou le destinataire lui-même,
///    sait calculer `DH(identité auteur, identité destinataire)`).
///
/// On peut donc rouvrir un statut autant de fois qu'on veut tant que la clé
/// d'identité de l'appareil est la même. Ce que l'on perd par rapport au
/// cliquet : la confidentialité persistante PENDANT les 24 h du statut —
/// qui volerait la clé d'identité pourrait relire les statuts encore en
/// ligne. C'est le compromis de tous les « sealed box » (et des statuts de
/// WhatsApp) ; le serveur, lui, ne lit toujours rien.
abstract final class StatusKeyBox {
  static const encryption = 'sk1';

  /// Étiquettes de domaine : une enveloppe de clé ne peut pas être rejouée
  /// comme un contenu, ni l'inverse.
  static const _bodyLabel = 'pokou-status-body-v1';
  static const _keyLabel = 'pokou-status-key-v1';

  static const _macLength = 16;

  /// Chiffre le contenu d'un statut. Renvoie la clé (à envelopper) et le
  /// corps à téléverser une seule fois. L'auteur est lié au corps : un
  /// serveur ne peut pas présenter le contenu d'un autre auteur sous ce nom.
  static Future<({Uint8List key, Map<String, dynamic> body})> encryptBody(
    String plaintext, {
    required int authorId,
  }) async {
    final key = E2EEPrimitives.randomBytes(32);
    final iv = E2EEPrimitives.randomBytes(E2EEPrimitives.nonceLength);
    final sealed = await E2EEPrimitives.encrypt(
      utf8.encode(plaintext),
      key: key,
      nonce: iv,
      aad: utf8.encode('$_bodyLabel|$authorId'),
    );
    return (
      key: key,
      body: {
        'v': 1,
        'iv': base64.encode(iv),
        'ciphertext': base64.encode([...sealed.ciphertext, ...sealed.mac]),
      },
    );
  }

  /// Lève une exception explicite si le corps est altéré ou la clé fausse.
  static Future<String> decryptBody(
    Map<String, dynamic> body, {
    required List<int> key,
    required int authorId,
  }) async {
    if (body['v'] != 1) {
      throw StatusKeyBoxException('version de corps inconnue (${body['v']})');
    }
    final iv = base64.decode(body['iv'] as String);
    final blob = base64.decode(body['ciphertext'] as String);
    if (blob.length < _macLength) {
      throw const StatusKeyBoxException('corps tronqué');
    }
    try {
      final clear = await E2EEPrimitives.decrypt(
        blob.sublist(0, blob.length - _macLength),
        mac: blob.sublist(blob.length - _macLength),
        key: key,
        nonce: iv,
        aad: utf8.encode('$_bodyLabel|$authorId'),
      );
      return utf8.decode(clear);
    } on SecretBoxAuthenticationError {
      throw const StatusKeyBoxException(
        'corps refusé (clé du statut fausse ou contenu altéré)',
      );
    }
  }

  /// Enveloppe [statusKey] pour le détenteur de [recipientIdentity] (qui peut
  /// être l'auteur lui-même : il passe alors sa propre clé publique).
  static Future<({String ciphertext, Map<String, dynamic> envelope})> wrapKey(
    List<int> statusKey, {
    required SimpleKeyPair authorIdentity,
    required int authorId,
    required List<int> recipientIdentity,
  }) async {
    final ephemeral = await E2EEPrimitives.generateExchangeKeyPair();
    final ephemeralPublic = (await ephemeral.extractPublicKey()).bytes;
    final kek = await _kek(
      first: await E2EEPrimitives.sharedSecret(ephemeral, recipientIdentity),
      second: await E2EEPrimitives.sharedSecret(
        authorIdentity,
        recipientIdentity,
      ),
      ephemeralPublic: ephemeralPublic,
      recipientIdentity: recipientIdentity,
      authorId: authorId,
    );
    final iv = E2EEPrimitives.randomBytes(E2EEPrimitives.nonceLength);
    final sealed = await E2EEPrimitives.encrypt(
      statusKey,
      key: kek,
      nonce: iv,
      aad: utf8.encode(_keyLabel),
    );
    return (
      ciphertext: base64.encode([...sealed.ciphertext, ...sealed.mac]),
      envelope: {
        'v': 1,
        'epk': base64.encode(ephemeralPublic),
        'iv': base64.encode(iv),
      },
    );
  }

  /// Ouvre l'enveloppe de clé avec SA clé d'identité ([myIdentity]) et la clé
  /// d'identité publiée de l'auteur ([authorIdentity]). Ne consomme rien :
  /// peut être rappelée à chaque chargement du fil.
  static Future<Uint8List> unwrapKey({
    required Map<String, dynamic> envelope,
    required String ciphertext,
    required SimpleKeyPair myIdentity,
    required List<int> authorIdentity,
    required int authorId,
  }) async {
    if (envelope['v'] != 1) {
      throw StatusKeyBoxException(
        'version d\'enveloppe inconnue (${envelope['v']})',
      );
    }
    final ephemeralPublic = base64.decode(envelope['epk'] as String);
    final iv = base64.decode(envelope['iv'] as String);
    final blob = base64.decode(ciphertext);
    if (blob.length != 32 + _macLength) {
      throw const StatusKeyBoxException(
        'enveloppe de clé de taille inattendue',
      );
    }
    final myPublic = (await myIdentity.extractPublicKey()).bytes;
    final kek = await _kek(
      first: await E2EEPrimitives.sharedSecret(myIdentity, ephemeralPublic),
      second: await E2EEPrimitives.sharedSecret(myIdentity, authorIdentity),
      ephemeralPublic: ephemeralPublic,
      recipientIdentity: myPublic,
      authorId: authorId,
    );
    try {
      final key = await E2EEPrimitives.decrypt(
        blob.sublist(0, 32),
        mac: blob.sublist(32),
        key: kek,
        nonce: iv,
        aad: utf8.encode(_keyLabel),
      );
      return Uint8List.fromList(key);
    } on SecretBoxAuthenticationError {
      // Cause la plus probable : l'une des deux identités a changé depuis la
      // publication (réinstallation chez l'auteur ou chez nous).
      throw const StatusKeyBoxException(
        'enveloppe de clé refusée (identité de l\'auteur ou du destinataire '
        'changée depuis la publication ?)',
        envelopeRefused: true,
      );
    }
  }

  /// La clé qui scelle l'enveloppe. Le sel lie la clé éphémère ET
  /// l'identité visée : une enveloppe ne peut pas être resservie à un autre
  /// destinataire.
  static Future<List<int>> _kek({
    required List<int> first,
    required List<int> second,
    required List<int> ephemeralPublic,
    required List<int> recipientIdentity,
    required int authorId,
  }) => E2EEPrimitives.derive(
    [...first, ...second],
    info: '$_keyLabel|$authorId',
    salt: [...ephemeralPublic, ...recipientIdentity],
  );
}

/// Un statut sk1 qui ne s'ouvre pas — le message dit POURQUOI, pour le
/// journal (voir StatusRepository._openStatus).
class StatusKeyBoxException implements Exception {
  const StatusKeyBoxException(this.message, {this.envelopeRefused = false});
  final String message;

  /// L'enveloppe est bien formée mais ne s'ouvre pas avec nos clés : l'une
  /// des deux identités a changé depuis la publication. C'est le cas que
  /// répare une demande de ré-enveloppe (voir status_rewrap.dart).
  final bool envelopeRefused;
  @override
  String toString() => 'StatusKeyBoxException: $message';
}
