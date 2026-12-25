/// Associer un ordinateur à son compte Pokou par QR code — le contrat côté
/// ordinateur, tel que défini par docs/multi-appareil.md §13.1.
///
/// ── Ce qui n'existe pas encore ──────────────────────────────────────────
///
/// Le protocole (docs/multi-appareil.md §3 : session d'association, clés
/// éphémères, liste d'appareils signée, éventail par appareil) n'est pas
/// livré. Aujourd'hui le serveur n'accepte qu'UN trousseau de chiffrement
/// par compte (`DeviceKeyBundle`, backend/app/models/auth.py) : se connecter
/// ailleurs par numéro/SMS REMPLACERAIT celui du téléphone et fermerait sa
/// session. L'ordinateur ne propose donc AUCUNE connexion par numéro, et ne
/// publie aucun trousseau.
///
/// Implémentations fournies : `UnavailableDesktopLinkingService` (le défaut,
/// honnête : « bientôt disponible ») et `FakeDesktopLinkingService`
/// (développement, derrière un drapeau de compilation, jamais en release —
/// voir linking_flags.dart). La vraie implémentation remplacera la première
/// dans `desktopLinkingServiceProvider`, sans toucher aux écrans.
library;

import 'dart:async';

/// L'ordinateur qui veut se connecter.
abstract interface class DesktopLinkingService {
  /// État courant, rejoué à chaque nouvel abonné (dernier état connu).
  Stream<DesktopLinkState> get states;
  DesktopLinkState get current;

  /// Évènements ponctuels (toasts, journaux), non rejoués.
  Stream<DesktopLinkEvent> get events;

  /// Au démarrage de l'application : appareil déjà associé ?
  /// → [LinkReady], sinon [LinkIdle]. Ne lève pas.
  Future<void> restore();

  /// [LinkIdle] | [LinkFailed] | [LinkExpired] | [LinkUnlinked]
  /// → [LinkCreatingCode] → [LinkShowingCode].
  Future<void> start();

  /// Force un nouveau QR (nouvel identifiant d'association).
  Future<void> refreshCode();

  /// Abandonne l'association en cours. → [LinkIdle].
  Future<void> cancel();

  /// Déconnecte CET ordinateur, efface clés et base locale.
  /// → `LinkUnlinked(UnlinkReason.byUser)`.
  Future<void> unlink();

  /// L'appareil associé, `null` sinon.
  LinkedDeviceInfo? get device;

  /// Libère les minuteries et les flux (fin de vie du provider).
  void dispose();
}

sealed class DesktopLinkState {
  const DesktopLinkState();
}

final class LinkIdle extends DesktopLinkState {
  const LinkIdle();
}

final class LinkCreatingCode extends DesktopLinkState {
  const LinkCreatingCode();
}

final class LinkShowingCode extends DesktopLinkState {
  const LinkShowingCode({
    required this.qrPayload,
    required this.expiresAt,
    required this.rotation,
    required this.maxRotations,
  });

  /// « pokou://link?v=1&id=…&k=…&s=… », à rendre tel quel.
  final String qrPayload;

  /// Rotation automatique à l'échéance.
  final DateTime expiresAt;

  /// 1..[maxRotations].
  final int rotation;

  /// Au-delà : [LinkExpired].
  final int maxRotations;
}

/// Lu par le téléphone, en attente d'approbation.
final class LinkScanned extends DesktopLinkState {
  const LinkScanned();
}

/// Approuvé : clés, jetons, pré-clés.
final class LinkProvisioning extends DesktopLinkState {
  const LinkProvisioning();
}

final class LinkSyncingHistory extends DesktopLinkState {
  const LinkSyncingHistory({
    required this.receivedChunks,
    required this.totalChunks,
    required this.importedMessages,
    required this.canUseApp,
  });

  final int receivedChunks;

  /// `null` tant que le téléphone n'a pas annoncé le total.
  final int? totalChunks;
  final int importedMessages;

  /// Vrai : l'interface peut s'ouvrir pendant l'import.
  final bool canUseApp;
}

final class LinkReady extends DesktopLinkState {
  const LinkReady({required this.device, required this.historyComplete});

  final LinkedDeviceInfo device;
  final bool historyComplete;
}

/// Rotations épuisées : bouton « Recharger ».
final class LinkExpired extends DesktopLinkState {
  const LinkExpired();
}

final class LinkFailed extends DesktopLinkState {
  const LinkFailed(this.reason, {required this.retryable});

  final LinkFailure reason;
  final bool retryable;
}

final class LinkUnlinked extends DesktopLinkState {
  const LinkUnlinked(this.reason);

  final UnlinkReason reason;
}

enum LinkFailure {
  network,
  rejectedOnPhone,
  tooManyDevices,
  phoneTooOld,

  /// L'association n'est pas (encore) ouverte. C'est l'état du service par
  /// défaut tant que le protocole n'est pas livré.
  linkingDisabled,
  protocolError,
  keystoreUnavailable,
  serverRefused,
}

enum UnlinkReason {
  byUser,
  revokedFromPhone,
  inactive,
  primaryChanged,
  sessionRevoked,
}

sealed class DesktopLinkEvent {
  const DesktopLinkEvent();
}

final class LinkCodeRotated extends DesktopLinkEvent {
  const LinkCodeRotated();
}

/// Relais indisponible (docs/multi-appareil.md §4.8).
final class PrimaryOfflineNotice extends DesktopLinkEvent {
  const PrimaryOfflineNotice();
}

final class HistoryChunkFailed extends DesktopLinkEvent {
  const HistoryChunkFailed(this.seq);

  final int seq;
}

class LinkedDeviceInfo {
  const LinkedDeviceInfo({
    required this.userId,
    required this.deviceIndex,
    required this.displayName,
    required this.platform,
    required this.linkedAt,
  });

  final int userId;
  final int deviceIndex;

  /// Nom du compte.
  final String displayName;

  /// macos | windows | linux
  final String platform;
  final DateTime linkedAt;
}

// ── Le QR ───────────────────────────────────────────────────────────────

/// Les paramètres d'un QR d'association (docs/multi-appareil.md §3.2), ou
/// `null` si ce n'en est pas un. Le téléphone ignore tout autre QR.
///
/// `id` : identifiant d'association ; `k` : clé éphémère X25519 de
/// l'ordinateur ; `s` : secret d'association, jamais envoyé au serveur.
({String id, String k, String s})? parseLinkQr(String raw) {
  final uri = Uri.tryParse(raw.trim());
  if (uri == null || uri.scheme != 'pokou' || uri.host != 'link') return null;
  final p = uri.queryParameters;
  if (p['v'] != '1') return null;
  final id = p['id'], k = p['k'], s = p['s'];
  if (id == null || k == null || s == null) return null;
  if (id.isEmpty || k.isEmpty || s.isEmpty) return null;
  return (id: id, k: k, s: s);
}

String linkQrData({required String id, required String k, required String s}) =>
    Uri(
      scheme: 'pokou',
      host: 'link',
      queryParameters: {'v': '1', 'id': id, 'k': k, 's': s},
    ).toString();

/// Un flux qui rejoue la dernière valeur à chaque abonné, puis suit
/// [updates] (un flux diffusé).
///
/// L'abonnement à [updates] est pris DANS `onListen`, de façon synchrone : un
/// générateur `async*` (`yield current; yield* updates`) laissait passer les
/// valeurs émises entre les deux, et l'écran restait sur un état périmé.
Stream<T> replayLatest<T>(T Function() latest, Stream<T> updates) {
  late final StreamController<T> controller;
  StreamSubscription<T>? subscription;
  controller = StreamController<T>(
    onListen: () {
      controller.add(latest());
      subscription = updates.listen(
        controller.add,
        onError: controller.addError,
        onDone: controller.close,
      );
    },
    onPause: () => subscription?.pause(),
    onResume: () => subscription?.resume(),
    onCancel: () => subscription?.cancel(),
  );
  return controller.stream;
}
