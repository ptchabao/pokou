import 'dart:convert';

import 'package:cryptography/cryptography.dart' show SimpleKeyPair;
import 'package:flutter/foundation.dart' show debugPrint;

import '../../../core/api/api_client.dart';
import '../../../core/crypto/e2ee_outcome.dart';
import '../../../core/crypto/media_cipher.dart';
import '../../../core/crypto/status_key_box.dart';
import '../../../core/storage/pokou_message_store.dart';
import '../../../core/sync/queued_mutation.dart';
import 'status_content.dart';
import 'status_model.dart';
import 'status_rewrap.dart';
import 'status_text_style.dart';

abstract interface class StatusCrypto {
  Future<SealOutcome> seal({
    required int peerUserId,
    required String plaintext,
  });

  Future<String> open({
    required int peerUserId,
    required Map<String, dynamic> envelope,
    required String ciphertext,
  });

  Future<Set<String>> capabilitiesOf(int peerUserId);

  /// La clé d'identité X25519 de CET appareil (format sk1).
  Future<SimpleKeyPair> identityKeyPair();

  /// La clé d'identité publiée par [userId] (base64), `null` sans trousseau.
  Future<String?> publishedIdentityKey(int userId);
}

class StatusRepository {
  StatusRepository({
    required ApiClient apiClient,
    required StatusCrypto crypto,
    required PokouMessageStore store,
    required MutationQueue mutations,
    int? Function()? myUserId,
    StatusRewrapRequester? rewraps,
  }) : _api = apiClient,
       _crypto = crypto,
       _store = store,
       _mutations = mutations,
       _myUserId = myUserId ?? (() => null),
       _rewraps =
           rewraps ?? StatusRewrapRequester(api: apiClient, store: store);

  final ApiClient _api;
  final StatusCrypto _crypto;
  final PokouMessageStore _store;
  final MutationQueue _mutations;

  /// Mon identifiant — pour ouvrir MES statuts sk1 avec ma propre clé
  /// publique plutôt que d'aller la redemander à l'annuaire.
  final int? Function() _myUserId;

  /// Les demandes de ré-enveloppe des statuts que notre clé d'identité
  /// n'ouvre plus (voir status_rewrap.dart).
  final StatusRewrapRequester _rewraps;

  static const _feedCache = 'status_feed';
  static const _ownedCache = 'status_owned';
  static const _mediaCapability = 'media-v1';

  /// Voir E2EEService.statusKeyCapability (non importé ici : le dépôt ne
  /// dépend que de l'interface [StatusCrypto]).
  static const statusKeyCapability = 'status-key-v1';

  /// Les champs qu'un statut ouvert ajoute à ce que dit le serveur — copiés
  /// tels quels du cache au fil.
  static const _resolvedFields = [
    'text_content',
    'media',
    'status_media_key',
    'status_audio',
    'status_audio_key',
    'status_effects',
  ];

  /// Ratchet-backed envelopes are opened once. Concurrent feed refreshes share
  /// the same operation; the opened result is persisted in the SQLCipher cache.
  static final Map<String, Future<Map<String, dynamic>>> _opening = {};

  Future<List<dynamic>> getFeedRaw() async {
    final response = await _api.get('/status/feed');
    final items = (response['items'] as List).cast<Map<String, dynamic>>();
    final cached = await _store.cachedConversations(_feedCache);
    final localStatuses = _statusMap(cached ?? const []);
    final owned = await _store.cachedConversations(_ownedCache) ?? const [];
    localStatuses.addAll(_statusMap(owned));

    final resolved = <Map<String, dynamic>>[];
    for (final item in items) {
      final group = Map<String, dynamic>.from(item);
      final statuses = (item['statuses'] as List).cast<Map<String, dynamic>>();
      group['statuses'] = [
        for (final status in statuses)
          await _resolveStatus(
            Map<String, dynamic>.from(status),
            localStatuses[status['id'] as String],
          ),
      ];
      resolved.add(group);
    }

    await _askRewraps(resolved);
    _mergeOwnedStatuses(resolved, owned);
    await _store.saveConversations(_feedCache, resolved);
    return resolved;
  }

  /// Les statuts sk1 dont l'enveloppe est refusée (notre clé d'identité a
  /// changé depuis leur publication) : on demande à leur auteur de nous les
  /// ré-envelopper, et chacun dit à l'écran où en est sa demande
  /// (`status_rewrap`). Ne fait jamais échouer le chargement du fil.
  Future<void> _askRewraps(List<Map<String, dynamic>> groups) async {
    final refused = [
      for (final group in groups)
        for (final status
            in (group['statuses'] as List).cast<Map<String, dynamic>>())
          if (status.remove('status_rewrap_needed') == true) status,
    ];
    if (refused.isEmpty) return;
    var asked = (states: const <String, String>{}, fresh: const <String>{});
    try {
      final identity = base64.encode(
        (await (await _crypto.identityKeyPair()).extractPublicKey()).bytes,
      );
      asked = await _rewraps.request(
        refused.map((status) => status['id'] as String),
        identityKey: identity,
      );
    } catch (error) {
      debugPrint('Demande de ré-enveloppe impossible : $error');
    }
    for (final status in refused) {
      final id = status['id'] as String;
      status['status_rewrap'] = rewrapDisplayState(
        server: status['rewrap'] as String?,
        local: asked.states[id],
        askedNow: asked.fresh.contains(id),
      );
    }
  }

  /// Ce que l'écran dit d'un statut dont l'enveloppe est refusée :
  /// « en attente » de l'auteur, ou « plus disponible ».
  ///
  /// [server] est l'état de notre demande vu par le serveur (champ
  /// `rewrap` du fil), [local] celui que nous a répondu la dernière
  /// demande, faite à l'instant si [askedNow].
  static String rewrapDisplayState({
    required String? server,
    required String? local,
    required bool askedNow,
  }) {
    if (server == StatusRewrapState.pending ||
        server == StatusRewrapState.unavailable) {
      // Relancée à l'instant pour une nouvelle identité, une demande close
      // repart en attente.
      if (askedNow && local == StatusRewrapState.pending) return local!;
      return server!;
    }
    if (server == StatusRewrapState.delivered) {
      // Déposée, et pourtant refusée : la demande vient de repartir pour
      // une nouvelle identité, ou plus rien ne viendra.
      return askedNow && local == StatusRewrapState.pending
          ? StatusRewrapState.pending
          : StatusRewrapState.unavailable;
    }
    // Pas encore demandé (limite de fréquence, réseau) : ce le sera au
    // prochain chargement.
    return local ?? StatusRewrapState.pending;
  }

  Future<List<StatusFeedItem>> getFeed() async => (await getFeedRaw())
      .cast<Map<String, dynamic>>()
      .map(parseFeedItem)
      .toList();

  StatusFeedItem parseFeedItem(Map<String, dynamic> json) {
    for (final raw in (json['statuses'] as List).cast<Map<String, dynamic>>()) {
      final mediaJson = raw['status_media_key'];
      final mediaId = (raw['media'] as Map<String, dynamic>?)?['id'];
      if (mediaJson is Map && mediaId is int) {
        final key = MediaKey.tryFromJson(mediaJson);
        if (key != null && key.assetId == mediaId) {
          MediaKeyRing.remember(mediaId, key);
        }
      }
      final audioJson = raw['status_audio_key'];
      final audioId = (raw['status_audio'] as Map?)?['id'];
      if (audioJson is Map && audioId is int) {
        final key = MediaKey.tryFromJson(audioJson);
        if (key != null && key.assetId == audioId) {
          MediaKeyRing.remember(audioId, key);
        }
      }
    }
    return StatusFeedItem.fromJson(json);
  }

  Future<PokouStatus> createText(
    String visibleText, {
    StatusTextStyle style = StatusTextStyle.plain,
  }) async {
    if (visibleText.runes.length > 700) {
      throw const FormatException('Le statut est limité à 700 caractères');
    }
    // Le fond et la police partent DANS le chiffré (voir StatusTextStyle).
    final text = StatusTextStyle.encode(style, visibleText);
    final sealed = await _sealForAudience(
      StatusContent(text: text),
      legacyPlaintext: text,
    );
    final response = await _api.post(
      '/status',
      body: {
        'content_type': 'TEXT',
        'encrypted_body': sealed.body,
        'recipients': sealed.recipients,
      },
    );
    final raw = Map<String, dynamic>.from(response as Map);
    raw['text_content'] = text;
    raw['status_resolved'] = true;
    final status = PokouStatus.fromJson(raw);
    await _cacheOwned(status, raw);
    return status;
  }

  Future<PokouStatus> createMedia({
    required String contentType,
    required int mediaAssetId,
    required MediaKey mediaKey,
    StatusAudioClip? audio,
    StatusEffects? effects,
  }) async {
    if (mediaKey.assetId != mediaAssetId) {
      throw const FormatException('Clé média liée à un autre fichier');
    }
    if ((mediaKey.caption?.runes.length ?? 0) > 700) {
      throw const FormatException('La légende est limitée à 700 caractères');
    }
    final audioId = audio?.key.assetId;
    if (audio != null && (audioId == null || contentType != 'IMAGE')) {
      throw const FormatException('Extrait audio invalide');
    }
    final content = StatusContent(
      text: mediaKey.caption,
      media: mediaKey,
      audio: audio,
      effects: effects,
    );
    // Une version qui ne connaît pas sk1 reçoit la clé du média seule : la
    // photo (filtre et texte incrustés), sans musique ni effets d'affichage.
    final sealed = await _sealForAudience(
      content,
      legacyPlaintext: mediaKey.seal(),
      media: true,
    );
    final response = await _api.post(
      '/status',
      body: {
        'content_type': contentType,
        'media_asset_id': mediaAssetId,
        'audio_asset_id': ?audioId,
        'encrypted_body': sealed.body,
        'recipients': sealed.recipients,
      },
    );
    final raw = Map<String, dynamic>.from(response as Map);
    MediaKeyRing.remember(mediaAssetId, mediaKey);
    _applyContent(raw, content, mediaId: mediaAssetId, audioId: audioId);
    raw['status_resolved'] = true;
    final status = PokouStatus.fromJson(raw);
    await _cacheOwned(status, raw);
    return status;
  }

  /// Chiffre le statut pour son audience — et pour son AUTEUR.
  ///
  /// Format sk1 : le contenu une fois, la clé du statut enveloppée par
  /// personne (voir StatusKeyBox). Les contacts dont l'application ne
  /// connaît pas encore sk1 reçoivent l'ancien format, scellé au cliquet
  /// ([legacyPlaintext]) : ils continuent de voir les statuts pendant la
  /// transition.
  Future<({Map<String, dynamic> body, List<Map<String, dynamic>> recipients})>
  _sealForAudience(
    StatusContent content, {
    required String legacyPlaintext,
    bool media = false,
  }) async {
    final response = await _api.get('/status/audience');
    final rawIds = response['recipient_ids'];
    final authorId = response['author_id'];
    if (rawIds is! List || rawIds.any((id) => id is! int) || authorId is! int) {
      throw const FormatException('Audience de statut illisible');
    }
    final recipientIds = rawIds.cast<int>().toSet().toList()..sort();
    final encrypted = await StatusKeyBox.encryptBody(
      content.encode(),
      authorId: authorId,
    );
    final myIdentity = await _crypto.identityKeyPair();
    final myPublic = (await myIdentity.extractPublicKey()).bytes;

    Future<Map<String, dynamic>> wrapFor(int userId, List<int> identity) async {
      final wrapped = await StatusKeyBox.wrapKey(
        encrypted.key,
        authorIdentity: myIdentity,
        authorId: authorId,
        recipientIdentity: identity,
      );
      return {
        'user_id': userId,
        'encryption': StatusKeyBox.encryption,
        'ciphertext': wrapped.ciphertext,
        'envelope': wrapped.envelope,
      };
    }

    final sealed = <Map<String, dynamic>>[await wrapFor(authorId, myPublic)];
    for (final userId in recipientIds) {
      final capabilities = await _crypto.capabilitiesOf(userId);
      if (capabilities.contains(statusKeyCapability)) {
        final published = await _crypto.publishedIdentityKey(userId);
        final identity = published == null ? null : _tryBase64(published);
        if (identity == null || identity.length != 32) {
          throw const EncryptionUnavailableException(
            SealFailure.keyLookupFailed,
          );
        }
        sealed.add(await wrapFor(userId, identity));
        continue;
      }
      if (media && !capabilities.contains(_mediaCapability)) {
        throw const EncryptionUnavailableException(SealFailure.keyLookupFailed);
      }
      final outcome = await _crypto.seal(
        peerUserId: userId,
        plaintext: legacyPlaintext,
      );
      switch (outcome) {
        case SealEncrypted():
          sealed.add({
            'user_id': userId,
            'encryption': outcome.encryption,
            'ciphertext': outcome.ciphertext,
            'envelope': outcome.envelope,
          });
        case SealPeerHasNoKeys():
          throw const EncryptionUnavailableException(
            SealFailure.keyLookupFailed,
          );
        case SealRefused(:final reason):
          throw EncryptionUnavailableException(reason);
      }
    }
    return (body: encrypted.body, recipients: sealed);
  }

  static List<int>? _tryBase64(String value) {
    try {
      return base64.decode(value);
    } catch (_) {
      return null;
    }
  }

  Future<Map<String, dynamic>> _resolveStatus(
    Map<String, dynamic> incoming,
    Map<String, dynamic>? cached,
  ) async {
    if (cached?['status_resolved'] == true) {
      final resolved = cached!;
      return {
        ...incoming,
        for (final field in _resolvedFields) field: resolved[field],
        'status_resolved': true,
        'status_unavailable': false,
      };
    }

    final encrypted = incoming['encrypted_content'];
    if (encrypted is! Map ||
        encrypted['ciphertext'] is! String ||
        encrypted['envelope'] is! Map ||
        incoming['user_id'] is! int) {
      debugPrint(
        'Statut ${incoming['id']} : aucune enveloppe pour cet appareil '
        '(statut de l\'ancien format publié par moi, cache local perdu).',
      );
      return {...incoming, 'status_unavailable': true};
    }
    final id = incoming['id'] as String;
    final existing = _opening[id];
    // Une copie : chaque chargement du fil annote ses statuts (voir
    // _askRewraps) sans toucher à ceux d'un chargement concurrent.
    if (existing != null) return Map<String, dynamic>.of(await existing);

    final future = _openStatus(incoming, encrypted);
    _opening[id] = future;
    try {
      final resolved = await future;
      if (resolved['status_resolved'] == true) {
        await _persistOpenedStatus(resolved);
      }
      return resolved;
    } finally {
      if (identical(_opening[id], future)) _opening.remove(id);
    }
  }

  Future<Map<String, dynamic>> _openStatus(
    Map<String, dynamic> incoming,
    Map encrypted,
  ) async {
    try {
      if (encrypted['encryption'] == StatusKeyBox.encryption) {
        return await _openKeyedStatus(incoming, encrypted);
      }
      final plaintext = await _crypto.open(
        peerUserId: incoming['user_id'] as int,
        envelope: Map<String, dynamic>.from(encrypted['envelope'] as Map),
        ciphertext: encrypted['ciphertext'] as String,
      );
      final media = incoming['media'] as Map<String, dynamic>?;
      if (media == null) {
        if (incoming['content_type'] != 'TEXT' || plaintext.trim().isEmpty) {
          throw const FormatException('Contenu de statut invalide');
        }
        return {
          ...incoming,
          'text_content': plaintext,
          'status_resolved': true,
          'status_unavailable': false,
          'encrypted_content': null,
        };
      }

      final key = MediaKey.tryParse(plaintext);
      if (key == null || key.assetId != media['id']) {
        throw const FormatException('Clé de média absente ou incorrecte');
      }
      MediaKeyRing.remember(media['id'] as int, key);
      return {
        ...incoming,
        'text_content': key.caption,
        'media': key.toMeta(media['id'] as int).toJson(),
        'status_media_key': key.toJson(),
        'status_resolved': true,
        'status_unavailable': false,
        'encrypted_content': null,
      };
    } catch (error) {
      // La vraie cause, au journal : un cadenas sans explication ne se
      // diagnostique pas (« clé consommée », « identité changée », etc.).
      debugPrint(
        'Statut ${incoming['id']} (auteur ${incoming['user_id']}, '
        '${encrypted['encryption']}) impossible à ouvrir : $error',
      );
      // Enveloppe sk1 bien formée mais refusée : une identité a changé
      // depuis la publication. L'auteur peut la refaire (voir _askRewraps).
      final rewrappable =
          error is StatusKeyBoxException &&
          error.envelopeRefused &&
          encrypted['encryption'] == StatusKeyBox.encryption &&
          incoming['user_id'] != _myUserId();
      return {
        ...incoming,
        'text_content': null,
        'media': null,
        'status_unavailable': true,
        if (rewrappable) 'status_rewrap_needed': true,
      };
    }
  }

  /// Format sk1 : ouvre la clé du statut avec la clé d'identité de cet
  /// appareil, puis le contenu. Rien n'est consommé — un échec réseau se
  /// retente au prochain chargement du fil.
  Future<Map<String, dynamic>> _openKeyedStatus(
    Map<String, dynamic> incoming,
    Map encrypted,
  ) async {
    final authorId = incoming['user_id'] as int;
    final body = incoming['encrypted_body'];
    if (body is! Map) {
      throw const StatusKeyBoxException('contenu chiffré absent du fil');
    }
    final myIdentity = await _crypto.identityKeyPair();
    List<int>? authorIdentity;
    if (authorId == _myUserId()) {
      authorIdentity = (await myIdentity.extractPublicKey()).bytes;
    } else {
      final published = await _crypto.publishedIdentityKey(authorId);
      authorIdentity = published == null ? null : _tryBase64(published);
    }
    if (authorIdentity == null || authorIdentity.length != 32) {
      throw const StatusKeyBoxException('clé d\'identité de l\'auteur absente');
    }
    final key = await StatusKeyBox.unwrapKey(
      envelope: Map<String, dynamic>.from(encrypted['envelope'] as Map),
      ciphertext: encrypted['ciphertext'] as String,
      myIdentity: myIdentity,
      authorIdentity: authorIdentity,
      authorId: authorId,
    );
    final content = StatusContent.decode(
      await StatusKeyBox.decryptBody(
        Map<String, dynamic>.from(body),
        key: key,
        authorId: authorId,
      ),
    );
    final mediaId = (incoming['media'] as Map?)?['id'];
    final audioId = (incoming['audio'] as Map?)?['id'];
    if (mediaId == null) {
      if (incoming['content_type'] != 'TEXT' ||
          (content.text ?? '').trim().isEmpty ||
          content.media != null) {
        throw const FormatException('Contenu de statut texte invalide');
      }
    } else if (content.media == null || content.media!.assetId != mediaId) {
      throw const FormatException('Clé de média absente ou incorrecte');
    }
    final resolved = {
      ...incoming,
      'status_resolved': true,
      'status_unavailable': false,
      'encrypted_content': null,
      'encrypted_body': null,
    };
    _applyContent(
      resolved,
      content,
      mediaId: mediaId as int?,
      audioId: audioId is int ? audioId : null,
    );
    if (content.media != null) {
      MediaKeyRing.remember(mediaId!, content.media!);
    }
    final audio = content.audio;
    if (audio != null && resolved['status_audio'] != null) {
      MediaKeyRing.remember(audio.key.assetId!, audio.key);
    }
    return resolved;
  }

  /// Recopie un contenu ouvert dans la forme que lisent le cache et
  /// [PokouStatus.fromJson]. La clé audio n'est retenue que si elle annonce
  /// le fichier que le serveur rattache au statut (même règle que le média).
  void _applyContent(
    Map<String, dynamic> target,
    StatusContent content, {
    required int? mediaId,
    required int? audioId,
  }) {
    target['text_content'] = content.text;
    final media = content.media;
    if (media != null && mediaId != null) {
      target['media'] = media.toMeta(mediaId).toJson();
      target['status_media_key'] = media.toJson();
    }
    final audio = content.audio;
    if (audio != null && audioId != null && audio.key.assetId == audioId) {
      target['status_audio'] = {
        ...audio.key.toMeta(audioId).toJson(),
        's': audio.start.inMilliseconds,
        'd': audio.duration.inMilliseconds,
      };
      target['status_audio_key'] = audio.key.toJson();
    } else {
      target['status_audio'] = null;
      target['status_audio_key'] = null;
    }
    target['status_effects'] = content.effects?.toJson();
  }

  Map<String, Map<String, dynamic>> _statusMap(List<dynamic> groups) {
    final found = <String, Map<String, dynamic>>{};
    for (final rawGroup in groups) {
      if (rawGroup is! Map) continue;
      final rawStatuses = rawGroup['statuses'];
      if (rawStatuses is! List) continue;
      for (final raw in rawStatuses) {
        if (raw is Map && raw['id'] is String) {
          found[raw['id'] as String] = Map<String, dynamic>.from(raw);
        }
      }
    }
    for (final raw in groups) {
      if (raw is Map && raw['id'] is String) {
        found[raw['id'] as String] = Map<String, dynamic>.from(raw);
      }
    }
    return found;
  }

  Future<void> _persistOpenedStatus(Map<String, dynamic> status) async {
    final cached = await _store.cachedConversations(_feedCache);
    final groups = (cached ?? const [])
        .whereType<Map>()
        .map((group) => Map<String, dynamic>.from(group))
        .toList();
    final authorId = status['user_id'] as int;
    final index = groups.indexWhere((group) => group['user_id'] == authorId);
    if (index < 0) {
      groups.add({
        'user_id': authorId,
        'display_name': '',
        'statuses': [status],
      });
    } else {
      final group = groups[index];
      final statuses = (group['statuses'] as List? ?? const [])
          .whereType<Map>()
          .map((item) => Map<String, dynamic>.from(item))
          .toList();
      final statusIndex = statuses.indexWhere(
        (item) => item['id'] == status['id'],
      );
      if (statusIndex < 0) {
        statuses.add(status);
      } else {
        statuses[statusIndex] = status;
      }
      group['statuses'] = statuses;
    }
    await _store.saveConversations(_feedCache, groups);
  }

  void _mergeOwnedStatuses(
    List<Map<String, dynamic>> groups,
    List<dynamic> owned,
  ) {
    final validOwned = [
      for (final raw in owned)
        if (raw is Map &&
            DateTime.tryParse(
                  raw['expires_at'] as String? ?? '',
                )?.isAfter(DateTime.now()) ==
                true)
          Map<String, dynamic>.from(raw),
    ];
    if (validOwned.isEmpty) return;
    for (final status in validOwned) {
      final userId = status['user_id'] as int;
      final group = groups.cast<Map<String, dynamic>?>().firstWhere(
        (item) => item?['user_id'] == userId,
        orElse: () => null,
      );
      if (group == null) {
        groups.add({
          'user_id': userId,
          'display_name': '',
          'statuses': [status],
        });
        continue;
      }
      final statuses = (group['statuses'] as List).cast<Map<String, dynamic>>();
      final index = statuses.indexWhere((item) => item['id'] == status['id']);
      if (index < 0) {
        statuses.add(status);
      } else {
        statuses[index] = {
          ...statuses[index],
          for (final field in _resolvedFields) field: status[field],
          'status_resolved': true,
          'status_unavailable': false,
        };
      }
    }
  }

  Future<void> _cacheOwned(
    PokouStatus status,
    Map<String, dynamic> resolved,
  ) async {
    final cached = await _store.cachedConversations(_ownedCache) ?? [];
    final updated = [
      for (final row in cached)
        if (row is! Map || row['id'] != status.id) row,
      resolved,
    ];
    await _store.saveConversations(_ownedCache, updated);
    await _store.updateCachedConversations(_feedCache, (groups) {
      final copy = groups
          .whereType<Map>()
          .map((group) => Map<String, dynamic>.from(group))
          .toList();
      _mergeOwnedStatuses(copy, [resolved]);
      return copy;
    });
  }

  /// Idempotent côté API : une vue hors ligne est comptée à la reconnexion.
  Future<void> markViewed(String statusId) => _mutations.send(
    QueuedMutation(
      key: 'status:view:$statusId',
      method: 'POST',
      path: '/status/$statusId/view',
    ),
  );

  Future<void> delete(String statusId) async {
    await _api.delete('/status/$statusId');
    for (final scope in [_ownedCache, _feedCache]) {
      await _store.updateCachedConversations(scope, (items) {
        if (scope == _ownedCache) {
          return items
              .where((raw) => raw is! Map || raw['id'] != statusId)
              .toList();
        }
        return [
          for (final group in items.whereType<Map>())
            {
              ...Map<String, dynamic>.from(group),
              'statuses': (group['statuses'] as List? ?? const [])
                  .where((raw) => raw is! Map || raw['id'] != statusId)
                  .toList(),
            },
        ];
      });
    }
  }

  Future<Map<String, dynamic>> boost(String statusId) async {
    final response = await _api.post(
      '/marketplace/boost/status/$statusId',
      body: const {},
    );
    return (response as Map).cast<String, dynamic>();
  }

  /// Le cœur posé sur le statut d'un autre — seul l'auteur le voit, dans
  /// « Vu par » (voir status.py::like_status).
  Future<bool> like(String statusId, {required bool liked}) async {
    final response = await _api.post(
      '/status/$statusId/like',
      body: {'liked': liked},
    );
    return (response as Map)['liked'] as bool? ?? liked;
  }

  Future<List<StatusViewer>> viewers(String statusId) async {
    final response = await _api.get('/status/$statusId/views');
    return (response['items'] as List)
        .cast<Map<String, dynamic>>()
        .map(StatusViewer.fromJson)
        .toList();
  }

  Future<StatusPrivacy> getPrivacy() async {
    final response = await _api.get('/status/privacy');
    return StatusPrivacy.fromJson(response as Map<String, dynamic>);
  }

  Future<StatusPrivacy> setPrivacy({
    required StatusAudience audience,
    List<int> userIds = const [],
  }) async {
    final response = await _api.put(
      '/status/privacy',
      body: {
        'mode': audience.wire,
        'user_ids': audience.needsList ? userIds : const <int>[],
      },
    );
    return StatusPrivacy.fromJson(response as Map<String, dynamic>);
  }
}
