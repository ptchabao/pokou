import 'dart:convert';
import 'dart:typed_data';

import 'package:cryptography/cryptography.dart';

import 'e2ee_primitives.dart';

/// `gsk2` : les clés d'expéditeur des groupes Pokou, version 2.
///
/// Construction maison sur `package:cryptography` (Apache-2.0), d'après le
/// PRINCIPE publié des Sender Keys de Signal : chaque expéditeur (et, demain,
/// chaque appareil) tient une chaîne de clés symétriques par groupe et par
/// époque, la remet une fois à chaque membre par la session à deux, puis
/// chiffre chaque message une seule fois pour tout le groupe et le signe.
/// Aucune ligne n'en est reprise d'une implémentation existante.
///
/// Spécification complète, dérivation et modèle de menace :
/// docs/e2ee-group-messages.md §3. En résumé :
///
/// - chaîne : `CK(i+1) = HMAC-SHA256(CK(i), 0x02)`, graine du message
///   `MS(i) = HMAC-SHA256(CK(i), 0x01)` ;
/// - clé du message : `HKDF-SHA256(MS(i), sel vide,
///   "pokou-gsk2/message-key" || AD, 32)` ;
/// - AES-256-GCM, nonce aléatoire de 12 octets, données associées `AD` =
///   groupe, époque, expéditeur, appareil, identifiant de clé, index ;
/// - signature Ed25519 de l'en-tête et du chiffré, avec une clé propre à la
///   distribution.
class Gsk2 {
  Gsk2._();

  /// Premier octet de tout message `gsk2`. Les messages 1.42 commencent par
  /// 0x33 : les deux formats se distinguent sans ambiguïté.
  static const version = 0x02;

  /// Un message plus de 2000 crans devant la chaîne est refusé : sans
  /// borne, un message forgé (ou un index énorme) ferait calculer des
  /// millions de clés.
  static const maxForwardJump = 2000;

  /// Clés sautées gardées par chaîne, pour les messages arrivés dans le
  /// désordre. Au-delà, les plus anciennes sont effacées.
  static const maxSkippedKeys = 2000;

  /// Dernier index utilisable (u32, la valeur maximale est réservée).
  static const maxIndex = 0xfffffffe;

  static const nonceLength = 12;
  static const headerLength = 1 + 2 + 4 + 4 + nonceLength;
  static const tagLength = 16;
  static const signatureLength = 64;
  static const distributionLength = 1 + 2 + 4 + 4 + 32 + 32;

  static const _adLabel = 'pokou-gsk2';
  static const _keyLabel = 'pokou-gsk2/message-key';
  static const _signatureLabel = 'pokou-gsk2/signature';

  static final _ed25519 = Ed25519();
  static final _aes = AesGcm.with256bits(nonceLength: nonceLength);
  static final _hkdf = Hkdf(hmac: Hmac.sha256(), outputLength: 32);

  /// Les données associées d'un message : rien n'y voyage, chaque côté les
  /// reconstruit. Un message déplacé vers un autre groupe, une autre époque
  /// ou un autre expéditeur, ou dont l'index est changé, ne s'ouvre pas.
  ///
  /// `"pokou-gsk2" || version u8 || groupe u64 || époque u64 ||
  /// expéditeur u64 || appareil u16 || clé u32 || index u32` (gros-boutiste).
  static Uint8List associatedData(
    Gsk2Context context, {
    required int deviceIndex,
    required int keyId,
    required int index,
  }) {
    final out = BytesBuilder(copy: false)
      ..add(ascii.encode(_adLabel))
      ..addByte(version)
      ..add(_u64(context.groupId))
      ..add(_u64(context.epoch))
      ..add(_u64(context.senderId))
      ..add(_u16(deviceIndex))
      ..add(_u32(keyId))
      ..add(_u32(index));
    return out.toBytes();
  }

  // ── Distribution ──────────────────────────────────────────────────────

  /// Une chaîne propre neuve : clé de chaîne et graine de signature tirées
  /// au hasard, index 0.
  static Future<Gsk2Chain> createOwn({
    int deviceIndex = 0,
    Uint8List Function(int length)? randomBytes,
  }) async {
    final random = randomBytes ?? E2EEPrimitives.randomBytes;
    final seed = random(32);
    final pair = await _ed25519.newKeyPairFromSeed(seed);
    final idBytes = random(4);
    return Gsk2Chain(
      deviceIndex: deviceIndex,
      keyId: _readU32(idBytes, 0),
      index: 0,
      chainKey: random(32),
      signingKey: (await pair.extractPublicKey()).bytes,
      signingSeed: seed,
    );
  }

  /// `version u8 || appareil u16 || clé u32 || index u32 || CK 32 ||
  /// clé publique Ed25519 32` = 75 octets. Ne contient jamais la graine de
  /// signature ni les clés sautées.
  static Uint8List serializeDistribution(Gsk2Chain chain) {
    final out = BytesBuilder(copy: false)
      ..addByte(version)
      ..add(_u16(chain.deviceIndex))
      ..add(_u32(chain.keyId))
      ..add(_u32(chain.index))
      ..add(chain.chainKey)
      ..add(chain.signingKey);
    return out.toBytes();
  }

  static Gsk2Chain parseDistribution(List<int> bytes) {
    if (bytes.length != distributionLength || bytes[0] != version) {
      throw const FormatException('gsk2 distribution');
    }
    return Gsk2Chain(
      deviceIndex: (bytes[1] << 8) | bytes[2],
      keyId: _readU32(bytes, 3),
      index: _readU32(bytes, 7),
      chainKey: bytes.sublist(11, 43),
      signingKey: bytes.sublist(43, 75),
    );
  }

  // ── Messages ──────────────────────────────────────────────────────────

  /// L'appareil, la clé et l'index annoncés par [message], sans vérifier.
  static ({int deviceIndex, int keyId, int index}) headerOf(List<int> message) {
    if (message.length < headerLength + tagLength + signatureLength ||
        message[0] != version) {
      throw const FormatException('gsk2 message');
    }
    return (
      deviceIndex: (message[1] << 8) | message[2],
      keyId: _readU32(message, 3),
      index: _readU32(message, 7),
    );
  }

  /// Chiffre [plaintext] avec la chaîne PROPRE [chain]. Renvoie le message
  /// et la chaîne avancée, à enregistrer AVANT d'envoyer le message.
  ///
  /// [nonce] n'est fourni que par les vecteurs de test.
  static Future<({Uint8List message, Gsk2Chain chain})> encrypt(
    Gsk2Chain chain,
    Gsk2Context context,
    List<int> plaintext, {
    List<int>? nonce,
  }) async {
    final seed = chain.signingSeed;
    if (seed == null) throw StateError('Not an own gsk2 sender key');
    final index = chain.index;
    if (index > maxIndex) throw StateError('gsk2 chain exhausted');
    final step = await E2EEPrimitives.ratchet(chain.chainKey);
    final ad = associatedData(
      context,
      deviceIndex: chain.deviceIndex,
      keyId: chain.keyId,
      index: index,
    );
    final key = await _messageKey(step.messageKey, ad);
    final iv = nonce ?? E2EEPrimitives.randomBytes(nonceLength);
    if (iv.length != nonceLength) throw ArgumentError('nonce');
    final box = await _aes.encrypt(
      plaintext,
      secretKey: SecretKey(key),
      nonce: iv,
      aad: ad,
    );
    final body = BytesBuilder(copy: false)
      ..addByte(version)
      ..add(_u16(chain.deviceIndex))
      ..add(_u32(chain.keyId))
      ..add(_u32(index))
      ..add(iv)
      ..add(box.cipherText)
      ..add(box.mac.bytes);
    final bodyBytes = body.toBytes();
    final signature = await _ed25519.sign(
      _signatureInput(ad, bodyBytes),
      keyPair: await _ed25519.newKeyPairFromSeed(seed),
    );
    return (
      message: Uint8List.fromList([...bodyBytes, ...signature.bytes]),
      chain: chain.copyWith(
        index: index + 1,
        chainKey: Uint8List.fromList(step.nextChainKey),
      ),
    );
  }

  /// Vérifie puis déchiffre [message] avec la chaîne [chain] d'un autre
  /// membre. Renvoie le clair et la chaîne avancée ; [chain] n'est pas
  /// modifiée, l'appelant n'enregistre la nouvelle qu'en cas de succès.
  ///
  /// Ordre : signature d'abord (un message forgé ne fait avancer aucune
  /// chaîne), puis index (rejeu, saut trop grand), puis AEAD.
  static Future<({Uint8List plaintext, Gsk2Chain chain})> decrypt(
    Gsk2Chain chain,
    Gsk2Context context,
    List<int> message,
  ) async {
    final header = headerOf(message);
    if (header.deviceIndex != chain.deviceIndex ||
        header.keyId != chain.keyId) {
      throw const FormatException('gsk2 key mismatch');
    }
    final bodyBytes = message.sublist(0, message.length - signatureLength);
    final signature = message.sublist(message.length - signatureLength);
    final ad = associatedData(
      context,
      deviceIndex: header.deviceIndex,
      keyId: header.keyId,
      index: header.index,
    );
    final bool valid;
    try {
      valid = await _ed25519.verify(
        _signatureInput(ad, bodyBytes),
        signature: Signature(
          signature,
          publicKey: SimplePublicKey(
            chain.signingKey,
            type: KeyPairType.ed25519,
          ),
        ),
      );
    } catch (_) {
      throw const GroupMessageRejected('signature');
    }
    if (!valid) throw const GroupMessageRejected('signature');

    final step = await advanceSymmetricChain(
      chainKey: chain.chainKey,
      next: chain.index,
      target: header.index,
      skipped: chain.skipped,
    );
    final key = await _messageKey(step.messageSeed, ad);
    final nonce = bodyBytes.sublist(headerLength - nonceLength, headerLength);
    final sealed = bodyBytes.sublist(headerLength);
    final List<int> clear;
    try {
      clear = await _aes.decrypt(
        SecretBox(
          sealed.sublist(0, sealed.length - tagLength),
          nonce: nonce,
          mac: Mac(sealed.sublist(sealed.length - tagLength)),
        ),
        secretKey: SecretKey(key),
        aad: ad,
      );
    } catch (_) {
      throw const GroupMessageRejected('ciphertext');
    }
    return (
      plaintext: Uint8List.fromList(clear),
      chain: chain.copyWith(
        index: step.next,
        chainKey: step.chainKey,
        skipped: step.skipped,
      ),
    );
  }

  static Future<List<int>> _messageKey(List<int> seed, List<int> ad) async {
    final key = await _hkdf.deriveKey(
      secretKey: SecretKey(seed),
      nonce: const [],
      info: [...utf8.encode(_keyLabel), ...ad],
    );
    return key.extractBytes();
  }

  static List<int> _signatureInput(List<int> ad, List<int> body) => [
    ...utf8.encode(_signatureLabel),
    ...ad,
    ...body,
  ];
}

/// Où un message de groupe a été écrit : ce qui entre dans ses données
/// associées sans voyager avec lui.
class Gsk2Context {
  const Gsk2Context({
    required this.groupId,
    required this.epoch,
    required this.senderId,
  });

  final int groupId;
  final int epoch;
  final int senderId;
}

/// Une chaîne `gsk2` : celle d'un autre membre (clé publique de signature
/// seule) ou la sienne ([signingSeed]).
class Gsk2Chain {
  Gsk2Chain({
    required this.deviceIndex,
    required this.keyId,
    required this.index,
    required List<int> chainKey,
    required List<int> signingKey,
    List<int>? signingSeed,
    Map<int, Uint8List>? skipped,
  }) : chainKey = Uint8List.fromList(chainKey),
       signingKey = Uint8List.fromList(signingKey),
       signingSeed = signingSeed == null
           ? null
           : Uint8List.fromList(signingSeed),
       skipped = skipped ?? const {} {
    if (this.chainKey.length != 32 || this.signingKey.length != 32) {
      throw const FormatException('gsk2 key length');
    }
    if (deviceIndex < 0 || deviceIndex > 0xffff) {
      throw const FormatException('gsk2 device index');
    }
  }

  final int deviceIndex;
  final int keyId;

  /// Index du PROCHAIN message de la chaîne.
  final int index;
  final Uint8List chainKey;
  final Uint8List signingKey;
  final Uint8List? signingSeed;
  final Map<int, Uint8List> skipped;

  Gsk2Chain copyWith({
    int? index,
    Uint8List? chainKey,
    Map<int, Uint8List>? skipped,
  }) => Gsk2Chain(
    deviceIndex: deviceIndex,
    keyId: keyId,
    index: index ?? this.index,
    chainKey: chainKey ?? this.chainKey,
    signingKey: signingKey,
    signingSeed: signingSeed,
    skipped: skipped ?? this.skipped,
  );

  Map<String, dynamic> toJson() => {
    'dev': deviceIndex,
    'id': keyId,
    'i': index,
    'ck': base64.encode(chainKey),
    'sk': base64.encode(signingKey),
    if (signingSeed != null) 'seed': base64.encode(signingSeed!),
    'skip': {
      for (final e in skipped.entries) '${e.key}': base64.encode(e.value),
    },
  };

  static Gsk2Chain fromJson(Map<String, dynamic> json) => Gsk2Chain(
    deviceIndex: json['dev'] as int,
    keyId: json['id'] as int,
    index: json['i'] as int,
    chainKey: base64.decode(json['ck'] as String),
    signingKey: base64.decode(json['sk'] as String),
    signingSeed: json['seed'] is String
        ? base64.decode(json['seed'] as String)
        : null,
    skipped: {
      for (final e
          in (json['skip'] as Map<String, dynamic>? ?? const {}).entries)
        int.parse(e.key): base64.decode(e.value as String),
    },
  );
}

/// Un message de groupe refusé : signature fausse, chiffré ou données
/// associées altérés, index déjà consommé (rejeu) ou trop loin devant.
class GroupMessageRejected implements Exception {
  const GroupMessageRejected(this.reason);
  final String reason;
  @override
  String toString() => 'GroupMessageRejected: $reason';
}

/// Fait avancer une chaîne symétrique jusqu'au message [target], commune à
/// `gsk2` et au format 1.42 (mêmes constantes 0x01 / 0x02).
///
/// - [target] < [next] : la graine doit être parmi les clés sautées, et en
///   est retirée ; sinon c'est un rejeu, refusé ;
/// - [target] ≥ [next] : les graines des index sautés sont gardées (au plus
///   [maxSkipped], les plus anciennes partent), et la chaîne repart après
///   [target]. Un saut de plus de [maxForwardJump] est refusé.
///
/// Rien n'est modifié en place : le résultat est une NOUVELLE chaîne.
Future<
  ({
    List<int> messageSeed,
    Uint8List chainKey,
    int next,
    Map<int, Uint8List> skipped,
  })
>
advanceSymmetricChain({
  required Uint8List chainKey,
  required int next,
  required int target,
  required Map<int, Uint8List> skipped,
  int maxForwardJump = Gsk2.maxForwardJump,
  int maxSkipped = Gsk2.maxSkippedKeys,
}) async {
  if (target < next) {
    final seed = skipped[target];
    if (seed == null) throw const GroupMessageRejected('replayed');
    return (
      messageSeed: seed,
      chainKey: chainKey,
      next: next,
      skipped: Map.of(skipped)..remove(target),
    );
  }
  if (target - next > maxForwardJump) {
    throw const GroupMessageRejected('too far ahead');
  }
  final kept = Map.of(skipped);
  var key = chainKey;
  for (var i = next; i < target; i++) {
    final step = await E2EEPrimitives.ratchet(key);
    kept[i] = Uint8List.fromList(step.messageKey);
    key = Uint8List.fromList(step.nextChainKey);
  }
  final step = await E2EEPrimitives.ratchet(key);
  if (kept.length > maxSkipped) {
    final indexes = kept.keys.toList()..sort();
    for (var i = 0; i < indexes.length - maxSkipped; i++) {
      kept.remove(indexes[i]);
    }
  }
  return (
    messageSeed: step.messageKey,
    chainKey: Uint8List.fromList(step.nextChainKey),
    next: target + 1,
    skipped: kept,
  );
}

Uint8List _u16(int v) => Uint8List.fromList([(v >> 8) & 0xff, v & 0xff]);

Uint8List _u32(int v) => Uint8List.fromList([
  (v >> 24) & 0xff,
  (v >> 16) & 0xff,
  (v >> 8) & 0xff,
  v & 0xff,
]);

/// Gros-boutiste sur 8 octets, sans `ByteData.setUint64` (absent du web) :
/// les identifiants Pokou tiennent dans 53 bits.
Uint8List _u64(int v) {
  if (v < 0) throw ArgumentError.value(v, 'u64');
  final high = v ~/ 0x100000000;
  final low = v % 0x100000000;
  return Uint8List.fromList([..._u32(high), ..._u32(low)]);
}

int _readU32(List<int> b, int o) =>
    (b[o] << 24) | (b[o + 1] << 16) | (b[o + 2] << 8) | b[o + 3];
