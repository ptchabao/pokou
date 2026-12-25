/// Associer un ordinateur à son compte Pokou en scannant un QR code — la
/// FORME du contrat, pas le protocole.
///
/// ── Ce qui n'existe pas encore, et pourquoi ce fichier existe quand même ──
///
/// Le protocole d'association (échange de clés, multi-appareil, chiffrement
/// de bout en bout partagé entre le téléphone et l'ordinateur) est conçu à
/// part. Aujourd'hui le serveur n'accepte qu'UN trousseau de chiffrement par
/// compte (`DeviceKeyBundle`, backend/app/models/auth.py) : se connecter
/// ailleurs par SMS REMPLACERAIT celui du téléphone, et rendrait illisibles
/// les messages reçus sur le téléphone. L'ordinateur ne passe donc ni par la
/// connexion par SMS, ni par la publication d'un trousseau.
///
/// Ces interfaces fixent ce que l'interface attend du protocole, des deux
/// côtés, pour qu'il se branche sans toucher aux écrans :
///
/// - [DesktopLinkingService] : l'ordinateur affiche un QR, apprend qu'il a
///   été scanné, attend l'accord du téléphone, puis reçoit sa session ;
/// - [PhoneLinkingService] : le téléphone liste ses appareils associés,
///   scanne un QR, l'approuve, et peut déconnecter un appareil.
///
/// Implémentations fournies : `Unavailable…` (le défaut, honnête : « pas
/// encore disponible ») et `Fake…` (développement seulement, derrière un
/// drapeau de compilation, jamais en release — voir linking_flags.dart).
library;

import 'dart:async';

// ── Le QR ───────────────────────────────────────────────────────────────

/// Le préfixe d'un QR d'association Pokou, version comprise. Le lecteur du
/// téléphone ignore tout autre QR (un menu de restaurant, un lien).
///
/// Le CONTENU après le préfixe (jeton éphémère, clé publique éphémère de
/// l'ordinateur…) appartient au protocole ; l'interface ne fait que le
/// transporter.
const linkQrPrefix = 'pokou-link:1:';

/// Le jeton d'un QR d'association, ou `null` si ce n'en est pas un.
String? parseLinkQr(String raw) {
  final value = raw.trim();
  if (!value.startsWith(linkQrPrefix)) return null;
  final token = value.substring(linkQrPrefix.length).trim();
  if (token.isEmpty || token.length > 2048) return null;
  return token;
}

String linkQrData(String token) => '$linkQrPrefix$token';

// ── Côté ordinateur ─────────────────────────────────────────────────────

/// Pourquoi l'association n'a pas abouti.
enum LinkingErrorCode {
  /// Le serveur ne sait pas encore associer un appareil. C'est l'état
  /// normal tant que le protocole n'est pas livré.
  serverNotReady,

  /// Pas de réseau, ou le serveur ne répond pas.
  network,

  /// Le téléphone a refusé l'association.
  rejected,

  /// Tout le reste.
  unknown,
}

/// La session qu'un ordinateur reçoit une fois associé.
class LinkedSession {
  const LinkedSession({
    required this.deviceId,
    required this.accountName,
    this.stayConnected = true,
    this.isDemo = false,
  });

  /// L'identifiant de CET ordinateur côté serveur.
  final String deviceId;

  /// Le nom du compte, pour « Connecté en tant que … ».
  final String accountName;

  /// « Rester connecté » : la session survit à la fermeture de l'app.
  final bool stayConnected;

  /// Session factice (service de développement) : l'interface affiche des
  /// données de démonstration, jamais celles d'un vrai compte.
  final bool isDemo;
}

/// L'état de l'association, vu par l'ordinateur.
sealed class LinkingState {
  const LinkingState();
}

/// Rien n'a encore commencé, ou on prépare le premier QR.
final class LinkingStarting extends LinkingState {
  const LinkingStarting();
}

/// Un QR à afficher, valable jusqu'à [expiresAt]. Le service en émet un
/// nouveau avant l'échéance (toutes les 20 à 30 s).
final class LinkingShowQr extends LinkingState {
  const LinkingShowQr({
    required this.payload,
    required this.expiresAt,
    required this.lifetime,
  });

  /// Ce que le QR encode, préfixe compris (voir [linkQrData]).
  final String payload;
  final DateTime expiresAt;
  final Duration lifetime;
}

/// Le téléphone a lu le QR.
final class LinkingScanned extends LinkingState {
  const LinkingScanned({this.phoneLabel});

  /// « iPhone d'Awa », si le protocole le transmet.
  final String? phoneLabel;
}

/// Le téléphone a lu le QR ; on attend qu'on y touche « Connecter ».
final class LinkingAwaitingApproval extends LinkingState {
  const LinkingAwaitingApproval({this.phoneLabel});

  final String? phoneLabel;
}

/// Associé : l'ordinateur a sa session.
final class LinkingLinked extends LinkingState {
  const LinkingLinked(this.session);

  final LinkedSession session;
}

/// Trop de QR sont passés sans être scannés : on s'arrête, comme WhatsApp
/// Web, jusqu'à ce que quelqu'un clique pour en recharger un.
final class LinkingExpired extends LinkingState {
  const LinkingExpired();
}

/// Échec.
final class LinkingFailed extends LinkingState {
  const LinkingFailed(this.code, {this.cause});

  final LinkingErrorCode code;
  final Object? cause;
}

/// L'ordinateur qui veut se connecter.
abstract class DesktopLinkingService {
  /// L'état courant, puis chaque changement. Diffusé : l'écran de connexion
  /// et la racine de l'application l'écoutent tous les deux.
  Stream<LinkingState> get states;

  /// Le dernier état émis.
  LinkingState get current;

  /// Commence (ou recommence) : prépare un QR et le renouvelle. Avec
  /// [stayConnected], la session obtenue survivra à la fermeture de l'app.
  Future<void> start({bool stayConnected = true});

  /// Après [LinkingExpired] ou [LinkingFailed] : un nouveau QR.
  Future<void> retry();

  /// La case « Rester connecté », qu'on peut cocher pendant que le QR est
  /// affiché : elle vaut pour la session qui sera obtenue.
  void setStayConnected(bool value);

  /// Déconnecte CET ordinateur (menu « Toi » > Déconnecter) : la session est
  /// oubliée, et le serveur prévenu quand le protocole existera.
  Future<void> unlink();

  void dispose();
}

// ── Côté téléphone ──────────────────────────────────────────────────────

enum LinkedDeviceKind { macos, windows, linux, web, unknown }

/// Un ordinateur associé au compte, vu depuis le téléphone.
class LinkedDevice {
  const LinkedDevice({
    required this.id,
    required this.label,
    required this.kind,
    required this.linkedAt,
    this.lastActiveAt,
  });

  final String id;

  /// « Pokou sur macOS », « Chrome sous Windows ».
  final String label;
  final LinkedDeviceKind kind;
  final DateTime linkedAt;
  final DateTime? lastActiveAt;
}

/// Ce que le téléphone apprend d'un QR avant de demander « Connecter ? ».
class LinkRequest {
  const LinkRequest({
    required this.token,
    required this.deviceLabel,
    required this.kind,
  });

  final String token;
  final String deviceLabel;
  final LinkedDeviceKind kind;
}

/// L'association n'est pas encore possible (serveur pas prêt).
class LinkingUnavailableException implements Exception {
  const LinkingUnavailableException();

  @override
  String toString() => 'LinkingUnavailableException';
}

/// Le QR a expiré ou a déjà servi.
class LinkingTokenExpiredException implements Exception {
  const LinkingTokenExpiredException();
}

/// Le téléphone qui associe un ordinateur.
abstract class PhoneLinkingService {
  /// Faux tant que le serveur ne sait pas associer un appareil : l'écran le
  /// dit, au lieu de proposer un bouton qui échouerait.
  bool get isAvailable;

  /// Les ordinateurs associés à ce compte.
  Future<List<LinkedDevice>> listDevices();

  /// Ce que dit le QR lu (quel appareil, quel système) — sans encore rien
  /// associer.
  Future<LinkRequest> inspect(String token);

  /// L'utilisateur a touché « Connecter ».
  Future<LinkedDevice> approve(LinkRequest request);

  /// Déconnecte un ordinateur : sa session est révoquée.
  Future<void> unlink(String deviceId);
}
