import 'dart:async';

import 'desktop_linking_service.dart';
import 'linked_devices_service.dart';

/// L'ordinateur, tant que le serveur ne sait pas associer un appareil :
/// `start()` répond `LinkFailed(linkingDisabled)`, et l'écran dit « bientôt
/// disponible » au lieu d'afficher un QR qu'aucun téléphone ne pourrait
/// honorer. Aucune connexion par numéro n'est proposée à la place.
class UnavailableDesktopLinkingService implements DesktopLinkingService {
  final _states = StreamController<DesktopLinkState>.broadcast();
  DesktopLinkState _current = const LinkIdle();

  @override
  Stream<DesktopLinkState> get states =>
      replayLatest(() => _current, _states.stream);

  @override
  DesktopLinkState get current => _current;

  @override
  Stream<DesktopLinkEvent> get events => const Stream.empty();

  @override
  LinkedDeviceInfo? get device => null;

  void _emit(DesktopLinkState state) {
    _current = state;
    if (!_states.isClosed) _states.add(state);
  }

  @override
  Future<void> restore() async => _emit(const LinkIdle());

  @override
  Future<void> start() async =>
      _emit(const LinkFailed(LinkFailure.linkingDisabled, retryable: false));

  @override
  Future<void> refreshCode() => start();

  @override
  Future<void> cancel() async => _emit(const LinkIdle());

  @override
  Future<void> unlink() async => _emit(const LinkUnlinked(UnlinkReason.byUser));

  @override
  void dispose() => _states.close();
}

/// Le téléphone, tant que le serveur ne sait pas associer un appareil.
class UnavailableLinkedDevicesService implements LinkedDevicesService {
  const UnavailableLinkedDevicesService();

  @override
  bool get canLink => false;

  @override
  Stream<List<LinkedDevice>> watch() => Stream.value(const []);

  @override
  Future<PhoneLinkRequest> beginLink(String qrRaw) =>
      Future.error(const LinkScanException(LinkScanError.notPrimary));

  @override
  Future<void> approve(PhoneLinkRequest request) =>
      Future.error(const LinkScanException(LinkScanError.notPrimary));

  @override
  Future<void> reject(PhoneLinkRequest request) async {}

  @override
  Future<void> revoke(int deviceIndex) =>
      Future.error(const LinkScanException(LinkScanError.network));
}
