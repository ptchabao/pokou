import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../features/auth/presentation/auth_controller.dart';
import '../../../features/contacts/data/conversation_summary.dart';
import '../../../features/contacts/presentation/discussions_controller.dart';
import '../../media/media_repository.dart';
import '../../providers.dart';
import 'incoming_share_controller.dart';
import 'share_target_platform.dart';

/// Combien de discussions publier en raccourcis de partage. Android n'en
/// montre que quatre ou cinq en tête de sa feuille de partage ; quelques-unes
/// de plus servent quand l'une d'elles ne convient pas au type partagé.
const kMaxShareShortcuts = 6;

/// Les discussions à publier, de la plus récente à la plus ancienne.
///
/// Les mêmes que les « Récentes » de l'écran de transfert : ni inconnu, ni
/// bot, ni communauté, ni archivée. Le NOM et l'avatar seulement — aucun
/// aperçu de message ne quitte l'application.
List<ShareShortcut> buildShareShortcuts(
  List<ConversationSummary> discussions, {
  int max = kMaxShareShortcuts,
  String? Function(MediaMeta avatar)? avatarPathOf,
}) {
  final eligible = [
    for (final d in discussions)
      if (!d.isArchived &&
          ((d.kind == 'group' && d.id != null) ||
              (d.kind == 'contact' &&
                  !d.isUnknownContact &&
                  !d.isBot &&
                  d.contactUserId != null)))
        d,
  ];
  // Par activité : une discussion épinglée mais muette depuis un mois n'est
  // pas celle à qui l'on partage. Le tri est stable — à égalité, l'ordre du
  // serveur.
  final ordered = [...eligible]
    ..sort((a, b) {
      final at = a.lastMessage?.createdAt;
      final bt = b.lastMessage?.createdAt;
      if (at == null && bt == null) return 0;
      if (at == null) return 1;
      if (bt == null) return -1;
      return bt.compareTo(at);
    });
  return [
    for (final d in ordered.take(max))
      ShareShortcut(
        key: d.kind == 'group' ? 'g${d.id}' : 'c${d.contactUserId}',
        name: d.displayName,
        isGroup: d.kind == 'group',
        avatarPath: d.avatar == null ? null : avatarPathOf?.call(d.avatar!),
        lastSentMessageId: d.lastMessage?.isMine == true
            ? d.lastMessage!.messageId
            : null,
      ),
  ];
}

/// Tient les raccourcis de partage à jour : publiés quand les discussions
/// changent (au plus une fois toutes les deux secondes, et seulement si la
/// liste a changé), retirés à la déconnexion.
class ShareShortcutPublisher {
  ShareShortcutPublisher(
    this._platform, {
    Duration debounce = const Duration(seconds: 2),
  }) : _debounce = debounce;

  final ShareTargetPlatform _platform;
  final Duration _debounce;
  Timer? _timer;
  List<ShareShortcut>? _published;

  void update(List<ShareShortcut> shortcuts) {
    _timer?.cancel();
    _timer = Timer(_debounce, () => unawaited(_publish(shortcuts)));
  }

  Future<void> _publish(List<ShareShortcut> shortcuts) async {
    if (listEquals(_published, shortcuts)) return;
    _published = shortcuts;
    await _platform.publishShortcuts(shortcuts);
  }

  /// Déconnexion : plus aucun raccourci, ni suggestion de partage.
  Future<void> clear() async {
    _timer?.cancel();
    _published = null;
    await _platform.clearShortcuts();
  }

  void dispose() => _timer?.cancel();
}

/// Surveillé depuis main.dart, comme la file d'attente.
final shareShortcutsProvider = Provider<void>((ref) {
  final platform = ref.watch(shareTargetPlatformProvider);
  final publisher = ShareShortcutPublisher(platform);
  ref.onDispose(publisher.dispose);

  final status = ref.watch(authControllerProvider.select((s) => s.status));
  if (status == AuthStatus.unauthenticated) {
    // Rien d'un compte ne doit rester dans la feuille de partage d'un
    // téléphone dont on vient de se déconnecter.
    unawaited(publisher.clear());
    return;
  }
  if (status != AuthStatus.authenticated) return;

  final media = ref.watch(mediaRepositoryProvider);
  String? avatarPath(MediaMeta avatar) {
    try {
      return media
          .fichierEnCache(avatar.id, extension: mediaExtension(avatar))
          ?.path;
    } catch (_) {
      return null;
    }
  }

  ref.listen<AsyncValue<List<ConversationSummary>>>(discussionsProvider, (
    _,
    next,
  ) {
    final list = next.valueOrNull;
    if (list == null) return;
    publisher.update(buildShareShortcuts(list, avatarPathOf: avatarPath));
  }, fireImmediately: true);
});
