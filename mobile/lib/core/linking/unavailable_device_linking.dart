import 'dart:async';

import 'device_linking.dart';

/// L'ordinateur, tant que le serveur ne sait pas associer un appareil : il
/// le dit, sans afficher de QR qu'aucun téléphone ne pourrait honorer.
class UnavailableDesktopLinkingService implements DesktopLinkingService {
  final _controller = StreamController<LinkingState>.broadcast();
  LinkingState _current = const LinkingStarting();

  @override
  Stream<LinkingState> get states => _controller.stream;

  @override
  LinkingState get current => _current;

  void _emit(LinkingState state) {
    _current = state;
    if (!_controller.isClosed) _controller.add(state);
  }

  @override
  Future<void> start({bool stayConnected = true}) async =>
      _emit(const LinkingFailed(LinkingErrorCode.serverNotReady));

  @override
  Future<void> retry() => start();

  @override
  void setStayConnected(bool value) {}

  @override
  Future<void> unlink() async => _emit(const LinkingStarting());

  @override
  void dispose() => _controller.close();
}

/// Le téléphone, tant que le serveur ne sait pas associer un appareil.
class UnavailablePhoneLinkingService implements PhoneLinkingService {
  const UnavailablePhoneLinkingService();

  @override
  bool get isAvailable => false;

  @override
  Future<List<LinkedDevice>> listDevices() async => const [];

  @override
  Future<LinkRequest> inspect(String token) =>
      Future.error(const LinkingUnavailableException());

  @override
  Future<LinkedDevice> approve(LinkRequest request) =>
      Future.error(const LinkingUnavailableException());

  @override
  Future<void> unlink(String deviceId) =>
      Future.error(const LinkingUnavailableException());
}
