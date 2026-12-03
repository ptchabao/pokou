import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_exceptions.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/pokou_sheet.dart';
import '../../../l10n/app_localizations.dart';
import '../../contacts/presentation/discussions_controller.dart';
import '../../groups/presentation/group_controller.dart';
import '../data/community_model.dart';
import '../data/community_repository.dart';
import 'community_controller.dart';
import 'community_detail_screen.dart';
import 'community_widgets.dart';

/// COM-18 — « Rejoindre la communauté » : l'aperçu que montre un lien reçu
/// (nom, description, créateur, groupes), puis l'entrée — ou la demande,
/// si un administrateur valide les nouveaux membres.
///
/// Un seul chemin pour le lien collé (« Rejoindre par lien ») et le lien
/// touché (lien profond) : deux aperçus finiraient par différer.
Future<void> showCommunityInviteSheet(
  BuildContext context, {
  required String code,
  required int myUserId,
}) async {
  // Le conteneur et non un `WidgetRef` : le lien profond arrive hors de
  // tout widget, avec un simple `Ref`.
  final ref = ProviderScope.containerOf(context, listen: false);
  final repository = ref.read(communityRepositoryProvider);
  final l = L.of(context);
  CommunityInvitePreview preview;
  try {
    preview = await repository.previewInvite(code);
  } catch (exc) {
    if (context.mounted) {
      communitySnack(
        context,
        exc is ApiException ? exc.message : l.joinLinkUnreadable,
      );
    }
    return;
  }
  if (!context.mounted) return;

  void openHome(int id) => Navigator.of(context).push(
    MaterialPageRoute(
      builder: (_) => CommunityDetailScreen(communityId: id, myUserId: myUserId),
    ),
  );

  if (preview.alreadyMember) {
    openHome(preview.id);
    return;
  }

  final join = await showPokouSheet<bool>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    backgroundColor: AppColors.surface,
    builder: (_) => _InviteSheet(preview: preview),
  );
  if (join != true || !context.mounted) return;

  try {
    final community = await repository.joinByInvite(code);
    ref.invalidate(myCommunitiesProvider);
    ref.invalidate(myGroupsProvider);
    ref.invalidate(discussionsProvider);
    if (context.mounted) openHome(community.id);
  } on CommunityJoinPending {
    if (context.mounted) communitySnack(context, l.comJoinRequestSent);
  } catch (exc) {
    if (context.mounted) {
      communitySnack(
        context,
        exc is ApiException ? exc.message : l.joinCommunityFailed,
      );
    }
  }
}

class _InviteSheet extends StatelessWidget {
  const _InviteSheet({required this.preview});
  final CommunityInvitePreview preview;

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final pending = preview.requestStatus == 'PENDING';
    final refused = preview.requestStatus == 'REJECTED';
    return CommunitySheetFrame(
      title: l.comJoinCommunity,
      children: [
        Row(
          children: [
            CommunityAvatar(
              name: preview.name,
              avatar: preview.avatar,
              size: 56,
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    preview.name,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  Text(
                    [
                      l.comHeaderSubtitle(preview.memberCount),
                      if (preview.creatorName != null)
                        l.comCreatedBy(preview.creatorName!),
                    ].join(' · '),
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
        if ((preview.description ?? '').isNotEmpty) ...[
          const SizedBox(height: 12),
          Text(
            preview.description!,
            style: TextStyle(
              fontSize: 15,
              height: 1.4,
              color: AppColors.textPrimary,
            ),
          ),
        ],
        const SizedBox(height: 8),
        for (final group in preview.groups)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 5),
            child: Row(
              children: [
                CommunityAvatar(
                  name: group.name,
                  avatar: group.isAnnouncement ? null : group.avatar,
                  icon: group.isAnnouncement ? Icons.campaign_outlined : null,
                  square: group.isAnnouncement,
                  size: 30,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    group.isAnnouncement ? l.comAnnouncements : group.name,
                    style: TextStyle(
                      fontSize: 15.5,
                      color: AppColors.textPrimary,
                    ),
                  ),
                ),
                Text(
                  group.isAnnouncement
                      ? l.comEveryoneShort
                      : group.joinApproval
                      ? l.comOnRequest
                      : '${group.memberCount}',
                  style: TextStyle(
                    fontSize: 13.5,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        const SizedBox(height: 12),
        CommunityCallout(text: l.comInviteNumberNote, tone: CalloutTone.green),
        const SizedBox(height: 14),
        if (pending)
          CommunityCallout(text: l.comJoinRequestSent)
        else ...[
          if (refused) ...[
            CommunityCallout(text: l.comRequestNotAccepted),
            const SizedBox(height: 10),
          ],
          CommunityPrimaryButton(
            label: l.comJoinCommunity,
            onPressed: () => Navigator.of(context).pop(true),
          ),
        ],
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
  }
}
