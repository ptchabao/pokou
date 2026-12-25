import 'dart:convert';
import 'dart:typed_data';

import 'package:cryptography/cryptography.dart';

import 'e2ee_primitives.dart';
import 'gsk2.dart' show GroupMessageRejected, advanceSymmetricChain;

/// Le format « Sender Key » des applications 1.42 et antérieures, relu ET
/// écrit sans la bibliothèque GPL qui le produisait.
///
/// **Conception en salle blanche.** Ce fichier a été écrit d'après la
/// description publique du format de message Sender Key de Signal (messages
/// protobuf `SenderKeyMessage`, `SenderKeyDistributionMessage` et
/// `SenderKeyRecordStructure`, dérivation HKDF « WhisperGroup », signatures
/// XEdDSA, voir docs/e2ee-group-messages.md §4), puis vérifié en boîte noire
/// contre des octets produits par l'appli 1.42 (vecteurs figés dans
/// test/core/crypto/legacy_sender_key_test.dart). Le code source de
/// `libsignal_protocol_dart` n'a été ni lu ni recopié.
///
/// Il ne sert qu'à la TRANSITION : lire ce qu'envoient encore les 1.42, et
/// leur écrire tant qu'un membre du groupe n'annonce pas `gsk2` (voir
/// group_sender_keys.dart). Il est voué à disparaître avec la version
/// minimale qui exclura 1.42.
class LegacySenderKey {
  LegacySenderKey._();

  /// Octet de version des messages 1.42 : (3 << 4) | 3. Le premier octet de
  /// tout chiffré 1.42, ce qui le distingue de `gsk2` (0x02).
  static const version = 0x33;

  /// Au-delà, un saut d'index est refusé (même borne que 1.42).
  static const maxForwardJump = 2000;

  /// Clés de message sautées gardées par chaîne (les plus anciennes partent).
  static const maxSkippedKeys = 2000;

  static const _signatureLength = 64;
  static const _djbType = 0x05;
  static final _hkdf48 = Hkdf(hmac: Hmac.sha256(), outputLength: 48);
  static final _cbc = AesCbc.with256bits(macAlgorithm: MacAlgorithm.empty);
  static final _ed25519 = Ed25519();

  // ── Distribution ──────────────────────────────────────────────────────

  /// Lit un `SenderKeyDistributionMessage` (octet de version, puis protobuf
  /// `{1: id, 2: iteration, 3: chainKey, 4: signingKey}`).
  static LegacyChain parseDistribution(List<int> bytes) {
    if (bytes.isEmpty || bytes[0] != version) {
      throw const FormatException('Legacy distribution version');
    }
    final fields = _Proto.decode(bytes.sublist(1));
    final id = fields.varint(1);
    final iteration = fields.varint(2) ?? 0;
    final chainKey = fields.bytes(3);
    final signingKey = fields.bytes(4);
    if (id == null || chainKey == null || chainKey.length != 32) {
      throw const FormatException('Legacy distribution fields');
    }
    return LegacyChain(
      keyId: id,
      iteration: iteration,
      chainKey: chainKey,
      signingKey: _montgomeryFromDjb(signingKey),
    );
  }

  static Uint8List serializeDistribution(LegacyChain chain) =>
      Uint8List.fromList([
        version,
        ...(_ProtoWriter()
              ..varint(1, chain.keyId)
              ..varint(2, chain.iteration)
              ..bytes(3, chain.chainKey)
              ..bytes(4, [_djbType, ...chain.signingKey]))
            .toBytes(),
      ]);

  // ── Enregistrement 1.42 (coffre) ──────────────────────────────────────

  /// Les chaînes d'un `SenderKeyRecordStructure` rangé par 1.42 :
  /// `{1: repeated state}`, state = `{1: id, 2: {1: iteration, 2: seed},
  /// 3: {1: public, 2: private}, 4: repeated {1: iteration, 2: seed}}`.
  /// Seule la partie publique est reprise : une clé privée 1.42 (la sienne)
  /// n'est plus jamais utilisée, la nouvelle appli en crée une autre.
  static List<LegacyChain> parseRecord(List<int> bytes) {
    final chains = <LegacyChain>[];
    for (final rawState in _Proto.decode(bytes).allBytes(1)) {
      final state = _Proto.decode(rawState);
      final id = state.varint(1);
      final chainRaw = state.bytes(2);
      final signingRaw = state.bytes(3);
      if (id == null || chainRaw == null || signingRaw == null) continue;
      final chain = _Proto.decode(chainRaw);
      final seed = chain.bytes(2);
      final public = _Proto.decode(signingRaw).bytes(1);
      if (seed == null || seed.length != 32 || public == null) continue;
      final skipped = <int, Uint8List>{};
      for (final rawKey in state.allBytes(4)) {
        final key = _Proto.decode(rawKey);
        final iteration = key.varint(1);
        final keySeed = key.bytes(2);
        if (iteration != null && keySeed != null && keySeed.length == 32) {
          skipped[iteration] = keySeed;
        }
      }
      chains.add(
        LegacyChain(
          keyId: id,
          iteration: chain.varint(1) ?? 0,
          chainKey: seed,
          signingKey: _montgomeryFromDjb(public),
          skipped: skipped,
        ),
      );
    }
    return chains;
  }

  // ── Messages ──────────────────────────────────────────────────────────

  /// Identifiant de la chaîne qui a produit [message], sans rien vérifier.
  static int keyIdOf(List<int> message) {
    if (message.length <= 1 + _signatureLength || message[0] != version) {
      throw const FormatException('Legacy group message version');
    }
    final id = _Proto.decode(
      message.sublist(1, message.length - _signatureLength),
    ).varint(1);
    if (id == null) throw const FormatException('Legacy group message id');
    return id;
  }

  /// Déchiffre [message] avec [chain]. Renvoie le clair et la chaîne
  /// AVANCÉE ; [chain] n'est pas modifiée, l'appelant n'enregistre la
  /// nouvelle qu'en cas de succès.
  static Future<({Uint8List plaintext, LegacyChain chain})> decrypt(
    LegacyChain chain,
    List<int> message,
  ) async {
    if (message.length <= 1 + _signatureLength || message[0] != version) {
      throw const FormatException('Legacy group message version');
    }
    final signed = message.sublist(0, message.length - _signatureLength);
    final signature = message.sublist(message.length - _signatureLength);
    if (!await _verify(chain.signingKey, signed, signature)) {
      throw const GroupMessageRejected('signature');
    }
    final fields = _Proto.decode(signed.sublist(1));
    final id = fields.varint(1);
    final iteration = fields.varint(2);
    final ciphertext = fields.bytes(3);
    if (id != chain.keyId || iteration == null || ciphertext == null) {
      throw const FormatException('Legacy group message fields');
    }
    final step = await advanceSymmetricChain(
      chainKey: chain.chainKey,
      next: chain.iteration,
      target: iteration,
      skipped: chain.skipped,
      maxForwardJump: maxForwardJump,
      maxSkipped: maxSkippedKeys,
    );
    final keys = await _messageKeys(step.messageSeed);
    final List<int> clear;
    try {
      clear = await _cbc.decrypt(
        SecretBox(ciphertext, nonce: keys.iv, mac: Mac.empty),
        secretKey: SecretKey(keys.cipherKey),
      );
    } catch (_) {
      throw const GroupMessageRejected('ciphertext');
    }
    return (
      plaintext: Uint8List.fromList(clear),
      chain: chain.copyWith(
        iteration: step.next,
        chainKey: step.chainKey,
        skipped: step.skipped,
      ),
    );
  }

  /// Chiffre [plaintext] au format 1.42 avec la chaîne PROPRE [chain]
  /// (créée par [createOwn]). Renvoie le message et la chaîne avancée, que
  /// l'appelant enregistre AVANT d'envoyer.
  static Future<({Uint8List message, LegacyChain chain})> encrypt(
    LegacyChain chain,
    List<int> plaintext,
  ) async {
    final seed = chain.signingSeed;
    if (seed == null) throw StateError('Not an own legacy sender key');
    final step = await E2EEPrimitives.ratchet(chain.chainKey);
    final keys = await _messageKeys(step.messageKey);
    final box = await _cbc.encrypt(
      plaintext,
      secretKey: SecretKey(keys.cipherKey),
      nonce: keys.iv,
    );
    final signed = [
      version,
      ...(_ProtoWriter()
            ..varint(1, chain.keyId)
            ..varint(2, chain.iteration)
            ..bytes(3, box.cipherText))
          .toBytes(),
    ];
    final signature = await _ed25519.sign(
      signed,
      keyPair: await _ed25519.newKeyPairFromSeed(seed),
    );
    return (
      message: Uint8List.fromList([...signed, ...signature.bytes]),
      chain: chain.copyWith(
        iteration: chain.iteration + 1,
        chainKey: Uint8List.fromList(step.nextChainKey),
      ),
    );
  }

  /// Une chaîne propre neuve. La clé de signature est une clé Ed25519
  /// ordinaire dont le point public a son bit de signe à 0 : publiée sous
  /// sa forme Montgomery, une appli 1.42 la convertit en ce même point et
  /// vérifie donc nos signatures Ed25519 standard (voir docs §4.3).
  static Future<LegacyChain> createOwn({
    Uint8List Function(int length)? randomBytes,
  }) async {
    final random = randomBytes ?? E2EEPrimitives.randomBytes;
    while (true) {
      final seed = random(32);
      final pair = await _ed25519.newKeyPairFromSeed(seed);
      final edwards = (await pair.extractPublicKey()).bytes;
      if (edwards[31] & 0x80 != 0) continue; // signe 1 : on retire
      final idBytes = random(4);
      final keyId =
          ((idBytes[0] & 0x7f) << 24) |
          (idBytes[1] << 16) |
          (idBytes[2] << 8) |
          idBytes[3];
      return LegacyChain(
        keyId: keyId,
        iteration: 0,
        chainKey: random(32),
        signingKey: edwardsToMontgomery(edwards),
        signingSeed: seed,
      );
    }
  }

  // ── Dérivation ────────────────────────────────────────────────────────

  static Future<({List<int> iv, List<int> cipherKey})> _messageKeys(
    List<int> seed,
  ) async {
    final derived = await (await _hkdf48.deriveKey(
      secretKey: SecretKey(seed),
      nonce: const [],
      info: utf8.encode('WhisperGroup'),
    )).extractBytes();
    return (iv: derived.sublist(0, 16), cipherKey: derived.sublist(16, 48));
  }

  // ── Signatures (XEdDSA, côté vérification) ────────────────────────────

  static final _p = (BigInt.one << 255) - BigInt.from(19);

  /// Vérifie une signature 1.42 : la clé publique Montgomery `u` est
  /// convertie en point d'Edwards (`y = (u - 1) / (u + 1)`), le bit de
  /// signe étant porté par le bit de poids fort du dernier octet de la
  /// signature, puis la signature est vérifiée en Ed25519 standard.
  static Future<bool> _verify(
    List<int> montgomery,
    List<int> message,
    List<int> signature,
  ) async {
    if (signature.length != _signatureLength) return false;
    final Uint8List edwards;
    try {
      edwards = montgomeryToEdwards(montgomery);
    } on FormatException {
      return false;
    }
    final sig = Uint8List.fromList(signature);
    edwards[31] |= sig[63] & 0x80;
    sig[63] &= 0x7f;
    try {
      return await _ed25519.verify(
        message,
        signature: Signature(
          sig,
          publicKey: SimplePublicKey(edwards, type: KeyPairType.ed25519),
        ),
      );
    } catch (_) {
      return false;
    }
  }

  /// `y = (u - 1) / (u + 1) mod p`, encodé en 32 octets petit-boutiste,
  /// bit de signe à 0.
  static Uint8List montgomeryToEdwards(List<int> montgomery) {
    if (montgomery.length != 32) {
      throw const FormatException('Montgomery key length');
    }
    final masked = Uint8List.fromList(montgomery)..[31] &= 0x7f;
    final u = _decodeLe(masked);
    if (u >= _p || u == _p - BigInt.one) {
      throw const FormatException('Montgomery key out of range');
    }
    final y = ((u - BigInt.one) * (u + BigInt.one).modInverse(_p)) % _p;
    return _encodeLe(y);
  }

  /// `u = (1 + y) / (1 - y) mod p` pour une clé publique Ed25519.
  static Uint8List edwardsToMontgomery(List<int> edwards) {
    if (edwards.length != 32) {
      throw const FormatException('Edwards key length');
    }
    final masked = Uint8List.fromList(edwards)..[31] &= 0x7f;
    final y = _decodeLe(masked);
    if (y >= _p || y == BigInt.one) {
      throw const FormatException('Edwards key out of range');
    }
    final u = ((BigInt.one + y) * (BigInt.one - y).modInverse(_p)) % _p;
    return _encodeLe(u);
  }

  static BigInt _decodeLe(List<int> bytes) {
    var value = BigInt.zero;
    for (var i = bytes.length - 1; i >= 0; i--) {
      value = (value << 8) | BigInt.from(bytes[i]);
    }
    return value;
  }

  static Uint8List _encodeLe(BigInt value) {
    final out = Uint8List(32);
    var v = value;
    final mask = BigInt.from(0xff);
    for (var i = 0; i < 32; i++) {
      out[i] = (v & mask).toInt();
      v >>= 8;
    }
    return out;
  }

  static Uint8List _montgomeryFromDjb(List<int>? key) {
    if (key == null) throw const FormatException('Legacy signing key');
    if (key.length == 33 && key[0] == _djbType) {
      return Uint8List.fromList(key.sublist(1));
    }
    if (key.length == 32) return Uint8List.fromList(key);
    throw const FormatException('Legacy signing key');
  }
}

/// Une chaîne 1.42 : celle d'un autre membre (clé de signature publique
/// seule) ou la sienne ([signingSeed], graine Ed25519).
class LegacyChain {
  LegacyChain({
    required this.keyId,
    required this.iteration,
    required List<int> chainKey,
    required List<int> signingKey,
    List<int>? signingSeed,
    Map<int, Uint8List>? skipped,
  }) : chainKey = Uint8List.fromList(chainKey),
       signingKey = Uint8List.fromList(signingKey),
       signingSeed = signingSeed == null
           ? null
           : Uint8List.fromList(signingSeed),
       skipped = skipped ?? const {};

  final int keyId;
  final int iteration;
  final Uint8List chainKey;

  /// Clé publique de signature, forme Montgomery (32 octets, sans 0x05).
  final Uint8List signingKey;
  final Uint8List? signingSeed;
  final Map<int, Uint8List> skipped;

  LegacyChain copyWith({
    int? iteration,
    Uint8List? chainKey,
    Map<int, Uint8List>? skipped,
  }) => LegacyChain(
    keyId: keyId,
    iteration: iteration ?? this.iteration,
    chainKey: chainKey ?? this.chainKey,
    signingKey: signingKey,
    signingSeed: signingSeed,
    skipped: skipped ?? this.skipped,
  );

  Map<String, dynamic> toJson() => {
    'id': keyId,
    'it': iteration,
    'ck': base64.encode(chainKey),
    'sk': base64.encode(signingKey),
    if (signingSeed != null) 'seed': base64.encode(signingSeed!),
    'skip': {
      for (final e in skipped.entries) '${e.key}': base64.encode(e.value),
    },
  };

  static LegacyChain fromJson(Map<String, dynamic> json) => LegacyChain(
    keyId: json['id'] as int,
    iteration: json['it'] as int,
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

/// Lecture protobuf minimale : varints (type 0) et champs délimités
/// (type 2) ; les types 1 et 5 sont sautés.
class _Proto {
  _Proto._(this._varints, this._bytes);

  final Map<int, int> _varints;
  final Map<int, List<Uint8List>> _bytes;

  int? varint(int field) => _varints[field];
  Uint8List? bytes(int field) => _bytes[field]?.last;
  List<Uint8List> allBytes(int field) => _bytes[field] ?? const [];

  static _Proto decode(List<int> data) {
    final varints = <int, int>{};
    final bytes = <int, List<Uint8List>>{};
    var offset = 0;
    int readVarint() {
      var result = 0;
      var shift = 0;
      while (true) {
        if (offset >= data.length || shift > 63) {
          throw const FormatException('Truncated varint');
        }
        final b = data[offset++];
        result |= (b & 0x7f) << shift;
        if (b & 0x80 == 0) return result;
        shift += 7;
      }
    }

    while (offset < data.length) {
      final tag = readVarint();
      final field = tag >> 3;
      switch (tag & 7) {
        case 0:
          varints[field] = readVarint();
        case 1:
          offset += 8;
        case 2:
          final length = readVarint();
          if (length < 0 || offset + length > data.length) {
            throw const FormatException('Truncated field');
          }
          (bytes[field] ??= []).add(
            Uint8List.fromList(data.sublist(offset, offset + length)),
          );
          offset += length;
        case 5:
          offset += 4;
        default:
          throw const FormatException('Unsupported wire type');
      }
      if (offset > data.length) throw const FormatException('Truncated');
    }
    return _Proto._(varints, bytes);
  }
}

class _ProtoWriter {
  final _out = BytesBuilder(copy: false);

  void _varint(int value) {
    var v = value;
    while (v >= 0x80) {
      _out.addByte((v & 0x7f) | 0x80);
      v >>= 7;
    }
    _out.addByte(v);
  }

  void varint(int field, int value) {
    _varint(field << 3);
    _varint(value);
  }

  void bytes(int field, List<int> value) {
    _varint((field << 3) | 2);
    _varint(value.length);
    _out.add(value);
  }

  Uint8List toBytes() => _out.toBytes();
}
