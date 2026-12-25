import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import 'e2ee_primitives.dart';
import 'gsk2.dart';
import 'legacy_sender_key.dart';

/// Les deux formats de message de groupe que cette version sait écrire.
enum GroupKeyFormat {
  /// Format des applications 1.42 (voir legacy_sender_key.dart). Émis tant
  /// qu'un membre du groupe n'annonce pas `group-sender-key-v2`
  /// (E2EEService.groupGsk2Capability).
  legacy,

  /// `gsk2` (voir gsk2.dart).
  gsk2,
}

/// Où ranger les clés de groupe. Le coffre système en production, une
/// table en mémoire dans les tests.
abstract class GroupKeyStorage {
  Future<String?> read(String key);
  Future<void> write(String key, String value);
  Future<void> delete(String key);
}

class SecureGroupKeyStorage implements GroupKeyStorage {
  SecureGroupKeyStorage([FlutterSecureStorage? storage])
    : _storage = storage ?? const FlutterSecureStorage();

  final FlutterSecureStorage _storage;

  @override
  Future<String?> read(String key) => _storage.read(key: key);

  @override
  Future<void> write(String key, String value) =>
      _storage.write(key: key, value: value);

  @override
  Future<void> delete(String key) => _storage.delete(key: key);
}

class InMemoryGroupKeyStorage implements GroupKeyStorage {
  InMemoryGroupKeyStorage([Map<String, String>? values])
    : values = values ?? {};

  final Map<String, String> values;

  @override
  Future<String?> read(String key) async => values[key];

  @override
  Future<void> write(String key, String value) async => values[key] = value;

  @override
  Future<void> delete(String key) async => values.remove(key);
}

/// Aucune clé de cet expéditeur ne correspond au message : sa distribution
/// n'est pas (encore) arrivée ici.
class MissingGroupSenderKey implements Exception {
  const MissingGroupSenderKey();
  @override
  String toString() => 'MissingGroupSenderKey';
}

/// Les clés d'expéditeur des groupes : distribution, réception, chiffrement
/// et déchiffrement, pour `gsk2` et, pendant la transition, pour le format
/// 1.42.
///
/// - **Distribution** : une seule charge, lisible par les deux générations.
///   Le champ `distribution` (format 1.42) est celui que lit une 1.42, qui
///   ignore le champ `gsk2` ; une version récente installe les deux.
/// - **Émission** : l'appelant choisit le format ([GroupKeyFormat]), `gsk2`
///   seulement quand tous les membres l'annoncent (group_repository.dart).
/// - **Réception** : le format se lit au premier octet du chiffré (0x33 :
///   1.42, 0x02 : `gsk2`).
/// - **Reprise** : les clés reçues par la 1.42 (coffre
///   `signal_sender_key_v1_…`) sont relues une fois, converties, puis
///   effacées.
class GroupSenderKeys {
  GroupSenderKeys({
    GroupKeyStorage? store,
    FlutterSecureStorage? storage,
    this.deviceIndex = 0,
    Uint8List Function(int length)? randomBytes,
  }) : _store = store ?? SecureGroupKeyStorage(storage),
       _random = randomBytes ?? E2EEPrimitives.randomBytes;

  static const distributionFormat = 'pokou-group-sender-key-v1';

  /// Enveloppe intérieure des messages au format 1.42 (le contexte y est
  /// répété, faute de données associées dans ce format).
  static const legacyMessageFormat = 'pokou-group-message-v1';

  /// Clés gardées par expéditeur (réinstallations, appareils) : au-delà, la
  /// plus ancienne est oubliée.
  static const maxChainsPerSender = 8;

  /// Index d'appareil de CE téléphone (multi-appareil : une clé par
  /// appareil). 0 = appareil principal.
  final int deviceIndex;

  final GroupKeyStorage _store;
  final Uint8List Function(int length) _random;
  final Map<String, Future<void>> _queues = {};

  /// Le format d'un chiffré de groupe, lu à son premier octet.
  static GroupKeyFormat? formatOf(String ciphertext) {
    final List<int> bytes;
    try {
      bytes = base64.decode(ciphertext);
    } catch (_) {
      return null;
    }
    if (bytes.isEmpty) return null;
    return switch (bytes[0]) {
      LegacySenderKey.version => GroupKeyFormat.legacy,
      Gsk2.version => GroupKeyFormat.gsk2,
      _ => null,
    };
  }

  // ── Clés de rangement ─────────────────────────────────────────────────

  String _id(int g, int e, int s) => '${g}_${e}_$s';
  String _receivedKey(int g, int e, int s) =>
      'e2ee_group_keys_v2_${_id(g, e, s)}';
  String _ownKey(int g, int e, int s) => 'e2ee_group_own_v2_${_id(g, e, s)}';
  String _distributionKey(int g, int e, int s) =>
      'e2ee_group_distribution_v2_${_id(g, e, s)}';
  String _refreshKey(int g, int e, int s) =>
      'e2ee_group_refresh_v2_${_id(g, e, s)}';

  /// Coffre de la 1.42 : clés reçues (`SenderKeyRecord` sérialisé) et
  /// distribution propre en cache. Lus seulement pour la reprise.
  String _legacyRecordKey(int g, int e, int s) =>
      'signal_sender_key_v1_'
      '${base64Url.encode(utf8.encode('pokou-group-$g-epoch-$e::$s::1'))}';
  String _legacyDistributionKey(int g, int e, int s) =>
      'signal_group_distribution_v1_${_id(g, e, s)}';

  String _openedKey(int groupId, int epoch, int senderId, String envelopeId) =>
      'signal_group_distribution_opened_v2_${groupId}_${epoch}_${senderId}_$envelopeId';

  // ── Distribution ──────────────────────────────────────────────────────

  /// Ma distribution pour ce groupe et cette époque, créée au besoin.
  ///
  /// Elle doit être scellée pour chaque membre par la session à deux avant
  /// d'aller au serveur.
  Future<String> createDistribution({
    required int groupId,
    required int epoch,
    required int senderId,
  }) => _exclusive(
    _id(groupId, epoch, senderId),
    () async => (await _own(groupId, epoch, senderId)).distribution,
  );

  /// Mon état d'expéditeur, et sa distribution. Les deux sont créés
  /// ensemble ; un état sans distribution en cache est remplacé.
  Future<({_OwnState state, String distribution})> _own(
    int g,
    int e,
    int s,
  ) async {
    final cached = await _store.read(_distributionKey(g, e, s));
    final rawState = await _store.read(_ownKey(g, e, s));
    if (cached != null && rawState != null) {
      return (
        state: _OwnState.fromJson(jsonDecode(rawState) as Map<String, dynamic>),
        distribution: cached,
      );
    }
    final state = _OwnState(
      legacy: await LegacySenderKey.createOwn(randomBytes: _random),
      gsk2: await Gsk2.createOwn(
        deviceIndex: deviceIndex,
        randomBytes: _random,
      ),
    );
    final distribution = jsonEncode({
      'format': distributionFormat,
      'group_id': g,
      'epoch': e,
      'sender_id': s,
      // Lu par les 1.42, qui ignorent le reste.
      'distribution': base64.encode(
        LegacySenderKey.serializeDistribution(state.legacy),
      ),
      'gsk2': base64.encode(Gsk2.serializeDistribution(state.gsk2)),
    });
    await _store.write(_ownKey(g, e, s), jsonEncode(state.toJson()));
    await _store.write(_distributionKey(g, e, s), distribution);
    // Une clé NEUVE : quiconque tient une clé plus ancienne de moi pour
    // cette époque (donnée par la 1.42 avant la mise à jour, ou par une
    // installation précédente) doit recevoir celle-ci, même si le serveur
    // le croit servi. Voir [recipientsToRefresh].
    await _store.write(_refreshKey(g, e, s), '[]');
    // L'état d'expéditeur de la 1.42 (sa clé privée, sa chaîne) ne servira
    // plus : effacé.
    await _store.delete(_legacyDistributionKey(g, e, s));
    await _store.delete(_legacyRecordKey(g, e, s));
    return (state: state, distribution: distribution);
  }

  /// Ceux de [memberIds] qui doivent recevoir ma distribution actuelle même
  /// si le serveur les compte comme servis : ils tiennent peut-être une clé
  /// plus ancienne de moi pour cette époque. Vide tant que je n'ai pas créé
  /// de clé.
  Future<Set<int>> recipientsToRefresh({
    required int groupId,
    required int epoch,
    required int senderId,
    required Iterable<int> memberIds,
  }) async {
    final raw = await _store.read(_refreshKey(groupId, epoch, senderId));
    if (raw == null) return {};
    final served = {for (final id in jsonDecode(raw) as List) id as int};
    return {
      for (final id in memberIds)
        if (id != senderId && !served.contains(id)) id,
    };
  }

  /// [recipientIds] ont reçu ma distribution actuelle.
  Future<void> markRefreshed({
    required int groupId,
    required int epoch,
    required int senderId,
    required Iterable<int> recipientIds,
  }) => _exclusive(_id(groupId, epoch, senderId), () async {
    final key = _refreshKey(groupId, epoch, senderId);
    final raw = await _store.read(key);
    if (raw == null) return;
    final served = {for (final id in jsonDecode(raw) as List) id as int}
      ..addAll(recipientIds);
    await _store.write(key, jsonEncode(served.toList()..sort()));
  });

  /// CETTE enveloppe de clé ([envelopeId] : empreinte de son chiffré) a-t-elle
  /// déjà été ouverte ? Une enveloppe à deux ne s'ouvre qu'UNE fois : la
  /// rouvrir échouait (« message déjà reçu »).
  ///
  /// On suit chaque enveloppe, et non plus « une clé par expéditeur » : un
  /// expéditeur qui écrit depuis un nouvel appareil (réinstallation,
  /// simulateur…) publie une NOUVELLE clé, qu'il faut installer à côté de
  /// l'ancienne — sinon tous ses messages restaient « en attente ».
  Future<bool> hasOpened({
    required int groupId,
    required int epoch,
    required int senderId,
    required String envelopeId,
  }) async =>
      await _store.read(_openedKey(groupId, epoch, senderId, envelopeId)) ==
      '1';

  /// Installe la distribution d'un membre, reçue par la session à deux.
  /// Ses deux parties (1.42 et `gsk2`) sont installées si présentes ; une
  /// clé déjà connue n'est pas réinstallée (elle repartirait de zéro).
  Future<void> acceptDistribution({
    required int groupId,
    required int epoch,
    required int senderId,
    required String distribution,
    String? envelopeId,
  }) => _exclusive(_id(groupId, epoch, senderId), () async {
    final payload = jsonDecode(distribution);
    if (payload is! Map<String, dynamic> ||
        payload['format'] != distributionFormat ||
        payload['group_id'] != groupId ||
        payload['epoch'] != epoch ||
        payload['sender_id'] != senderId ||
        payload['distribution'] is! String && payload['gsk2'] is! String) {
      throw const FormatException('Sender-key distribution context mismatch');
    }
    final legacyRaw = payload['distribution'];
    final gsk2Raw = payload['gsk2'];
    final legacy = legacyRaw is String
        ? LegacySenderKey.parseDistribution(base64.decode(legacyRaw))
        : null;
    final modern = gsk2Raw is String
        ? Gsk2.parseDistribution(base64.decode(gsk2Raw))
        : null;
    final state = await _received(groupId, epoch, senderId);
    if (legacy != null && !state.legacy.any((c) => c.keyId == legacy.keyId)) {
      state.legacy.add(legacy);
      _trim(state.legacy);
    }
    if (modern != null &&
        !state.gsk2.any(
          (c) => c.keyId == modern.keyId && c.deviceIndex == modern.deviceIndex,
        )) {
      state.gsk2.add(modern);
      _trim(state.gsk2);
    }
    await _saveReceived(groupId, epoch, senderId, state);
    if (envelopeId != null) {
      await _store.write(_openedKey(groupId, epoch, senderId, envelopeId), '1');
    }
  });

  void _trim(List<Object> chains) {
    while (chains.length > maxChainsPerSender) {
      chains.removeAt(0);
    }
  }

  /// Les clés reçues de [s], reprises une fois du coffre de la 1.42.
  Future<_ReceivedState> _received(int g, int e, int s) async {
    final raw = await _store.read(_receivedKey(g, e, s));
    if (raw != null) {
      return _ReceivedState.fromJson(jsonDecode(raw) as Map<String, dynamic>);
    }
    final state = _ReceivedState(legacy: [], gsk2: []);
    final legacyKey = _legacyRecordKey(g, e, s);
    final legacyRecord = await _store.read(legacyKey);
    if (legacyRecord != null) {
      try {
        state.legacy.addAll(
          LegacySenderKey.parseRecord(base64.decode(legacyRecord)),
        );
      } catch (_) {
        // Illisible : ses messages passeront par la re-livraison.
      }
      // Convertie puis effacée : garder deux copies d'une chaîne, c'est
      // garder de quoi relire des messages déjà ouverts.
      await _saveReceived(g, e, s, state);
      await _store.delete(legacyKey);
    }
    return state;
  }

  Future<void> _saveReceived(int g, int e, int s, _ReceivedState state) =>
      _store.write(_receivedKey(g, e, s), jsonEncode(state.toJson()));

  // ── Messages ──────────────────────────────────────────────────────────

  /// Chiffre [plaintext] avec MA clé, au [format] choisi par l'appelant.
  /// L'état avancé est enregistré AVANT que le chiffré ne sorte d'ici : un
  /// index ne sert jamais deux fois.
  Future<String> encrypt({
    required int groupId,
    required int epoch,
    required int senderId,
    required String plaintext,
    required GroupKeyFormat format,
  }) => _exclusive(_id(groupId, epoch, senderId), () async {
    final own = await _own(groupId, epoch, senderId);
    final Uint8List message;
    final _OwnState next;
    switch (format) {
      case GroupKeyFormat.legacy:
        final wrapped = jsonEncode({
          'format': legacyMessageFormat,
          'group_id': groupId,
          'epoch': epoch,
          'sender_id': senderId,
          'body': plaintext,
        });
        final result = await LegacySenderKey.encrypt(
          own.state.legacy,
          utf8.encode(wrapped),
        );
        message = result.message;
        next = _OwnState(legacy: result.chain, gsk2: own.state.gsk2);
      case GroupKeyFormat.gsk2:
        final result = await Gsk2.encrypt(
          own.state.gsk2,
          Gsk2Context(groupId: groupId, epoch: epoch, senderId: senderId),
          utf8.encode(plaintext),
          nonce: _random(Gsk2.nonceLength),
        );
        message = result.message;
        next = _OwnState(legacy: own.state.legacy, gsk2: result.chain);
    }
    await _store.write(
      _ownKey(groupId, epoch, senderId),
      jsonEncode(next.toJson()),
    );
    return base64.encode(message);
  });

  /// Déchiffre un message de [senderId], quel que soit son format. La
  /// chaîne n'avance (et n'est enregistrée) que si le message est
  /// authentique et neuf.
  Future<String> decrypt({
    required int groupId,
    required int epoch,
    required int senderId,
    required String ciphertext,
  }) => _exclusive(_id(groupId, epoch, senderId), () async {
    final bytes = base64.decode(ciphertext);
    final format = formatOf(ciphertext);
    if (format == null) throw const FormatException('Unknown group format');
    final state = await _received(groupId, epoch, senderId);
    switch (format) {
      case GroupKeyFormat.legacy:
        final keyId = LegacySenderKey.keyIdOf(bytes);
        final at = state.legacy.indexWhere((c) => c.keyId == keyId);
        if (at < 0) throw const MissingGroupSenderKey();
        final result = await LegacySenderKey.decrypt(state.legacy[at], bytes);
        final payload = jsonDecode(utf8.decode(result.plaintext));
        if (payload is! Map<String, dynamic> ||
            payload['format'] != legacyMessageFormat ||
            payload['group_id'] != groupId ||
            payload['epoch'] != epoch ||
            payload['sender_id'] != senderId ||
            payload['body'] is! String) {
          throw const FormatException('Group-message context mismatch');
        }
        state.legacy[at] = result.chain;
        await _saveReceived(groupId, epoch, senderId, state);
        return payload['body'] as String;
      case GroupKeyFormat.gsk2:
        final header = Gsk2.headerOf(bytes);
        final at = state.gsk2.indexWhere(
          (c) => c.keyId == header.keyId && c.deviceIndex == header.deviceIndex,
        );
        if (at < 0) throw const MissingGroupSenderKey();
        final result = await Gsk2.decrypt(
          state.gsk2[at],
          Gsk2Context(groupId: groupId, epoch: epoch, senderId: senderId),
          bytes,
        );
        final body = utf8.decode(result.plaintext);
        state.gsk2[at] = result.chain;
        await _saveReceived(groupId, epoch, senderId, state);
        return body;
    }
  });

  Future<T> _exclusive<T>(String key, Future<T> Function() action) async {
    final previous = _queues[key] ?? Future<void>.value();
    final finished = Completer<void>();
    final queued = previous.then((_) => finished.future);
    _queues[key] = queued;

    await previous;
    try {
      return await action();
    } finally {
      finished.complete();
      if (identical(_queues[key], queued)) _queues.remove(key);
    }
  }
}

class _OwnState {
  _OwnState({required this.legacy, required this.gsk2});

  final LegacyChain legacy;
  final Gsk2Chain gsk2;

  Map<String, dynamic> toJson() => {
    'v': 2,
    'legacy': legacy.toJson(),
    'gsk2': gsk2.toJson(),
  };

  static _OwnState fromJson(Map<String, dynamic> json) => _OwnState(
    legacy: LegacyChain.fromJson(json['legacy'] as Map<String, dynamic>),
    gsk2: Gsk2Chain.fromJson(json['gsk2'] as Map<String, dynamic>),
  );
}

class _ReceivedState {
  _ReceivedState({required this.legacy, required this.gsk2});

  final List<LegacyChain> legacy;
  final List<Gsk2Chain> gsk2;

  Map<String, dynamic> toJson() => {
    'v': 2,
    'legacy': [for (final c in legacy) c.toJson()],
    'gsk2': [for (final c in gsk2) c.toJson()],
  };

  static _ReceivedState fromJson(Map<String, dynamic> json) => _ReceivedState(
    legacy: [
      for (final c in json['legacy'] as List? ?? const [])
        LegacyChain.fromJson(c as Map<String, dynamic>),
    ],
    gsk2: [
      for (final c in json['gsk2'] as List? ?? const [])
        Gsk2Chain.fromJson(c as Map<String, dynamic>),
    ],
  );
}
