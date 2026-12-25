import 'dart:convert';

import 'package:cryptography/cryptography.dart' show SimpleKeyPair;
import 'package:flutter/foundation.dart' show debugPrint, visibleForTesting;

import '../../../core/api/api_client.dart';
import '../../../core/api/api_exceptions.dart';
import '../../../core/crypto/e2ee_service.dart';
import '../../../core/crypto/status_key_box.dart';
import '../../../core/storage/pokou_message_store.dart';

/// Ré-enveloppe des statuts sk1 : le « reçu de nouvel essai » des statuts.
///
/// Un contact change de téléphone (ou réinstalle Pokou) : sa clé d'identité
/// est NOUVELLE, et l'enveloppe que l'auteur avait scellée pour l'ancienne ne
/// s'ouvre plus chez lui. Sans rien faire, il voyait un cadenas jusqu'à
/// l'expiration du statut.
///
/// - Côté DESTINATAIRE ([StatusRewrapRequester]) : chaque statut dont
///   l'enveloppe est refusée devient une demande au serveur, une seule par
///   statut et par clé d'identité de l'appareil, et un lot au plus toutes
///   les 30 secondes.
/// - Côté AUTEUR ([StatusRewrapWorker]) : réveillé comme pour un message
///   illisible (temps réel ou push silencieux `e2ee_retry`), son téléphone
///   ouvre SA propre enveloppe, vérifie la clé sur le contenu, et la
///   ré-enveloppe pour l'identité que le destinataire publie aujourd'hui —
///   pas si cette identité a changé sans que l'auteur l'ait acceptée (même
///   règle que les photos d'une conversation). Sans la clé (l'auteur a
///   lui-même changé de téléphone), la demande est close « indisponible ».
/// - Le serveur remplace l'ancienne enveloppe : au prochain chargement du
///   fil, le statut s'ouvre normalement.
///
/// Le serveur ne voit que des clés publiques et des enveloppes scellées.

/// Le `kind` des marques locales de demande (table des reçus de nouvel
/// essai). Leur état n'est jamais `ASK` : le travail des messages ne les
/// prend pas pour les siennes.
const kStatusRewrapKind = 'status';

/// Où en est la demande de ré-enveloppe d'un statut, côté destinataire.
abstract final class StatusRewrapState {
  static const pending = 'PENDING';
  static const delivered = 'DELIVERED';
  static const unavailable = 'UNAVAILABLE';
}

class StatusRewrapRequester {
  StatusRewrapRequester({
    required ApiClient api,
    required PokouMessageStore store,
    DateTime Function()? clock,
  }) : _api = api,
       _store = store,
       _clock = clock ?? DateTime.now;

  final ApiClient _api;
  final PokouMessageStore _store;
  final DateTime Function() _clock;

  /// Limite de fréquence : un lot au plus par intervalle, pour tout le
  /// processus (le dépôt est reconstruit à chaque changement de langue).
  static const minInterval = Duration(seconds: 30);
  static const maxBatch = 50;
  static DateTime? _lastBatchAt;

  @visibleForTesting
  static void resetThrottle() => _lastBatchAt = null;

  static String _marker(String identityKey, String state) =>
      '$state|$identityKey';

  /// Ce que cet appareil sait déjà de sa demande pour [statusId] — l'état
  /// répondu par le serveur, s'il a été demandé avec [identityKey].
  Future<String?> knownState(String statusId, String identityKey) async {
    final raw = await _store.retryStateOf(kStatusRewrapKind, statusId);
    if (raw == null) return null;
    final at = raw.indexOf('|');
    if (at < 0 || raw.substring(at + 1) != identityKey) return null;
    return raw.substring(0, at);
  }

  /// Demande la ré-enveloppe des statuts [statusIds] pour la clé
  /// d'identité [identityKey] de cet appareil. Renvoie l'état de chaque
  /// statut demandé ou déjà demandé (`states`), et ceux demandés à
  /// l'instant (`fresh`). Un statut absent n'a pas pu être demandé cette
  /// fois (limite de fréquence, réseau, trousseau pas encore publié) et le
  /// sera au prochain chargement du fil.
  Future<({Map<String, String> states, Set<String> fresh})> request(
    Iterable<String> statusIds, {
    required String identityKey,
  }) async {
    final states = <String, String>{};
    final fresh = <String>{};
    final toAsk = <String>[];
    for (final id in statusIds.toSet()) {
      final known = await knownState(id, identityKey);
      if (known != null) {
        states[id] = known;
      } else {
        toAsk.add(id);
      }
    }
    if (toAsk.isEmpty) return (states: states, fresh: fresh);
    final now = _clock();
    final last = _lastBatchAt;
    if (last != null && now.difference(last) < minInterval) {
      return (states: states, fresh: fresh);
    }
    _lastBatchAt = now;
    final batch = toAsk.take(maxBatch).toList();
    try {
      final response = await _api.post(
        '/status/rewraps',
        body: {'status_ids': batch, 'identity_key': identityKey},
      );
      for (final item in (response['items'] as List? ?? const [])) {
        if (item is! Map) continue;
        final id = item['status_id'];
        final state = item['state'];
        if (id is! String || state is! String || !batch.contains(id)) continue;
        states[id] = state;
        fresh.add(id);
        await _store.setRetryState(
          kStatusRewrapKind,
          id,
          _marker(identityKey, state),
        );
      }
    } on ApiException catch (e) {
      // 409 : notre nouveau trousseau n'est pas encore publié. 429 : trop
      // de demandes en attente. Dans les deux cas, on redemandera.
      debugPrint('Ré-enveloppe de statuts refusée (${e.statusCode})');
    } catch (_) {
      // Réseau : au prochain chargement du fil.
    }
    return (states: states, fresh: fresh);
  }
}

/// Ce dont l'auteur a besoin pour ré-envelopper une clé de statut.
abstract interface class StatusRewrapCrypto {
  /// La clé d'identité X25519 de cet appareil.
  Future<SimpleKeyPair> identityKeyPair();

  /// Ce que publie [userId] AUJOURD'HUI (relu, pas de cache) : ses
  /// capacités et sa clé d'identité (base64).
  Future<({Set<String> capabilities, String? identityKey})> freshPeer(
    int userId,
  );

  /// Vrai si l'application a déjà une session avec [userId] sur une AUTRE
  /// identité que [publishedIdentityKey], et que l'utilisateur ne l'a pas
  /// acceptée : c'est l'avertissement « le code de sécurité a changé ».
  Future<bool> identityChangeUnconfirmed(
    int userId,
    String publishedIdentityKey,
  );
}

/// Le travail de l'auteur, sans Riverpod : appelé par le traitement des
/// reçus de nouvel essai (E2EERetryWorker.process), dans l'application
/// comme dans l'isolat réveillé par un push silencieux.
class StatusRewrapWorker {
  StatusRewrapWorker({
    required ApiClient api,
    required StatusRewrapCrypto crypto,
    required int? Function() me,
  }) : _api = api,
       _crypto = crypto,
       _me = me;

  final ApiClient _api;
  final StatusRewrapCrypto _crypto;
  final int? Function() _me;

  static const statusKeyCapability = 'status-key-v1';

  /// Traite les demandes relevées dans GET /e2ee/retries
  /// (`status_rewraps`). Une demande qui échoue ne bloque pas les autres.
  Future<void> fulfillAll(List<dynamic> items) async {
    for (final item in items) {
      if (item is! Map) continue;
      try {
        await fulfill(Map<String, dynamic>.from(item));
      } catch (error) {
        debugPrint('Ré-enveloppe de statut reportée : $error');
      }
    }
  }

  Future<void> fulfill(Map<String, dynamic> item) async {
    final me = _me();
    if (me == null) return;
    final requestId = item['id'] as String;
    final requesterId = item['requester_id'] as int;
    final requestedIdentity = item['identity_key'] as String;
    if (requesterId == me) return;

    final key = await _ownStatusKey(item, me);
    if (key == null) {
      // L'auteur n'a plus la clé : il a lui-même changé de téléphone depuis
      // la publication. Rien ne viendra, on le dit.
      await _api.post(
        '/status/rewraps/$requestId/fulfill',
        body: const {'unavailable': true},
      );
      return;
    }

    // Le téléphone ne croit pas le serveur sur parole : il relit l'identité
    // publiée et n'enveloppe que pour CELLE-LÀ, si c'est bien celle de la
    // demande.
    final peer = await _crypto.freshPeer(requesterId);
    final published = peer.identityKey;
    if (published == null || published != requestedIdentity) return;
    if (!peer.capabilities.contains(statusKeyCapability)) return;
    final identity = _tryBase64(published);
    if (identity == null || identity.length != 32) return;
    if (await _crypto.identityChangeUnconfirmed(requesterId, published)) {
      // Même règle qu'une photo dans la conversation : une identité changée
      // que l'utilisateur n'a pas acceptée ne reçoit pas de clé. La demande
      // reste en attente, et repart dès que la nouvelle identité est
      // acceptée (ou qu'une nouvelle session l'a établie).
      debugPrint(
        'Ré-enveloppe de statut pour $requesterId en attente : identité '
        'changée, pas encore acceptée',
      );
      return;
    }

    final myIdentity = await _crypto.identityKeyPair();
    final wrapped = await StatusKeyBox.wrapKey(
      key,
      authorIdentity: myIdentity,
      authorId: me,
      recipientIdentity: identity,
    );
    try {
      await _api.post(
        '/status/rewraps/$requestId/fulfill',
        body: {
          'encryption': StatusKeyBox.encryption,
          'ciphertext': wrapped.ciphertext,
          'envelope': wrapped.envelope,
          'recipient_identity': published,
        },
      );
    } on ApiException catch (e) {
      // 409 (identité changée entre-temps, demande déjà traitée), 403
      // (sorti de l'audience), 404 (statut expiré ou supprimé) : rien à
      // déposer, la demande suit son cours côté serveur.
      if (e.statusCode >= 500) rethrow;
    }
  }

  /// La clé du statut, retrouvée dans MA propre enveloppe et vérifiée sur
  /// le contenu chiffré. `null` si cet appareil ne peut plus l'ouvrir.
  Future<List<int>?> _ownStatusKey(Map<String, dynamic> item, int me) async {
    final own = item['author_envelope'];
    final body = item['encrypted_body'];
    if (own is! Map ||
        own['encryption'] != StatusKeyBox.encryption ||
        own['envelope'] is! Map ||
        own['ciphertext'] is! String ||
        body is! Map) {
      return null;
    }
    final myIdentity = await _crypto.identityKeyPair();
    final myPublic = (await myIdentity.extractPublicKey()).bytes;
    try {
      final key = await StatusKeyBox.unwrapKey(
        envelope: Map<String, dynamic>.from(own['envelope'] as Map),
        ciphertext: own['ciphertext'] as String,
        myIdentity: myIdentity,
        authorIdentity: myPublic,
        authorId: me,
      );
      // Une clé qui n'ouvre pas le contenu ne part chez personne.
      await StatusKeyBox.decryptBody(
        Map<String, dynamic>.from(body),
        key: key,
        authorId: me,
      );
      return key;
    } on StatusKeyBoxException {
      return null;
    } on FormatException {
      return null;
    }
  }

  static List<int>? _tryBase64(String value) {
    try {
      return base64.decode(value);
    } catch (_) {
      return null;
    }
  }
}

/// [StatusRewrapCrypto] sur le chiffrement de l'application.
class E2EEStatusRewrapCrypto implements StatusRewrapCrypto {
  const E2EEStatusRewrapCrypto(this._e2ee);

  final E2EEService _e2ee;

  @override
  Future<SimpleKeyPair> identityKeyPair() => _e2ee.identityKeyPair();

  @override
  Future<({Set<String> capabilities, String? identityKey})> freshPeer(
    int userId,
  ) async {
    final peer = await _e2ee.peerCrypto(userId, fresh: true);
    return (capabilities: peer.capabilities, identityKey: peer.identityKey);
  }

  /// Comme l'envoi d'une photo (media_sender.dart) : une session ouverte
  /// sur une autre identité que celle publiée, c'est l'avertissement « le
  /// code de sécurité a changé » que l'utilisateur n'a pas accepté. Aucune
  /// session (jamais échangé) n'est pas un changement : la publication du
  /// statut avait déjà enveloppé pour l'identité publiée.
  @override
  Future<bool> identityChangeUnconfirmed(
    int userId,
    String publishedIdentityKey,
  ) async =>
      await _e2ee.sessionState(
        userId,
        publishedIdentityKey: publishedIdentityKey,
      ) ==
      PeerSessionState.changed;
}
