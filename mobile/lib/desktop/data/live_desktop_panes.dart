import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/theme/app_colors.dart';
import '../../features/auth/presentation/auth_controller.dart';
import '../../features/calls/presentation/call_log_screen.dart';
import '../../features/chat/presentation/chat_controller.dart' show kNoMonitor;
import '../../features/chat/presentation/chat_screen.dart';
import '../../features/communities/presentation/communities_filter_view.dart';
import '../../features/communities/presentation/community_detail_screen.dart';
import '../../features/contacts/data/conversation_summary.dart';
import '../../features/contacts/presentation/contacts_controller.dart';
import '../../features/contacts/presentation/discussions_controller.dart';
import '../../features/groups/presentation/group_conversation_screen.dart';
import '../../features/messaging/presentation/conversation_screen.dart';
import '../../features/messaging/starred/starred_messages.dart';
import '../../features/status/presentation/status_list_screen.dart';
import '../../l10n/app_localizations.dart';
import '../shell/desktop_shell_state.dart';
import 'desktop_sources.dart';

/// Les colonnes d'un ordinateur ASSOCIÉ : les écrans du téléphone, tels
/// quels, posés dans la colonne au lieu d'être poussés en plein écran.
///
/// `ConversationScreen`, `GroupConversationScreen`, `ChatScreen` (Baba),
/// `StatusListScreen`, `CallLogScreen`, `CommunitiesFilterView`,
/// `StarredMessagesScreen` : aucun n'est réécrit. Ce qu'ils ouvrent ensuite
/// (profil, visionneuse…) passe encore par une route plein écran — c'est la
/// prochaine étape de la version ordinateur.
class LiveDesktopPanes implements DesktopPanes {
  const LiveDesktopPanes();

  @override
  Widget conversation(BuildContext context, ConversationSummary chat) {
    return Consumer(
      builder: (context, ref, _) {
        final me = ref.watch(authControllerProvider).user?.id;
        if (me == null) return const _Unavailable();
        if (chat.isCommunity ||
            (chat.isAnnouncement && chat.communityId != null)) {
          return CommunityDetailScreen(
            key: ValueKey('community-${chat.communityId ?? chat.id}'),
            communityId: chat.isCommunity ? chat.id! : chat.communityId!,
            myUserId: me,
          );
        }
        if (chat.kind == 'group' && chat.id != null) {
          return GroupConversationScreen(
            key: ValueKey('group-${chat.id}'),
            myUserId: me,
            groupId: chat.id!,
            groupName: chat.name,
          );
        }
        final contactUserId = chat.contactUserId;
        if (contactUserId == null) return const _Unavailable();
        return ConversationScreen(
          key: ValueKey('contact-$contactUserId'),
          myUserId: me,
          contactUserId: contactUserId,
          contactName: chat.name,
        );
      },
    );
  }

  @override
  Widget baba(BuildContext context, String? question) => ChatScreen(
    key: const ValueKey('baba'),
    monitorId: kNoMonitor,
    contactName: L.of(context).navBaba,
    showBack: false,
  );

  @override
  Widget section(BuildContext context, DesktopSection section) {
    return Consumer(
      builder: (context, ref, _) {
        final me = ref.watch(authControllerProvider).user?.id;
        return switch (section) {
          DesktopSection.statuses => const StatusListScreen(),
          DesktopSection.calls => const CallLogScreen(),
          DesktopSection.communities when me != null => Scaffold(
            backgroundColor: AppColors.background,
            body: CommunitiesFilterView(myUserId: me),
          ),
          DesktopSection.starred when me != null => StarredMessagesScreen(
            myUserId: me,
          ),
          _ => const _Unavailable(),
        };
      },
    );
  }

  @override
  Widget community(BuildContext context, DesktopCommunityEntry community) {
    return Consumer(
      builder: (context, ref, _) {
        final me = ref.watch(authControllerProvider).user?.id;
        if (me == null) return const _Unavailable();
        return CommunityDetailScreen(
          key: ValueKey('community-${community.id}'),
          communityId: community.id,
          myUserId: me,
        );
      },
    );
  }
}

class _Unavailable extends StatelessWidget {
  const _Unavailable();

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: AppColors.background,
      child: Center(
        child: Text(
          L.of(context).deskComingSoon,
          style: TextStyle(color: AppColors.textSecondary),
        ),
      ),
    );
  }
}

/// Les gestes du menu d'une discussion, branchés sur le dépôt du téléphone
/// (mêmes routes, même file d'attente hors ligne).
class LiveDesktopChatActions implements DesktopChatActions {
  LiveDesktopChatActions(this._ref);

  final Ref _ref;

  @override
  bool get canMarkUnread => false;

  Future<void> _then(Future<bool> request) async {
    await request;
    _ref.invalidate(discussionsProvider);
  }

  @override
  Future<void> setPinned(ConversationSummary chat, bool pinned) async {
    if (chat.id == null) return;
    await _then(
      _ref
          .read(conversationsRepositoryProvider)
          .setPinned(kind: chat.kind, id: chat.id!, pinned: pinned),
    );
  }

  @override
  Future<void> setMuted(ConversationSummary chat, bool muted) async {
    if (chat.id == null) return;
    await _then(
      _ref
          .read(conversationsRepositoryProvider)
          // `null` lève la sourdine ; « toujours » vaut cent ans, comme
          // sur le téléphone (contacts_screen.dart).
          .mute(
            kind: chat.kind,
            id: chat.id!,
            durationSeconds: muted ? 3155760000 : null,
          ),
    );
  }

  @override
  Future<void> setFavorite(ConversationSummary chat, bool favorite) async {
    if (chat.id == null) return;
    await _then(
      _ref
          .read(conversationsRepositoryProvider)
          .setFavorite(kind: chat.kind, id: chat.id!, favorite: favorite),
    );
  }

  @override
  Future<void> setUnread(ConversationSummary chat, bool unread) async {}

  @override
  Future<void> archive(ConversationSummary chat) async {
    if (chat.id == null) return;
    await _then(
      _ref
          .read(conversationsRepositoryProvider)
          .setArchived(kind: chat.kind, id: chat.id!, archived: true),
    );
  }

  @override
  ConversationSummary openWith(DesktopContactEntry contact) {
    final chats = _ref.read(discussionsProvider).valueOrNull ?? const [];
    final existing = chats
        .where(
          (chat) =>
              chat.kind == 'contact' &&
              contact.userId != null &&
              chat.contactUserId == contact.userId,
        )
        .firstOrNull;
    return existing ??
        ConversationSummary(
          kind: 'contact',
          id: null,
          name: contact.name,
          avatar: contact.avatar,
          isPinned: false,
          isMuted: false,
          isArchived: false,
          isUnknownContact: false,
          contactUserId: contact.userId,
          lastMessage: null,
          unreadCount: 0,
        );
  }
}
