import 'dart:async';

import '../../../features/groups/data/group_model.dart';
import '../../../features/groups/data/group_repository.dart';
import '../../../features/messaging/data/direct_message_model.dart';
import '../../../features/messaging/data/messaging_repository.dart';
import '../../../features/messaging/data/sealed_rich_content.dart';
import '../../../features/messaging/presentation/forward_screen.dart'
    show ForwardTarget;
import '../../api/api_exceptions.dart';
import '../../crypto/e2ee_outcome.dart';
import '../../storage/pokou_message_store.dart';
import '../../sync/media_sender.dart';
import '../../sync/media_upload_progress.dart';

/// Ce qu'est devenu un envoi.
enum ShareSendStatus {
  /// Parti, confirmé par le serveur.
  sent,

  /// Écrit sur l'appareil, en file : il partira tout seul au retour du
  /// réseau (même file que l'envoi normal, voir OutboxService).
  queued,

  /// Refusé (plus un contact, contrôle parental, fichier disparu…).
  failed,

  /// Le chiffrement ne peut pas être garanti — rien n'est parti, et rien ne
  /// partira en clair à la place.
  encryptionBlocked,
}

/// Un fichier prêt à partir, après l'aperçu (recadré, compressé, légendé).
class PreparedShareFile {
  const PreparedShareFile({
    required this.path,
    required this.filename,
    required this.mimeType,
    required this.messageType,
    this.caption,
    this.viewOnce = false,
  });

  final String path;
  final String filename;
  final String mimeType;
  final String messageType;
  final String? caption;
  final bool viewOnce;
}

/// L'envoi d'UN message à UNE discussion.
///
/// Une interface pour que l'enchaînement ([ShareDispatcher]) se teste sans
/// réseau ; la seule implémentation réelle ([PokouShareSendPipeline]) passe
/// par les MÊMES chemins que l'écran de conversation.
abstract class ShareSendPipeline {
  Future<ShareSendStatus> sendText(ForwardTarget target, String text);
  Future<ShareSendStatus> sendFile(ForwardTarget target, PreparedShareFile file);
  Future<ShareSendStatus> sendContacts(
    ForwardTarget target,
    List<({String displayName, String phone})> cards,
  );
}

/// Ce qu'on envoie à chaque discussion choisie.
class ShareOutgoing {
  const ShareOutgoing({
    this.text,
    this.files = const [],
    this.contacts = const [],
  });

  /// Le texte seul (sans fichier). Avec des fichiers, il voyage en légende
  /// du premier — déjà replié dans [files] par l'aperçu.
  final String? text;
  final List<PreparedShareFile> files;
  final List<({String displayName, String phone})> contacts;

  bool get isEmpty =>
      (text ?? '').trim().isEmpty && files.isEmpty && contacts.isEmpty;
}

/// Le bilan, discussion par discussion.
class ShareSendSummary {
  const ShareSendSummary(this.byTarget);

  final Map<String, ShareSendStatus> byTarget;

  int get delivered => byTarget.values
      .where((s) => s == ShareSendStatus.sent || s == ShareSendStatus.queued)
      .length;
  int get failed => byTarget.length - delivered;
  bool get encryptionBlocked =>
      byTarget.values.contains(ShareSendStatus.encryptionBlocked);
}

/// Envoie [ShareOutgoing] à chacune des discussions choisies, l'une après
/// l'autre (comme le transfert : l'ordre des messages reste celui des
/// fichiers, et on ne sature pas une connexion mobile).
class ShareDispatcher {
  const ShareDispatcher(this.pipeline);

  final ShareSendPipeline pipeline;

  Future<ShareSendSummary> dispatch(
    List<ForwardTarget> targets,
    ShareOutgoing outgoing,
  ) async {
    final result = <String, ShareSendStatus>{};
    for (final target in targets) {
      result[target.key] = await _toOne(target, outgoing);
    }
    return ShareSendSummary(result);
  }

  Future<ShareSendStatus> _toOne(
    ForwardTarget target,
    ShareOutgoing outgoing,
  ) async {
    if (outgoing.isEmpty) return ShareSendStatus.failed;
    final statuses = <ShareSendStatus>[];
    if (outgoing.contacts.isNotEmpty) {
      // Jamais dans un groupe : la fiche y livrerait le numéro d'un tiers à
      // tous ses membres. L'écran grise déjà les groupes ; ceci est le
      // dernier verrou.
      statuses.add(
        target.isGroup
            ? ShareSendStatus.failed
            : await pipeline.sendContacts(target, outgoing.contacts),
      );
    }
    for (final file in outgoing.files) {
      final status = await pipeline.sendFile(target, file);
      statuses.add(status);
      // Le chiffrement refusé ne se débloquera pas au fichier suivant.
      if (status == ShareSendStatus.encryptionBlocked) break;
    }
    final text = outgoing.text?.trim() ?? '';
    if (outgoing.files.isEmpty && text.isNotEmpty) {
      statuses.add(await pipeline.sendText(target, outgoing.text!));
    }
    return _worst(statuses);
  }

  static ShareSendStatus _worst(List<ShareSendStatus> statuses) {
    if (statuses.isEmpty) return ShareSendStatus.failed;
    if (statuses.contains(ShareSendStatus.encryptionBlocked)) {
      return ShareSendStatus.encryptionBlocked;
    }
    if (statuses.contains(ShareSendStatus.failed)) return ShareSendStatus.failed;
    if (statuses.contains(ShareSendStatus.queued)) return ShareSendStatus.queued;
    return ShareSendStatus.sent;
  }
}

/// Le vrai envoi — exactement celui de l'écran de conversation.
///
/// - un texte : ligne écrite sur l'appareil AVANT le réseau, puis
///   `MessagingRepository.send` / `GroupRepository.send`, qui scellent de
///   bout en bout (et refusent plutôt que d'envoyer en clair) ;
/// - un fichier : ligne en attente puis `MediaSender` — chiffrement avant
///   téléversement, file hors ligne, progression ;
/// - une fiche contact : `sendRich('CONTACT')`, chiffrée comme celles qu'on
///   partage depuis une discussion.
///
/// Rien de nouveau ne touche au chiffrement : ce fichier n'appelle que les
/// fonctions qu'appellent déjà les écrans de conversation et la file
/// d'attente (OutboxService).
class PokouShareSendPipeline implements ShareSendPipeline {
  PokouShareSendPipeline({
    required this.myUserId,
    required PokouMessageStore store,
    required MessagingRepository messaging,
    required GroupRepository groups,
    required MediaSender mediaSender,
    MediaUploadProgress? progress,
    void Function()? onConversationChanged,
  }) : _store = store,
       _messaging = messaging,
       _groups = groups,
       _mediaSender = mediaSender,
       _progress = progress,
       _onConversationChanged = onConversationChanged;

  final int myUserId;
  final PokouMessageStore _store;
  final MessagingRepository _messaging;
  final GroupRepository _groups;
  final MediaSender _mediaSender;
  final MediaUploadProgress? _progress;
  final void Function()? _onConversationChanged;

  @override
  Future<ShareSendStatus> sendText(ForwardTarget target, String text) =>
      target.isGroup ? _groupText(target.id, text) : _directText(target.id, text);

  Future<ShareSendStatus> _directText(int recipientId, String text) async {
    final pending = DirectMessage(
      id: _store.newLocalId(),
      senderId: myUserId,
      recipientId: recipientId,
      messageType: 'TEXT',
      content: text,
      mediaAssetId: null,
      media: null,
      status: DirectMessageStatus.sent,
      createdAt: DateTime.now(),
    );
    await _store.saveDirect([pending], pending: true);
    try {
      final confirmed = await _messaging.send(
        recipientId: recipientId,
        content: text,
      );
      await _store.confirmDirect(pending.id, confirmed);
      _onConversationChanged?.call();
      return ShareSendStatus.sent;
    } on EncryptionUnavailableException {
      // Même règle que la conversation : la ligne disparaît, rien ne part,
      // et surtout rien ne repartira en clair depuis la file.
      await _store.deleteDirect(pending.id);
      return ShareSendStatus.encryptionBlocked;
    } on NetworkException {
      return ShareSendStatus.queued;
    } on ApiException catch (exc) {
      if (exc.statusCode >= 500) return ShareSendStatus.queued;
      await _store.markDirectFailed(pending.id);
      return ShareSendStatus.failed;
    } on TimeoutException {
      return ShareSendStatus.queued;
    } catch (_) {
      // Réponse illisible, panne inattendue : traitée comme une coupure
      // (la ligne reste en file), exactement comme la conversation.
      return ShareSendStatus.queued;
    }
  }

  Future<ShareSendStatus> _groupText(int groupId, String text) async {
    final pending = GroupMessage(
      id: _store.newLocalId(),
      groupId: groupId,
      senderId: myUserId,
      senderName: '',
      messageType: 'TEXT',
      content: text,
      mediaAssetId: null,
      media: null,
      createdAt: DateTime.now(),
    );
    await _store.saveGroup([pending], pending: true);
    try {
      final confirmed = await _groups.send(
        group: await _groups.getGroup(groupId),
        senderId: myUserId,
        content: text,
        messageType: 'TEXT',
      );
      await _store.confirmGroup(pending.id, confirmed);
      _onConversationChanged?.call();
      return ShareSendStatus.sent;
    } on NetworkException {
      return ShareSendStatus.queued;
    } on ApiException catch (exc) {
      if (exc.statusCode >= 500) return ShareSendStatus.queued;
      await _store.markGroupFailed(pending.id);
      return ShareSendStatus.failed;
    } on TimeoutException {
      return ShareSendStatus.queued;
    } catch (_) {
      // Réponse illisible, panne inattendue : traitée comme une coupure
      // (la ligne reste en file), exactement comme la conversation.
      return ShareSendStatus.queued;
    }
  }

  @override
  Future<ShareSendStatus> sendFile(
    ForwardTarget target,
    PreparedShareFile file,
  ) async {
    final media = PendingMedia(
      path: file.path,
      filename: file.filename,
      mimeType: file.mimeType,
      caption: file.caption,
    );
    if (target.isGroup) {
      final pending = GroupMessage(
        id: _store.newLocalId(),
        groupId: target.id,
        senderId: myUserId,
        senderName: '',
        messageType: file.messageType,
        content: file.caption,
        mediaAssetId: null,
        media: null,
        createdAt: DateTime.now(),
        viewOnce: file.viewOnce,
        pendingMedia: media,
      );
      await _store.saveGroup([pending], pending: true);
      _progress?.set(pending.id, MediaSendPhase.preparation);
      _upload(() => _mediaSender.envoyerGroupe(pending));
      return ShareSendStatus.queued;
    }
    final pending = DirectMessage(
      id: _store.newLocalId(),
      senderId: myUserId,
      recipientId: target.id,
      messageType: file.messageType,
      content: file.caption,
      mediaAssetId: null,
      media: null,
      status: DirectMessageStatus.sent,
      createdAt: DateTime.now(),
      viewOnce: file.viewOnce,
      pendingMedia: media,
    );
    await _store.saveDirect([pending], pending: true);
    _progress?.set(pending.id, MediaSendPhase.preparation);
    _upload(() => _mediaSender.envoyer(pending));
    return ShareSendStatus.queued;
  }

  /// Les téléversements partent l'un après l'autre, EN ARRIÈRE-PLAN.
  ///
  /// La bulle est déjà écrite (en attente) : comme depuis la conversation,
  /// la suite — chiffrement, téléversement, confirmation, ou « Réessayer »
  /// en cas d'échec — se voit dans la discussion, avec sa progression.
  /// Attendre ici bloquerait l'écran le temps de trente photos vers cinq
  /// discussions. À la file, pas en parallèle : sur une connexion mobile,
  /// cent cinquante envois simultanés n'en finiraient aucun. Et si
  /// l'application se ferme entre-temps, la file d'attente (OutboxService)
  /// reprend les lignes restées en attente.
  void _upload(Future<bool> Function() send) {
    _uploads = _uploads.then((_) async {
      try {
        if (await send()) _onConversationChanged?.call();
      } catch (_) {
        // MediaSender traite déjà chaque échec (file ou « Réessayer »).
      }
    });
  }

  static Future<void> _uploads = Future<void>.value();

  @override
  Future<ShareSendStatus> sendContacts(
    ForwardTarget target,
    List<({String displayName, String phone})> cards,
  ) async {
    if (target.isGroup || cards.isEmpty) return ShareSendStatus.failed;
    try {
      final message = await _messaging.sendRich(
        recipientId: target.id,
        messageType: 'CONTACT',
        payload: SealedRichContent.contacts(cards),
      );
      await _store.saveDirect([message]);
      _onConversationChanged?.call();
      return ShareSendStatus.sent;
    } on EncryptionUnavailableException {
      return ShareSendStatus.encryptionBlocked;
    } on ApiException {
      // Pas de file pour une fiche, comme depuis la conversation
      // (`shareRich`) : hors ligne, on le dit plutôt que de la garder.
      return ShareSendStatus.failed;
    } catch (_) {
      return ShareSendStatus.failed;
    }
  }
}
