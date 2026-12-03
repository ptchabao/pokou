import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../core/api/api_exceptions.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/pokou_sheet.dart';
import '../../../l10n/app_localizations.dart';
import '../../contacts/presentation/discussions_controller.dart';
import '../../groups/presentation/group_controller.dart';
import '../data/community_model.dart';
import 'community_controller.dart';
import 'community_widgets.dart';

/// COM-23 — Infos de la communauté, vue d'un membre ; et COM-24, la feuille
/// « Quitter la communauté ? ».
class CommunityInfoScreen extends ConsumerStatefulWidget {
  const CommunityInfoScreen({
    super.key,
    required this.communityId,
    required this.myUserId,
  });

  final int communityId;
  final int myUserId;

  @override
  ConsumerState<CommunityInfoScreen> createState() =>
      _CommunityInfoScreenState();
}

class _CommunityInfoScreenState extends ConsumerState<CommunityInfoScreen> {
  bool _busy = false;

  Future<void> _toggleNotifications(Community community, bool on) async {
    final announcements = community.announcements;
    if (announcements == null || _busy) return;
    setState(() => _busy = true);
    try {
      await ref
          .read(communityRepositoryProvider)
          .setAnnouncementsMuted(
            announcementGroupId: announcements.id,
            muted: !on,
          );
      ref.invalidate(communityDetailProvider(community.id));
      ref.invalidate(discussionsProvider);
    } catch (exc) {
      if (mounted) {
        communitySnack(
          context,
          exc is ApiException
              ? exc.message
              : L.of(context).communityActionFailed,
        );
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _leave(Community community, List<String> myGroups) async {
    final l = L.of(context);
    final confirmed = await showPokouSheet<bool>(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      backgroundColor: AppColors.surface,
      builder: (sheetContext) => CommunitySheetFrame(
        title: l.communityLeaveTitle,
        children: [
          Text(
            l.comLeaveBody(community.name, myGroups.join(', ')),
            style: TextStyle(
              fontSize: 16,
              height: 1.4,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            l.comLeaveNote,
            style: TextStyle(
              fontSize: 14.5,
              height: 1.4,
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: 16),
          CommunityPrimaryButton(
            label: l.communityLeave,
            danger: true,
            onPressed: () => Navigator.pop(sheetContext, true),
          ),
          const SizedBox(height: 10),
          OutlinedButton(
            onPressed: () => Navigator.pop(sheetContext, false),
            style: OutlinedButton.styleFrom(
              foregroundColor: AppColors.textPrimary,
              minimumSize: const Size.fromHeight(52),
              side: BorderSide(color: AppColors.border),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
            child: Text(
              l.comStay,
              style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 16),
            ),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;
    try {
      await ref
          .read(communityRepositoryProvider)
          .removeMember(communityId: community.id, userId: widget.myUserId);
      ref.invalidate(myCommunitiesProvider);
      ref.invalidate(myGroupsProvider);
      ref.invalidate(discussionsProvider);
      if (mounted) Navigator.of(context).popUntil((route) => route.isFirst);
    } catch (exc) {
      if (mounted) {
        communitySnack(
          context,
          exc is ApiException ? exc.message : l.communityLeaveFailed,
        );
      }
    }
  }

  Future<void> _report(Community community) async {
    final l = L.of(context);
    final announcements = community.announcements;
    if (announcements == null) return;
    final ok = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l.comReport),
        content: Text(l.comReportBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: Text(l.actionCancel),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: Text(l.comReportConfirm),
          ),
        ],
      ),
    );
    if (ok != true) return;
    try {
      await ref
          .read(communityRepositoryProvider)
          .report(
            announcementGroupId: announcements.id,
            reason: 'Communauté signalée : ${community.name}',
          );
      if (mounted) communitySnack(context, l.comReported);
    } catch (_) {
      if (mounted) communitySnack(context, l.communityActionFailed);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final async = ref.watch(communityDetailProvider(widget.communityId));
    final community = async.valueOrNull;
    if (community == null) {
      return Scaffold(
        backgroundColor: AppColors.background,
        appBar: CommunityAppBar(title: l.comInfoTitle),
        body: Center(
          child: async.hasError
              ? Text(l.communityUnavailable)
              : const CircularProgressIndicator(),
        ),
      );
    }
    final locale = Localizations.localeOf(context).toLanguageTag();
    final created = community.createdAt;
    final meta = [
      l.comHeaderSubtitle(community.memberCount),
      if (community.creatorName != null && created != null)
        l.comCreatedByOn(
          community.creatorName!,
          DateFormat.yMMMMd(locale).format(created.toLocal()),
        ),
    ].join(' · ');
    // « Annonces, Entraide » : le premier mot de chaque groupe, comme la
    // maquette — la liste complète est sur l'accueil.
    final myGroups = [
      for (final g in community.groups)
        if (g.isMember) g.isAnnouncement ? l.comAnnouncements : g.name,
    ];
    final announcements = community.announcements;
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: CommunityAppBar(title: l.comInfoTitle),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 20, 16, 32),
        children: [
          Center(
            child: CommunityAvatar(
              name: community.name,
              avatar: community.avatar,
              size: 80,
            ),
          ),
          const SizedBox(height: 14),
          Text(
            community.name,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            meta,
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 14.5, color: AppColors.textSecondary),
          ),
          if ((community.description ?? '').isNotEmpty) ...[
            const SizedBox(height: 12),
            Text(
              community.description!,
              style: TextStyle(
                fontSize: 15.5,
                height: 1.4,
                color: AppColors.textPrimary,
              ),
            ),
          ],
          const SizedBox(height: 14),
          CommunityCard(
            children: [
              CommunityTile(
                leading: communityLineIcon(Icons.group_outlined),
                title: l.comGroupsTitle,
                value: l.comAnnouncementsPlusShort(community.topicGroupCount),
                chevron: true,
                onTap: () => Navigator.of(context).maybePop(),
              ),
              CommunityTile(
                leading: communityLineIcon(Icons.chat_bubble_outline),
                title: l.comYourGroupsShort,
                value: myGroups.join(', '),
              ),
              if (announcements != null)
                CommunityTile(
                  leading: communityLineIcon(Icons.notifications_none),
                  title: l.comAnnouncementNotifications,
                  trailing: Switch(
                    value: !announcements.isMuted,
                    activeTrackColor: AppColors.accentPrimary,
                    onChanged: _busy
                        ? null
                        : (v) => _toggleNotifications(community, v),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 12),
          CommunityCallout(text: l.comNumberPrivacy, tone: CalloutTone.green),
          const SizedBox(height: 12),
          CommunityCard(
            children: [
              if (!community.isOwner)
                CommunityTile(
                  leading: communityLineIcon(Icons.logout, danger: true),
                  title: l.communityLeave,
                  danger: true,
                  onTap: () => _leave(community, myGroups),
                ),
              CommunityTile(
                leading: communityLineIcon(Icons.flag_outlined, danger: true),
                title: l.comReport,
                danger: true,
                onTap: () => _report(community),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
