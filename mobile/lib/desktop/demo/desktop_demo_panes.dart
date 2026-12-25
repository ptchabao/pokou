import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../core/platform/enter_to_send.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/baba_avatar.dart';
import '../../core/widgets/status_halo.dart';
import '../../features/contacts/data/conversation_summary.dart';
import '../../l10n/app_localizations.dart';
import '../data/desktop_sources.dart';
import '../shell/desktop_shell_state.dart';
import '../shell/desktop_widgets.dart';
import 'desktop_demo_conversation.dart';
import 'desktop_demo_store.dart';

/// Les colonnes en mode démo. Tout vient de [desktopDemoStoreProvider].
class DemoDesktopPanes implements DesktopPanes {
  const DemoDesktopPanes();

  @override
  Widget conversation(BuildContext context, ConversationSummary chat) =>
      DemoConversationPane(chat: chat);

  @override
  Widget baba(BuildContext context, String? question) =>
      _DemoBabaPane(question: question);

  @override
  Widget section(BuildContext context, DesktopSection section) =>
      switch (section) {
        DesktopSection.statuses => const _StatusesList(),
        DesktopSection.calls => const _CallsList(),
        DesktopSection.communities => const _CommunitiesList(),
        DesktopSection.media => const _MediaList(),
        DesktopSection.starred => const _StarredList(),
        DesktopSection.baba => const _BabaIntro(),
        DesktopSection.chats => const SizedBox.shrink(),
      };

  @override
  Widget community(BuildContext context, DesktopCommunityEntry community) =>
      _CommunityDetail(community: community);
}

/// Ouvre une discussion de démo depuis une autre section.
void _openDemoChat(WidgetRef ref, ConversationSummary chat) {
  final key = desktopChatKey(chat);
  ref.read(desktopSectionProvider.notifier).state = DesktopSection.chats;
  ref.read(desktopDetailProvider.notifier).state = null;
  ref.read(desktopSelectedChatProvider.notifier).state = key;
  ref.read(desktopDemoStoreProvider.notifier).markOpened(key);
}

void _showDetail(WidgetRef ref, String id, WidgetBuilder builder) {
  ref.read(desktopDetailProvider.notifier).state = DesktopDetail(
    id: id,
    builder: builder,
  );
}

String _when(BuildContext context, DateTime at) {
  final l = L.of(context);
  final now = DateTime.now();
  final gap = DateTime(
    now.year,
    now.month,
    now.day,
  ).difference(DateTime(at.year, at.month, at.day)).inDays;
  final hm = DateFormat.Hm().format(at);
  if (gap == 0) return '${l.dayToday} · $hm';
  if (gap == 1) return '${l.dayYesterday} · $hm';
  return '${DateFormat('d/M/y').format(at)} · $hm';
}

// ── Gabarit commun de la deuxième colonne ───────────────────────────────

class _Column extends StatelessWidget {
  const _Column({super.key, required this.title, required this.children});

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: AppColors.background,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            height: 60,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 10, 0),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      title,
                      style: TextStyle(
                        fontFamily: 'Outfit',
                        fontWeight: FontWeight.w600,
                        fontSize: 22,
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.only(bottom: 16),
              children: children,
            ),
          ),
        ],
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header(this.label);

  final String label;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 14, 20, 6),
      child: Text(
        label.toUpperCase(),
        style: TextStyle(
          fontSize: 11.5,
          letterSpacing: 0.6,
          fontWeight: FontWeight.w600,
          color: AppColors.textMuted,
        ),
      ),
    );
  }
}

class _Row extends StatelessWidget {
  const _Row({
    required this.leading,
    required this.title,
    this.subtitle,
    this.trailing,
    this.onTap,
    this.titleColor,
  });

  final Widget leading;
  final String title;
  final Widget? subtitle;
  final Widget? trailing;
  final VoidCallback? onTap;
  final Color? titleColor;

  @override
  Widget build(BuildContext context) {
    return DesktopHover(
      cursor: SystemMouseCursors.click,
      builder: (context, hovered) => Material(
        color: hovered
            ? AppColors.surfaceElevated.withValues(alpha: 0.7)
            : Colors.transparent,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
            child: Row(
              children: [
                leading,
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
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          color: titleColor ?? AppColors.textPrimary,
                        ),
                      ),
                      if (subtitle != null) ...[
                        const SizedBox(height: 2),
                        DefaultTextStyle.merge(
                          style: TextStyle(
                            fontSize: 13,
                            color: AppColors.textSecondary,
                          ),
                          child: subtitle!,
                        ),
                      ],
                    ],
                  ),
                ),
                ?trailing,
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ── Statuts ─────────────────────────────────────────────────────────────

class _StatusesList extends ConsumerWidget {
  const _StatusesList();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = L.of(context);
    final state = ref.watch(desktopDemoStoreProvider);
    Widget row(DemoStatus status) => _Row(
      leading: StatusHalo(
        size: 50,
        seen: status.seen,
        child: DesktopAvatar(name: status.name, size: 40),
      ),
      title: status.name,
      subtitle: Text(_when(context, status.at)),
      onTap: () => _showDetail(
        ref,
        'status-${status.name}',
        (_) => _StatusViewer(status: status),
      ),
    );
    return _Column(
      key: const Key('desktop-demo-statuses'),
      title: l.navStatus,
      children: [
        _Row(
          leading: Stack(
            clipBehavior: Clip.none,
            children: [
              DesktopAvatar(name: state.profile.name, size: 48),
              Positioned(
                right: -2,
                bottom: -2,
                child: CircleAvatar(
                  radius: 10,
                  backgroundColor: AppColors.actionButtonBackground,
                  child: Icon(
                    Icons.add,
                    size: 14,
                    color: AppColors.actionButtonForeground,
                  ),
                ),
              ),
            ],
          ),
          title: l.deskMyStatus,
          subtitle: Text(l.deskStatusAdd),
          onTap: () => showNotInDemo(context),
        ),
        _Header(l.deskStatusRecent),
        for (final status in state.statuses)
          if (!status.seen) row(status),
        _Header(l.deskStatusViewed),
        for (final status in state.statuses)
          if (status.seen) row(status),
      ],
    );
  }
}

class _StatusViewer extends StatelessWidget {
  const _StatusViewer({required this.status});

  final DemoStatus status;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: AppColors.brandEbene,
      child: Center(
        child: AspectRatio(
          aspectRatio: 9 / 16,
          child: Container(
            margin: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Color(status.colorValue),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(12, 12, 12, 0),
                  child: Row(
                    children: [
                      for (var i = 0; i < status.count; i++)
                        Expanded(
                          child: Container(
                            height: 3,
                            margin: const EdgeInsets.symmetric(horizontal: 2),
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(
                                alpha: i == 0 ? 0.95 : 0.4,
                              ),
                              borderRadius: BorderRadius.circular(2),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
                ListTile(
                  leading: DesktopAvatar(name: status.name, size: 36),
                  title: Text(
                    status.name,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  subtitle: Text(
                    _when(context, status.at),
                    style: const TextStyle(color: Colors.white70),
                  ),
                ),
                Expanded(
                  child: Center(
                    child: Padding(
                      padding: const EdgeInsets.all(28),
                      child: Text(
                        status.text,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 26,
                          height: 1.3,
                          fontFamily: 'Outfit',
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ── Appels ──────────────────────────────────────────────────────────────

class _CallsList extends ConsumerWidget {
  const _CallsList();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = L.of(context);
    final calls = ref.watch(desktopDemoStoreProvider.select((s) => s.calls));
    return _Column(
      key: const Key('desktop-demo-calls'),
      title: l.navCalls,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 4),
          child: Text(
            l.deskCallsHint,
            style: TextStyle(fontSize: 12.5, color: AppColors.textMuted),
          ),
        ),
        _Header(l.deskCallsRecent),
        for (final call in calls)
          _Row(
            leading: DesktopAvatar(name: call.name, size: 44),
            title: call.name,
            titleColor: call.direction == DemoCallDirection.missed
                ? AppColors.securityCritical
                : null,
            subtitle: Row(
              children: [
                Icon(
                  switch (call.direction) {
                    DemoCallDirection.incoming => Icons.call_received,
                    DemoCallDirection.outgoing => Icons.call_made,
                    DemoCallDirection.missed => Icons.call_missed,
                  },
                  size: 14,
                  color: call.direction == DemoCallDirection.missed
                      ? AppColors.securityCritical
                      : AppColors.textMuted,
                ),
                const SizedBox(width: 4),
                Flexible(
                  child: Text(
                    '${switch (call.direction) {
                      DemoCallDirection.incoming => l.deskCallIncoming,
                      DemoCallDirection.outgoing => l.deskCallOutgoing,
                      DemoCallDirection.missed => l.deskCallMissed,
                    }} · ${_when(context, call.at)}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
            trailing: DesktopIconButton(
              icon: call.video ? Icons.videocam_outlined : Icons.call_outlined,
              tooltip: call.video ? l.deskVideoCall : l.deskVoiceCall,
              onPressed: () => showNotInDemo(context),
            ),
            onTap: () => _showDetail(
              ref,
              'call-${call.name}-${call.at}',
              (_) => _CallDetail(call: call),
            ),
          ),
      ],
    );
  }
}

class _CallDetail extends StatelessWidget {
  const _CallDetail({required this.call});

  final DemoCall call;

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    return ColoredBox(
      color: AppColors.chatBackground,
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            DesktopAvatar(name: call.name, size: 96),
            const SizedBox(height: 16),
            Text(
              call.name,
              style: TextStyle(
                fontFamily: 'Outfit',
                fontWeight: FontWeight.w600,
                fontSize: 24,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              _when(context, call.at) +
                  (call.durationSeconds > 0
                      ? ' · ${(call.durationSeconds / 60).ceil()} min'
                      : ''),
              style: TextStyle(color: AppColors.textSecondary),
            ),
            const SizedBox(height: 24),
            Wrap(
              spacing: 12,
              children: [
                FilledButton.icon(
                  onPressed: () => showNotInDemo(context),
                  icon: const Icon(Icons.call_outlined),
                  label: Text(l.deskVoiceCall),
                ),
                OutlinedButton.icon(
                  onPressed: () => showNotInDemo(context),
                  icon: const Icon(Icons.videocam_outlined),
                  label: Text(l.deskVideoCall),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// ── Communautés ─────────────────────────────────────────────────────────

class _CommunitiesList extends ConsumerWidget {
  const _CommunitiesList();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = L.of(context);
    final communities = ref.watch(desktopCommunitiesProvider);
    return _Column(
      key: const Key('desktop-demo-communities'),
      title: l.deskNavCommunities,
      children: [
        for (final community in communities)
          _Row(
            leading: DesktopAvatar(
              name: community.name,
              size: 48,
              square: true,
            ),
            title: community.name,
            subtitle: Text(l.deskCommunityGroups(community.groupCount)),
            trailing: DesktopUnreadBadge(count: community.unread),
            onTap: () => _showDetail(
              ref,
              'community-${community.id}',
              (_) => _CommunityDetail(community: community),
            ),
          ),
      ],
    );
  }
}

class _CommunityDetail extends ConsumerWidget {
  const _CommunityDetail({required this.community});

  final DesktopCommunityEntry community;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = L.of(context);
    final chats = ref.watch(desktopDemoStoreProvider.select((s) => s.chats));
    final ownGroups = chats.where((c) => c.communityId == community.id);
    const extra = ['Général', 'Entraide', 'Sorties'];
    return ColoredBox(
      key: const Key('desktop-demo-community-detail'),
      color: AppColors.chatBackground,
      child: ListView(
        padding: const EdgeInsets.all(32),
        children: [
          Center(
            child: DesktopAvatar(name: community.name, size: 84, square: true),
          ),
          const SizedBox(height: 14),
          Text(
            community.name,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: 'Outfit',
              fontWeight: FontWeight.w600,
              fontSize: 24,
              color: AppColors.textPrimary,
            ),
          ),
          if (community.description != null) ...[
            const SizedBox(height: 6),
            Text(
              community.description!,
              textAlign: TextAlign.center,
              style: TextStyle(color: AppColors.textSecondary),
            ),
          ],
          const SizedBox(height: 24),
          Container(
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: AppColors.border),
            ),
            child: Column(
              children: [
                for (final chat in ownGroups)
                  _Row(
                    leading: DesktopAvatar(
                      name: chat.name,
                      size: 40,
                      square: true,
                    ),
                    title: chat.name,
                    subtitle: Text(
                      chat.lastMessage?.displayTextOf(l) ?? '',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    onTap: () => _openDemoChat(ref, chat),
                  ),
                for (final name in extra.take(
                  (community.groupCount - ownGroups.length).clamp(0, 3),
                ))
                  _Row(
                    leading: DesktopAvatar(name: name, size: 40, group: true),
                    title: name,
                    onTap: () => showNotInDemo(context),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ── Médias ──────────────────────────────────────────────────────────────

const _demoPhotos = [
  'assets/wallpapers/scenes/ci.webp',
  'assets/wallpapers/scenes/tabaski.webp',
  'assets/wallpapers/scenes/adido.webp',
  'assets/wallpapers/scenes/gleti.webp',
  'assets/wallpapers/scenes/finannee.webp',
  'assets/wallpapers/scenes/ge.webp',
  'assets/wallpapers/scenes/togo.webp',
];

class _MediaList extends ConsumerStatefulWidget {
  const _MediaList();

  @override
  ConsumerState<_MediaList> createState() => _MediaListState();
}

class _MediaListState extends ConsumerState<_MediaList> {
  int _tab = 0;

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final docs = [
      ('Devis_Riviera.pdf', 'Yao Kouassi'),
      ('Programme_mariage.pdf', 'Awa Traoré'),
      ('Compte-rendu_réunion.docx', 'Équipe Abidjan Tech'),
    ];
    final links = [
      ('pokou.app', 'Awa Traoré'),
      ('abidjan.net', 'Famille Koffi'),
    ];
    return _Column(
      key: const Key('desktop-demo-media'),
      title: l.deskNavMedia,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(14, 0, 14, 10),
          child: SegmentedButton<int>(
            showSelectedIcon: false,
            segments: [
              ButtonSegment(value: 0, label: Text(l.deskMediaPhotos)),
              ButtonSegment(value: 1, label: Text(l.deskMediaDocs)),
              ButtonSegment(value: 2, label: Text(l.deskMediaLinks)),
            ],
            selected: {_tab},
            onSelectionChanged: (value) => setState(() => _tab = value.first),
          ),
        ),
        if (_tab == 0)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14),
            child: GridView.count(
              crossAxisCount: 3,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: 4,
              crossAxisSpacing: 4,
              children: [
                for (final asset in _demoPhotos)
                  InkWell(
                    onTap: () => _showDetail(
                      ref,
                      'photo-$asset',
                      (_) => ColoredBox(
                        color: AppColors.brandEbene,
                        child: Center(
                          child: Image.asset(asset, fit: BoxFit.contain),
                        ),
                      ),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(6),
                      child: Image.asset(
                        asset,
                        fit: BoxFit.cover,
                        errorBuilder: (_, _, _) =>
                            ColoredBox(color: AppColors.surfaceElevated),
                      ),
                    ),
                  ),
              ],
            ),
          )
        else
          for (final (name, from) in _tab == 1 ? docs : links)
            _Row(
              leading: CircleAvatar(
                backgroundColor: AppColors.terracottaTint,
                child: Icon(
                  _tab == 1 ? Icons.description_outlined : Icons.link,
                  color: AppColors.onTerracottaTint,
                ),
              ),
              title: name,
              subtitle: Text(from),
              onTap: () => showNotInDemo(context),
            ),
      ],
    );
  }
}

// ── Favoris (messages importants) ───────────────────────────────────────

class _StarredList extends ConsumerWidget {
  const _StarredList();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = L.of(context);
    final starred = ref.watch(desktopDemoStoreProvider).starred;
    return _Column(
      key: const Key('desktop-demo-starred'),
      title: l.msgStarTitle,
      children: [
        for (final (chat, message) in starred)
          _Row(
            leading: DesktopAvatar(name: chat.displayName, size: 40),
            title: chat.displayName,
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  message.text ?? l.mediaPhoto,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  _when(context, message.at),
                  style: TextStyle(fontSize: 11.5, color: AppColors.textMuted),
                ),
              ],
            ),
            trailing: Icon(Icons.star, size: 16, color: AppColors.brandOr),
            onTap: () => _openDemoChat(ref, chat),
          ),
      ],
    );
  }
}

// ── Baba ────────────────────────────────────────────────────────────────

class _BabaIntro extends ConsumerWidget {
  const _BabaIntro();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = L.of(context);
    final suggestions = [l.deskFilterUnread, l.deskMediaDocs, l.navStatus];
    return _Column(
      key: const Key('desktop-demo-baba'),
      title: l.navBaba,
      children: [
        const SizedBox(height: 12),
        const Center(child: BabaAvatar(size: 96, interactive: false)),
        Padding(
          padding: const EdgeInsets.all(20),
          child: Text(
            l.deskBabaIntro,
            textAlign: TextAlign.center,
            style: TextStyle(height: 1.4, color: AppColors.textSecondary),
          ),
        ),
        Wrap(
          alignment: WrapAlignment.center,
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final text in suggestions)
              ActionChip(
                label: Text(text),
                onPressed: () =>
                    ref.read(desktopBabaQuestionProvider.notifier).state = text,
              ),
          ],
        ),
      ],
    );
  }
}

class _DemoBabaPane extends ConsumerStatefulWidget {
  const _DemoBabaPane({required this.question});

  final String? question;

  @override
  ConsumerState<_DemoBabaPane> createState() => _DemoBabaPaneState();
}

class _DemoBabaPaneState extends ConsumerState<_DemoBabaPane> {
  final _text = TextEditingController();
  String? _asked;

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  void _ask(String question) {
    final l = L.of(context);
    ref
        .read(desktopDemoStoreProvider.notifier)
        .askBaba(question, l.deskBabaDemoAnswer(question));
  }

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final question = widget.question;
    if (question != null && question != _asked) {
      _asked = question;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _ask(question);
      });
    }
    final thread = ref.watch(
      desktopDemoStoreProvider.select((s) => s.babaThread),
    );
    return Column(
      key: const Key('desktop-demo-baba-pane'),
      children: [
        Container(
          height: 60,
          padding: const EdgeInsets.symmetric(horizontal: 14),
          decoration: BoxDecoration(
            color: AppColors.surface,
            border: Border(bottom: BorderSide(color: AppColors.border)),
          ),
          child: Row(
            children: [
              const BabaAvatar(size: 40, interactive: false),
              const SizedBox(width: 12),
              Text(
                l.navBaba,
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 15.5,
                  color: AppColors.textPrimary,
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: ColoredBox(
            color: AppColors.chatBackground,
            child: thread.isEmpty
                ? Center(
                    child: Padding(
                      padding: const EdgeInsets.all(32),
                      child: Text(
                        l.deskBabaIntro,
                        textAlign: TextAlign.center,
                        style: TextStyle(color: AppColors.textSecondary),
                      ),
                    ),
                  )
                : ListView(
                    padding: const EdgeInsets.all(20),
                    children: [
                      for (final message in thread)
                        Align(
                          alignment: message.mine
                              ? Alignment.centerRight
                              : Alignment.centerLeft,
                          child: Container(
                            constraints: const BoxConstraints(maxWidth: 520),
                            margin: const EdgeInsets.symmetric(vertical: 4),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              color: message.mine
                                  ? AppColors.chatBubbleSent
                                  : AppColors.chatAiCardBg,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              message.text ?? '',
                              style: TextStyle(
                                color: message.mine
                                    ? AppColors.textPrimary
                                    : AppColors.aiText,
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
          ),
        ),
        Container(
          color: AppColors.surface,
          padding: const EdgeInsets.fromLTRB(14, 8, 14, 10),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 11),
            decoration: BoxDecoration(
              color: AppColors.chatComposerBg,
              borderRadius: BorderRadius.circular(22),
              border: Border.all(color: AppColors.chatComposerBorder),
            ),
            child: EnterToSend(
              controller: _text,
              onSend: () {
                final text = _text.text.trim();
                if (text.isEmpty) return;
                _ask(text);
                _text.clear();
              },
              child: TextField(
                key: const Key('desktop-baba-input'),
                controller: _text,
                minLines: 1,
                maxLines: 4,
                decoration: InputDecoration(
                  hintText: l.deskBabaHint,
                  border: InputBorder.none,
                  isDense: true,
                  contentPadding: EdgeInsets.zero,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
