import 'package:cryptography/cryptography.dart' show SimpleKeyPair;
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../auth/presentation/auth_controller.dart';

import '../../../core/identity/identity_providers.dart';
import '../../../core/sync/offline_list.dart';

import '../../../core/media/media_repository.dart';
import '../../../core/sync/pokou_sync_engine.dart';
import '../../../core/providers.dart';
import '../../../core/crypto/e2ee_service.dart';
import '../../../core/crypto/e2ee_outcome.dart';
import '../../../core/crypto/media_cipher.dart';
import '../data/status_content.dart';
import '../data/status_model.dart';
import '../data/status_repository.dart';
import '../data/status_text_style.dart';

class _StatusCryptoAdapter implements StatusCrypto {
  const _StatusCryptoAdapter(this.service);

  final E2EEService service;

  @override
  Future<Set<String>> capabilitiesOf(int peerUserId) =>
      service.capabilitiesOf(peerUserId);

  @override
  Future<String> open({
    required int peerUserId,
    required Map<String, dynamic> envelope,
    required String ciphertext,
  }) => service.open(
    peerUserId: peerUserId,
    envelope: envelope,
    ciphertext: ciphertext,
  );

  @override
  Future<SealOutcome> seal({
    required int peerUserId,
    required String plaintext,
  }) => service.seal(peerUserId: peerUserId, plaintext: plaintext);

  @override
  Future<SimpleKeyPair> identityKeyPair() => service.identityKeyPair();

  @override
  Future<String?> publishedIdentityKey(int userId) async =>
      (await service.peerCrypto(userId)).identityKey;
}

final statusRepositoryProvider = Provider<StatusRepository>((ref) {
  return StatusRepository(
    apiClient: ref.watch(apiClientProvider),
    crypto: _StatusCryptoAdapter(ref.watch(e2eeServiceProvider)),
    store: ref.watch(pokouMessageStoreProvider),
    mutations: ref.watch(mutationQueueProvider),
    myUserId: () => ref.read(authControllerProvider).user?.id,
  );
});

final statusFeedProvider = StreamProvider.autoDispose<List<StatusFeedItem>>((
  ref,
) {
  final repository = ref.watch(statusRepositoryProvider);
  return offlineList(
    store: ref.watch(pokouMessageStoreProvider),
    scope: 'status_feed',
    fetch: repository.getFeedRaw,
    parse: repository.parseFeedItem,
  );
});

/// Qui voit MES statuts — lu par l'écran Statuts, le compositeur et
/// Réglages › Confidentialité, qui affichent tous « Mes contacts › ».
final statusPrivacyProvider = FutureProvider.autoDispose<StatusPrivacy>(
  (ref) => ref.watch(statusRepositoryProvider).getPrivacy(),
);

/// Qui a, en ce moment, au moins un statut que je n'ai pas vu.
///
/// Cette information EXISTAIT déjà — `viewed_by_me` arrive avec chaque
/// statut — et aucun écran hors de l'onglet Actus ne la lisait. L'anneau
/// autour d'une photo se dessine pourtant dans la liste des discussions,
/// dans les contacts, en tête d'une conversation.
///
/// Ce provider recopie donc l'état du fil dans une source que toute
/// l'application peut lire, sans que chaque écran ait à charger le fil des
/// statuts pour savoir s'il faut dessiner un cercle.
///
/// Branché dans `main.dart`, comme le temps réel ci-dessous : l'anneau doit
/// être juste dès l'ouverture de l'application, pas seulement après un
/// passage par l'onglet Actus.
final statusRingSyncProvider = Provider<void>((ref) {
  // Pas de fil sans compte : avant la connexion, la lecture du fil tombait
  // sur un 401 dès le lancement (et sur l'écran du code de vérification).
  final signedIn = ref.watch(
    authControllerProvider.select(
      (state) => state.status == AuthStatus.authenticated,
    ),
  );
  if (!signedIn) return;
  ref.listen<AsyncValue<List<StatusFeedItem>>>(statusFeedProvider, (_, next) {
    final items = next.valueOrNull;
    if (items == null) return;
    ref.read(unseenStatusUsersProvider.notifier).state = {
      for (final item in items)
        if (item.hasUnseen) item.userId,
    };
  }, fireImmediately: true);
});

/// Rallume l'anneau d'un contact dès qu'il publie, sans rien demander.
///
/// « Actualités » était le seul pan de l'application sans aucune poussée : un
/// statut publié restait invisible jusqu'à ce que quelqu'un pense à recharger
/// l'onglet. C'est précisément l'écran qu'on regarde SANS rien demander, donc
/// celui où l'absence de temps réel se remarque le plus.
///
/// Écoute globale (branchée dans main.dart) : l'anneau doit s'allumer même
/// quand on regarde un autre onglet, sinon on n'apprend l'existence du statut
/// qu'en ouvrant celui-ci — ce qui revient au point de départ.
///
/// Le serveur n'envoie que « untel a publié » ; on relit le fil, ce qui
/// applique au passage les filtres de confidentialité et les « déjà vus »
/// calculés côté serveur, au lieu de dupliquer cette logique ici.
final statusRealtimeProvider = Provider<void>((ref) {
  listenDurableEventTypes(ref, (type) {
    // `status:rewrapped` : l'auteur vient de ré-envelopper un statut que
    // notre nouvelle clé d'identité n'ouvrait pas (voir status_rewrap.dart).
    if (type == 'status:new' ||
        type == 'status:deleted' ||
        type == 'status:rewrapped') {
      ref.invalidate(statusFeedProvider);
    }
  });
});

class StatusPostController extends StateNotifier<bool> {
  StatusPostController(this._repository, this._media) : super(false);

  final StatusRepository _repository;
  final MediaRepository _media;

  Future<PokouStatus> postText(
    String text, {
    StatusTextStyle style = StatusTextStyle.plain,
  }) async {
    state = true;
    try {
      return await _repository.createText(text, style: style);
    } finally {
      state = false;
    }
  }

  Future<PokouStatus> postMedia({
    required List<int> bytes,
    required String filename,
    required String mimeType,
    required String contentType,
    String? caption,
    StatusEffects? effects,
    StatusAudioUpload? audio,
  }) async {
    state = true;
    try {
      // La musique d'abord : si elle ne part pas, rien n'est publié.
      StatusAudioClip? clip;
      if (audio != null) {
        final sealedAudio = await MediaCipher.encrypt(
          audio.bytes,
          mimeType: audio.mimeType,
          filename: audio.filename,
        );
        final uploadedAudio = await _media.upload(
          bytes: sealedAudio.blob,
          filename: MediaCipher.uploadFilename,
          mimeType: MediaCipher.uploadMimeType,
          messageType: 'DOCUMENT',
          memoriser: false,
        );
        clip = StatusAudioClip(
          key: sealedAudio.key.withAssetId(uploadedAudio.id),
          start: audio.start,
          duration: audio.duration,
        );
      }
      final encrypted = await MediaCipher.encrypt(
        bytes,
        mimeType: mimeType,
        filename: filename,
        caption: caption,
      );
      final uploaded = await _media.upload(
        bytes: encrypted.blob,
        filename: MediaCipher.uploadFilename,
        mimeType: MediaCipher.uploadMimeType,
        messageType: 'DOCUMENT',
        memoriser: false,
      );
      final status = await _repository.createMedia(
        contentType: contentType,
        mediaAssetId: uploaded.id,
        mediaKey: encrypted.key.withAssetId(uploaded.id),
        audio: clip,
        effects: effects,
      );
      final extension = filename.contains('.')
          ? filename.split('.').last
          : mimeType.split('/').last;
      await _media.memoriserDansCache(
        uploaded.id,
        bytes: bytes,
        extension: extension,
      );
      return status;
    } finally {
      state = false;
    }
  }
}

/// L'extrait musical choisi dans le compositeur, avant chiffrement.
class StatusAudioUpload {
  const StatusAudioUpload({
    required this.bytes,
    required this.filename,
    required this.mimeType,
    this.start = Duration.zero,
    this.duration = StatusAudioClip.maxDuration,
  });

  final List<int> bytes;
  final String filename;
  final String mimeType;
  final Duration start;
  final Duration duration;
}

final statusPostControllerProvider =
    StateNotifierProvider.autoDispose<StatusPostController, bool>((ref) {
      return StatusPostController(
        ref.watch(statusRepositoryProvider),
        ref.watch(mediaRepositoryProvider),
      );
    });
