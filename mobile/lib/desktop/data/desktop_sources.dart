import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/media/media_repository.dart' show MediaMeta;
import '../../features/auth/presentation/auth_controller.dart';
import '../../features/calls/presentation/missed_calls_badge.dart';
import '../../features/communities/presentation/community_controller.dart';
import '../../features/contacts/data/conversation_summary.dart';
import '../../features/contacts/presentation/contacts_controller.dart';
import '../../features/contacts/presentation/discussions_controller.dart';
import '../demo/desktop_demo_panes.dart';
import '../demo/desktop_demo_store.dart';
import '../desktop_session.dart';
import '../shell/desktop_shell_state.dart';
import 'live_desktop_panes.dart';

/// Ce que la coquille ordinateur lit — et d'où elle le lit.
///
/// Chaque source a deux origines : les providers du téléphone, tels quels
/// (`discussionsProvider`, `myCommunitiesProvider`, `unseenMissedCallsProvider`,
/// `contactsProvider`, `authControllerProvider`) quand l'ordinateur est
/// associé, et le magasin de démonstration en mode démo. La coquille ne
/// voit que ces providers-ci, et ne sait pas lequel des deux répond.

/// Moi, en bas de la barre latérale.
class DesktopProfile {
  const DesktopProfile({required this.name, this.avatar, this.userId});

  final String name;
  final MediaMeta? avatar;
  final int? userId;
}

/// Une communauté de la barre latérale.
class DesktopCommunityEntry {
  const DesktopCommunityEntry({
    required this.id,
    required this.name,
    required this.unread,
    required this.groupCount,
    this.description,
    this.avatar,
  });

  final int id;
  final String name;
  final int unread;
  final int groupCount;
  final String? description;
  final MediaMeta? avatar;
}

/// Un contact, pour « Nouvelle discussion ».
class DesktopContactEntry {
  const DesktopContactEntry({
    required this.name,
    this.userId,
    this.about,
    this.avatar,
  });

  final String name;
  final int? userId;
  final String? about;
  final MediaMeta? avatar;
}

/// Les gestes du menu d'une discussion (clic droit, chevron au survol).
abstract class DesktopChatActions {
  /// « Marquer comme lue / non lue » : le serveur n'a pas encore cette
  /// route ; l'entrée est masquée quand c'est faux.
  bool get canMarkUnread;

  Future<void> setPinned(ConversationSummary chat, bool pinned);
  Future<void> setMuted(ConversationSummary chat, bool muted);
  Future<void> setFavorite(ConversationSummary chat, bool favorite);
  Future<void> setUnread(ConversationSummary chat, bool unread);
  Future<void> archive(ConversationSummary chat);

  /// La discussion avec ce contact — existante, ou nouvelle.
  ConversationSummary openWith(DesktopContactEntry contact);
}

/// Ce que les colonnes 2 et 3 affichent, hors liste des discussions.
abstract class DesktopPanes {
  /// La discussion ouverte, dans la troisième colonne.
  Widget conversation(BuildContext context, ConversationSummary chat);

  /// La conversation avec Baba, dans la troisième colonne.
  Widget baba(BuildContext context, String? question);

  /// La deuxième colonne d'une section autre que les discussions.
  Widget section(BuildContext context, DesktopSection section);

  /// Une communauté choisie dans la barre latérale.
  Widget community(BuildContext context, DesktopCommunityEntry community);
}

final desktopDiscussionsProvider =
    Provider<AsyncValue<List<ConversationSummary>>>((ref) {
      if (ref.watch(desktopDemoModeProvider)) {
        return AsyncData(ref.watch(desktopDemoStoreProvider).chats);
      }
      return ref.watch(discussionsProvider);
    });

final desktopCommunitiesProvider = Provider<List<DesktopCommunityEntry>>((ref) {
  if (ref.watch(desktopDemoModeProvider)) {
    return ref.watch(desktopDemoStoreProvider).communities;
  }
  final communities = ref.watch(myCommunitiesProvider).valueOrNull ?? const [];
  final chats = ref.watch(discussionsProvider).valueOrNull ?? const [];
  return [
    for (final community in communities)
      DesktopCommunityEntry(
        id: community.id,
        name: community.name,
        description: community.description,
        avatar: community.avatar,
        groupCount: community.groupCount,
        // Les non-lus d'une communauté : ceux de ses groupes.
        unread: chats
            .where((chat) => chat.communityId == community.id)
            .fold(0, (sum, chat) => sum + chat.unreadCount),
      ),
  ];
});

final desktopMissedCallsProvider = Provider<int>((ref) {
  if (ref.watch(desktopDemoModeProvider)) {
    return ref.watch(desktopDemoStoreProvider).missedCalls;
  }
  return ref.watch(unseenMissedCallsProvider);
});

final desktopProfileProvider = Provider<DesktopProfile>((ref) {
  if (ref.watch(desktopDemoModeProvider)) {
    return ref.watch(desktopDemoStoreProvider).profile;
  }
  final user = ref.watch(authControllerProvider).user;
  return DesktopProfile(
    name: user?.fullName ?? user?.phone ?? '',
    avatar: user?.avatar,
    userId: user?.id,
  );
});

final desktopContactsProvider = Provider<List<DesktopContactEntry>>((ref) {
  if (ref.watch(desktopDemoModeProvider)) {
    return ref.watch(desktopDemoStoreProvider).contacts;
  }
  final contacts = ref.watch(contactsProvider).valueOrNull ?? const [];
  return [
    for (final contact in contacts)
      if (contact.isRegistered)
        DesktopContactEntry(
          name: contact.displayName,
          userId: contact.contactUserId,
          about: contact.about,
          avatar: contact.avatar,
        ),
  ];
});

final desktopChatActionsProvider = Provider<DesktopChatActions>((ref) {
  if (ref.watch(desktopDemoModeProvider)) {
    return ref.watch(desktopDemoStoreProvider.notifier);
  }
  return LiveDesktopChatActions(ref);
});

final desktopPanesProvider = Provider<DesktopPanes>((ref) {
  if (ref.watch(desktopDemoModeProvider)) return const DemoDesktopPanes();
  return const LiveDesktopPanes();
});
