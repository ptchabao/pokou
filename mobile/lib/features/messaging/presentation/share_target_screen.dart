import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/media/media_repository.dart' show formatBytes;
import '../../../core/sharing/incoming/incoming_share_controller.dart';
import '../../../core/sharing/incoming/shared_content.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/identity_avatar.dart';
import '../../../core/widgets/pokou_context_menu.dart';
import '../../../l10n/app_localizations.dart';
import '../../contacts/data/conversation_summary.dart';
import '../../contacts/presentation/contacts_controller.dart';
import '../../contacts/presentation/discussions_controller.dart';
import '../../groups/data/group_model.dart';
import '../../groups/presentation/group_controller.dart';
import '../../parental/application/age_gate.dart';
import 'forward_screen.dart' show ForwardTarget;
import 'share_flow.dart';

/// Ce que l'écran « Envoyer à… » a choisi.
class ShareSelection {
  const ShareSelection({required this.targets, required this.toStatus});

  final List<ForwardTarget> targets;
  final bool toStatus;

  bool get isEmpty => targets.isEmpty && !toStatus;
}

/// Ajoute ou retire [target] de [chosen], sans dépasser [max].
///
/// Rend `false` quand le plafond empêche l'ajout — l'écran le dit alors.
/// « Mon statut » ne compte pas : ce n'est pas une discussion, et le
/// plafond freine la diffusion de proche en proche, pas la publication.
bool toggleShareTarget(
  Map<String, ForwardTarget> chosen,
  ForwardTarget target, {
  int max = ShareLimits.maxTargets,
}) {
  if (chosen.remove(target.key) != null) return true;
  if (chosen.length >= max) return false;
  chosen[target.key] = target;
  return true;
}

/// Discussions · partage reçu — « Envoyer à… ».
///
/// Calqué sur la feuille de WhatsApp : recherche, « Mon statut » en tête
/// quand le contenu s'y prête, les discussions récentes, puis les contacts
/// et les groupes ; jusqu'à cinq destinataires, dont les noms s'affichent
/// sur la barre d'envoi.
class ShareTargetScreen extends ConsumerStatefulWidget {
  const ShareTargetScreen({
    super.key,
    required this.share,
    required this.myUserId,
    this.initialTarget,
  });

  final PendingShare share;
  final int myUserId;

  /// Partage fait vers un raccourci de discussion : présélectionnée, et
  /// l'aperçu s'ouvre aussitôt. Revenir de l'aperçu ramène ici.
  final ForwardTarget? initialTarget;

  @override
  ConsumerState<ShareTargetScreen> createState() => _ShareTargetScreenState();
}

class _ShareTargetScreenState extends ConsumerState<ShareTargetScreen> {
  final _search = TextEditingController();
  String _query = '';
  final Map<String, ForwardTarget> _chosen = {};
  bool _toStatus = false;
  bool _busy = false;

  SharedContent get _content => widget.share.content;

  @override
  void initState() {
    super.initState();
    final initial = widget.initialTarget;
    if (initial != null) {
      _chosen[initial.key] = initial;
      WidgetsBinding.instance.addPostFrameCallback((_) => _proceed());
    }
    WidgetsBinding.instance.addPostFrameCallback((_) => _showWarnings());
  }

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  void _showWarnings() {
    if (!mounted) return;
    final message = shareWarningsText(L.of(context), widget.share.warnings);
    if (message == null) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), duration: const Duration(seconds: 6)),
    );
  }

  void _toggle(ForwardTarget target) {
    setState(() {
      if (!toggleShareTarget(_chosen, target)) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(L.of(context).forwardMaxReached)),
        );
      }
    });
  }

  Future<void> _proceed() async {
    final selection = ShareSelection(
      targets: _chosen.values.toList(),
      toStatus: _toStatus,
    );
    if (selection.isEmpty || _busy) return;
    setState(() => _busy = true);
    try {
      await composeAndSendShare(
        context,
        ref,
        content: _content,
        selection: selection,
        myUserId: widget.myUserId,
      );
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final recents =
        ref.watch(discussionsProvider).valueOrNull ??
        const <ConversationSummary>[];
    final contacts = ref.watch(contactsProvider).valueOrNull ?? const [];
    final groups = ref.watch(myGroupsProvider).valueOrNull ?? const <Group>[];
    // Contrôle parental : les mêmes restrictions que l'envoi normal. Le
    // serveur les applique de toute façon ; les montrer ici évite de
    // proposer un geste voué au refus. `null` (adulte, ou serveur muet) :
    // rien n'est restreint côté écran.
    final parental = ref.watch(parentalStatusProvider).valueOrNull;
    final groupsAllowed = parental?.settings.allowGroups ?? true;
    final statusAllowed = parental?.settings.allowStatuses ?? true;
    final groupById = {for (final g in groups) g.id: g};

    String? blockedReason(ForwardTarget target) {
      if (!target.isGroup) return null;
      if (!groupsAllowed) return l.shareInGroupsBlockedByParent;
      if (!_content.canGoToGroup) return l.shareInContactNotToGroup;
      final group = groupById[target.id];
      if (group != null && !group.canPost) return l.groupAdminsOnly;
      return null;
    }

    final aboutByUser = {
      for (final contact in contacts)
        if (contact.contactUserId != null)
          contact.contactUserId!: contact.about,
    };
    String stateOf(String? about) {
      final value = about?.trim() ?? '';
      return value.isEmpty ? l.contactAvailable : value;
    }

    // Récentes : comme le transfert — ni inconnus ni bots. On ne fait pas
    // partir un contenu reçu d'ailleurs vers qui on n'a pas choisi d'écrire.
    final recentTargets = <ForwardTarget>[
      for (final d in recents)
        if (d.kind == 'group' && d.id != null && !d.isArchived)
          ForwardTarget.group(
            d.id!,
            d.displayName,
            avatar: d.avatar,
            subtitle: l.forwardGroup,
          )
        else if (d.kind == 'contact' &&
            !d.isUnknownContact &&
            !d.isBot &&
            !d.isArchived &&
            d.contactUserId != null)
          ForwardTarget.contact(
            d.contactUserId!,
            d.name,
            avatar: d.avatar,
            subtitle: stateOf(aboutByUser[d.contactUserId]),
          ),
    ];
    final known = {for (final t in recentTargets) t.key};
    final otherContacts = <ForwardTarget>[
      for (final c in contacts)
        if (c.isRegistered &&
            c.contactUserId != null &&
            !known.contains('c${c.contactUserId}'))
          ForwardTarget.contact(
            c.contactUserId!,
            c.displayName,
            avatar: c.avatar,
            subtitle: stateOf(c.about),
          ),
    ]..sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));
    final otherGroups = <ForwardTarget>[
      for (final g in groups)
        if (!known.contains('g${g.id}'))
          ForwardTarget.group(
            g.id,
            g.name,
            avatar: g.avatar,
            subtitle: l.forwardGroup,
          ),
    ];

    bool matches(ForwardTarget t) =>
        _query.isEmpty || t.name.toLowerCase().contains(_query);
    final shownRecents = recentTargets.where(matches).toList();
    final shownContacts = otherContacts.where(matches).toList();
    final shownGroups = otherGroups.where(matches).toList();
    final showStatus =
        _content.canGoToStatus &&
        statusAllowed &&
        (_query.isEmpty || l.shareInMyStatus.toLowerCase().contains(_query));
    final nothing =
        shownRecents.isEmpty &&
        shownContacts.isEmpty &&
        shownGroups.isEmpty &&
        !showStatus;

    final names = [
      if (_toStatus) l.shareInMyStatus,
      for (final t in _chosen.values) t.name,
    ];

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.surface,
        surfaceTintColor: Colors.transparent,
        titleSpacing: 0,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l.shareInTitle,
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            ),
            Text(
              l.forwardLimit,
              style: TextStyle(fontSize: 12, color: AppColors.textSecondary),
            ),
          ],
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
                children: [
                  TextField(
                    contextMenuBuilder: pokouContextMenuBuilder,
                    controller: _search,
                    onChanged: (value) =>
                        setState(() => _query = value.trim().toLowerCase()),
                    decoration: InputDecoration(
                      hintText: l.forwardSearch,
                      prefixIcon: const Icon(Icons.search, size: 20),
                      isDense: true,
                      filled: true,
                      fillColor: AppColors.surfaceElevated,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(999),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  SharedContentPreview(content: _content),
                  if (showStatus) ...[
                    const SizedBox(height: 14),
                    _Card(
                      children: [
                        CheckboxListTile(
                          key: const ValueKey('share-my-status'),
                          value: _toStatus,
                          onChanged: (_) =>
                              setState(() => _toStatus = !_toStatus),
                          activeColor: AppColors.accentPrimary,
                          secondary: CircleAvatar(
                            radius: 20,
                            backgroundColor: AppColors.terracottaTint,
                            child: Icon(
                              Icons.donut_large,
                              color: AppColors.accentPrimaryDark,
                            ),
                          ),
                          title: Text(
                            l.shareInMyStatus,
                            style: const TextStyle(fontWeight: FontWeight.w600),
                          ),
                          subtitle: Text(l.shareInMyStatusSubtitle),
                        ),
                      ],
                    ),
                  ],
                  if (shownRecents.isNotEmpty) ...[
                    _SectionLabel(l.forwardRecent),
                    _TargetCard(
                      targets: shownRecents,
                      chosen: _chosen,
                      onToggle: _toggle,
                      blockedReason: blockedReason,
                    ),
                  ],
                  if (shownContacts.isNotEmpty) ...[
                    _SectionLabel(l.forwardContacts),
                    _TargetCard(
                      targets: shownContacts,
                      chosen: _chosen,
                      onToggle: _toggle,
                      blockedReason: blockedReason,
                    ),
                  ],
                  if (shownGroups.isNotEmpty) ...[
                    _SectionLabel(l.shareInGroups),
                    _TargetCard(
                      targets: shownGroups,
                      chosen: _chosen,
                      onToggle: _toggle,
                      blockedReason: blockedReason,
                    ),
                  ],
                  if (nothing)
                    Padding(
                      padding: const EdgeInsets.only(top: 32),
                      child: Text(
                        l.shareInNoResults,
                        textAlign: TextAlign.center,
                        style: TextStyle(color: AppColors.textSecondary),
                      ),
                    ),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.fromLTRB(16, 10, 16, 12),
              decoration: BoxDecoration(
                color: AppColors.surface,
                border: Border(top: BorderSide(color: AppColors.border)),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      names.isEmpty
                          ? l.shareInChooseHint
                          : names.join(', '),
                      key: const ValueKey('share-chosen-names'),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: names.isEmpty
                            ? FontWeight.w400
                            : FontWeight.w600,
                        color: names.isEmpty
                            ? AppColors.textSecondary
                            : AppColors.textPrimary,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  FloatingActionButton(
                    key: const ValueKey('share-send'),
                    heroTag: null,
                    tooltip: names.isEmpty
                        ? l.shareInChooseHint
                        : l.shareInSendTo(names.join(', ')),
                    backgroundColor: names.isEmpty || _busy
                        ? AppColors.border
                        : AppColors.accentPrimary,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    onPressed: names.isEmpty || _busy ? null : _proceed,
                    child: _busy
                        ? const SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Colors.white,
                            ),
                          )
                        : const Icon(Icons.send),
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

/// Les avertissements de l'analyse, en une phrase — ou `null`.
String? shareWarningsText(L l, ShareWarnings warnings) {
  final parts = [
    if (warnings.tooLarge.isNotEmpty)
      l.shareInTooLarge(warnings.tooLarge.length),
    if (warnings.droppedOverCount > 0)
      l.shareInTooMany(warnings.droppedOverCount),
    if (warnings.textTruncated) l.shareInTextTruncated,
  ];
  return parts.isEmpty ? null : parts.join(' ');
}

/// L'aperçu de ce qu'on s'apprête à envoyer, en tête de l'écran.
class SharedContentPreview extends StatelessWidget {
  const SharedContentPreview({super.key, required this.content});

  final SharedContent content;

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final files = content.files;
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          if (files.isNotEmpty) ...[
            SharedFileThumb(file: files.first, size: 48),
            const SizedBox(width: 10),
          ] else ...[
            Icon(Icons.short_text, color: AppColors.accentPrimaryDark),
            const SizedBox(width: 10),
          ],
          Expanded(
            child: Text(
              files.isEmpty
                  ? '« ${content.text ?? ''} »'
                  : content.hasContacts
                  ? l.shareInContactCards(files.length)
                  : files.length == 1
                  ? '${files.single.name} · ${formatBytes(files.single.sizeBytes)}'
                  : l.shareInFilesCount(files.length),
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(fontSize: 13, color: AppColors.textSecondary),
            ),
          ),
        ],
      ),
    );
  }
}

/// La vignette d'un fichier partagé : l'image, la vignette d'une vidéo, ou
/// une icône selon le type.
class SharedFileThumb extends StatelessWidget {
  const SharedFileThumb({super.key, required this.file, this.size = 56});

  final SharedFile file;
  final double size;

  @override
  Widget build(BuildContext context) {
    final image = switch (file.kind) {
      SharedFileKind.image => file.path,
      SharedFileKind.video => file.thumbnailPath,
      _ => null,
    };
    final icon = switch (file.kind) {
      SharedFileKind.image => Icons.image_outlined,
      SharedFileKind.video => Icons.videocam_outlined,
      SharedFileKind.audio => Icons.audiotrack,
      SharedFileKind.contact => Icons.contact_page_outlined,
      SharedFileKind.document => Icons.insert_drive_file_outlined,
    };
    return ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: Container(
        width: size,
        height: size,
        color: AppColors.surfaceElevated,
        child: Stack(
          fit: StackFit.expand,
          children: [
            if (image != null)
              Image.file(
                File(image),
                fit: BoxFit.cover,
                cacheWidth: (size * 3).round(),
                errorBuilder: (_, _, _) =>
                    Icon(icon, color: AppColors.textSecondary),
              )
            else
              Icon(icon, color: AppColors.textSecondary),
            if (file.kind == SharedFileKind.video)
              const Center(
                child: Icon(Icons.play_circle_fill, color: Colors.white70),
              ),
          ],
        ),
      ),
    );
  }
}

class _Card extends StatelessWidget {
  const _Card({required this.children});

  final List<Widget> children;

  /// Un `Material` et non une boîte colorée : les lignes à cocher peignent
  /// leur effet d'appui sur le `Material` le plus proche, qu'une boîte
  /// colorée intermédiaire masquerait.
  @override
  Widget build(BuildContext context) => Material(
    color: AppColors.surface,
    clipBehavior: Clip.antiAlias,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(16),
      side: BorderSide(color: AppColors.border),
    ),
    child: Column(children: children),
  );
}

class _SectionLabel extends StatelessWidget {
  const _SectionLabel(this.text);

  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(4, 18, 4, 8),
    child: Text(
      text.toUpperCase(),
      style: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.4,
        color: AppColors.textMuted,
      ),
    ),
  );
}

class _TargetCard extends StatelessWidget {
  const _TargetCard({
    required this.targets,
    required this.chosen,
    required this.onToggle,
    required this.blockedReason,
  });

  final List<ForwardTarget> targets;
  final Map<String, ForwardTarget> chosen;
  final ValueChanged<ForwardTarget> onToggle;
  final String? Function(ForwardTarget) blockedReason;

  @override
  Widget build(BuildContext context) {
    return _Card(
      children: [
        for (final target in targets)
          if (blockedReason(target) case final reason?)
            CheckboxListTile(
              value: false,
              enabled: false,
              onChanged: null,
              secondary: IdentityAvatar(
                userId: null,
                avatar: target.avatar,
                displayName: target.name,
                size: 40,
                showPresence: false,
                showStatusRing: false,
                fallbackIcon: Icons.group,
              ),
              title: Text(
                target.name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
              subtitle: Text(reason, maxLines: 2),
            )
          else
            CheckboxListTile(
              key: ValueKey('share-target-${target.key}'),
              value: chosen.containsKey(target.key),
              onChanged: (_) => onToggle(target),
              activeColor: AppColors.accentPrimary,
              secondary: IdentityAvatar(
                userId: target.isGroup ? null : target.id,
                avatar: target.avatar,
                displayName: target.name,
                size: 40,
                showPresence: false,
                showStatusRing: false,
                fallbackIcon: target.isGroup ? Icons.group : null,
              ),
              title: Text(
                target.name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
              subtitle: target.subtitle == null
                  ? null
                  : Text(
                      target.subtitle!,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
            ),
      ],
    );
  }
}
