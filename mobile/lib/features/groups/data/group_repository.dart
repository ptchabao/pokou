import 'dart:convert';

import 'package:crypto/crypto.dart';

import '../../../core/crypto/undecryptable.dart';
import '../../../core/api/api_client.dart';
import '../../../core/crypto/e2ee_outcome.dart';
import '../../../core/crypto/e2ee_service.dart';
import '../../../core/crypto/group_sender_keys.dart';
import '../../../core/crypto/media_cipher.dart';
import '../../../core/storage/pokou_message_store.dart';
import '../../messaging/data/direct_message_model.dart'
    show MessageReactionSummary, PollData, MessageReplyPreview;
import '../../messaging/data/event_content.dart';
import '../../messaging/data/sealed_rich_content.dart';
import 'group_invitation_model.dart';
import 'group_poll.dart';
import 'group_model.dart';
import '../../../core/time/server_time.dart';

/// Chiffrement et enveloppe HTTP pour les conversations de groupe. Cleartext
/// is returned only to the controller, which persists it in SQLCipher.
class GroupRepository {
  GroupRepository({
    required ApiClient apiClient,
    required E2EEService e2ee,
    required GroupSenderKeys senderKeys,
    required PokouMessageStore store,
  }) : _api = apiClient,
       _e2ee = e2ee,
       _senderKeys = senderKeys,
       _store = store;

  final ApiClient _api;
  final E2EEService _e2ee;
  final GroupSenderKeys _senderKeys;
  final PokouMessageStore _store;
  static final Map<String, Future<GroupMessage>> _incomingDecryptions = {};

  /// Voir contacts_repository.dart::listRaw — même raison : c'est ce JSON
  /// qu'on garde pour rouvrir l'app sans réseau.
  Future<List<dynamic>> listMyGroupsRaw() async {
    final response = await _api.get('/groups');
    return response['items'] as List;
  }

  Future<List<Group>> listMyGroups() async => (await listMyGroupsRaw())
      .cast<Map<String, dynamic>>()
      .map(Group.fromJson)
      .toList();

  Future<Group> getGroup(int groupId) async {
    final response = await _api.get('/groups/$groupId');
    return Group.fromJson(response as Map<String, dynamic>);
  }

  /// Opens only sender-key payloads pairwise-enveloped for this device.
  Future<void> prepareReceiverKeys(
    Group group,
    int myUserId, {
    int? epoch,
  }) async {
    final requestedEpoch = epoch ?? group.cryptoEpoch;
    if (requestedEpoch > group.cryptoEpoch) {
      throw StateError('Future group crypto epoch');
    }
    final response = await _api.get(
      '/groups/${group.id}/sender-key-distributions?epoch=$requestedEpoch',
    );
    if (response['epoch'] != requestedEpoch) {
      throw StateError('Stale group crypto epoch');
    }
    for (final raw in (response['items'] as List? ?? const [])) {
      final item = raw as Map<String, dynamic>;
      if (item['recipient_id'] != myUserId ||
          item['encryption'] != 'v1' ||
          item['epoch'] != null && item['epoch'] != requestedEpoch) {
        continue; // hors contexte : ignorée, sans bloquer les autres
      }
      final senderId = item['sender_id'] as int;
      final envelopeId = sha256
          .convert(utf8.encode(item['ciphertext'] as String))
          .toString()
          .substring(0, 32);
      // Cette enveloppe-ci déjà ouverte : ne JAMAIS la rouvrir (elle ne
      // s'ouvre qu'une fois). Une enveloppe NOUVELLE du même expéditeur
      // (autre appareil, réinstallation) est, elle, ouverte et installée.
      if (await _senderKeys.hasOpened(
        groupId: group.id,
        epoch: requestedEpoch,
        senderId: senderId,
        envelopeId: envelopeId,
      )) {
        continue;
      }
      try {
        final distribution = await _e2ee.open(
          peerUserId: senderId,
          envelope: item['envelope'] as Map<String, dynamic>,
          ciphertext: item['ciphertext'] as String,
        );
        await _senderKeys.acceptDistribution(
          groupId: group.id,
          epoch: requestedEpoch,
          senderId: senderId,
          distribution: distribution,
          envelopeId: envelopeId,
        );
      } catch (_) {
        // Une clé illisible ne bloque plus celles des autres membres : les
        // messages de CET expéditeur passeront par la re-livraison.
      }
    }
  }

  /// Chiffre [plaintext] avec MA clé d'expéditeur du groupe — après l'avoir
  /// remise aux membres qui ne l'ont pas encore. Sert à la clé d'un appel de
  /// groupe : un seul chiffré pour tous, qui ne dépend d'aucune session à
  /// deux.
  Future<({int epoch, String ciphertext})> sealWithMySenderKey({
    required int groupId,
    required int senderId,
    required String plaintext,
  }) async {
    final group = await getGroup(groupId);
    await _ensureSenderKeyDistributed(group, senderId);
    final ciphertext = await _senderKeys.encrypt(
      groupId: group.id,
      epoch: group.cryptoEpoch,
      senderId: senderId,
      plaintext: plaintext,
      format: await formatFor(group, senderId),
    );
    return (epoch: group.cryptoEpoch, ciphertext: ciphertext);
  }

  /// Ouvre un chiffré fait avec la clé d'expéditeur de [senderId] — en
  /// récupérant d'abord sa clé si ce téléphone ne l'a pas encore.
  Future<String> openWithSenderKey({
    required int groupId,
    required int epoch,
    required int senderId,
    required int myUserId,
    required String ciphertext,
  }) async {
    final group = await getGroup(groupId);
    await prepareReceiverKeys(group, myUserId, epoch: epoch);
    return _senderKeys.decrypt(
      groupId: groupId,
      epoch: epoch,
      senderId: senderId,
      ciphertext: ciphertext,
    );
  }

  /// Donne ma clé d'expéditeur aux membres qui ne l'ont pas (ou plus).
  ///
  /// La liste vient du SERVEUR (`/sender-key-distributions/status`), pas de
  /// la mémoire du téléphone : quand un membre change d'appareil, le serveur
  /// efface les clés scellées pour l'ancien, et il réapparaît ici. Avant,
  /// un téléphone resté ouvert croyait l'avoir déjà servi, et tous ses
  /// messages restaient « En attente de ce message… » chez ce membre.
  ///
  /// Un membre qui ne peut pas la recevoir (application trop ancienne, clés
  /// non publiées, réseau) est sauté au lieu de bloquer l'envoi : il la
  /// recevra au prochain envoi.
  ///
  /// S'y ajoutent ceux qui tiennent peut-être une clé PLUS ANCIENNE de moi
  /// pour cette époque, que le serveur compte pourtant comme servis : celle
  /// donnée par la 1.42 avant la mise à jour, ou par une installation
  /// précédente (voir GroupSenderKeys.recipientsToRefresh).
  Future<void> _ensureSenderKeyDistributed(Group group, int senderId) async {
    // Créée d'abord, même si personne ne manque : c'est elle qui chiffre.
    final distribution = await _senderKeys.createDistribution(
      groupId: group.id,
      epoch: group.cryptoEpoch,
      senderId: senderId,
    );
    final status = await _api.get(
      '/groups/${group.id}/sender-key-distributions/status'
      '?epoch=${group.cryptoEpoch}',
    ) as Map<String, dynamic>;
    final refresh = await _senderKeys.recipientsToRefresh(
      groupId: group.id,
      epoch: group.cryptoEpoch,
      senderId: senderId,
      memberIds: group.members.map((m) => m.userId),
    );
    final missing = {
      for (final id in (status['missing'] as List? ?? const []))
        if (id is int && id != senderId) id,
      ...refresh,
    }.toList()..sort();
    if (missing.isEmpty) return;
    final sealed = <Map<String, dynamic>>[];
    for (final recipientId in missing) {
      try {
        // Identité RELUE : celle en cache peut être l'ancien appareil.
        final peer = await _e2ee.peerCrypto(recipientId, fresh: true);
        if (!peer.capabilities.contains(E2EEService.groupCapability)) continue;
        final state = await _e2ee.sessionState(
          recipientId,
          publishedIdentityKey: peer.identityKey,
        );
        final envelope = state == PeerSessionState.changed
            ? await _e2ee.sealFresh(
                peerUserId: recipientId,
                plaintext: distribution,
              )
            : await _e2ee.seal(
                peerUserId: recipientId,
                plaintext: distribution,
              );
        if (envelope is! SealEncrypted) continue;
        sealed.add({
          'recipient_id': recipientId,
          'encryption': envelope.encryption,
          'ciphertext': envelope.ciphertext,
          'envelope': envelope.envelope,
        });
      } catch (_) {
        continue;
      }
    }
    if (sealed.isEmpty) {
      // Personne de ceux qui manquent n'a pu la recevoir. Si TOUS les
      // membres manquent, l'envoi n'aurait aucun lecteur : on le refuse.
      final others = group.members.where((m) => m.userId != senderId).length;
      if (missing.length >= others) {
        throw StateError('No group member can receive the sender key yet');
      }
      return;
    }
    await _api.post(
      '/groups/${group.id}/sender-key-distributions',
      body: {'epoch': group.cryptoEpoch, 'distributions': sealed},
    );
    await _senderKeys.markRefreshed(
      groupId: group.id,
      epoch: group.cryptoEpoch,
      senderId: senderId,
      recipientIds: [for (final item in sealed) item['recipient_id'] as int],
    );
  }

  /// Groupes et époques où tous les membres lisent `gsk2` : une fois vu,
  /// inutile de redemander (une époque ne change pas de membres).
  static final Set<String> _gsk2Ready = {};

  /// Le format dans lequel écrire à [group] : `gsk2` si TOUS les autres
  /// membres capables de lire un message de groupe l'annoncent, sinon le
  /// format 1.42, que toutes les versions lisent.
  ///
  /// Un membre sans aucune capacité de groupe (version antérieure aux
  /// groupes chiffrés, clés non publiées) ne peut lire ni l'un ni l'autre :
  /// il ne retient pas le groupe dans l'ancien format. Une capacité
  /// INCONNUE (réseau, erreur) vaut « 1.42 » : dans le doute, on écrit ce
  /// que tout le monde lit.
  Future<GroupKeyFormat> formatFor(Group group, int senderId) async {
    final key = '${group.id}_${group.cryptoEpoch}';
    if (_gsk2Ready.contains(key)) return GroupKeyFormat.gsk2;
    for (final member in group.members) {
      if (member.userId == senderId) continue;
      final Set<String> capabilities;
      try {
        capabilities = (await _e2ee.peerCrypto(member.userId)).capabilities;
      } catch (_) {
        return GroupKeyFormat.legacy;
      }
      if (capabilities.contains(E2EEService.groupCapability) &&
          !capabilities.contains(E2EEService.groupGsk2Capability)) {
        return GroupKeyFormat.legacy;
      }
    }
    _gsk2Ready.add(key);
    return GroupKeyFormat.gsk2;
  }

  Future<GroupMessage> _sendEncrypted({
    required Group group,
    required int senderId,
    required String messageType,
    required Map<String, dynamic> body,
    String? replyToId,
    int? mediaAssetId,
    int forwardScore = 0,
    bool viewOnce = false,
    bool? pollAllowsMultiple,
  }) async {
    await _ensureSenderKeyDistributed(group, senderId);
    final ciphertext = await _senderKeys.encrypt(
      groupId: group.id,
      epoch: group.cryptoEpoch,
      senderId: senderId,
      plaintext: jsonEncode(body),
      format: await formatFor(group, senderId),
    );
    final response = await _api.post(
      '/groups/${group.id}/messages',
      body: {
        'message_type': messageType,
        'media_asset_id': ?mediaAssetId,
        'reply_to_id': ?replyToId,
        // En clair, et rien de plus : le serveur doit savoir qu'une photo
        // est à vue unique (pour ne plus la servir après ouverture) et
        // qu'un sondage n'accepte qu'une réponse (pour le faire respecter).
        if (viewOnce) 'view_once': true,
        'poll_allows_multiple': ?pollAllowsMultiple,
        'encryption': 'sender-key-v1',
        'ciphertext': ciphertext,
        'crypto_epoch': group.cryptoEpoch,
        // Transfert : seul ce compte voyage en clair, pas le contenu.
        if (forwardScore > 0) 'forward_score': forwardScore,
      },
    );
    final serverMessage = GroupMessage.fromJson(
      response as Map<String, dynamic>,
    );
    final rawReply = body['reply_to'];
    final reply = rawReply is Map<String, dynamic>
        ? MessageReplyPreview.fromJson(rawReply)
        : null;
    final mediaKey = MediaKey.tryFromJson(body['media_key']);
    if (mediaKey != null && mediaAssetId != null) {
      if (mediaKey.assetId != mediaAssetId ||
          !_encryptedMediaTypes.contains(messageType)) {
        throw const FormatException('Group media key context mismatch');
      }
      MediaKeyRing.remember(mediaAssetId, mediaKey);
    }
    return serverMessage.resolvedWith(
      content: body['content'] as String? ?? mediaKey?.caption ?? '',
      payload: body['payload'] as Map<String, dynamic>?,
      replyTo: reply,
      media: mediaKey?.toMeta(mediaAssetId!),
      mediaKey: mediaKey,
    );
  }

  static const _encryptedMediaTypes = {'IMAGE', 'VIDEO', 'AUDIO', 'DOCUMENT'};

  static GroupMessage? _tryParse(Object? raw) {
    try {
      return GroupMessage.fromJson(raw as Map<String, dynamic>);
    } catch (_) {
      return null;
    }
  }

  Future<List<GroupMessage>> decryptMessages(
    Group group,
    List<GroupMessage> messages,
    int myUserId,
  ) async {
    if (messages.any((message) => !message.isEncrypted)) {
      throw const FormatException('Plaintext group message rejected');
    }
    final result = <GroupMessage>[];
    final epochs = messages
        .where(
          (message) =>
              message.isEncrypted &&
              message.cryptoEpoch != null &&
              message.cryptoEpoch! <= group.cryptoEpoch,
        )
        .map((message) => message.cryptoEpoch!)
        .toSet();
    for (final epoch in epochs) {
      try {
        await prepareReceiverKeys(group, myUserId, epoch: epoch);
      } catch (_) {
        // Réseau ou époque périmée : on tente quand même chaque message.
      }
    }
    for (final message in messages) {
      if (!message.isEncrypted ||
          message.cryptoEpoch == null ||
          message.cryptoEpoch! > group.cryptoEpoch ||
          message.senderId == myUserId) {
        result.add(message);
        continue;
      }
      result.add(await decryptIncoming(group, message));
    }
    return result;
  }

  Future<GroupMessage> decryptIncoming(Group group, GroupMessage message) {
    final existing = _incomingDecryptions[message.id];
    if (existing != null) return existing;
    final future = _decryptIncomingOnce(group, message);
    _incomingDecryptions[message.id] = future;
    return future.whenComplete(() {
      if (identical(_incomingDecryptions[message.id], future)) {
        _incomingDecryptions.remove(message.id);
      }
    });
  }

  Future<GroupMessage> _decryptIncomingOnce(
    Group group,
    GroupMessage message,
  ) async {
    // Déjà ouvert par un autre chemin : un message de groupe ne s'ouvre
    // qu'UNE fois (la clé d'expéditeur avance), et il en arrive par trois —
    // le temps réel, la notification, le chargement de la conversation.
    // Chacun regardait le cache AVANT d'appeler ici, puis attendait le
    // réseau (groupe, clés) : le second trouvait le cache vide, arrivait
    // après que le premier avait fini, rouvrait le même chiffré, échouait,
    // et demandait une re-livraison à l'expéditeur — pour CHAQUE message,
    // dès que les notifications ont fonctionné (production, 11 novembre
    // 2026). La vérification se fait donc ici, sous le verrou par message.
    final known = await _alreadyOpened(message);
    if (known != null) return known;

    GroupMessage resolved;
    MediaKey? mediaKey;
    try {
      final clear = await _senderKeys.decrypt(
        groupId: group.id,
        epoch: message.cryptoEpoch!,
        senderId: message.senderId,
        ciphertext: message.ciphertext!,
      );
      resolved = resolveGroupBody(message, clear);
      mediaKey = resolved.mediaKey;
    } catch (_) {
      // L'isolat des notifications a son propre dépôt, donc son propre
      // verrou : il a pu ouvrir ce message à l'instant et être en train de
      // ranger le clair. On le lui laisse le temps avant de conclure.
      final elsewhere = await _openedElsewhere(message);
      if (elsewhere != null) return elsewhere;
      // Illisible ici : on demande à l'expéditeur de le re-livrer (voir
      // e2ee_retry_service.dart) plutôt que de laisser une bulle vide.
      reportUndecryptable('group', message.id);
      return message;
    }
    // The sender-key receive chain has advanced. Persist cleartext into SQLCipher
    // before allowing another incoming message to consume the next key.
    await _store.saveGroup([resolved]);
    if (mediaKey != null && message.mediaAssetId != null) {
      MediaKeyRing.remember(message.mediaAssetId!, mediaKey);
    }
    return resolved;
  }

  /// Le clair de [message] s'il est déjà dans le cache — avec ce que le
  /// serveur seul connaît (réactions, suppression). Une modification porte
  /// un nouveau chiffré : l'ancien clair ne vaut plus pour elle.
  Future<GroupMessage?> _alreadyOpened(GroupMessage message) async {
    final GroupMessage? known;
    try {
      known = await _store.groupById(message.id);
    } catch (_) {
      return null;
    }
    if (known == null ||
        known.isEncrypted ||
        known.editedAt != message.editedAt) {
      return null;
    }
    if (known.mediaKey != null && known.mediaAssetId != null) {
      MediaKeyRing.remember(known.mediaAssetId!, known.mediaKey!);
    }
    return known.copyWith(
      deletedAt: message.deletedAt,
      reactions: message.reactions,
      viewedAt: message.viewedAt,
    );
  }

  /// Combien de temps on laisse à un autre isolat pour ranger le clair d'un
  /// message qu'il vient d'ouvrir, avant de le déclarer illisible.
  static Duration openedElsewhereWait = const Duration(milliseconds: 900);

  Future<GroupMessage?> _openedElsewhere(GroupMessage message) async {
    const steps = 3;
    for (var i = 0; i < steps; i++) {
      final opened = await _alreadyOpened(message);
      if (opened != null) return opened;
      await Future<void>.delayed(openedElsewhereWait ~/ steps);
    }
    return _alreadyOpened(message);
  }

  /// Le corps en clair d'un message de groupe — `{content, payload,
  /// reply_to, media_key}` — appliqué à [message]. Sert au déchiffrement
  /// normal ET à la re-livraison par l'expéditeur. Lève si le corps est
  /// invalide ou ne correspond pas au message.
  GroupMessage resolveGroupBody(GroupMessage message, String clear) {
    final decoded = jsonDecode(clear);
    if (decoded is! Map<String, dynamic>) {
      throw const FormatException('Invalid encrypted group payload');
    }
    final mediaKey = MediaKey.tryFromJson(decoded['media_key']);
    if (mediaKey != null) {
      if (message.mediaAssetId == null ||
          mediaKey.assetId != message.mediaAssetId ||
          !_encryptedMediaTypes.contains(message.messageType)) {
        throw const FormatException('Group media key context mismatch');
      }
    }
    final replyJson = decoded['reply_to'] as Map<String, dynamic>?;
    return message.resolvedWith(
      content: decoded['content'] as String? ?? mediaKey?.caption ?? '',
      payload: decoded['payload'] as Map<String, dynamic>?,
      replyTo: replyJson == null
          ? null
          : MessageReplyPreview.fromJson(replyJson),
      media: mediaKey?.toMeta(message.mediaAssetId!),
      mediaKey: mediaKey,
    );
  }

  /// Le corps en clair d'un message de groupe que J'AI envoyé, pour le
  /// re-livrer à un membre qui n'a pas pu l'ouvrir.
  static String groupBodyOf(GroupMessage message) => jsonEncode({
    'content': message.content,
    'payload': ?message.payload,
    if (message.replyTo != null) 'reply_to': message.replyTo!.toJson(),
    if (message.mediaKey != null && message.mediaAssetId != null)
      'media_key': message.mediaKey!
          .withAssetId(message.mediaAssetId!)
          .toJson(),
  });

  /// Supprimer pour tous. Renvoie le message conservé en mode preuve, ou
  /// `null` quand il a été effacé.
  Future<GroupMessage?> deleteMessage(int groupId, String messageId) async {
    final response = await _api.delete(
      '/groups/$groupId/messages/$messageId',
    ) as Map<String, dynamic>;
    final kept = response['message'] as Map<String, dynamic>?;
    return response['kept_as_proof'] == true && kept != null
        ? GroupMessage.fromJson(kept)
        : null;
  }

  Future<Group> setProofMode(int groupId, {required bool enabled}) async {
    final response = await _api.post(
      '/groups/$groupId/proof-mode',
      body: {'enabled': enabled},
    );
    return Group.fromJson(response as Map<String, dynamic>);
  }

  Future<Group> createGroup({
    required String name,
    required List<int> memberUserIds,
  }) async {
    final response = await _api.post(
      '/groups',
      body: {'name': name, 'member_user_ids': memberUserIds},
    );
    return Group.fromJson(response as Map<String, dynamic>);
  }

  /// INVITE des gens — ne les ajoute plus.
  ///
  /// La réponse porte désormais `{group, invitations}` : ajouter quelqu'un le
  /// rendait membre sur-le-champ, il reçoit maintenant une invitation qu'il
  /// accepte ou refuse. Le groupe rendu ici est donc inchangé tant que
  /// personne n'a accepté — c'est normal, et c'est tout l'objet.
  Future<({Group group, int invited})> inviteMembers({
    required int groupId,
    required List<int> userIds,
  }) async {
    final response = await _api.post(
      '/groups/$groupId/members',
      body: {'user_ids': userIds},
    );
    final corps = response as Map<String, dynamic>;
    return (
      group: Group.fromJson(corps['group'] as Map<String, dynamic>),
      invited: (corps['invitations'] as List? ?? const []).length,
    );
  }

  /// Les invitations que j'ai à trancher.
  Future<List<GroupInvitation>> myInvitations() async {
    final response = await _api.get('/groups/invitations');
    return (response['items'] as List? ?? const [])
        .whereType<Map<String, dynamic>>()
        .map(GroupInvitation.fromJson)
        .toList();
  }

  Future<Group> acceptInvitation(String invitationId) async {
    final response = await _api.post(
      '/groups/invitations/$invitationId/accept',
      body: const {},
    );
    return Group.fromJson(response as Map<String, dynamic>);
  }

  Future<void> rejectInvitation(String invitationId) =>
      _api.post('/groups/invitations/$invitationId/reject', body: const {});

  /// Sert aussi à quitter le groupe (en passant son propre userId) — c'est le
  /// même endpoint côté serveur, l'autorisation diffère seulement.
  Future<void> removeMember({required int groupId, required int userId}) =>
      _api.delete('/groups/$groupId/members/$userId');

  /// Supprime le groupe pour tous — réservé au créateur côté serveur.
  Future<void> deleteGroup(int groupId) => _api.delete('/groups/$groupId');

  /// Renommage et/ou photo. `clearAvatar` est distinct d'un
  /// `avatarMediaId` nul : « retirer la photo » et « ne pas y toucher » ne
  /// peuvent pas se dire avec la même valeur.
  Future<Group> updateGroup({
    required int groupId,
    String? name,
    int? avatarMediaId,
    bool clearAvatar = false,
  }) async {
    final response = await _api.patch(
      '/groups/$groupId',
      body: {
        'name': ?name,
        'avatar_media_id': ?avatarMediaId,
        if (clearAvatar) 'clear_avatar': true,
      },
    );
    return Group.fromJson(response as Map<String, dynamic>);
  }

  /// DIS-26 : les réglages du groupe (administrateurs).
  Future<Group> updateSettings({
    required int groupId,
    bool? adminsOnlyMessages,
    bool? membersCanEditInfo,
    bool? joinApproval,
    bool setDisappearing = false,
    int? disappearingSeconds,
  }) async {
    final response = await _api.patch(
      '/groups/$groupId',
      body: {
        'admins_only_messages': ?adminsOnlyMessages,
        'members_can_edit_info': ?membersCanEditInfo,
        'join_approval': ?joinApproval,
        if (setDisappearing) 'disappearing_seconds': disappearingSeconds,
      },
    );
    return Group.fromJson(response as Map<String, dynamic>);
  }

  Future<List<Map<String, dynamic>>> joinRequests(int groupId) async {
    final response = await _api.get('/groups/$groupId/join-requests');
    return ((response['items'] as List?) ?? const [])
        .cast<Map<String, dynamic>>();
  }

  Future<void> decideJoinRequest({
    required int groupId,
    required String requestId,
    required bool approve,
  }) => _api.post(
    '/groups/$groupId/join-requests/$requestId',
    body: {'approve': approve},
  );

  Future<GroupMember> setMemberRole({
    required int groupId,
    required int userId,
    required String role,
  }) async {
    final response = await _api.put(
      '/groups/$groupId/members/$userId/role',
      body: {'role': role},
    );
    return GroupMember.fromJson(response as Map<String, dynamic>);
  }

  /// Crée le lien, ou le REMPLACE s'il en existait un — régénérer est le
  /// seul moyen de révoquer un lien déjà diffusé.
  Future<String> createInviteLink(int groupId) async {
    final response = await _api.post(
      '/groups/$groupId/invite-link',
      body: const {},
    );
    return response['invite_code'] as String;
  }

  Future<void> revokeInviteLink(int groupId) =>
      _api.delete('/groups/$groupId/invite-link');

  Future<GroupInvitePreview> previewInvite(String code) async {
    final response = await _api.get('/groups/invite/$code');
    return GroupInvitePreview.fromJson(response as Map<String, dynamic>);
  }

  /// Lève [GroupJoinPending] quand le groupe exige l'approbation d'un
  /// administrateur (DIS-26) : la demande est déposée, l'entrée viendra.
  Future<Group> joinByInvite(String code) async {
    final response = await _api.post(
      '/groups/invite/$code/join',
      body: const {},
    ) as Map<String, dynamic>;
    if (response['pending_approval'] == true) {
      throw GroupJoinPending(response['name'] as String? ?? '');
    }
    return Group.fromJson(response);
  }

  Future<List<GroupMessage>> getMessages(int groupId) async =>
      (await getMessagesPage(groupId)).items;

  /// Une page d'historique : la plus récente sans `before`, sinon les
  /// messages strictement antérieurs à cet instant.
  Future<({List<GroupMessage> items, bool hasMore})> getMessagesPage(
    int groupId, {
    DateTime? before,
    int limit = 100,
  }) async {
    final cursor = before == null
        ? ''
        : '&before=${Uri.encodeQueryComponent(toServerTime(before))}';
    final response = await _api.get(
      '/groups/$groupId/messages?limit=$limit$cursor',
    );
    final items = (response['items'] as List).cast<Map<String, dynamic>>();
    return (
      // Un message illisible est écarté, il ne fait plus échouer la page —
      // voir messaging_repository.dart::parseHistoryItems.
      items: [
        for (final item in items)
          if (_tryParse(item) case final message?) message,
      ],
      hasMore: response['has_more'] as bool? ?? false,
    );
  }

  Future<GroupMessage> send({
    required Group group,
    required int senderId,
    required String content,
    required String messageType,
    String? replyToId,
    MessageReplyPreview? replyTo,
    int forwardScore = 0,
    Map<String, dynamic>? payload,
  }) async {
    return _sendEncrypted(
      group: group,
      senderId: senderId,
      messageType: messageType,
      replyToId: replyToId,
      forwardScore: forwardScore,
      body: {
        'content': content,
        // Un message Pokoumoji : `{pokoumoji: …}`. Une version qui ne le
        // connaît pas lit seulement `content`, son texte de repli.
        'payload': ?payload,
        if (replyTo != null) 'reply_to': replyTo.toJson(),
      },
    );
  }

  /// Un sondage de groupe : un message POLL chiffré comme les autres, qui
  /// porte la question, les réponses et la clé des votes (voir
  /// group_poll.dart). Le contenu en clair est la question — c'est ce que
  /// montrent la liste des discussions et une citation.
  Future<GroupMessage> createPoll({
    required Group group,
    required int senderId,
    required String question,
    required List<String> options,
    required bool allowsMultiple,
  }) {
    final poll = GroupPollDefinition.create(
      question: question,
      options: options,
      allowsMultiple: allowsMultiple,
    );
    return _sendEncrypted(
      group: group,
      senderId: senderId,
      messageType: 'POLL',
      pollAllowsMultiple: allowsMultiple,
      body: {'content': question, 'payload': poll.toPayload()},
    );
  }

  /// Une position partagée dans le groupe : un message LOCATION chiffré
  /// comme les autres — coordonnées et nom du lieu dans le corps (voir
  /// messaging/data/sealed_rich_content.dart). Le serveur n'en voit que le
  /// type.
  Future<GroupMessage> shareLocation({
    required Group group,
    required int senderId,
    required double latitude,
    required double longitude,
    String? label,
  }) {
    final payload = SealedRichContent.location(
      latitude: latitude,
      longitude: longitude,
      label: label,
    );
    return _sendEncrypted(
      group: group,
      senderId: senderId,
      messageType: 'LOCATION',
      body: {
        'content': SealedRichContent.captionOf('LOCATION', payload) ?? '',
        'payload': payload,
      },
    );
  }

  /// Un évènement dans le groupe : un message EVENT chiffré comme les
  /// autres — titre, dates, lieu et clé des réponses dans le corps (voir
  /// messaging/data/event_content.dart). Le serveur n'en voit que le type.
  Future<GroupMessage> shareEvent({
    required Group group,
    required int senderId,
    required EventDefinition event,
  }) {
    return _sendEncrypted(
      group: group,
      senderId: senderId,
      messageType: 'EVENT',
      body: {'content': event.caption, 'payload': event.toPayload()},
    );
  }

  /// Les votes d'un sondage de groupe, ouverts : `votes[membre] = choix`.
  /// Un vote qui ne s'ouvre pas est ignoré.
  Future<Map<int, List<int>>> pollVotes({
    required int groupId,
    required String messageId,
    required GroupPollDefinition poll,
  }) async => (await pollVoteState(
    groupId: groupId,
    messageId: messageId,
    poll: poll,
  )).votes;

  /// Les votes ouverts ET l'instant où MA réponse devient définitive (nul
  /// si je n'ai jamais voté) — voir api poll_window.py.
  Future<({Map<int, List<int>> votes, DateTime? locksAt})> pollVoteState({
    required int groupId,
    required String messageId,
    required GroupPollDefinition poll,
  }) async {
    final response = await _api.get(
      '/groups/$groupId/messages/$messageId/poll-votes',
    ) as Map<String, dynamic>;
    final votes = await _openVotes(groupId, messageId, poll, response);
    return (votes: votes, locksAt: tryParseServerTime(response['my_locks_at']));
  }

  Future<Map<int, List<int>>> _openVotes(
    int groupId,
    String messageId,
    GroupPollDefinition poll,
    Map<String, dynamic> response,
  ) async {
    final votes = <int, List<int>>{};
    for (final raw in (response['items'] as List? ?? const [])) {
      final item = raw as Map<String, dynamic>;
      final voterId = item['voter_id'] as int;
      final choices = await openPollVote(
        groupId: groupId,
        messageId: messageId,
        poll: poll,
        vote: item,
      );
      if (choices != null) votes[voterId] = choices;
    }
    return votes;
  }

  /// Ouvre un vote tel que le serveur le décrit (`voter_id`, `encryption`,
  /// `ciphertext`) — liste ou événement `group:poll:vote`.
  Future<List<int>?> openPollVote({
    required int groupId,
    required String messageId,
    required GroupPollDefinition poll,
    required Map<String, dynamic> vote,
  }) async {
    final ciphertext = vote['ciphertext'];
    if (vote['encryption'] != GroupPollVoteCipher.encryption ||
        ciphertext is! String) {
      return null;
    }
    return GroupPollVoteCipher.open(
      key: poll.key,
      groupId: groupId,
      messageId: messageId,
      voterId: vote['voter_id'] as int,
      ciphertext: ciphertext,
    );
  }

  /// Dépose (ou remplace) MON vote ; une liste vide le retire.
  /// Renvoie l'instant où ma réponse devient définitive.
  Future<DateTime?> setPollVote({
    required int groupId,
    required String messageId,
    required int voterId,
    required GroupPollDefinition poll,
    required List<int> optionIds,
  }) async {
    final path = '/groups/$groupId/messages/$messageId/poll-vote';
    if (optionIds.isEmpty) {
      await _api.delete(path);
      return null;
    }
    final ciphertext = await GroupPollVoteCipher.seal(
      key: poll.key,
      groupId: groupId,
      messageId: messageId,
      voterId: voterId,
      optionIds: optionIds,
    );
    final response = await _api.put(
      path,
      body: {
        'encryption': GroupPollVoteCipher.encryption,
        'ciphertext': ciphertext,
        // Le NOMBRE de choix, jamais lesquels : de quoi faire respecter
        // « une seule réponse » côté serveur.
        'choice_count': optionIds.length,
      },
    );
    return response is Map ? tryParseServerTime(response['my_locks_at']) : null;
  }

  /// Une vue unique de groupe que j'ouvre : le serveur cesse ensuite de me
  /// servir le fichier (une fois par membre).
  Future<DateTime?> markViewOnceViewed({
    required int groupId,
    required String messageId,
  }) async {
    final response = await _api.post(
      '/groups/$groupId/messages/$messageId/viewed',
      body: const {},
    );
    return response is Map ? tryParseServerTime(response['viewed_at']) : null;
  }

  Future<GroupMessage> sendMedia({
    required Group group,
    required int senderId,
    required String messageType,
    required int mediaAssetId,
    MediaKey? mediaKey,
    String? caption,
    int forwardScore = 0,
    bool viewOnce = false,
  }) async {
    return _sendEncrypted(
      group: group,
      senderId: senderId,
      messageType: messageType,
      mediaAssetId: mediaAssetId,
      forwardScore: forwardScore,
      viewOnce: viewOnce,
      body: {
        'content': caption,
        if (mediaKey != null)
          'media_key': mediaKey.withAssetId(mediaAssetId).toJson(),
      },
    );
  }

  Future<GroupMessage> edit({
    required Group group,
    required int senderId,
    required GroupMessage original,
    required String content,
  }) async {
    await _ensureSenderKeyDistributed(group, senderId);
    final ciphertext = await _senderKeys.encrypt(
      groupId: group.id,
      epoch: group.cryptoEpoch,
      senderId: senderId,
      plaintext: jsonEncode({'content': content}),
      format: await formatFor(group, senderId),
    );
    final response = await _api.patch(
      '/groups/${group.id}/messages/${original.id}',
      body: {
        'encryption': 'sender-key-v1',
        'ciphertext': ciphertext,
        'crypto_epoch': group.cryptoEpoch,
      },
    );
    return GroupMessage.fromJson(
      response as Map<String, dynamic>,
    ).resolvedWith(content: content, payload: null, replyTo: original.replyTo);
  }

  /// Pose OU remplace sa réaction sur un message de groupe (une seule par
  /// personne et par message — voir
  /// api/app/routes/groups.py::set_group_message_reaction). La réponse ne
  /// porte QUE les réactions à jour, pas le message entier : c'est ce que
  /// renvoie cette route, contrairement à son équivalent 1:1.
  Future<List<MessageReactionSummary>> setReaction({
    required int groupId,
    required String messageId,
    required String emoji,
  }) async {
    final response = await _api.put(
      '/groups/$groupId/messages/$messageId/reaction',
      body: {'emoji': emoji},
    );
    final reactions =
        (response as Map<String, dynamic>)['reactions'] as List<dynamic>? ??
        const [];
    return reactions
        .map(
          (raw) => MessageReactionSummary.fromJson(raw as Map<String, dynamic>),
        )
        .toList();
  }

  Future<List<MessageReactionSummary>> removeReaction({
    required int groupId,
    required String messageId,
  }) async {
    final response = await _api.delete(
      '/groups/$groupId/messages/$messageId/reaction',
    );
    final reactions =
        (response as Map<String, dynamic>)['reactions'] as List<dynamic>? ??
        const [];
    return reactions
        .map(
          (raw) => MessageReactionSummary.fromJson(raw as Map<String, dynamic>),
        )
        .toList();
  }

  /// Vote sur un sondage — même route que côté 1:1 (voir
  /// MessagingRepository.votePoll), dupliquée ici pour que l'écran de groupe
  /// n'ait pas à dépendre d'un repository d'une autre fonctionnalité.
  Future<PollData> votePoll({
    required String pollId,
    required List<int> optionIds,
  }) async {
    final response = await _api.post(
      '/polls/$pollId/vote',
      body: {'option_ids': optionIds},
    );
    return PollData.fromJson(response as Map<String, dynamic>);
  }
}

/// L'entrée par lien attend la validation d'un administrateur.
class GroupJoinPending implements Exception {
  const GroupJoinPending(this.groupName);

  final String groupName;
}
