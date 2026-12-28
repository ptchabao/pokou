import 'dart:async';

import 'package:pokou/core/sharing/incoming/share_target_platform.dart';
import 'package:pokou/core/sharing/incoming/shared_content.dart';

/// Une plateforme de partage simulée : on y pousse des partages comme le
/// ferait le greffon, et elle note ce que Pokou publie.
class FakeSharePlatform implements ShareTargetPlatform {
  FakeSharePlatform({
    this.initial = const [],
    this.extras = const ShareExtras(),
    this.launchKey,
    this.urlShares = false,
  });

  List<RawSharedItem> initial;
  ShareExtras extras;
  String? launchKey;
  final bool urlShares;

  final items = StreamController<List<RawSharedItem>>.broadcast();
  final launches = StreamController<String>.broadcast();
  final published = <List<ShareShortcut>>[];
  final reported = <ShareShortcut>[];
  int clears = 0;
  int resets = 0;

  @override
  Future<List<RawSharedItem>> initialItems() async => initial;

  @override
  Stream<List<RawSharedItem>> get itemStream => items.stream;

  @override
  Future<void> reset() async {
    resets++;
    initial = const [];
  }

  @override
  Future<ShareExtras> takeShareExtras() async {
    final value = extras;
    extras = const ShareExtras();
    return value;
  }

  @override
  Future<String?> takeLaunchConversationKey() async {
    final value = launchKey;
    launchKey = null;
    return value;
  }

  @override
  Stream<String> get launchConversations => launches.stream;

  @override
  Future<void> publishShortcuts(List<ShareShortcut> shortcuts) async =>
      published.add(shortcuts);

  @override
  Future<void> clearShortcuts() async => clears++;

  @override
  Future<void> reportSent(ShareShortcut target) async => reported.add(target);

  @override
  bool get urlItemsAreShares => urlShares;
}
