import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

/// L'état de la montre vu du téléphone.
@immutable
class WatchStatus {
  const WatchStatus({this.paired = false, this.installed = false});

  /// Une montre est appairée à ce téléphone.
  final bool paired;

  /// L'application Pokou est installée sur cette montre.
  final bool installed;

  /// Le pont ne travaille que dans ce cas : rien n'est calculé ni envoyé
  /// pour une montre qui n'existe pas ou n'a pas Pokou.
  bool get active => paired && installed;

  static const none = WatchStatus();

  factory WatchStatus.fromMap(Map<dynamic, dynamic>? map) => WatchStatus(
    paired: map?['paired'] == true,
    installed: map?['installed'] == true,
  );

  @override
  bool operator ==(Object other) =>
      other is WatchStatus &&
      other.paired == paired &&
      other.installed == installed;

  @override
  int get hashCode => Object.hash(paired, installed);
}

/// Ce que le pont attend de la plateforme : savoir s'il y a une montre,
/// lui envoyer l'instantané, la purger, et recevoir ses actions.
abstract class WatchPlatform {
  Future<WatchStatus> status();

  /// Remplace l'instantané de la montre.
  Future<void> send(String snapshotJson);

  /// Efface tout ce que la montre garde de Pokou.
  Future<void> purge();

  /// Les actions arrivées pendant que Dart ne tournait pas, puis celles
  /// qui arrivent. Appelé une fois, quand le pont est prêt.
  Future<List<String>> attach();

  /// Les actions de la montre (JSON).
  Stream<String> get actions;

  /// L'état de la montre a changé (appairage, installation).
  Stream<WatchStatus> get statusChanges;

  /// Le moteur d'arrière-plan a fini son travail.
  Future<void> finished();
}

/// Le canal `pokou/watch`, servi par `WatchBridgePlugin.kt` (Data Layer) et
/// `WatchSessionBridge.swift` (WatchConnectivity).
class MethodChannelWatchPlatform implements WatchPlatform {
  MethodChannelWatchPlatform({MethodChannel? channel})
    : _channel = channel ?? const MethodChannel('pokou/watch') {
    _channel.setMethodCallHandler(_onCall);
  }

  final MethodChannel _channel;
  final _actions = StreamController<String>.broadcast();
  final _status = StreamController<WatchStatus>.broadcast();

  /// Pas de montre possible : web, ordinateur, ou plateforme sans le code
  /// natif (tests).
  static bool get supported =>
      !kIsWeb &&
      (defaultTargetPlatform == TargetPlatform.android ||
          defaultTargetPlatform == TargetPlatform.iOS);

  Future<dynamic> _onCall(MethodCall call) async {
    switch (call.method) {
      case 'action':
        final raw = call.arguments;
        if (raw is String) _actions.add(raw);
      case 'status':
        _status.add(WatchStatus.fromMap(call.arguments as Map?));
    }
    return null;
  }

  @override
  Future<WatchStatus> status() async {
    if (!supported) return WatchStatus.none;
    try {
      return WatchStatus.fromMap(
        await _channel.invokeMethod<Map<dynamic, dynamic>>('status'),
      );
    } catch (_) {
      // Pas de services Wear OS, pas de WatchConnectivity : pas de montre.
      return WatchStatus.none;
    }
  }

  @override
  Future<void> send(String snapshotJson) =>
      _invoke('send', snapshotJson);

  @override
  Future<void> purge() => _invoke('purge');

  @override
  Future<List<String>> attach() async {
    if (!supported) return const [];
    try {
      final pending = await _channel.invokeMethod<List<dynamic>>('attach');
      return [...?pending?.whereType<String>()];
    } catch (_) {
      return const [];
    }
  }

  @override
  Stream<String> get actions => _actions.stream;

  @override
  Stream<WatchStatus> get statusChanges => _status.stream;

  @override
  Future<void> finished() => _invoke('finished');

  Future<void> _invoke(String method, [Object? arguments]) async {
    if (!supported) return;
    try {
      await _channel.invokeMethod<void>(method, arguments);
    } catch (exc) {
      debugPrint('[Watch] $method impossible: $exc');
    }
  }
}
