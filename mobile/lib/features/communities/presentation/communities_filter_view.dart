import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../core/theme/app_colors.dart';
import '../../../l10n/app_localizations.dart';
import '../../contacts/data/conversation_summary.dart';
import '../../contacts/presentation/discussions_controller.dart';
import '../../groups/presentation/group_conversation_screen.dart';
import '../data/community_model.dart';
import 'community_controller.dart';
import 'community_create_screens.dart';
import 'community_detail_screen.dart';
import 'community_widgets.dart';

/// Le filtre « Communautés » de Discussions (COM-2), ou son état vide
/// (COM-25).
///
/// Pas d'onglet de plus : la communauté se retrouve ici, dans la rangée de
/// filtres. Chaque carte montre la communauté, son Annonces, puis ses
/// groupes les plus actifs — ceux où JE suis.
class CommunitiesFilterView extends ConsumerWidget {
  const CommunitiesFilterView({super.key, required this.myUserId});

  final int? myUserId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final communities = ref.watch(myCommunitiesProvider);
    final discussions = ref.watch(discussionsProvider).valueOrNull ?? const [];
    final byGroup = {
      for (final d in discussions)
        if (d.kind == 'group' && d.id != null) d.id!: d,
    };
    final l = L.of(context);
    return communities.when(
      loading: () => const Padding(
        padding: EdgeInsets.symmetric(vertical: 40),
        child: Center(child: CircularProgressIndicator()),
      ),
      // Même en cas d'échec de la liste, « Nouvelle communauté » reste
      // à portée : la création ne doit jamais devenir invisible.
      error: (_, _) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _NewCommunityRow(myUserId: myUserId),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 40),
            child: Center(
              child: Text(
                l.communityUnavailable,
                style: TextStyle(color: AppColors.textSecondary),
              ),
            ),
          ),
        ],
      ),
      data: (items) {
        final active = items.where((c) => c.isActive).toList();
        if (active.isEmpty) return CommunitiesEmptyState(myUserId: myUserId);
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _NewCommunityRow(myUserId: myUserId),
            for (final community in active) ...[
              _CommunityCard(
                community: community,
                byGroup: byGroup,
                myUserId: myUserId,
              ),
              const SizedBox(height: 12),
            ],
          ],
        );
      },
    );
  }
}

/// « Nouvelle communauté — Réunis plusieurs groupes autour d'un même
/// sujet » : la carré terre cuite et son « + ».
class _NewCommunityRow extends StatelessWidget {
  const _NewCommunityRow({required this.myUserId});
  final int? myUserId;

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: myUserId == null
          ? null
          : () => openCommunityIntro(context, myUserId: myUserId!),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 2),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: AppColors.accentPrimary,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(Icons.add, color: Colors.white),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l.newChatNewCommunity,
                    style: TextStyle(
                      fontSize: 16.5,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  Text(
                    l.comNewCommunityHint,
                    style: TextStyle(
                      fontSize: 13.5,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CommunityCard extends StatelessWidget {
  const _CommunityCard({
    required this.community,
    required this.byGroup,
    required this.myUserId,
  });

  final Community community;
  final Map<int, ConversationSummary> byGroup;
  final int? myUserId;

  void _openHome(BuildContext context) {
    final me = myUserId;
    if (me == null) return;
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) =>
            CommunityDetailScreen(communityId: community.id, myUserId: me),
      ),
    );
  }

  void _openGroup(BuildContext context, CommunityGroup group) {
    final me = myUserId;
    if (me == null) return;
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => GroupConversationScreen(
          myUserId: me,
          groupId: group.id,
          groupName: group.isAnnouncement ? community.name : group.name,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final announcements = community.announcements;
    // Mes groupes, les plus récemment actifs d'abord ; deux au plus, le
    // reste derrière « Voir les N groupes ».
    final mine = community.topicGroups.where((g) => g.isMember).toList()
      ..sort((a, b) {
        final da = byGroup[a.id]?.lastMessage?.createdAt;
        final db = byGroup[b.id]?.lastMessage?.createdAt;
        if (da == null && db == null) return 0;
        if (da == null) return 1;
        if (db == null) return -1;
        return db.compareTo(da);
      });
    final shown = mine.take(2).toList();
    final topicCount = community.topicGroupCount;
    return CommunityCard(
      children: [
        CommunityTile(
          leading: CommunityAvatar(
            name: community.name,
            avatar: community.avatar,
            size: 48,
          ),
          title: community.name,
          subtitle: l.comMembersAndGroups(community.memberCount, topicCount),
          chevron: true,
          onTap: () => _openHome(context),
        ),
        if (announcements != null)
          CommunityGroupActivityRow(
            group: announcements,
            title: l.comAnnouncements,
            summary: byGroup[announcements.id],
            onTap: () => _openGroup(context, announcements),
          ),
        for (final group in shown)
          CommunityGroupActivityRow(
            group: group,
            title: group.name,
            summary: byGroup[group.id],
            onTap: () => _openGroup(context, group),
          ),
        if (topicCount > shown.length)
          InkWell(
            onTap: () => _openHome(context),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
              child: Row(
                children: [
                  Text(
                    l.comSeeAllGroups(topicCount),
                    style: const TextStyle(
                      color: AppColors.accentPrimary,
                      fontWeight: FontWeight.w700,
                      fontSize: 15.5,
                    ),
                  ),
                  const Icon(
                    Icons.chevron_right,
                    color: AppColors.accentPrimary,
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}

/// Une ligne de groupe avec son activité : dernier message, heure, non-lus.
/// Annonces se dessine avec son porte-voix sur fond carré.
class CommunityGroupActivityRow extends StatelessWidget {
  const CommunityGroupActivityRow({
    super.key,
    required this.group,
    required this.title,
    required this.summary,
    required this.onTap,
    this.subtitle,
  });

  final CommunityGroup group;
  final String title;
  final ConversationSummary? summary;
  final VoidCallback onTap;

  /// À la place de l'aperçu — « 42 membres » sur l'accueil (COM-9).
  final String? subtitle;

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final last = summary?.lastMessage;
    final unread = summary?.unreadCount ?? 0;
    final preview =
        subtitle ??
        (last == null
            ? l.comNoMessageYet
            : last.isMine
            ? l.contactsPreviewMine(last.displayTextOf(l))
            : l.contactsPreviewSender(
                last.senderName ?? l.convSomeone,
                last.displayTextOf(l),
              ));
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        child: Row(
          children: [
            CommunityAvatar(
              name: group.name,
              avatar: group.isAnnouncement ? null : group.avatar,
              icon: group.isAnnouncement ? Icons.campaign_outlined : null,
              square: group.isAnnouncement,
              size: 42,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  Text(
                    preview,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 14,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            if (last != null || unread > 0) ...[
              const SizedBox(width: 8),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  if (last != null)
                    Text(
                      communityTimeLabel(context, last.createdAt),
                      style: TextStyle(
                        fontSize: 12.5,
                        fontWeight: unread > 0
                            ? FontWeight.w700
                            : FontWeight.normal,
                        color: unread > 0
                            ? AppColors.accentPrimaryDark
                            : AppColors.textSecondary,
                      ),
                    ),
                  if (unread > 0) ...[
                    const SizedBox(height: 4),
                    CommunityUnreadDot(unread),
                  ],
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// 18:02 aujourd'hui, « Hier », « lun. » cette semaine, sinon la date.
String communityTimeLabel(BuildContext context, DateTime when) {
  final local = when.toLocal();
  final now = DateTime.now();
  final today = DateTime(now.year, now.month, now.day);
  final day = DateTime(local.year, local.month, local.day);
  final diff = today.difference(day).inDays;
  final locale = Localizations.localeOf(context).toLanguageTag();
  if (diff <= 0) return DateFormat.Hm(locale).format(local);
  if (diff == 1) return L.of(context).comYesterday;
  if (diff < 7) return DateFormat.E(locale).format(local);
  return DateFormat.yMd(locale).format(local);
}

/// COM-25 — « Aucune communauté pour l'instant ».
class CommunitiesEmptyState extends StatelessWidget {
  const CommunitiesEmptyState({super.key, required this.myUserId});
  final int? myUserId;

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 80, 12, 24),
      child: Column(
        children: [
          Container(
            width: 72,
            height: 72,
            decoration: BoxDecoration(
              color: AppColors.terracottaTint,
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Icon(
              Icons.holiday_village_outlined,
              size: 34,
              color: AppColors.accentPrimary,
            ),
          ),
          const SizedBox(height: 22),
          Text(
            l.comEmptyTitle,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 21,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            l.comEmptyBody,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 15.5,
              height: 1.4,
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: 20),
          CommunityPrimaryButton(
            label: l.comCreateCta,
            onPressed: myUserId == null
                ? null
                : () => openCommunityIntro(context, myUserId: myUserId!),
          ),
          const SizedBox(height: 14),
          Text(
            l.comEmptyLinkHint,
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 13, color: AppColors.textSecondary),
          ),
        ],
      ),
    );
  }
}
