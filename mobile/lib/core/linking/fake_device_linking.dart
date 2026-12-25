import 'dart:async';
import 'dart:math';

import 'device_linking.dart';

/// Service d'association FACTICE — développement seulement.
///
/// Il joue le parcours complet sans serveur : un QR renouvelé toutes les
/// [qrLifetime], arrêté après [maxQrRotations] sans scan ([LinkingExpired]),
/// puis, sur [simulateScan], « scanné » → « en attente d'accord » →
/// « associé » avec une session marquée démo.
///
/// N'est construit que derrière `LinkingFlags.fakeLinking`, faux en release.
class FakeDesktopLinkingService implements DesktopLinkingService {
  FakeDesktopLinkingService({
    this.qrLifetime = const Duration(seconds: 25),
    this.maxQrRotations = 5,
    this.stepDelay = const Duration(milliseconds: 1200),
    Random? random,
  }) : _random = random ?? Random();

  final Duration qrLifetime;
  final int maxQrRotations;
  final Duration stepDelay;
  final Random _random;

  final _controller = StreamController<LinkingState>.broadcast();
  LinkingState _current = const LinkingStarting();
  Timer? _timer;
  int _rotations = 0;
  bool _stayConnected = true;

  @override
  Stream<LinkingState> get states => _controller.stream;

  @override
  LinkingState get current => _current;

  void _emit(LinkingState state) {
    _current = state;
    if (!_controller.isClosed) _controller.add(state);
  }

  String _token() {
    const alphabet =
        'ABCDEFGHJKLMNPQRSTUVWXYZabcdefghijkmnopqrstuvwxyz23456789';
    return List.generate(
      43,
      (_) => alphabet[_random.nextInt(alphabet.length)],
    ).join();
  }

  void _showNextQr() {
    if (_rotations >= maxQrRotations) {
      _timer?.cancel();
      _emit(const LinkingExpired());
      return;
    }
    _rotations++;
    _emit(
      LinkingShowQr(
        payload: linkQrData('fake.${_token()}'),
        expiresAt: DateTime.now().add(qrLifetime),
        lifetime: qrLifetime,
      ),
    );
    _timer?.cancel();
    _timer = Timer(qrLifetime, _showNextQr);
  }

  @override
  Future<void> start({bool stayConnected = true}) async {
    _stayConnected = stayConnected;
    _rotations = 0;
    _showNextQr();
  }

  @override
  Future<void> retry() => start(stayConnected: _stayConnected);

  @override
  void setStayConnected(bool value) => _stayConnected = value;

  /// Ce qu'un vrai téléphone ferait en scannant le QR affiché.
  Future<void> simulateScan({bool approve = true}) async {
    if (_current is! LinkingShowQr) return;
    _timer?.cancel();
    const phone = 'Téléphone de démonstration';
    _emit(const LinkingScanned(phoneLabel: phone));
    await Future<void>.delayed(stepDelay);
    if (_controller.isClosed) return;
    _emit(const LinkingAwaitingApproval(phoneLabel: phone));
    await Future<void>.delayed(stepDelay);
    if (_controller.isClosed) return;
    if (!approve) {
      _emit(const LinkingFailed(LinkingErrorCode.rejected));
      return;
    }
    _emit(
      LinkingLinked(
        LinkedSession(
          deviceId: 'fake-desktop',
          accountName: 'Démo',
          stayConnected: _stayConnected,
          isDemo: true,
        ),
      ),
    );
  }

  @override
  Future<void> unlink() async {
    _timer?.cancel();
    _emit(const LinkingStarting());
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.close();
  }
}

/// Le téléphone, version factice : une liste en mémoire.
class FakePhoneLinkingService implements PhoneLinkingService {
  FakePhoneLinkingService({List<LinkedDevice>? initial})
    : _devices = [...?initial];

  final List<LinkedDevice> _devices;

  @override
  bool get isAvailable => true;

  @override
  Future<List<LinkedDevice>> listDevices() async => List.unmodifiable(_devices);

  @override
  Future<LinkRequest> inspect(String token) async {
    if (!token.startsWith('fake.')) {
      throw const LinkingTokenExpiredException();
    }
    return LinkRequest(
      token: token,
      deviceLabel: 'Pokou sur macOS (démo)',
      kind: LinkedDeviceKind.macos,
    );
  }

  @override
  Future<LinkedDevice> approve(LinkRequest request) async {
    final device = LinkedDevice(
      id: 'fake-${_devices.length + 1}',
      label: request.deviceLabel,
      kind: request.kind,
      linkedAt: DateTime.now(),
      lastActiveAt: DateTime.now(),
    );
    _devices.add(device);
    return device;
  }

  @override
  Future<void> unlink(String deviceId) async =>
      _devices.removeWhere((device) => device.id == deviceId);
}
