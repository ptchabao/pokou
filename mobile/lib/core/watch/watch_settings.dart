import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../../l10n/app_localizations.dart';
import 'watch_protocol.dart';

/// Les réglages « Montre » (Réglages › Montre).
///
/// Locaux au téléphone, comme les autres réglages de notification : la
/// montre est appairée à CE téléphone, pas au compte.
class WatchSettings {
  const WatchSettings({this.quickReplies, this.showContent = true});

  /// Les réponses rapides choisies par l'utilisateur, ou `null` pour celles
  /// de Pokou, dans la langue de l'application.
  final List<String>? quickReplies;

  /// « Aperçu du contenu sur la montre ». Coupé, la montre ne reçoit ni
  /// aperçu ni message : seulement les noms, les heures et les non-lus.
  final bool showContent;

  /// Les réponses effectivement proposées.
  List<String> repliesFor(L l) =>
      normalizeQuickReplies(quickReplies ?? defaultWatchQuickReplies(l));

  WatchSettings copyWith({
    List<String>? quickReplies,
    bool resetQuickReplies = false,
    bool? showContent,
  }) => WatchSettings(
    quickReplies: resetQuickReplies
        ? null
        : (quickReplies ?? this.quickReplies),
    showContent: showContent ?? this.showContent,
  );

  Map<String, dynamic> toJson() => {
    'quick_replies': ?quickReplies,
    'show_content': showContent,
  };

  factory WatchSettings.fromJson(Map<String, dynamic> json) => WatchSettings(
    quickReplies: (json['quick_replies'] as List?)?.whereType<String>().toList(),
    showContent: json['show_content'] as bool? ?? true,
  );
}

/// Les réponses rapides de Pokou.
List<String> defaultWatchQuickReplies(L l) => [
  l.watchReplyOnMyWay,
  l.watchReplyYes,
  l.watchReplyNo,
  l.watchReplyLater,
  l.watchReplyThanks,
  l.watchReplyCallMe,
];

/// La clé du coffre. Lue aussi par l'isolat d'arrière-plan (réponse depuis
/// une notification, action de la montre application fermée).
const kWatchSettingsStorageKey = 'pokou_watch_settings';

/// Relit les réglages depuis le coffre, sans Riverpod.
Future<WatchSettings> readWatchSettings([FlutterSecureStorage? storage]) async {
  try {
    final raw = await (storage ?? const FlutterSecureStorage()).read(
      key: kWatchSettingsStorageKey,
    );
    if (raw == null) return const WatchSettings();
    return WatchSettings.fromJson(jsonDecode(raw) as Map<String, dynamic>);
  } catch (_) {
    return const WatchSettings();
  }
}

class WatchSettingsController extends StateNotifier<WatchSettings> {
  WatchSettingsController({FlutterSecureStorage? storage})
    : _storage = storage ?? const FlutterSecureStorage(),
      super(const WatchSettings()) {
    _load();
  }

  final FlutterSecureStorage _storage;

  Future<void> _load() async {
    final loaded = await readWatchSettings(_storage);
    if (mounted) state = loaded;
  }

  Future<void> _persist(WatchSettings next) async {
    state = next;
    try {
      await _storage.write(
        key: kWatchSettingsStorageKey,
        value: jsonEncode(next.toJson()),
      );
    } catch (_) {
      // Le réglage vaut pour cette session ; il sera réécrit au prochain.
    }
  }

  Future<void> setShowContent(bool value) =>
      _persist(state.copyWith(showContent: value));

  Future<void> setQuickReplies(List<String> replies) =>
      _persist(state.copyWith(quickReplies: normalizeQuickReplies(replies)));

  Future<void> resetQuickReplies() =>
      _persist(state.copyWith(resetQuickReplies: true));
}

final watchSettingsProvider =
    StateNotifierProvider<WatchSettingsController, WatchSettings>(
      (ref) => WatchSettingsController(),
    );
