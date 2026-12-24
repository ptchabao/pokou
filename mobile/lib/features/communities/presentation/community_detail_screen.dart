import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_exceptions.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/pokou_sheet.dart';
import '../../../l10n/app_localizations.dart';
import '../../contacts/data/conversation_summary.dart';
import '../../contacts/presentation/discussions_controller.dart';
import '../../groups/presentation/group_controller.dart';
import '../../groups/presentation/group_conversation_screen.dart';
import '../data/community_model.dart';
import '../data/community_repository.dart';
import 'communities_filter_view.dart';
import 'community_admin_screens.dart';
import 'community_controller.dart';
import 'community_info_screen.dart';
import 'community_link_screen.dart';
import 'community_widgets.dart';

/// L'accueil d'une communauté : vue administratrice (COM-9) ou vue membre
/// (COM-19), selon ce que le serveur dit de mes droits (`can_manage`).
///
/// Garde le nom historique `CommunityDetailScreen` : la liste, les liens
/// profonds et « Rejoindre par lien » l'ouvrent déjà sous ce nom.
class CommunityDetailScreen extends ConsumerWidget {
  const CommunityDetailScreen({
    super.key,
    required this.communityId,
    required this.myUserId,
  });

  final int communityId;
  final int myUserId;

  Future<void> _refresh(WidgetRef ref) async {
    ref.invalidate(communityDetailProvider(communityId));
    await ref.read(communityDetailProvider(communityId).future);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = L.of(context);
    final async = ref.watch(communityDetailProvider(communityId));
    final community = async.valueOrNull;
    final discussions = ref.watch(discussionsProvider).valueOrNull ?? const [];
    final byGroup = {
      for (final d in discussions)
        if (d.kind == 'group' && d.id != null) d.id!: d,
    };

    if (community == null) {
      final error = async.error;
      return Scaffold(
        backgroundColor: AppColors.background,
        appBar: CommunityAppBar(title: l.communityOne),
        body: Center(
          child: async.isLoading
              ? const CircularProgressIndicator()
              : Padding(
                  padding: const EdgeInsets.all(24),
                  child: Text(
                    // 403 : retiré, ou parti — « Tu ne fais plus partie de
                    // cette communauté » (COM-15).
                    error is ApiException && error.statusCode == 403
                        ? l.comNoLongerMember
                        : l.communityUnavailable,
                    textAlign: TextAlign.center,
                    style: TextStyle(color: AppColors.textSecondary),
                  ),
                ),
        ),
      );
    }

    final admin = community.canManage;
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: CommunityAppBar(
        title: community.name,
        subtitle: l.comHeaderSubtitle(community.memberCount),
        subtitleIcon: Icons.holiday_village_outlined,
        leading: CommunityAvatar(
          name: community.name,
          avatar: community.avatar,
          size: 40,
        ),
        actions: [
          IconButton(
            icon: Icon(admin ? Icons.settings_outlined : Icons.info_outline),
            color: AppColors.textPrimary,
            tooltip: admin ? l.comManageTitle : l.comInfoTitle,
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => admin
                    ? CommunityManageScreen(
                        communityId: communityId,
                        myUserId: myUserId,
                      )
                    : CommunityInfoScreen(
                        communityId: communityId,
                        myUserId: myUserId,
                      ),
              ),
            ),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () => _refresh(ref),
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 32),
          children: [
            if (!community.isActive) ...[
              CommunityCallout(text: l.comDeactivatedNote),
              const SizedBox(height: 12),
            ] else if (admin) ...[
              if ((community.description ?? '').isNotEmpty) ...[
                Text(
                  community.description!,
                  style: TextStyle(
                    fontSize: 15.5,
                    height: 1.4,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 12),
              ],
              _AdminActions(community: community, myUserId: myUserId),
              const SizedBox(height: 12),
            ] else ...[
              CommunityCallout(
                text: l.comWelcomeMember,
                tone: CalloutTone.green,
              ),
              const SizedBox(height: 12),
            ],
            if (community.announcements != null)
              CommunityCard(
                children: [
                  CommunityGroupActivityRow(
                    group: community.announcements!,
                    title: l.comAnnouncements,
                    summary: byGroup[community.announcements!.id],
                    onTap: () => _openGroup(
                      context,
                      community.announcements!,
                      community.name,
                    ),
                  ),
                ],
              ),
            ..._groupSections(context, ref, l, community, byGroup),
          ],
        ),
      ),
    );
  }

  void _openGroup(BuildContext context, CommunityGroup group, String title) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => GroupConversationScreen(
          myUserId: myUserId,
          groupId: group.id,
          groupName: title,
        ),
      ),
    );
  }

  List<Widget> _groupSections(
    BuildContext context,
    WidgetRef ref,
    L l,
    Community community,
    Map<int, ConversationSummary> byGroup,
  ) {
    final mine = community.topicGroups.where((g) => g.isMember).toList();
    final others = community.topicGroups.where((g) => !g.isMember).toList();
    return [
      if (mine.isNotEmpty) ...[
        CommunitySectionLabel(l.comYourGroups, count: mine.length),
        CommunityCard(
          children: [
            for (final group in mine)
              CommunityGroupActivityRow(
                group: group,
                title: group.name,
                subtitle: l.comMemberCount(group.memberCount),
                summary: byGroup[group.id],
                onTap: () => _openGroup(context, group, group.name),
              ),
          ],
        ),
      ],
      if (others.isNotEmpty && community.isActive) ...[
        CommunitySectionLabel(
          community.canManage ? l.comOtherGroups : l.comGroupsToJoin,
          count: others.length,
        ),
        CommunityCard(
          children: [
            for (final group in others)
              CommunityTile(
                leading: CommunityAvatar(
                  name: group.name,
                  avatar: group.avatar,
                  square: false,
                  size: 42,
                ),
                title: group.name,
                subtitle: group.joinApproval
                    ? l.comMembersOnRequest(group.memberCount)
                    : l.comMemberCount(group.memberCount),
                trailing: group.requestPending
                    ? Text(
                        l.comRequested,
                        style: TextStyle(color: AppColors.textSecondary),
                      )
                    : CommunityPillButton(
                        label: group.joinApproval ? l.comAsk : l.comJoin,
                        onPressed: () => showCommunityGroupSheet(
                          context,
                          ref,
                          community: community,
                          group: group,
                          myUserId: myUserId,
                        ),
                      ),
                onTap: () => showCommunityGroupSheet(
                  context,
                  ref,
                  community: community,
                  group: group,
                  myUserId: myUserId,
                ),
              ),
          ],
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(4, 12, 4, 0),
          child: Text(
            l.comOnRequestNote,
            style: TextStyle(fontSize: 14, color: AppColors.textSecondary),
          ),
        ),
      ],
    ];
  }
}

/// « Inviter · Groupe · Membres · Demandes » (COM-9).
class _AdminActions extends StatelessWidget {
  const _AdminActions({required this.community, required this.myUserId});
  final Community community;
  final int myUserId;

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    void push(Widget screen) =>
        Navigator.of(context).push(MaterialPageRoute(builder: (_) => screen));
    return Row(
      children: [
        Expanded(
          child: CommunityActionBox(
            icon: Icons.person_add_alt_outlined,
            label: l.comInvite,
            onTap: () => push(CommunityLinkScreen(communityId: community.id)),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: CommunityActionBox(
            icon: Icons.add,
            label: l.comGroup,
            onTap: () => push(
              CommunityGroupsScreen(
                communityId: community.id,
                myUserId: myUserId,
              ),
            ),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: CommunityActionBox(
            icon: Icons.group_outlined,
            label: l.comMembers,
            onTap: () => push(
              CommunityMembersScreen(
                communityId: community.id,
                myUserId: myUserId,
              ),
            ),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: CommunityActionBox(
            icon: Icons.notifications_none,
            label: l.comRequests,
            badge: community.pendingCount,
            onTap: () =>
                push(CommunityRequestsScreen(communityId: community.id)),
          ),
        ),
      ],
    );
  }
}

/// COM-21 — l'aperçu d'un groupe, puis « Rejoindre le groupe » (ou
/// « Demander » pour un groupe sur demande).
Future<void> showCommunityGroupSheet(
  BuildContext context,
  WidgetRef ref, {
  required Community community,
  required CommunityGroup group,
  required int myUserId,
}) async {
  final repository = ref.read(communityRepositoryProvider);
  final joined = await showPokouSheet<bool>(
    context: context,
    isScrollControlled: true,
    backgroundColor: AppColors.surface,
    showDragHandle: true,
    builder: (sheetContext) => _GroupSheet(
      community: community,
      group: group,
      preview: repository.previewGroup(
        communityId: community.id,
        groupId: group.id,
      ),
    ),
  );
  if (joined != true || !context.mounted) return;
  final l = L.of(context);
  try {
    await repository.joinGroup(communityId: community.id, groupId: group.id);
    ref.invalidate(communityDetailProvider(community.id));
    ref.invalidate(myCommunitiesProvider);
    ref.invalidate(myGroupsProvider);
    ref.invalidate(discussionsProvider);
    if (!context.mounted) return;
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => GroupConversationScreen(
          myUserId: myUserId,
          groupId: group.id,
          groupName: group.name,
          joinedFromCommunity: true,
        ),
      ),
    );
  } on CommunityGroupJoinPending {
    ref.invalidate(communityDetailProvider(community.id));
    if (context.mounted) communitySnack(context, l.comGroupRequestSent);
  } catch (exc) {
    if (context.mounted) {
      communitySnack(
        context,
        exc is ApiException ? exc.message : l.communityActionFailed,
      );
    }
  }
}

class _GroupSheet extends StatelessWidget {
  const _GroupSheet({
    required this.community,
    required this.group,
    required this.preview,
  });

  final Community community;
  final CommunityGroup group;
  final Future<CommunityGroup> preview;

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    return FutureBuilder<CommunityGroup>(
      future: preview,
      builder: (context, snapshot) {
        final detail = snapshot.data ?? group;
        final contacts = detail.contactsInGroup;
        final creator = detail.creatorName;
        return CommunitySheetFrame(
          title: group.name,
          children: [
            Row(
              children: [
                CommunityAvatar(
                  name: group.name,
                  avatar: group.avatar,
                  square: false,
                  size: 56,
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l.comCommunityGroup,
                        style: TextStyle(
                          fontSize: 14,
                          color: AppColors.textSecondary,
                        ),
                      ),
                      Text(
                        creator == null
                            ? l.comMemberCount(detail.memberCount)
                            : l.comMembersCreatedBy(
                                detail.memberCount,
                                creator,
                              ),
                        style: TextStyle(
                          fontSize: 14,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            if (contacts.isNotEmpty) ...[
              const SizedBox(height: 14),
              Row(
                children: [
                  for (final name in contacts.take(4))
                    Padding(
                      padding: const EdgeInsets.only(right: 6),
                      child: CommunityAvatar(
                        name: name,
                        square: false,
                        size: 32,
                      ),
                    ),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      contacts.length <= 2
                          ? contacts.join(', ')
                          : l.comContactsInGroup(
                              contacts.take(2).join(', '),
                              contacts.length - 2,
                            ),
                      style: TextStyle(
                        fontSize: 14,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ),
                ],
              ),
            ],
            const SizedBox(height: 14),
            CommunityCallout(
              text: l.comGroupVisibilityNote(detail.memberCount),
            ),
            const SizedBox(height: 14),
            CommunityPrimaryButton(
              label: group.joinApproval ? l.comAskToJoin : l.comJoinGroup,
              onPressed: () => Navigator.of(context).pop(true),
            ),
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              style: TextButton.styleFrom(
                foregroundColor: AppColors.accentPrimaryDark,
                minimumSize: const Size.fromHeight(48),
              ),
              child: Text(
                l.comNotNow,
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
            ),
          ],
        );
      },
    );
  }
}
