import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';

import '../../../core/api/api_exceptions.dart';
import '../../../core/media/image_cropper.dart';
import '../../../core/providers.dart';
import '../../../core/settings/app_settings.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/pokou_context_menu.dart';
import '../../../core/widgets/pokou_sheet.dart';
import '../../../l10n/app_localizations.dart';
import '../../contacts/presentation/discussions_controller.dart';
import '../../groups/presentation/group_controller.dart';
import '../../messaging/presentation/conversation_screen.dart';
import '../../profile/presentation/contact_profile_screen.dart';
import '../data/community_model.dart';
import 'community_controller.dart';
import 'community_link_screen.dart';
import 'community_widgets.dart';

/// Les écrans d'administration (COM-11 à COM-17). Chaque action est
/// vérifiée par le serveur : ces écrans ne font que ne pas proposer ce qui
/// serait refusé.

void _invalidate(WidgetRef ref, int communityId) {
  ref.invalidate(communityDetailProvider(communityId));
  ref.invalidate(myCommunitiesProvider);
}

String _errorText(BuildContext context, Object exc) =>
    exc is ApiException ? exc.message : L.of(context).communityActionFailed;

Widget _loadingOr(BuildContext context, AsyncValue<Object?> async) => Center(
  child: async.hasError
      ? Text(
          L.of(context).communityUnavailable,
          style: TextStyle(color: AppColors.textSecondary),
        )
      : const CircularProgressIndicator(),
);

// ─── COM-11 · Gérer la communauté ────────────────────────────────────────────

class CommunityManageScreen extends ConsumerStatefulWidget {
  const CommunityManageScreen({
    super.key,
    required this.communityId,
    required this.myUserId,
  });

  final int communityId;
  final int myUserId;

  @override
  ConsumerState<CommunityManageScreen> createState() =>
      _CommunityManageScreenState();
}

class _CommunityManageScreenState extends ConsumerState<CommunityManageScreen> {
  bool _busy = false;

  Future<void> _update({
    bool? joinApproval,
    bool? membersProposeGroups,
    bool? privateReplies,
  }) async {
    if (_busy) return;
    setState(() => _busy = true);
    try {
      await ref
          .read(communityRepositoryProvider)
          .update(
            communityId: widget.communityId,
            joinApproval: joinApproval,
            membersProposeGroups: membersProposeGroups,
            privateReplies: privateReplies,
          );
      _invalidate(ref, widget.communityId);
    } catch (exc) {
      if (mounted) communitySnack(context, _errorText(context, exc));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _chooseWhoAddsGroups(Community community) async {
    final l = L.of(context);
    final choice = await showPokouSheet<bool>(
      context: context,
      showDragHandle: true,
      backgroundColor: AppColors.surface,
      builder: (sheetContext) => CommunitySheetFrame(
        title: l.comWhoAddsGroups,
        children: [
          CommunityCard(
            children: [
              for (final members in [false, true])
                CommunityTile(
                  title: members ? l.comEveryone : l.comTheAdmins,
                  subtitle: members ? l.comMembersProposeHint : null,
                  trailing: community.membersProposeGroups == members
                      ? const Icon(Icons.check, color: AppColors.accentPrimary)
                      : null,
                  onTap: () => Navigator.pop(sheetContext, members),
                ),
            ],
          ),
        ],
      ),
    );
    if (choice != null && choice != community.membersProposeGroups) {
      await _update(membersProposeGroups: choice);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final async = ref.watch(communityDetailProvider(widget.communityId));
    final community = async.valueOrNull;
    void push(Widget screen) => Navigator.of(
      context,
    ).push(MaterialPageRoute(builder: (_) => screen));
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: CommunityAppBar(
        title: l.comManageTitle,
        subtitle: community == null
            ? null
            : l.comNameAndMembers(community.name, community.memberCount),
      ),
      body: community == null
          ? _loadingOr(context, async)
          : ListView(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 32),
              children: [
                CommunitySectionLabel(l.comPermissions),
                CommunityCard(
                  children: [
                    CommunityTile(
                      title: l.comWhoAddsGroups,
                      subtitle: community.membersProposeGroups
                          ? l.comMembersProposeHint
                          : l.comOnlyAdminsAddGroups,
                      value: community.membersProposeGroups
                          ? l.comEveryone
                          : l.comAdminsShort,
                      chevron: true,
                      onTap: () => _chooseWhoAddsGroups(community),
                    ),
                    CommunityTile(
                      title: l.comApproveMembers,
                      subtitle: l.comApproveMembersHint,
                      trailing: Switch(
                        value: community.joinApproval,
                        activeTrackColor: AppColors.accentPrimary,
                        onChanged: _busy
                            ? null
                            : (v) => _update(joinApproval: v),
                      ),
                    ),
                    CommunityTile(
                      title: l.comPrivateReplies,
                      subtitle: l.comPrivateRepliesHint,
                      trailing: Switch(
                        value: community.privateReplies,
                        activeTrackColor: AppColors.accentPrimary,
                        onChanged: _busy
                            ? null
                            : (v) => _update(privateReplies: v),
                      ),
                    ),
                    CommunityTile(
                      title: l.comNamePhotoDescription,
                      subtitle: l.comAdminsOnly,
                      chevron: true,
                      onTap: () => push(CommunityEditScreen(community: community)),
                    ),
                  ],
                ),
                CommunitySectionLabel(l.communityOne),
                CommunityCard(
                  children: [
                    CommunityTile(
                      leading: communityLineIcon(Icons.group_outlined),
                      title: l.comGroupsTitle,
                      value: l.comAnnouncementsPlusShort(
                        community.topicGroupCount,
                      ),
                      chevron: true,
                      onTap: () => push(
                        CommunityGroupsScreen(
                          communityId: community.id,
                          myUserId: widget.myUserId,
                        ),
                      ),
                    ),
                    CommunityTile(
                      leading: communityLineIcon(Icons.workspace_premium_outlined),
                      title: l.comMembersAndAdmins,
                      value: '${community.memberCount} · ${community.adminCount}',
                      chevron: true,
                      onTap: () => push(
                        CommunityMembersScreen(
                          communityId: community.id,
                          myUserId: widget.myUserId,
                        ),
                      ),
                    ),
                    CommunityTile(
                      leading: communityLineIcon(Icons.notifications_none),
                      title: l.comPendingRequests,
                      value: '${community.pendingCount}',
                      chevron: true,
                      onTap: () => push(
                        CommunityRequestsScreen(communityId: community.id),
                      ),
                    ),
                    CommunityTile(
                      leading: communityLineIcon(Icons.link),
                      title: l.comInviteLinkTitle,
                      value: community.inviteCode == null
                          ? l.comLinkInactive
                          : l.comLinkActive,
                      chevron: true,
                      onTap: () =>
                          push(CommunityLinkScreen(communityId: community.id)),
                    ),
                  ],
                ),
                // Seul le créateur peut désactiver : le serveur le refuse
                // aux autres, inutile de leur montrer la porte.
                if (community.isOwner) ...[
                  const SizedBox(height: 12),
                  CommunityCard(
                    children: [
                      CommunityTile(
                        leading: communityLineIcon(
                          Icons.power_settings_new,
                          danger: true,
                        ),
                        title: l.comDeactivate,
                        danger: true,
                        onTap: () => push(
                          CommunityDeactivateScreen(community: community),
                        ),
                      ),
                    ],
                  ),
                ],
                Padding(
                  padding: const EdgeInsets.fromLTRB(4, 14, 4, 0),
                  child: Text(
                    l.comGroupsKeepSettings,
                    style: TextStyle(
                      fontSize: 14,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ),
              ],
            ),
    );
  }
}

// ─── Nom, photo et description ───────────────────────────────────────────────

class CommunityEditScreen extends ConsumerStatefulWidget {
  const CommunityEditScreen({super.key, required this.community});
  final Community community;

  @override
  ConsumerState<CommunityEditScreen> createState() =>
      _CommunityEditScreenState();
}

class _CommunityEditScreenState extends ConsumerState<CommunityEditScreen> {
  late final _name = TextEditingController(text: widget.community.name);
  late final _description = TextEditingController(
    text: widget.community.description ?? '',
  );
  Uint8List? _photo;
  bool _saving = false;

  @override
  void dispose() {
    _name.dispose();
    _description.dispose();
    super.dispose();
  }

  Future<void> _pickPhoto() async {
    final picked = await ImagePicker().pickImage(
      source: ImageSource.gallery,
      imageQuality: ref.read(appSettingsProvider).imageUploadQuality,
    );
    if (picked == null || !mounted) return;
    final bytes = await picked.readAsBytes();
    if (!mounted) return;
    final cropped = await cropSquareImage(context, bytes);
    if (cropped != null && mounted) setState(() => _photo = cropped);
  }

  Future<void> _save() async {
    setState(() => _saving = true);
    try {
      int? avatarId;
      if (_photo != null) {
        avatarId = (await ref
                .read(mediaRepositoryProvider)
                .upload(
                  bytes: _photo!,
                  filename: 'communaute.png',
                  mimeType: 'image/png',
                  messageType: 'IMAGE',
                ))
            .id;
      }
      await ref
          .read(communityRepositoryProvider)
          .update(
            communityId: widget.community.id,
            name: _name.text.trim(),
            description: _description.text.trim(),
            avatarMediaId: avatarId,
          );
      _invalidate(ref, widget.community.id);
      ref.invalidate(discussionsProvider);
      if (mounted) Navigator.of(context).pop();
    } catch (exc) {
      if (mounted) {
        setState(() => _saving = false);
        communitySnack(context, _errorText(context, exc));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: CommunityAppBar(title: l.comNamePhotoDescription),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Center(
            child: InkWell(
              onTap: _pickPhoto,
              borderRadius: BorderRadius.circular(22),
              child: _photo != null
                  ? ClipRRect(
                      borderRadius: BorderRadius.circular(22),
                      child: Image.memory(
                        _photo!,
                        width: 80,
                        height: 80,
                        fit: BoxFit.cover,
                      ),
                    )
                  : CommunityAvatar(
                      name: widget.community.name,
                      avatar: widget.community.avatar,
                      size: 80,
                    ),
            ),
          ),
          TextButton(onPressed: _pickPhoto, child: Text(l.comPhotoTitle)),
          const SizedBox(height: 8),
          TextField(
            controller: _name,
            maxLength: 50,
            contextMenuBuilder: pokouContextMenuBuilder,
            decoration: InputDecoration(labelText: l.communityNameHint),
            onChanged: (_) => setState(() {}),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: _description,
            maxLength: 2000,
            minLines: 3,
            maxLines: 5,
            contextMenuBuilder: pokouContextMenuBuilder,
            decoration: InputDecoration(labelText: l.comDescriptionLabel),
          ),
          const SizedBox(height: 12),
          CommunityCallout(text: l.comPublicInfoNote, tone: CalloutTone.white),
        ],
      ),
      bottomNavigationBar: CommunityFooter(
        label: l.actionSave,
        busy: _saving,
        onPressed: _name.text.trim().isEmpty ? null : _save,
      ),
    );
  }
}

// ─── COM-12 · Groupes de la communauté ───────────────────────────────────────

class CommunityGroupsScreen extends ConsumerStatefulWidget {
  const CommunityGroupsScreen({
    super.key,
    required this.communityId,
    required this.myUserId,
  });

  final int communityId;
  final int myUserId;

  @override
  ConsumerState<CommunityGroupsScreen> createState() =>
      _CommunityGroupsScreenState();
}

class _CommunityGroupsScreenState extends ConsumerState<CommunityGroupsScreen> {
  final _selected = <int>{};
  bool _busy = false;

  Future<void> _newGroup(Community community) async {
    final l = L.of(context);
    final controller = TextEditingController();
    final name = await showDialog<String>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l.communityNewGroup),
        content: TextField(
          controller: controller,
          autofocus: true,
          maxLength: 100,
          contextMenuBuilder: pokouContextMenuBuilder,
          decoration: InputDecoration(hintText: l.commonName),
          onSubmitted: (v) => Navigator.pop(dialogContext, v),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text(l.actionCancel),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, controller.text),
            child: Text(l.communityCreateAction),
          ),
        ],
      ),
    );
    controller.dispose();
    final trimmed = name?.trim() ?? '';
    if (trimmed.isEmpty) return;
    await _run(
      () => ref
          .read(communityRepositoryProvider)
          .addGroup(communityId: community.id, name: trimmed),
    );
  }

  Future<void> _run(Future<void> Function() action) async {
    if (_busy) return;
    setState(() => _busy = true);
    try {
      await action();
      _invalidate(ref, widget.communityId);
      ref.invalidate(myGroupsProvider);
      ref.invalidate(discussionsProvider);
    } catch (exc) {
      if (mounted) communitySnack(context, _errorText(context, exc));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _remove(Community community, CommunityGroup group) async {
    final l = L.of(context);
    final ok = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l.communityDetachTitle(group.name)),
        content: Text(l.comRemoveGroupNote),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: Text(l.actionCancel),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: Text(l.comRemove),
          ),
        ],
      ),
    );
    if (ok != true) return;
    await _run(
      () => ref
          .read(communityRepositoryProvider)
          .removeGroup(communityId: community.id, groupId: group.id),
    );
  }

  Future<void> _addSelected(Community community) async {
    final repository = ref.read(communityRepositoryProvider);
    final ids = _selected.toList();
    await _run(() async {
      for (final id in ids) {
        await repository.addGroup(communityId: community.id, groupId: id);
      }
    });
    if (mounted) {
      setState(_selected.clear);
      Navigator.of(context).maybePop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final async = ref.watch(communityDetailProvider(widget.communityId));
    final community = async.valueOrNull;
    final candidates = (ref.watch(myGroupsProvider).valueOrNull ?? const [])
        .where(
          (g) => g.canManage && !g.isAnnouncement && g.communityId == null,
        )
        .toList();
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: CommunityAppBar(
        title: l.comGroupsTitle,
        subtitle: community?.name,
      ),
      body: community == null
          ? _loadingOr(context, async)
          : ListView(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
              children: [
                CommunityCard(
                  children: [
                    CommunityTile(
                      leading: CircleAvatar(
                        radius: 20,
                        backgroundColor: AppColors.terracottaTint,
                        child: const Icon(
                          Icons.add,
                          color: AppColors.accentPrimary,
                        ),
                      ),
                      title: l.communityNewGroup,
                      subtitle: l.comNewGroupHint,
                      chevron: true,
                      onTap: _busy ? null : () => _newGroup(community),
                    ),
                  ],
                ),
                if (candidates.isNotEmpty) ...[
                  CommunitySectionLabel(l.comAddOneOfYourGroups),
                  CommunityCard(
                    children: [
                      for (final group in candidates)
                        CommunityTile(
                          leading: CommunityAvatar(
                            name: group.name,
                            avatar: group.avatar,
                            square: false,
                            size: 40,
                          ),
                          title: group.name,
                          subtitle: l.comMemberCount(group.memberCount),
                          trailing: Checkbox(
                            value: _selected.contains(group.id),
                            activeColor: AppColors.accentPrimary,
                            onChanged: (_) => setState(
                              () => _selected.contains(group.id)
                                  ? _selected.remove(group.id)
                                  : _selected.add(group.id),
                            ),
                          ),
                        ),
                    ],
                  ),
                ],
                CommunitySectionLabel(
                  l.comInCommunity(
                    l.comAnnouncementsPlusShort(community.topicGroupCount),
                  ),
                ),
                CommunityCard(
                  children: [
                    if (community.announcements != null)
                      CommunityTile(
                        leading: const CommunityAvatar(
                          name: 'Annonces',
                          icon: Icons.campaign_outlined,
                          size: 40,
                        ),
                        title: l.comAnnouncements,
                        subtitle: l.comMemberCount(
                          community.announcements!.memberCount,
                        ),
                        value: l.comFixed,
                      ),
                    for (final group in community.topicGroups)
                      CommunityTile(
                        leading: CommunityAvatar(
                          name: group.name,
                          avatar: group.avatar,
                          square: false,
                          size: 40,
                        ),
                        title: group.name,
                        subtitle: l.comMemberCount(group.memberCount),
                        trailing: TextButton(
                          onPressed: _busy
                              ? null
                              : () => _remove(community, group),
                          style: TextButton.styleFrom(
                            foregroundColor: AppColors.feedbackDanger,
                          ),
                          child: Text(
                            l.comRemove,
                            style: const TextStyle(
                              fontWeight: FontWeight.w700,
                              fontSize: 15.5,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(4, 12, 4, 0),
                  child: Text(
                    l.comRemoveGroupNote,
                    style: TextStyle(
                      fontSize: 14,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ),
              ],
            ),
      bottomNavigationBar: community == null || _selected.isEmpty
          ? null
          : CommunityFooter(
              label: l.comAddGroups(_selected.length),
              busy: _busy,
              onPressed: () => _addSelected(community),
            ),
    );
  }
}

// ─── COM-13 · Demandes en attente ────────────────────────────────────────────

final _requestsProvider = FutureProvider.autoDispose
    .family<CommunityRequests, int>(
      (ref, id) => ref.watch(communityRepositoryProvider).requests(id),
    );

class CommunityRequestsScreen extends ConsumerStatefulWidget {
  const CommunityRequestsScreen({super.key, required this.communityId});
  final int communityId;

  @override
  ConsumerState<CommunityRequestsScreen> createState() =>
      _CommunityRequestsScreenState();
}

class _CommunityRequestsScreenState
    extends ConsumerState<CommunityRequestsScreen> {
  final _deciding = <String>{};

  Future<void> _decide(CommunityRequest request, bool approve) async {
    setState(() => _deciding.add(request.id));
    try {
      await ref
          .read(communityRepositoryProvider)
          .decide(
            communityId: widget.communityId,
            request: request,
            approve: approve,
          );
      ref.invalidate(_requestsProvider(widget.communityId));
      _invalidate(ref, widget.communityId);
    } catch (exc) {
      if (mounted) communitySnack(context, _errorText(context, exc));
    } finally {
      if (mounted) setState(() => _deciding.remove(request.id));
    }
  }

  String _ago(BuildContext context, DateTime when) {
    final l = L.of(context);
    final diff = DateTime.now().difference(when.toLocal());
    if (diff.inMinutes < 60) return l.comAgoMinutes(diff.inMinutes.clamp(1, 59));
    if (diff.inHours < 24) return l.comAgoHours(diff.inHours);
    return l.comAgoDays(diff.inDays);
  }

  Widget _request(BuildContext context, CommunityRequest request) {
    final l = L.of(context);
    final busy = _deciding.contains(request.id);
    final subtitle = request.isGroup
        ? l.comProposedBy(request.proposedBy ?? '', request.memberCount)
        : l.comByCommunityLink(_ago(context, request.createdAt));
    return Padding(
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              CommunityAvatar(
                name: request.name,
                avatar: request.avatar,
                square: false,
                size: 42,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      request.name,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    Text(
                      subtitle,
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
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: busy ? null : () => _decide(request, false),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColors.textPrimary,
                    minimumSize: const Size.fromHeight(46),
                    side: BorderSide(color: AppColors.border),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: Text(l.comRefuse),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: FilledButton(
                  onPressed: busy ? null : () => _decide(request, true),
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.accentPrimary,
                    minimumSize: const Size.fromHeight(46),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: Text(l.comAccept),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final community = ref
        .watch(communityDetailProvider(widget.communityId))
        .valueOrNull;
    final async = ref.watch(_requestsProvider(widget.communityId));
    final data = async.valueOrNull;
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: CommunityAppBar(
        title: l.comPendingRequests,
        subtitle: community?.name,
      ),
      body: data == null
          ? _loadingOr(context, async)
          : RefreshIndicator(
              onRefresh: () =>
                  ref.refresh(_requestsProvider(widget.communityId).future),
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 32),
                children: [
                  if (data.members.isEmpty && data.groups.isEmpty)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 40),
                      child: Text(
                        l.comNoRequests,
                        textAlign: TextAlign.center,
                        style: TextStyle(color: AppColors.textSecondary),
                      ),
                    ),
                  if (data.members.isNotEmpty) ...[
                    CommunitySectionLabel(
                      l.comNewMembers,
                      count: data.members.length,
                    ),
                    CommunityCard(
                      children: [
                        for (final r in data.members) _request(context, r),
                      ],
                    ),
                  ],
                  if (data.groups.isNotEmpty) ...[
                    CommunitySectionLabel(
                      l.comProposedGroups,
                      count: data.groups.length,
                    ),
                    CommunityCard(
                      children: [
                        for (final r in data.groups) _request(context, r),
                      ],
                    ),
                  ],
                  Padding(
                    padding: const EdgeInsets.fromLTRB(4, 14, 4, 0),
                    child: Text(
                      l.comRefusedNote,
                      style: TextStyle(
                        fontSize: 14,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}

// ─── COM-14 / COM-15 · Membres et actions ────────────────────────────────────

final _membersProvider = FutureProvider.autoDispose
    .family<List<CommunityMemberEntry>, int>(
      (ref, id) => ref.watch(communityRepositoryProvider).members(id),
    );

class CommunityMembersScreen extends ConsumerStatefulWidget {
  const CommunityMembersScreen({
    super.key,
    required this.communityId,
    required this.myUserId,
  });

  final int communityId;
  final int myUserId;

  @override
  ConsumerState<CommunityMembersScreen> createState() =>
      _CommunityMembersScreenState();
}

class _CommunityMembersScreenState
    extends ConsumerState<CommunityMembersScreen> {
  String _query = '';

  String _line(CommunityMemberEntry m) => [
    if (m.phoneMasked != null) m.phoneMasked!,
    if (m.groups.isNotEmpty) m.groups.join(', '),
  ].join(' · ');

  Future<void> _actions(Community community, CommunityMemberEntry member) async {
    final l = L.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();
    final since = DateFormat.MMMMd(locale).format(member.joinedAt.toLocal());
    final action = await showPokouSheet<String>(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      backgroundColor: AppColors.surface,
      builder: (sheetContext) => CommunitySheetFrame(
        title: member.displayName,
        children: [
          Text(
            [
              l.comMemberSince(since),
              if (member.groups.isNotEmpty) member.groups.join(', '),
            ].join(' · '),
            style: TextStyle(fontSize: 14.5, color: AppColors.textSecondary),
          ),
          const SizedBox(height: 12),
          CommunityCard(
            children: [
              CommunityTile(
                leading: Icon(
                  Icons.chat_bubble_outline,
                  color: AppColors.accentPrimaryDark,
                ),
                title: l.comWriteTo(member.displayName),
                chevron: true,
                onTap: () => Navigator.pop(sheetContext, 'write'),
              ),
              CommunityTile(
                leading: Icon(
                  Icons.person_outline,
                  color: AppColors.accentPrimaryDark,
                ),
                title: l.comSeeProfile,
                chevron: true,
                onTap: () => Navigator.pop(sheetContext, 'profile'),
              ),
              if (member.role != 'OWNER')
                CommunityTile(
                  leading: Icon(
                    Icons.workspace_premium_outlined,
                    color: AppColors.accentPrimaryDark,
                  ),
                  title: member.role == 'ADMIN'
                      ? l.comDismissAdmin
                      : l.comMakeAdmin,
                  subtitle: member.role == 'ADMIN' ? null : l.comMakeAdminHint,
                  chevron: true,
                  onTap: () => Navigator.pop(sheetContext, 'role'),
                ),
              if (member.role != 'OWNER')
                CommunityTile(
                  leading: communityLineIcon(Icons.logout, danger: true),
                  title: l.comRemoveFromCommunity,
                  subtitle: l.comRemoveFromCommunityHint(member.displayName),
                  danger: true,
                  onTap: () => Navigator.pop(sheetContext, 'remove'),
                ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            l.comMemberMenuNote,
            style: TextStyle(fontSize: 13.5, color: AppColors.textSecondary),
          ),
        ],
      ),
    );
    if (!mounted || action == null) return;
    final repository = ref.read(communityRepositoryProvider);
    switch (action) {
      case 'write':
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (_) => ConversationScreen(
              myUserId: widget.myUserId,
              contactUserId: member.userId,
              contactName: member.displayName,
            ),
          ),
        );
      case 'profile':
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (_) => ContactProfileScreen(
              contactUserId: member.userId,
              contactName: member.displayName,
            ),
          ),
        );
      case 'role':
        await _guard(
          () => repository.setMemberRole(
            communityId: community.id,
            userId: member.userId,
            role: member.role == 'ADMIN' ? 'MEMBER' : 'ADMIN',
          ),
        );
      case 'remove':
        final ok = await showDialog<bool>(
          context: context,
          builder: (dialogContext) => AlertDialog(
            title: Text(l.comRemoveFromCommunity),
            content: Text(l.comRemoveFromCommunityHint(member.displayName)),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(dialogContext, false),
                child: Text(l.actionCancel),
              ),
              TextButton(
                onPressed: () => Navigator.pop(dialogContext, true),
                child: Text(l.comRemove),
              ),
            ],
          ),
        );
        if (ok == true) {
          await _guard(
            () => repository.removeMember(
              communityId: community.id,
              userId: member.userId,
            ),
          );
        }
    }
  }

  Future<void> _guard(Future<void> Function() action) async {
    try {
      await action();
      ref.invalidate(_membersProvider(widget.communityId));
      _invalidate(ref, widget.communityId);
    } catch (exc) {
      if (mounted) communitySnack(context, _errorText(context, exc));
    }
  }

  Widget _tile(
    BuildContext context,
    Community community,
    CommunityMemberEntry m,
  ) {
    final l = L.of(context);
    final me = m.userId == widget.myUserId;
    final badge = m.role == 'OWNER'
        ? l.comCreator
        : m.role == 'ADMIN'
        ? l.comAdmin
        : null;
    final line = _line(m);
    return CommunityTile(
      leading: CommunityAvatar(name: m.displayName, square: false, size: 42),
      title: me ? l.comYou : m.displayName,
      subtitle: me
          ? [m.displayName, ?m.phoneMasked].join(' · ')
          : (line.isEmpty ? null : line),
      trailing: badge == null
          ? null
          : Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: AppColors.surfaceElevated,
                borderRadius: BorderRadius.circular(999),
              ),
              child: Text(
                badge,
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 13,
                  color: AppColors.textPrimary,
                ),
              ),
            ),
      chevron: !me && badge == null,
      onTap: me ? null : () => _actions(community, m),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final community = ref
        .watch(communityDetailProvider(widget.communityId))
        .valueOrNull;
    final async = ref.watch(_membersProvider(widget.communityId));
    final all = async.valueOrNull;
    final q = _query.toLowerCase();
    final filtered = all
        ?.where(
          (m) =>
              q.isEmpty ||
              m.displayName.toLowerCase().contains(q) ||
              m.groups.any((g) => g.toLowerCase().contains(q)),
        )
        .toList();
    final admins = filtered?.where((m) => m.isAdmin).toList() ?? const [];
    final members = filtered?.where((m) => !m.isAdmin).toList() ?? const [];
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: CommunityAppBar(
        title: l.comMembers,
        subtitle: community == null
            ? null
            : '${community.name} · ${community.memberCount}',
      ),
      body: all == null || community == null
          ? _loadingOr(context, async)
          : ListView(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
              children: [
                TextField(
                  contextMenuBuilder: pokouContextMenuBuilder,
                  onChanged: (v) => setState(() => _query = v.trim()),
                  decoration: InputDecoration(
                    hintText: l.comSearchMember,
                    prefixIcon: const Icon(Icons.search),
                    filled: true,
                    fillColor: AppColors.surface,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(999),
                      borderSide: BorderSide(color: AppColors.border),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(999),
                      borderSide: BorderSide(color: AppColors.border),
                    ),
                  ),
                ),
                if (admins.isNotEmpty) ...[
                  CommunitySectionLabel(l.comAdmins, count: admins.length),
                  CommunityCard(
                    children: [
                      for (final m in admins) _tile(context, community, m),
                    ],
                  ),
                ],
                if (members.isNotEmpty) ...[
                  CommunitySectionLabel(l.comMembers, count: members.length),
                  CommunityCard(
                    children: [
                      for (final m in members) _tile(context, community, m),
                    ],
                  ),
                ],
                const SizedBox(height: 14),
                CommunityCallout(text: l.comNumbersVisibleNote),
              ],
            ),
    );
  }
}

// ─── COM-17 · Désactiver la communauté ───────────────────────────────────────

class CommunityDeactivateScreen extends ConsumerStatefulWidget {
  const CommunityDeactivateScreen({super.key, required this.community});
  final Community community;

  @override
  ConsumerState<CommunityDeactivateScreen> createState() =>
      _CommunityDeactivateScreenState();
}

class _CommunityDeactivateScreenState
    extends ConsumerState<CommunityDeactivateScreen> {
  bool _understood = false;
  bool _busy = false;

  Future<void> _deactivate() async {
    setState(() => _busy = true);
    try {
      await ref
          .read(communityRepositoryProvider)
          .deactivate(widget.community.id);
      _invalidate(ref, widget.community.id);
      ref.invalidate(myGroupsProvider);
      ref.invalidate(discussionsProvider);
      if (!mounted) return;
      communitySnack(context, L.of(context).comDeactivated);
      // Retour à la liste : la communauté n'a plus d'accueil à montrer.
      Navigator.of(context).popUntil((route) => route.isFirst);
    } catch (exc) {
      if (mounted) {
        setState(() => _busy = false);
        communitySnack(context, _errorText(context, exc));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final c = widget.community;
    Widget bullet(String text) => Padding(
      padding: const EdgeInsets.only(top: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('•  ', style: TextStyle(color: AppColors.textPrimary)),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                fontSize: 15,
                height: 1.4,
                color: AppColors.textPrimary,
              ),
            ),
          ),
        ],
      ),
    );
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: CommunityAppBar(title: l.comDeactivate),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 20, 16, 24),
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: CircleAvatar(
              radius: 32,
              backgroundColor: AppColors.feedbackDanger.withValues(alpha: 0.1),
              child: const Icon(
                Icons.power_settings_new,
                color: AppColors.feedbackDanger,
                size: 30,
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            l.comDeactivateTitle(c.name),
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            l.comDeactivateBody,
            style: TextStyle(
              fontSize: 15.5,
              height: 1.4,
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: 16),
          CommunityCard(
            padding: const EdgeInsets.all(16),
            children: [
              Text(
                l.comWhatChanges,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
              bullet(l.comDeactivateGroupsStay(c.topicGroupCount)),
              bullet(l.comDeactivateReadOnly),
              bullet(l.comDeactivateLinkStops),
              bullet(l.comDeactivateMembersWarned(c.memberCount)),
            ],
          ),
          const SizedBox(height: 12),
          CheckboxListTile(
            value: _understood,
            onChanged: (v) => setState(() => _understood = v ?? false),
            controlAffinity: ListTileControlAffinity.leading,
            contentPadding: EdgeInsets.zero,
            activeColor: AppColors.accentPrimary,
            title: Text(l.comDefinitive),
          ),
        ],
      ),
      bottomNavigationBar: CommunityFooter(
        label: l.comDeactivate,
        danger: true,
        busy: _busy,
        onPressed: _understood ? _deactivate : null,
        secondaryLabel: l.actionCancel,
        onSecondary: () => Navigator.of(context).maybePop(),
      ),
    );
  }
}
