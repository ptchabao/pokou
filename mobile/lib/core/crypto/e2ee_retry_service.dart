import 'dart:async';
import 'dart:convert';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../features/auth/presentation/auth_controller.dart';
import '../../features/groups/data/group_model.dart';
import '../../features/groups/data/group_repository.dart';
import '../../features/groups/presentation/group_controller.dart';
import '../../features/messaging/data/direct_message_model.dart';
import '../../features/messaging/data/messaging_repository.dart';
import '../../features/messaging/presentation/messaging_controller.dart';
import '../../features/status/data/status_rewrap.dart';
import '../api/api_client.dart';
import '../api/api_exceptions.dart';
import '../providers.dart';
import '../storage/pokou_message_store.dart';
import '../sync/pokou_sync_engine.dart';
import 'e2ee_outcome.dart';
import 'e2ee_service.dart';
import 'undecryptable.dart';

/// Reçus de nouvel essai : aucun message ne reste illisible pour de bon.
///
/// Une clé de message ne sert qu'une fois (chiffrement de bout en bout).
/// Réinstallation, cache effacé, deux traitements concurrents : le
/// destinataire peut se retrouver avec un chiffré qu'il ne peut plus ouvrir
/// — une bulle vide.
///
/// - Côté DESTINATAIRE : chaque échec de déchiffrement est signalé
///   ([reportUndecryptable]) et devient une demande au serveur.
/// - Côté EXPÉDITEUR : son téléphone a le clair de ce qu'il a envoyé. Il le
///   rescelle POUR CE SEUL destinataire, par une session à deux NEUVE
///   ([E2EEService.sealFresh]) — si l'ancienne était perdue, la continuer
///   échouerait encore.
/// - Le destinataire l'ouvre, le range ouvert, et la bulle se remplit.
///
/// Le serveur ne voit que du chiffré. Rien ne part si l'expéditeur n'a plus
/// le clair : la demande est close comme « indisponible ».
/// Ce que vaut une re-livraison, côté stockage local (voir
/// PokouMessageStore.setRetryState).
/// Le `type` du push silencieux qui réveille un téléphone pour ses
/// re-livraisons (envoyé par le serveur quand il n'est pas connecté).
const kE2eeRetryPushType = 'e2ee_retry';

const kRetryAsk = 'ASK';
const kRetryUnavailable = 'UNAVAILABLE';

/// Le travail des reçus de nouvel essai, sans Riverpod : l'application s'en
/// sert par [E2EERetryService], et l'isolat des notifications aussi,
/// réveillé par un push silencieux quand l'application est fermée (voir
/// background_notifications.dart). Sans ce réveil, l'expéditeur ne
/// re-livrait qu'en rouvrant Pokou — parfois des jours plus tard.
class E2EERetryWorker {
  E2EERetryWorker({
    required ApiClient api,
    required PokouMessageStore store,
    required E2EEService e2ee,
    required MessagingRepository messaging,
    required GroupRepository groups,
    required int? Function() me,
    StatusRewrapWorker? statusRewraps,
  }) : _api = api,
       _store = store,
       _e2ee = e2ee,
       _messaging = messaging,
       _groups = groups,
       _me = me,
       _statusRewraps =
           statusRewraps ??
           StatusRewrapWorker(
             api: api,
             crypto: E2EEStatusRewrapCrypto(e2ee),
             me: me,
           );

  final ApiClient _api;
  final PokouMessageStore _store;
  final E2EEService _e2ee;
  final MessagingRepository _messaging;
  final GroupRepository _groups;
  final int? Function() _me;

  /// Les statuts à ré-envelopper pour un contact qui a changé de téléphone :
  /// même file (`status_rewraps` dans GET /e2ee/retries), même réveil.
  final StatusRewrapWorker _statusRewraps;

  final Set<String> _asked = {};
  bool _running = false;
  bool _again = false;
  final _unavailable = StreamController<void>.broadcast();

  /// Un message vient de passer « indisponible ».
  Stream<void> get unavailableChanges => _unavailable.stream;

  /// Demande à l'expéditeur de re-livrer ce message. Hors ligne, la demande
  /// est GARDÉE (stockage local) et repart au retour du réseau, même après
  /// un redémarrage — elle se perdait jusqu'ici avec la mémoire.
  Future<void> request(
    String kind,
    String messageId, {
    bool force = false,
  }) async {
    final key = '$kind:$messageId';
    if (_me() == null) return;
    if (force) _asked.remove(key);
    if (!_asked.add(key)) return;
    // Déjà déclaré impossible : on ne relance pas une attente sans fin.
    if (!force &&
        await _store.retryStateOf(kind, messageId) == kRetryUnavailable) {
      return;
    }
    try {
      await _api.post(
        '/e2ee/retries',
        body: {'kind': kind, 'message_id': messageId},
      );
      await _store.clearRetryState(kind, messageId);
    } on ApiException catch (e) {
      // 404 : ce message ne peut pas m'être re-livré (je n'en suis pas le
      // destinataire, ou je suis entré dans le groupe après lui).
      if (e.statusCode == 404) {
        await _markUnavailable(kind, messageId);
        return;
      }
      _asked.remove(key);
      await _store.setRetryState(kind, messageId, kRetryAsk);
    } catch (_) {
      _asked.remove(key);
      await _store.setRetryState(kind, messageId, kRetryAsk);
    }
  }

  /// Renvoie les demandes restées en attente faute de réseau.
  Future<void> flushRequests() async {
    final waiting = await _store.retryStates(kRetryAsk);
    for (final r in waiting) {
      await request(r.kind, r.messageId);
    }
  }

  Future<void> _markUnavailable(String kind, String messageId) async {
    await _store.setRetryState(kind, messageId, kRetryUnavailable);
    _unavailable.add(null);
  }

  /// Traite ce qui attend : renvoyer mes demandes, re-livrer (expéditeur),
  /// ouvrir (destinataire).
  Future<void> process() async {
    if (_me() == null) return;
    if (_running) {
      _again = true;
      return;
    }
    _running = true;
    try {
      do {
        _again = false;
        await flushRequests();
        final response =
            await _api.get('/e2ee/retries') as Map<String, dynamic>;
        // Un élément qui échoue ne bloque pas les autres : il sera repris
        // au prochain passage.
        for (final item in (response['to_fulfill'] as List? ?? const [])) {
          try {
            await _fulfill(item as Map<String, dynamic>);
          } catch (_) {}
        }
        for (final item in (response['to_open'] as List? ?? const [])) {
          try {
            await _open(item as Map<String, dynamic>);
          } catch (_) {}
        }
        final rewraps = response['status_rewraps'];
        if (rewraps is List && rewraps.isNotEmpty) {
          await _statusRewraps.fulfillAll(rewraps);
        }
      } while (_again);
    } catch (_) {
      // Réseau : réessayé au retour de la connexion ou au premier plan.
    } finally {
      _running = false;
    }
  }

  Future<void> _fulfill(Map<String, dynamic> item) async {
    final me = _me();
    final api = _api;
    final store = _store;
    final kind = item['kind'] as String;
    final messageId = item['message_id'] as String;
    final retryId = item['id'] as String;
    final requesterId = item['requester_id'] as int;

    String? body;
    if (kind == 'direct') {
      final m = await store.directById(messageId);
      // Le téléphone ne croit pas le serveur sur parole : il ne re-livre
      // qu'au DESTINATAIRE de ce message.
      if (m != null &&
          !m.isEncrypted &&
          m.senderId == me &&
          m.recipientId == requesterId) {
        body = MessagingRepository.directPlaintextOf(m);
      }
    } else {
      final m = await store.groupById(messageId);
      if (m != null &&
          !m.isEncrypted &&
          m.senderId == me &&
          await _wasMemberWhenSent(m.groupId, requesterId, m.createdAt)) {
        body = GroupRepository.groupBodyOf(m);
      }
    }
    if (body == null) {
      await api.post(
        '/e2ee/retries/$retryId/fulfill',
        body: const {'unavailable': true},
      );
      return;
    }
    final sealed = await _e2ee.sealFresh(
      peerUserId: requesterId,
      plaintext: jsonEncode({
        'v': 1,
        'kind': kind,
        'message_id': messageId,
        'body': body,
      }),
    );
    if (sealed is! SealEncrypted) return; // réessayé plus tard
    await api.post(
      '/e2ee/retries/$retryId/fulfill',
      body: {
        'encryption': sealed.encryption,
        'ciphertext': sealed.ciphertext,
        'envelope': sealed.envelope,
      },
    );
  }

  /// [userId] est-il ENCORE membre du groupe, et l'était-il déjà quand le
  /// message a été écrit ? Un membre arrivé après coup ne doit pas lire
  /// l'historique, même si le serveur le demande.
  Future<bool> _wasMemberWhenSent(
    int groupId,
    int userId,
    DateTime sentAt,
  ) async {
    final group = await _groups.getGroup(groupId);
    for (final member in group.members) {
      if (member.userId != userId) continue;
      final joinedAt = member.joinedAt;
      return joinedAt != null && !joinedAt.isAfter(sentAt);
    }
    return false;
  }

  Future<void> _open(Map<String, dynamic> item) async {
    final api = _api;
    final store = _store;
    final retryId = item['id'] as String;
    final kind = item['kind'] as String;
    final messageId = item['message_id'] as String;
    final raw = item['message'] as Map<String, dynamic>?;

    if (item['status'] == 'DELIVERED' && raw != null) {
      final clear = await _e2ee.open(
        peerUserId: item['sender_id'] as int,
        envelope: item['envelope'] as Map<String, dynamic>,
        ciphertext: item['ciphertext'] as String,
      );
      final wrapper = jsonDecode(clear) as Map<String, dynamic>;
      if (wrapper['kind'] != kind || wrapper['message_id'] != messageId) {
        throw const FormatException('Re-livraison hors contexte');
      }
      final body = wrapper['body'] as String;
      if (kind == 'direct') {
        final message = DirectMessage.fromJson(raw);
        final opened = _messaging.resolveDirectPlaintext(message, body);
        if (!opened.isEncrypted) {
          await store.saveDirect([opened]);
          store.announceRecovered(group: false, message: opened.toJson());
        }
      } else {
        final message = GroupMessage.fromJson(raw);
        final opened = _groups.resolveGroupBody(message, body);
        await store.saveGroup([opened]);
        store.announceRecovered(group: true, message: opened.toJson());
      }
      await store.clearRetryState(kind, messageId);
    } else if (item['status'] == 'UNAVAILABLE') {
      // L'expéditeur n'a plus le clair : rien ne viendra. La bulle le dit
      // au lieu d'attendre pour toujours.
      await _markUnavailable(kind, messageId);
    }
    await api.post('/e2ee/retries/$retryId/ack', body: const {});
  }

  void dispose() => _unavailable.close();
}

/// Les reçus de nouvel essai dans l'application : quand les traiter.
///
/// - au démarrage ;
/// - à chaque événement `e2ee:retry*` (temps réel ou rattrapé) ;
/// - au RETOUR DU RÉSEAU : les demandes parties hors ligne repartent, et
///   l'expéditeur re-livre ce qu'on lui a demandé pendant la coupure ;
/// - au retour au premier plan : l'application a pu dormir des heures, et
///   l'isolat des notifications a pu changer des états pendant ce temps ;
/// - à la demande, depuis une bulle « En attente de ce message ».
class E2EERetryService {
  E2EERetryService(this._ref)
    : worker = E2EERetryWorker(
        api: _ref.read(apiClientProvider),
        store: _ref.read(pokouMessageStoreProvider),
        e2ee: _ref.read(e2eeServiceProvider),
        messaging: _ref.read(messagingRepositoryProvider),
        groups: _ref.read(groupRepositoryProvider),
        me: () => _ref.read(authControllerProvider).user?.id,
      ) {
    _reports = undecryptableReports.listen(
      (r) => unawaited(worker.request(r.kind, r.messageId)),
    );
    listenDurableEventTypes(_ref, (type) {
      if (type.startsWith('e2ee:retry')) unawaited(process());
    });
    _connection = _ref.read(wsClientProvider).connectionChanges.listen((
      connected,
    ) {
      if (connected) unawaited(process());
    });
    _unavailable = worker.unavailableChanges.listen(
      (_) => _ref.invalidate(unavailableMessagesProvider),
    );
    _lifecycle = AppLifecycleListener(
      onResume: () {
        _ref.invalidate(unavailableMessagesProvider);
        unawaited(process());
      },
    );
    unawaited(process());
  }

  final Ref _ref;
  final E2EERetryWorker worker;
  StreamSubscription<({String kind, String messageId})>? _reports;
  StreamSubscription<bool>? _connection;
  StreamSubscription<void>? _unavailable;
  AppLifecycleListener? _lifecycle;

  Future<void> process() => worker.process();

  /// « Réessayer », depuis une bulle en attente : redemande, même si une
  /// demande est déjà partie, puis traite tout de suite.
  Future<void> retryNow(String kind, String messageId) async {
    await worker.request(kind, messageId, force: true);
    await process();
  }

  void dispose() {
    _reports?.cancel();
    _connection?.cancel();
    _unavailable?.cancel();
    _lifecycle?.dispose();
    worker.dispose();
  }
}

/// Les messages que l'expéditeur ne pourra plus re-livrer, sous la forme
/// `kind:id`. Relu quand un message change d'état et au retour au premier
/// plan.
final unavailableMessagesProvider = FutureProvider<Set<String>>((ref) async {
  final store = ref.read(pokouMessageStoreProvider);
  final rows = await store.retryStates(kRetryUnavailable);
  return {for (final r in rows) '${r.kind}:${r.messageId}'};
});

final e2eeRetryServiceProvider = Provider<E2EERetryService>((ref) {
  final service = E2EERetryService(ref);
  ref.onDispose(service.dispose);
  return service;
});
