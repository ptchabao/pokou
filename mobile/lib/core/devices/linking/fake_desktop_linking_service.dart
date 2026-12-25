import 'dart:async';
import 'dart:convert';
import 'dart:math';

import 'desktop_linking_service.dart';
import 'linked_devices_service.dart';

/// Service d'association FACTICE et scripté — développement seulement.
///
/// Il joue le parcours de docs/multi-appareil.md §13.1 sans serveur : un QR
/// au format `pokou://link?v=1&…` renouvelé à chaque [qrLifetime], arrêté
/// après [maxRotations] sans lecture ([LinkExpired]) ; puis, sur
/// [simulateScan] : [LinkScanned] → [LinkProvisioning] →
/// [LinkSyncingHistory] → [LinkReady].
///
/// N'est construit que derrière `LinkingFlags.fakeLinking`, faux en
/// release. Une session obtenue ici ne mène qu'au mode démo.
class FakeDesktopLinkingService implements DesktopLinkingService {
  FakeDesktopLinkingService({
    this.qrLifetime = const Duration(seconds: 25),
    this.maxRotations = 5,
    this.stepDelay = const Duration(milliseconds: 900),
    Random? random,
  }) : _random = random ?? Random();

  final Duration qrLifetime;
  final int maxRotations;
  final Duration stepDelay;
  final Random _random;

  final _states = StreamController<DesktopLinkState>.broadcast();
  final _events = StreamController<DesktopLinkEvent>.broadcast();
  DesktopLinkState _current = const LinkIdle();
  LinkedDeviceInfo? _device;
  Timer? _timer;
  int _rotation = 0;

  @override
  Stream<DesktopLinkState> get states =>
      replayLatest(() => _current, _states.stream);

  @override
  DesktopLinkState get current => _current;

  @override
  Stream<DesktopLinkEvent> get events => _events.stream;

  @override
  LinkedDeviceInfo? get device => _device;

  void _emit(DesktopLinkState state) {
    _current = state;
    if (!_states.isClosed) _states.add(state);
  }

  String _b64(int bytes) => base64Url
      .encode(List.generate(bytes, (_) => _random.nextInt(256)))
      .replaceAll('=', '');

  void _showNextCode() {
    if (_rotation >= maxRotations) {
      _timer?.cancel();
      _emit(const LinkExpired());
      return;
    }
    _rotation++;
    _emit(
      LinkShowingCode(
        qrPayload: linkQrData(id: 'fake-${_b64(9)}', k: _b64(32), s: _b64(16)),
        expiresAt: DateTime.now().add(qrLifetime),
        rotation: _rotation,
        maxRotations: maxRotations,
      ),
    );
    if (_rotation > 1 && !_events.isClosed) {
      _events.add(const LinkCodeRotated());
    }
    _timer?.cancel();
    _timer = Timer(qrLifetime, _showNextCode);
  }

  @override
  Future<void> restore() async {
    _emit(
      _device == null
          ? const LinkIdle()
          : LinkReady(device: _device!, historyComplete: true),
    );
  }

  @override
  Future<void> start() async {
    _emit(const LinkCreatingCode());
    _rotation = 0;
    _showNextCode();
  }

  @override
  Future<void> refreshCode() async {
    _rotation = 0;
    _showNextCode();
  }

  @override
  Future<void> cancel() async {
    _timer?.cancel();
    _emit(const LinkIdle());
  }

  /// Ce qu'un vrai téléphone ferait en lisant le QR affiché.
  Future<void> simulateScan({bool approve = true}) async {
    if (_current is! LinkShowingCode) return;
    _timer?.cancel();
    _emit(const LinkScanned());
    await Future<void>.delayed(stepDelay);
    if (_states.isClosed) return;
    if (!approve) {
      _emit(const LinkFailed(LinkFailure.rejectedOnPhone, retryable: true));
      return;
    }
    _emit(const LinkProvisioning());
    await Future<void>.delayed(stepDelay);
    for (var chunk = 1; chunk <= 3; chunk++) {
      if (_states.isClosed) return;
      _emit(
        LinkSyncingHistory(
          receivedChunks: chunk,
          totalChunks: 3,
          importedMessages: chunk * 120,
          canUseApp: true,
        ),
      );
      await Future<void>.delayed(stepDelay ~/ 3);
    }
    if (_states.isClosed) return;
    _device = LinkedDeviceInfo(
      userId: 0,
      deviceIndex: 1,
      displayName: 'Démo',
      platform: 'macos',
      linkedAt: DateTime.now(),
    );
    _emit(LinkReady(device: _device!, historyComplete: true));
  }

  /// Ce que ferait la vraie implémentation sur un `401` « appareil
  /// révoqué » : l'ordinateur a été déconnecté depuis le téléphone.
  void simulateRevokedFromPhone() {
    _timer?.cancel();
    _device = null;
    _emit(const LinkUnlinked(UnlinkReason.revokedFromPhone));
  }

  @override
  Future<void> unlink() async {
    _timer?.cancel();
    _device = null;
    _emit(const LinkUnlinked(UnlinkReason.byUser));
  }

  @override
  void dispose() {
    _timer?.cancel();
    _states.close();
    _events.close();
  }
}

/// Le téléphone, version factice : une liste en mémoire.
class FakeLinkedDevicesService implements LinkedDevicesService {
  FakeLinkedDevicesService({List<LinkedDevice>? initial})
    : _devices = [
        ...initial ??
            [
              LinkedDevice(
                deviceIndex: 0,
                role: 'primary',
                platform: 'android',
                label: 'Ce téléphone',
                linkedAt: DateTime(2026, 1, 1),
                current: true,
              ),
            ],
      ];

  final List<LinkedDevice> _devices;
  final _changes = StreamController<List<LinkedDevice>>.broadcast();

  @override
  bool get canLink => true;

  @override
  Stream<List<LinkedDevice>> watch() =>
      replayLatest(() => List.unmodifiable(_devices), _changes.stream);

  void _publish() => _changes.add(List.unmodifiable(_devices));

  @override
  Future<PhoneLinkRequest> beginLink(String qrRaw) async {
    final code = parseLinkQr(qrRaw);
    if (code == null) throw const LinkScanException(LinkScanError.invalidCode);
    if (!code.id.startsWith('fake-')) {
      throw const LinkScanException(LinkScanError.expired);
    }
    return PhoneLinkRequest(
      linkId: code.id,
      platform: 'macos',
      appVersion: '1.42.0',
      expiresAt: DateTime.now().add(const Duration(seconds: 60)),
    );
  }

  @override
  Future<void> approve(PhoneLinkRequest request) async {
    final next = _devices.fold<int>(0, (m, d) => max(m, d.deviceIndex)) + 1;
    _devices.add(
      LinkedDevice(
        deviceIndex: next,
        role: 'companion',
        platform: request.platform,
        label: 'Pokou sur macOS (démo)',
        linkedAt: DateTime.now(),
        lastSeenAt: DateTime.now(),
      ),
    );
    _publish();
  }

  @override
  Future<void> reject(PhoneLinkRequest request) async {}

  @override
  Future<void> revoke(int deviceIndex) async {
    _devices.removeWhere((d) => d.deviceIndex == deviceIndex && !d.isPrimary);
    _publish();
  }
}
