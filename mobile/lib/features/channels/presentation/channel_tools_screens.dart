import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../core/api/api_exceptions.dart';
import '../../../core/providers.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_radius.dart';
import '../../../core/widgets/pokou_sheet.dart';
import '../../../l10n/app_localizations.dart';
import '../../contacts/data/contact_model.dart';
import '../../contacts/presentation/contacts_controller.dart';
import '../data/channel_model.dart';
import '../data/channel_tools_model.dart';
import 'channel_controller.dart';

/// Un fournisseur d'IA est-il branché côté serveur ? Lu une fois par
/// session : sans fournisseur, le bouton « Traduire » n'apparaît pas.
final channelTranslationAvailableProvider = FutureProvider<bool>((ref) async {
  try {
    return await ref.read(channelRepositoryProvider).translationAvailable();
  } catch (_) {
    return false;
  }
});

/// Les chaînes qui m'invitent à les administrer.
final channelAdminInvitationsProvider =
    FutureProvider.autoDispose<List<ChannelAdminInvitation>>((ref) async {
      // Une invitation qui arrive pendant qu'on regarde la liste apparaît.
      final events = ref.read(wsClientProvider).events.listen((event) {
        if (event['type'] == 'channel:admin_invitation') ref.invalidateSelf();
      });
      ref.onDispose(events.cancel);
      try {
        return await ref.read(channelRepositoryProvider).adminInvitations();
      } catch (_) {
        return const [];
      }
    });

String _errorText(BuildContext context, Object error) =>
    error is ApiException ? error.message : L.of(context).channelActionFailed;

// ─── Statistiques ───────────────────────────────────────────────────────────

/// Tableau de bord d'une chaîne, pour son créateur et ses admins : abonnés
/// et leur évolution, vues, réactions, publications les plus vues.
class ChannelStatsScreen extends ConsumerStatefulWidget {
  const ChannelStatsScreen({super.key, required this.channel});

  final PokouChannel channel;

  @override
  ConsumerState<ChannelStatsScreen> createState() => _ChannelStatsScreenState();
}

class _ChannelStatsScreenState extends ConsumerState<ChannelStatsScreen> {
  late Future<ChannelStats> _stats = _load();

  Future<ChannelStats> _load() =>
      ref.read(channelRepositoryProvider).stats(widget.channel.id);

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        surfaceTintColor: Colors.transparent,
        title: Text(l.channelStatsTitle),
      ),
      body: FutureBuilder<ChannelStats>(
        future: _stats,
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Center(child: Text(l.channelStatsLoadFailed));
          }
          final stats = snapshot.data;
          if (stats == null) {
            return const Center(child: CircularProgressIndicator());
          }
          return RefreshIndicator(
            onRefresh: () async {
              final next = _load();
              setState(() => _stats = next);
              await next;
            },
            child: _StatsBody(stats: stats),
          );
        },
      ),
    );
  }
}

class _StatsBody extends StatelessWidget {
  const _StatsBody({required this.stats});

  final ChannelStats stats;

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final numbers = NumberFormat.decimalPattern(l.localeName);
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
      children: [
        Row(
          children: [
            Expanded(
              child: _StatTile(
                label: l.channelStatsFollowers,
                value: numbers.format(stats.followerCount),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: _StatTile(
                label: l.channelStatsPosts,
                value: numbers.format(stats.postCount),
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            Expanded(
              child: _ChangeTile(
                label: l.channelStats7d,
                change: stats.followers7d,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: _ChangeTile(
                label: l.channelStats30d,
                change: stats.followers30d,
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            Expanded(
              child: _StatTile(
                label: l.channelStatsViews,
                value: numbers.format(stats.totalViews),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: _StatTile(
                label: l.channelStatsAverageViews,
                value: NumberFormat(
                  '0.#',
                  l.localeName,
                ).format(stats.averageViews),
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        _StatTile(
          label: l.channelStatsReactions,
          value: numbers.format(stats.totalReactions),
          footer: stats.reactionsByEmoji.isEmpty
              ? null
              : Wrap(
                  spacing: 10,
                  children: [
                    for (final reaction in stats.reactionsByEmoji)
                      Text(
                        '${reaction.emoji} ${reaction.count}',
                        style: TextStyle(color: AppColors.textSecondary),
                      ),
                  ],
                ),
        ),
        const SizedBox(height: 20),
        _SectionTitle(l.channelStatsTopPosts),
        if (stats.topPosts.isEmpty)
          Text(
            l.channelStatsNoPosts,
            style: TextStyle(color: AppColors.textSecondary),
          ),
        for (final post in stats.topPosts) _PostRow(post: post),
        if (stats.recentPosts.isNotEmpty) ...[
          const SizedBox(height: 20),
          _SectionTitle(l.channelStatsRecentPosts),
          _ViewsBars(posts: stats.recentPosts),
        ],
      ],
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.text);

  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 8),
    child: Text(
      text,
      style: TextStyle(
        fontFamily: 'Outfit',
        fontSize: 16,
        fontWeight: FontWeight.w700,
        color: AppColors.textPrimary,
      ),
    ),
  );
}

class _StatTile extends StatelessWidget {
  const _StatTile({required this.label, required this.value, this.footer});

  final String label;
  final String value;
  final Widget? footer;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(14),
    decoration: BoxDecoration(
      color: AppColors.surface,
      borderRadius: AppRadius.card,
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(fontSize: 12.5, color: AppColors.textSecondary),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: TextStyle(
            fontFamily: 'Outfit',
            fontSize: 22,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
        ),
        if (footer != null) ...[const SizedBox(height: 6), footer!],
      ],
    ),
  );
}

class _ChangeTile extends StatelessWidget {
  const _ChangeTile({required this.label, required this.change});

  final String label;
  final ChannelFollowerChange change;

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final net = change.net;
    final color = net > 0
        ? AppColors.accentPrimary
        : net < 0
        ? AppColors.semanticError
        : AppColors.textPrimary;
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: AppRadius.card,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(fontSize: 12.5, color: AppColors.textSecondary),
          ),
          const SizedBox(height: 4),
          Text(
            net > 0 ? '+$net' : '$net',
            style: TextStyle(
              fontFamily: 'Outfit',
              fontSize: 22,
              fontWeight: FontWeight.w700,
              color: color,
            ),
          ),
          Text(
            l.channelStatsChange(change.gained, change.lost),
            style: TextStyle(fontSize: 11.5, color: AppColors.textMuted),
          ),
        ],
      ),
    );
  }
}

class _PostRow extends StatelessWidget {
  const _PostRow({required this.post});

  final ChannelPostStats post;

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: AppRadius.card,
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  post.excerpt ?? l.channelStatsAttachment,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(color: AppColors.textPrimary),
                ),
                const SizedBox(height: 2),
                Text(
                  DateFormat.yMMMd(
                    l.localeName,
                  ).format(post.createdAt.toLocal()),
                  style: TextStyle(fontSize: 11.5, color: AppColors.textMuted),
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          Icon(
            Icons.visibility_outlined,
            size: 15,
            color: AppColors.textSecondary,
          ),
          const SizedBox(width: 3),
          Text('${post.viewCount}'),
          const SizedBox(width: 10),
          Icon(Icons.favorite_border, size: 15, color: AppColors.textSecondary),
          const SizedBox(width: 3),
          Text('${post.reactionCount}'),
        ],
      ),
    );
  }
}

/// Vues des dernières publications, en barres horizontales : de quoi voir
/// d'un coup d'œil ce qui a marché, sans bibliothèque de graphiques.
class _ViewsBars extends StatelessWidget {
  const _ViewsBars({required this.posts});

  final List<ChannelPostStats> posts;

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final max = posts.fold<int>(
      1,
      (top, post) => post.viewCount > top ? post.viewCount : top,
    );
    return Column(
      children: [
        for (final post in posts)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Row(
              children: [
                SizedBox(
                  width: 110,
                  child: Text(
                    post.excerpt ?? l.channelStatsAttachment,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 12,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: LinearProgressIndicator(
                      value: post.viewCount / max,
                      minHeight: 10,
                      backgroundColor: AppColors.border,
                      color: AppColors.accentPrimary,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                SizedBox(
                  width: 36,
                  child: Text(
                    '${post.viewCount}',
                    textAlign: TextAlign.end,
                    style: const TextStyle(fontSize: 12),
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}

// ─── Abonnés et admins ──────────────────────────────────────────────────────

/// Les abonnés d'une chaîne, admins d'abord. Le créateur y nomme et retire
/// les admins, invite un contact comme admin, et cède la chaîne. Un admin
/// la consulte seulement : la route de rôle est réservée au créateur.
class ChannelFollowersScreen extends ConsumerStatefulWidget {
  const ChannelFollowersScreen({super.key, required this.channel});

  final PokouChannel channel;

  @override
  ConsumerState<ChannelFollowersScreen> createState() =>
      _ChannelFollowersScreenState();
}

class _ChannelFollowersScreenState
    extends ConsumerState<ChannelFollowersScreen> {
  List<ChannelFollower>? _followers;
  String _query = '';
  bool _busy = false;
  bool _failed = false;

  bool get _isOwner => widget.channel.isOwner;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final followers = await ref
          .read(channelRepositoryProvider)
          .followers(widget.channel.id);
      if (mounted) {
        setState(() {
          _followers = followers;
          _failed = false;
        });
      }
    } catch (_) {
      if (mounted) setState(() => _failed = true);
    }
  }

  Future<void> _run(Future<void> Function() action, {String? done}) async {
    if (_busy) return;
    setState(() => _busy = true);
    try {
      await action();
      if (done != null && mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(done)));
      }
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(_errorText(context, error))));
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _setAdmin(ChannelFollower follower, bool admin) =>
      _run(() async {
        await ref
            .read(channelRepositoryProvider)
            .setAdmin(
              channelId: widget.channel.id,
              userId: follower.userId,
              admin: admin,
            );
        await _load();
      });

  Future<void> _inviteContact() async {
    final l = L.of(context);
    final contact = await showPokouSheet<PokouContact>(
      context: context,
      backgroundColor: AppColors.surface,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(borderRadius: AppRadius.bottomSheet),
      builder: (_) => const _ContactPicker(),
    );
    if (contact == null || contact.contactUserId == null) return;
    await _run(
      () => ref
          .read(channelRepositoryProvider)
          .inviteAdmin(
            channelId: widget.channel.id,
            userId: contact.contactUserId!,
          ),
      done: l.channelInviteAdminSent,
    );
  }

  Future<void> _transfer() async {
    final l = L.of(context);
    final admins = (_followers ?? const <ChannelFollower>[])
        .where((follower) => follower.isAdmin)
        .toList();
    if (admins.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l.channelTransferNoAdmin)));
      return;
    }
    final target = await showPokouSheet<ChannelFollower>(
      context: context,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(borderRadius: AppRadius.bottomSheet),
      builder: (sheetContext) => SafeArea(
        child: ListView(
          shrinkWrap: true,
          padding: const EdgeInsets.symmetric(vertical: 12),
          children: [
            ListTile(
              title: Text(
                l.channelTransfer,
                style: const TextStyle(fontWeight: FontWeight.w700),
              ),
              subtitle: Text(l.channelTransferHint),
            ),
            for (final admin in admins)
              ListTile(
                leading: const Icon(Icons.shield_outlined),
                title: Text(admin.name),
                onTap: () => Navigator.pop(sheetContext, admin),
              ),
          ],
        ),
      ),
    );
    if (target == null || !mounted) return;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l.channelTransferTitle(target.name)),
        content: Text(l.channelTransferBody(target.name)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: Text(
              MaterialLocalizations.of(dialogContext).cancelButtonLabel,
            ),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.semanticError,
            ),
            child: Text(l.channelTransferConfirm),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;
    await _run(() async {
      final updated = await ref
          .read(channelRepositoryProvider)
          .transferOwnership(
            channelId: widget.channel.id,
            userId: target.userId,
          );
      ref.invalidate(myChannelsProvider);
      if (mounted) Navigator.of(context).pop(updated);
    }, done: l.channelTransferDone);
  }

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final needle = _query.trim().toLowerCase();
    final followers = (_followers ?? const <ChannelFollower>[])
        .where((f) => needle.isEmpty || f.name.toLowerCase().contains(needle))
        .toList();
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        surfaceTintColor: Colors.transparent,
        title: Text(l.channelFollowersTitle),
        actions: [
          if (_isOwner)
            IconButton(
              onPressed: _busy ? null : _inviteContact,
              icon: const Icon(Icons.person_add_alt_1_outlined),
              tooltip: l.channelInviteAdmin,
            ),
          if (_isOwner)
            IconButton(
              onPressed: _busy || _followers == null ? null : _transfer,
              icon: const Icon(Icons.swap_horiz),
              tooltip: l.channelTransfer,
            ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
            child: TextField(
              onChanged: (value) => setState(() => _query = value),
              decoration: InputDecoration(
                hintText: l.channelFollowersSearch,
                prefixIcon: const Icon(Icons.search),
              ),
            ),
          ),
          if (_busy) const LinearProgressIndicator(minHeight: 2),
          Expanded(
            child: _failed
                ? Center(child: Text(l.channelActionFailed))
                : _followers == null
                ? const Center(child: CircularProgressIndicator())
                : followers.isEmpty
                ? Center(
                    child: Text(
                      l.channelFollowersEmpty,
                      style: TextStyle(color: AppColors.textSecondary),
                    ),
                  )
                : RefreshIndicator(
                    onRefresh: _load,
                    child: ListView.builder(
                      itemCount: followers.length,
                      itemBuilder: (context, index) {
                        final follower = followers[index];
                        return ListTile(
                          leading: CircleAvatar(
                            backgroundColor: AppColors.surface,
                            child: Text(
                              follower.name.isEmpty
                                  ? '?'
                                  : follower.name.characters.first
                                        .toUpperCase(),
                            ),
                          ),
                          title: Text(follower.name),
                          subtitle: follower.isAdmin
                              ? Text(l.channelRoleAdmin)
                              : null,
                          trailing: !_isOwner
                              ? null
                              : PopupMenuButton<bool>(
                                  enabled: !_busy,
                                  onSelected: (admin) =>
                                      _setAdmin(follower, admin),
                                  itemBuilder: (_) => [
                                    PopupMenuItem(
                                      value: !follower.isAdmin,
                                      child: Text(
                                        follower.isAdmin
                                            ? l.channelRemoveAdmin
                                            : l.channelMakeAdmin,
                                      ),
                                    ),
                                  ],
                                ),
                        );
                      },
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}

/// Choisir un contact inscrit sur Pokou, à inviter comme admin.
class _ContactPicker extends ConsumerStatefulWidget {
  const _ContactPicker();

  @override
  ConsumerState<_ContactPicker> createState() => _ContactPickerState();
}

class _ContactPickerState extends ConsumerState<_ContactPicker> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final contacts = ref.watch(contactsProvider);
    final needle = _query.trim().toLowerCase();
    return SafeArea(
      child: SizedBox(
        height: MediaQuery.of(context).size.height * 0.7,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
              child: Text(
                l.channelInviteAdmin,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: TextField(
                onChanged: (value) => setState(() => _query = value),
                decoration: const InputDecoration(
                  prefixIcon: Icon(Icons.search),
                ),
              ),
            ),
            Expanded(
              child: contacts.when(
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (_, _) => Center(child: Text(l.channelActionFailed)),
                data: (items) {
                  final registered = items
                      .where(
                        (contact) =>
                            contact.contactUserId != null &&
                            (needle.isEmpty ||
                                contact.displayName.toLowerCase().contains(
                                  needle,
                                )),
                      )
                      .toList();
                  return ListView.builder(
                    itemCount: registered.length,
                    itemBuilder: (context, index) {
                      final contact = registered[index];
                      return ListTile(
                        leading: const Icon(Icons.person_outline),
                        title: Text(contact.displayName),
                        onTap: () => Navigator.pop(context, contact),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─── Invitations reçues ─────────────────────────────────────────────────────

/// Les invitations à administrer une chaîne, en tête de la section des
/// chaînes. Invisible quand il n'y en a pas.
class ChannelAdminInvitationsCard extends ConsumerWidget {
  const ChannelAdminInvitationsCard({super.key});

  Future<void> _answer(
    BuildContext context,
    WidgetRef ref,
    ChannelAdminInvitation invitation,
    bool accept,
  ) async {
    final repository = ref.read(channelRepositoryProvider);
    try {
      if (accept) {
        await repository.acceptAdminInvitation(invitation.id);
        ref.invalidate(myChannelsProvider);
      } else {
        await repository.declineAdminInvitation(invitation.id);
      }
    } catch (error) {
      if (context.mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(_errorText(context, error))));
      }
    }
    ref.invalidate(channelAdminInvitationsProvider);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final invitations =
        ref.watch(channelAdminInvitationsProvider).value ?? const [];
    if (invitations.isEmpty) return const SizedBox.shrink();
    final l = L.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final invitation in invitations)
          Container(
            margin: const EdgeInsets.only(bottom: 10),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: AppRadius.card,
              border: Border.all(color: AppColors.accentPrimary),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l.channelAdminInvitationsTitle,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: AppColors.accentPrimary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(l.channelAdminInvitationBody(invitation.channel.name)),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TextButton(
                      onPressed: () => _answer(context, ref, invitation, false),
                      child: Text(l.channelAdminDecline),
                    ),
                    FilledButton(
                      onPressed: () => _answer(context, ref, invitation, true),
                      style: FilledButton.styleFrom(
                        backgroundColor: AppColors.accentPrimary,
                      ),
                      child: Text(l.channelAdminAccept),
                    ),
                  ],
                ),
              ],
            ),
          ),
      ],
    );
  }
}
