
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:share_plus/share_plus.dart';

import '../../../core/api/api_exceptions.dart';
import '../../../core/media/image_cropper.dart';
import '../../../core/providers.dart';
import '../../../core/settings/app_settings.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/pokou_context_menu.dart';
import '../../../l10n/app_localizations.dart';
import '../../contacts/presentation/discussions_controller.dart';
import '../../groups/data/group_model.dart';
import '../../groups/presentation/group_controller.dart';
import '../../groups/presentation/group_conversation_screen.dart';
import '../data/community_model.dart';
import 'community_controller.dart';
import 'community_detail_screen.dart';
import 'community_link_screen.dart';
import 'community_widgets.dart';

/// Créer une communauté : présentation (COM-4), trois étapes (COM-5 à
/// COM-7), puis « Ta communauté est prête » (COM-8).
///
/// Une seule porte d'entrée, appelée depuis « Nouvelle discussion », le
/// filtre « Communautés » et son état vide : trois écrans qui ouvriraient
/// chacun leur formulaire finiraient par en avoir trois.
Future<void> openCommunityIntro(BuildContext context, {required int myUserId}) =>
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => CommunityIntroScreen(myUserId: myUserId),
      ),
    );

/// COM-4 — « Réunis tes groupes dans une communauté ».
class CommunityIntroScreen extends StatelessWidget {
  const CommunityIntroScreen({super.key, required this.myUserId});
  final int myUserId;

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    Widget point(IconData icon, Color tint, String title, String body) =>
        Padding(
          padding: const EdgeInsets.only(bottom: 18),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CircleAvatar(
                radius: 20,
                backgroundColor: tint.withValues(alpha: 0.12),
                child: Icon(icon, size: 19, color: tint),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      body,
                      style: TextStyle(
                        fontSize: 14,
                        height: 1.35,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: CommunityAppBar(title: l.newChatNewCommunity),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 22, 20, 24),
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                color: AppColors.terracottaTint,
                borderRadius: BorderRadius.circular(18),
              ),
              child: const Icon(
                Icons.holiday_village_outlined,
                color: AppColors.accentPrimary,
                size: 30,
              ),
            ),
          ),
          const SizedBox(height: 18),
          Text(
            l.comIntroTitle,
            style: TextStyle(
              fontSize: 26,
              height: 1.2,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            l.comIntroBody,
            style: TextStyle(
              fontSize: 15.5,
              height: 1.4,
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: 20),
          point(
            Icons.campaign_outlined,
            AppColors.accentPrimary,
            l.comIntroAnnounceTitle,
            l.comIntroAnnounceBody,
          ),
          point(
            Icons.group_outlined,
            AppColors.feedbackInfo,
            l.comIntroGroupsTitle,
            l.comIntroGroupsBody,
          ),
          point(
            Icons.lock_outline,
            AppColors.feedbackSuccess,
            l.comIntroNumbersTitle,
            l.comIntroNumbersBody,
          ),
          point(
            Icons.shield_outlined,
            AppColors.textSecondary,
            l.comIntroControlTitle,
            l.comIntroControlBody,
          ),
        ],
      ),
      bottomNavigationBar: CommunityFooter(
        label: l.comStart,
        onPressed: () => Navigator.of(context).pushReplacement(
          MaterialPageRoute(
            builder: (_) => CreateCommunityScreen(myUserId: myUserId),
          ),
        ),
      ),
    );
  }
}

/// La barre des trois étapes : faite en vert, en cours en terre cuite.
class _Steps extends StatelessWidget {
  const _Steps({required this.current});
  final int current;

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final labels = [l.comStepName, l.comStepGroups, l.comStepCheck];
    return Row(
      children: [
        for (var i = 0; i < 3; i++) ...[
          if (i > 0) const SizedBox(width: 6),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  height: 6,
                  decoration: BoxDecoration(
                    color: i < current
                        ? AppColors.feedbackSuccess
                        : i == current
                        ? AppColors.accentPrimary
                        : AppColors.border,
                    borderRadius: BorderRadius.circular(3),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  labels[i],
                  style: TextStyle(
                    fontSize: 13.5,
                    fontWeight: i <= current
                        ? FontWeight.w700
                        : FontWeight.normal,
                    color: i < current
                        ? AppColors.feedbackSuccess
                        : i == current
                        ? AppColors.accentPrimaryDark
                        : AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}

/// COM-5, COM-6, COM-7 — un seul écran, trois étapes : revenir en arrière
/// ne perd rien de ce qui a été saisi.
class CreateCommunityScreen extends ConsumerStatefulWidget {
  const CreateCommunityScreen({super.key, required this.myUserId});
  final int myUserId;

  @override
  ConsumerState<CreateCommunityScreen> createState() =>
      _CreateCommunityScreenState();
}

class _CreateCommunityScreenState extends ConsumerState<CreateCommunityScreen> {
  static const _nameMax = 50;

  int _step = 0;
  final _name = TextEditingController();
  final _description = TextEditingController();
  Uint8List? _photo;
  final _selected = <int>{};

  /// « Créer un nouveau groupe » avant même que la communauté existe : le
  /// groupe naîtra dedans, juste après elle.
  final _newGroups = <String>[];
  bool _creating = false;
  Future<int>? _memberCount;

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

  void _back() {
    if (_step == 0) {
      Navigator.of(context).maybePop();
    } else {
      setState(() => _step--);
    }
  }

  /// Les membres réunis : l'UNION des groupes choisis — une personne dans
  /// deux groupes ne compte qu'une fois.
  Future<int> _countMembers(List<Group> groups) async {
    final repository = ref.read(groupRepositoryProvider);
    final ids = <int>{widget.myUserId};
    for (final group in groups) {
      try {
        final detail = await repository.getGroup(group.id);
        ids.addAll(detail.members.map((m) => m.userId));
      } catch (_) {
        return groups.fold<int>(1, (sum, g) => sum + g.memberCount);
      }
    }
    return ids.length;
  }

  Future<void> _newGroup() async {
    final controller = TextEditingController();
    final name = await showDialog<String>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(L.of(context).communityNewGroup),
        content: TextField(
          controller: controller,
          autofocus: true,
          maxLength: 100,
          contextMenuBuilder: pokouContextMenuBuilder,
          decoration: InputDecoration(hintText: L.of(context).commonName),
          onSubmitted: (v) => Navigator.pop(dialogContext, v),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text(L.of(context).actionCancel),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, controller.text),
            child: Text(L.of(context).communityCreateAction),
          ),
        ],
      ),
    );
    controller.dispose();
    final trimmed = name?.trim() ?? '';
    if (trimmed.isNotEmpty && mounted) {
      setState(() => _newGroups.add(trimmed));
    }
  }

  Future<void> _create(List<Group> chosen) async {
    setState(() => _creating = true);
    final l = L.of(context);
    try {
      int? avatarId;
      final photo = _photo;
      if (photo != null) {
        final uploaded = await ref
            .read(mediaRepositoryProvider)
            .upload(
              bytes: photo,
              filename: 'communaute.png',
              mimeType: 'image/png',
              messageType: 'IMAGE',
            );
        avatarId = uploaded.id;
      }
      final repository = ref.read(communityRepositoryProvider);
      var community = await repository.create(
        name: _name.text.trim(),
        description: _description.text.trim().isEmpty
            ? null
            : _description.text.trim(),
        avatarMediaId: avatarId,
        groupIds: chosen.map((g) => g.id).toList(),
      );
      for (final name in _newGroups) {
        await repository.addGroup(communityId: community.id, name: name);
      }
      if (_newGroups.isNotEmpty) community = await repository.get(community.id);
      ref.invalidate(myCommunitiesProvider);
      ref.invalidate(myGroupsProvider);
      ref.invalidate(discussionsProvider);
      if (!mounted) return;
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (_) => CommunityCreatedScreen(
            community: community,
            myUserId: widget.myUserId,
          ),
        ),
      );
    } catch (exc) {
      if (!mounted) return;
      setState(() => _creating = false);
      communitySnack(
        context,
        exc is ApiException ? exc.message : l.communityCreateFailed,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final groups = (ref.watch(myGroupsProvider).valueOrNull ?? const [])
        .where(
          (g) => g.canManage && !g.isAnnouncement && g.communityId == null,
        )
        .toList();
    final chosen = groups.where((g) => _selected.contains(g.id)).toList();
    final subtitles = [
      l.comStepSubtitleName,
      l.comStepSubtitleGroups,
      l.comStepSubtitleCheck,
    ];
    final totalGroups = chosen.length + _newGroups.length;

    final Widget body;
    final Widget footer;
    switch (_step) {
      case 0:
        body = _nameStep(l);
        footer = CommunityFooter(
          label: l.comContinue,
          onPressed: _name.text.trim().isEmpty
              ? null
              : () => setState(() => _step = 1),
        );
      case 1:
        body = _groupsStep(l, groups);
        footer = CommunityFooter(
          label: totalGroups == 0
              ? l.comContinue
              : l.comContinueWithGroups(totalGroups),
          onPressed: () => setState(() {
            _memberCount = _countMembers(chosen);
            _step = 2;
          }),
        );
      default:
        body = _checkStep(l, totalGroups);
        footer = CommunityFooter(
          label: l.comCreateCommunity,
          busy: _creating,
          onPressed: () => _create(chosen),
        );
    }

    return PopScope(
      canPop: _step == 0,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _back();
      },
      child: Scaffold(
        backgroundColor: AppColors.background,
        appBar: CommunityAppBar(
          title: l.newChatNewCommunity,
          subtitle: l.comStepOf(_step + 1, 3, subtitles[_step]),
        ),
        body: ListView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
          children: [
            _Steps(current: _step),
            const SizedBox(height: 16),
            body,
          ],
        ),
        bottomNavigationBar: footer,
      ),
    );
  }

  Widget _nameStep(L l) {
    final photo = _photo;
    InputDecoration deco() => InputDecoration(
      filled: true,
      fillColor: AppColors.surface,
      counterText: '',
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: AppColors.border),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: AppColors.border),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: AppColors.accentPrimary, width: 2),
      ),
    );
    TextStyle label() => TextStyle(
      fontWeight: FontWeight.w700,
      fontSize: 15.5,
      color: AppColors.textPrimary,
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            InkWell(
              borderRadius: BorderRadius.circular(20),
              onTap: _pickPhoto,
              child: Container(
                width: 72,
                height: 72,
                clipBehavior: Clip.antiAlias,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: AppColors.accentPrimary),
                ),
                child: photo != null
                    ? Image.memory(photo, fit: BoxFit.cover)
                    : Icon(
                        Icons.photo_camera_outlined,
                        color: AppColors.accentPrimaryDark,
                      ),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(l.comPhotoTitle, style: label()),
                  Text(
                    l.comPhotoHint,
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
        const SizedBox(height: 18),
        Text(l.communityNameHint, style: label()),
        const SizedBox(height: 8),
        TextField(
          controller: _name,
          maxLength: _nameMax,
          contextMenuBuilder: pokouContextMenuBuilder,
          decoration: deco(),
          onChanged: (_) => setState(() {}),
        ),
        const SizedBox(height: 6),
        Text(
          l.comNameCounter(_name.text.characters.length, _nameMax),
          style: TextStyle(fontSize: 13, color: AppColors.textSecondary),
        ),
        const SizedBox(height: 16),
        Text(l.comDescriptionLabel, style: label()),
        const SizedBox(height: 8),
        TextField(
          controller: _description,
          maxLength: 2000,
          minLines: 3,
          maxLines: 5,
          contextMenuBuilder: pokouContextMenuBuilder,
          decoration: deco(),
        ),
        const SizedBox(height: 16),
        CommunityCallout(text: l.comPublicInfoNote, tone: CalloutTone.white),
      ],
    );
  }

  Widget _groupsStep(L l, List<Group> groups) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        CommunityCard(
          children: [
            CommunityTile(
              leading: CircleAvatar(
                radius: 20,
                backgroundColor: AppColors.terracottaTint,
                child: const Icon(Icons.add, color: AppColors.accentPrimary),
              ),
              title: l.communityNewGroup,
              subtitle: l.comNewGroupHint,
              chevron: true,
              onTap: _newGroup,
            ),
          ],
        ),
        CommunitySectionLabel(l.comYourGroups),
        Padding(
          padding: const EdgeInsets.only(bottom: 10, left: 2),
          child: Text(
            l.comOnlyAdminGroups,
            style: TextStyle(fontSize: 14, color: AppColors.textSecondary),
          ),
        ),
        if (groups.isEmpty && _newGroups.isEmpty)
          CommunityCallout(text: l.communityNoGroupToAttach)
        else
          CommunityCard(
            children: [
              for (final name in _newGroups)
                CommunityTile(
                  leading: CommunityAvatar(name: name, square: false, size: 40),
                  title: name,
                  subtitle: l.comNewGroupHint,
                  trailing: IconButton(
                    icon: const Icon(Icons.close),
                    tooltip: L.of(context).actionClose,
                    onPressed: () => setState(() => _newGroups.remove(name)),
                  ),
                ),
              for (final group in groups)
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
                    onChanged: (_) => _toggle(group.id),
                  ),
                  onTap: () => _toggle(group.id),
                ),
            ],
          ),
        const SizedBox(height: 12),
        CommunityCallout(text: l.comAnnouncementsCreatedNote),
      ],
    );
  }

  void _toggle(int id) => setState(
    () => _selected.contains(id) ? _selected.remove(id) : _selected.add(id),
  );

  Widget _checkStep(L l, int totalGroups) {
    Widget line(String label, String value) => Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: TextStyle(fontSize: 16, color: AppColors.textPrimary),
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: 15.5,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
            ),
          ),
        ],
      ),
    );
    final description = _description.text.trim();
    return FutureBuilder<int>(
      future: _memberCount,
      builder: (context, snapshot) {
        final count = snapshot.data;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            CommunityCard(
              padding: const EdgeInsets.all(14),
              children: [
                Row(
                  children: [
                    _photo != null
                        ? ClipRRect(
                            borderRadius: BorderRadius.circular(16),
                            child: Image.memory(
                              _photo!,
                              width: 56,
                              height: 56,
                              fit: BoxFit.cover,
                            ),
                          )
                        : CommunityAvatar(name: _name.text.trim(), size: 56),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            _name.text.trim(),
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                              color: AppColors.textPrimary,
                            ),
                          ),
                          Text(
                            l.comCreatedByYou,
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
                if (description.isNotEmpty) ...[
                  const SizedBox(height: 10),
                  Text(
                    description,
                    style: TextStyle(
                      fontSize: 15,
                      height: 1.4,
                      color: AppColors.textPrimary,
                    ),
                  ),
                ],
              ],
            ),
            const SizedBox(height: 12),
            CommunityCard(
              children: [
                line(l.comCheckGroups, l.comAnnouncementsPlus(totalGroups)),
                line(
                  l.comCheckMembers,
                  count == null ? '…' : l.comPeople(count),
                ),
                line(l.comCheckAdmin, l.comYou),
                line(l.comCheckWhoAddsGroups, l.comTheAdmins),
                line(l.comCheckNewMembers, l.comValidatedByAdmin),
              ],
            ),
            const SizedBox(height: 12),
            CommunityCallout(
              text: l.comMembersWarned(count ?? 1),
              tone: CalloutTone.white,
            ),
          ],
        );
      },
    );
  }
}

/// COM-8 — « Ta communauté est prête ».
class CommunityCreatedScreen extends ConsumerWidget {
  const CommunityCreatedScreen({
    super.key,
    required this.community,
    required this.myUserId,
  });

  final Community community;
  final int myUserId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = L.of(context);
    final code = community.inviteCode;
    final link = code == null ? null : communityInviteLinkFor(code);
    void openHome() => Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (_) =>
            CommunityDetailScreen(communityId: community.id, myUserId: myUserId),
      ),
    );
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 30, 16, 24),
          children: [
            Center(
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  CommunityAvatar(
                    name: community.name,
                    avatar: community.avatar,
                    size: 80,
                  ),
                  Positioned(
                    right: -8,
                    bottom: -8,
                    child: Container(
                      padding: const EdgeInsets.all(3),
                      decoration: BoxDecoration(
                        color: AppColors.background,
                        shape: BoxShape.circle,
                      ),
                      child: const CircleAvatar(
                        radius: 14,
                        backgroundColor: AppColors.feedbackSuccess,
                        child: Icon(Icons.check, color: Colors.white, size: 16),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 22),
            Text(
              l.comReadyTitle,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w700,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              l.comReadyBody(
                community.name,
                community.topicGroupCount,
                community.memberCount,
              ),
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 15.5,
                height: 1.4,
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: 20),
            if (link != null)
              CommunityCard(
                padding: const EdgeInsets.all(14),
                children: [
                  Text(
                    l.comInviteOthers,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    l.comInviteOthersBody,
                    style: TextStyle(
                      fontSize: 14.5,
                      height: 1.4,
                      color: AppColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 12),
                  CommunityLinkPill(link: link),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: CommunityActionBox(
                          icon: Icons.copy_outlined,
                          label: l.comCopy,
                          onTap: () async {
                            await Clipboard.setData(ClipboardData(text: link));
                            if (context.mounted) {
                              communitySnack(context, l.comLinkCopied);
                            }
                          },
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: CommunityActionBox(
                          icon: Icons.share_outlined,
                          label: l.comShare,
                          onTap: () => Share.share(link),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: CommunityActionBox(
                          icon: Icons.qr_code_2,
                          label: l.comQrCode,
                          onTap: () => Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (_) => CommunityLinkScreen(
                                communityId: community.id,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
          ],
        ),
      ),
      bottomNavigationBar: CommunityFooter(
        label: l.comOpenCommunity,
        onPressed: openHome,
        secondaryLabel: community.announcements == null
            ? null
            : l.comWriteFirstAnnouncement,
        onSecondary: () {
          final announcements = community.announcements;
          if (announcements == null) return;
          Navigator.of(context).pushReplacement(
            MaterialPageRoute(
              builder: (_) => GroupConversationScreen(
                myUserId: myUserId,
                groupId: announcements.id,
                groupName: community.name,
              ),
            ),
          );
        },
      ),
    );
  }
}
