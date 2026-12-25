import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/settings/app_settings.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/pokou_icon.dart';
import '../../l10n/app_localizations.dart';
import '../data/desktop_sources.dart';
import '../desktop_session.dart';
import 'desktop_shell_state.dart';
import 'desktop_shortcuts_help.dart';
import 'desktop_widgets.dart';

/// Colonne 1 : la barre latérale.
///
/// Discussions, Statuts, Communautés, Appels, Médias, Baba ; « Plus »
/// (repliable) avec les Favoris ; la liste des communautés ; « Toi » en bas.
/// Réduite ([compact]), elle ne garde que les icônes, avec leur nom en
/// info-bulle.
class DesktopSidebar extends ConsumerStatefulWidget {
  const DesktopSidebar({
    super.key,
    required this.compact,
    required this.onSelect,
    required this.onOpenCommunity,
    required this.onToggleCompact,
  });

  final bool compact;
  final ValueChanged<DesktopSection> onSelect;
  final ValueChanged<DesktopCommunityEntry> onOpenCommunity;
  final VoidCallback onToggleCompact;

  @override
  ConsumerState<DesktopSidebar> createState() => _DesktopSidebarState();
}

class _DesktopSidebarState extends ConsumerState<DesktopSidebar> {
  bool _moreOpen = true;

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final section = ref.watch(desktopSectionProvider);
    final chats = ref.watch(desktopDiscussionsProvider).valueOrNull ?? const [];
    final unread = chats.fold<int>(
      0,
      (sum, chat) => sum + (chat.isMuted ? 0 : chat.unreadCount),
    );
    final missed = ref.watch(desktopMissedCallsProvider);
    final communities = ref.watch(desktopCommunitiesProvider);
    final compact = widget.compact;

    Widget entry(
      DesktopSection value,
      String label, {
      IconData? icon,
      PokouModuleIcon? pokouIcon,
      Widget? leading,
      int badge = 0,
    }) {
      return _SidebarEntry(
        key: Key('desktop-nav-${value.name}'),
        label: label,
        icon: icon,
        pokouIcon: pokouIcon,
        leading: leading,
        badge: badge,
        selected: section == value,
        compact: compact,
        onTap: () => widget.onSelect(value),
      );
    }

    return Container(
      color: AppColors.surfaceElevated.withValues(
        alpha: AppColors.isDark ? 0.55 : 0.6,
      ),
      child: Column(
        children: [
          SizedBox(
            height: 60,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: compact ? 0 : 16),
              child: Row(
                mainAxisAlignment: compact
                    ? MainAxisAlignment.center
                    : MainAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.asset(
                      'assets/brand/pokou_logo.png',
                      width: 30,
                      height: 30,
                      errorBuilder: (_, _, _) =>
                          const SizedBox.square(dimension: 30),
                    ),
                  ),
                  if (!compact) ...[
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'Pokou',
                        style: TextStyle(
                          fontFamily: 'Outfit',
                          fontWeight: FontWeight.w700,
                          fontSize: 20,
                          color: AppColors.accentPrimaryDark,
                        ),
                      ),
                    ),
                    DesktopIconButton(
                      icon: Icons.keyboard_double_arrow_left_rounded,
                      tooltip: l.deskCollapseSidebar,
                      onPressed: widget.onToggleCompact,
                    ),
                  ],
                ],
              ),
            ),
          ),
          Expanded(
            child: ListView(
              padding: EdgeInsets.symmetric(
                horizontal: compact ? 8 : 10,
                vertical: 4,
              ),
              children: [
                entry(
                  DesktopSection.chats,
                  l.navChats,
                  pokouIcon: PokouModuleIcon.discussions,
                  badge: unread,
                ),
                entry(
                  DesktopSection.statuses,
                  l.navStatus,
                  pokouIcon: PokouModuleIcon.statuts,
                ),
                entry(
                  DesktopSection.communities,
                  l.deskNavCommunities,
                  icon: Icons.groups_outlined,
                ),
                entry(
                  DesktopSection.calls,
                  l.navCalls,
                  pokouIcon: PokouModuleIcon.appels,
                  badge: missed,
                ),
                entry(
                  DesktopSection.media,
                  l.deskNavMedia,
                  icon: Icons.photo_library_outlined,
                ),
                entry(
                  DesktopSection.baba,
                  l.navBaba,
                  pokouIcon: PokouModuleIcon.baba,
                ),
                const SizedBox(height: 8),
                if (compact)
                  entry(
                    DesktopSection.starred,
                    l.deskNavStarred,
                    icon: Icons.star_outline_rounded,
                  )
                else ...[
                  _SectionHeader(
                    label: l.navMore,
                    open: _moreOpen,
                    onTap: () => setState(() => _moreOpen = !_moreOpen),
                  ),
                  if (_moreOpen)
                    entry(
                      DesktopSection.starred,
                      l.deskNavStarred,
                      icon: Icons.star_outline_rounded,
                    ),
                ],
                if (communities.isNotEmpty) ...[
                  const SizedBox(height: 8),
                  if (!compact)
                    Padding(
                      padding: const EdgeInsets.fromLTRB(12, 8, 12, 6),
                      child: Text(
                        l.deskYourCommunities.toUpperCase(),
                        style: TextStyle(
                          fontSize: 11,
                          letterSpacing: 0.6,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textMuted,
                        ),
                      ),
                    )
                  else
                    Divider(color: AppColors.border, height: 16),
                  for (final community in communities)
                    _SidebarEntry(
                      key: Key('desktop-community-${community.id}'),
                      label: community.name,
                      leading: DesktopAvatar(
                        name: community.name,
                        avatar: community.avatar,
                        size: 26,
                        square: true,
                      ),
                      badge: community.unread,
                      selected: false,
                      compact: compact,
                      onTap: () => widget.onOpenCommunity(community),
                    ),
                ],
              ],
            ),
          ),
          if (compact)
            Padding(
              padding: const EdgeInsets.only(bottom: 4),
              child: DesktopIconButton(
                icon: Icons.keyboard_double_arrow_right_rounded,
                tooltip: l.deskExpandSidebar,
                onPressed: widget.onToggleCompact,
              ),
            ),
          Divider(height: 1, color: AppColors.border),
          _YouRow(compact: compact),
        ],
      ),
    );
  }
}

class _SidebarEntry extends StatelessWidget {
  const _SidebarEntry({
    super.key,
    required this.label,
    required this.selected,
    required this.compact,
    required this.onTap,
    this.icon,
    this.pokouIcon,
    this.leading,
    this.badge = 0,
  });

  final String label;
  final IconData? icon;
  final PokouModuleIcon? pokouIcon;
  final Widget? leading;
  final int badge;
  final bool selected;
  final bool compact;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = selected
        ? AppColors.accentPrimaryDark
        : AppColors.textPrimary;
    final Widget glyph =
        leading ??
        (pokouIcon != null
            ? PokouIcon(pokouIcon!, filled: selected, size: 22, color: color)
            : Icon(icon, size: 22, color: color));

    final tile = DesktopHover(
      cursor: SystemMouseCursors.click,
      builder: (context, hovered) => Material(
        color: selected
            ? AppColors.terracottaTint
            : hovered
            ? AppColors.surface.withValues(alpha: 0.7)
            : Colors.transparent,
        borderRadius: BorderRadius.circular(10),
        child: InkWell(
          borderRadius: BorderRadius.circular(10),
          onTap: onTap,
          child: SizedBox(
            height: 42,
            child: compact
                ? Stack(
                    alignment: Alignment.center,
                    children: [
                      glyph,
                      if (badge > 0)
                        Positioned(
                          top: 3,
                          right: 4,
                          child: DesktopUnreadBadge(count: badge),
                        ),
                    ],
                  )
                : Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: Row(
                      children: [
                        SizedBox(width: 26, child: Center(child: glyph)),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            label,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: selected
                                  ? FontWeight.w600
                                  : FontWeight.w500,
                              color: color,
                            ),
                          ),
                        ),
                        DesktopUnreadBadge(count: badge),
                      ],
                    ),
                  ),
          ),
        ),
      ),
    );
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 1.5),
      child: compact
          ? Tooltip(
              message: label,
              waitDuration: const Duration(milliseconds: 300),
              child: tile,
            )
          : tile,
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({
    required this.label,
    required this.open,
    required this.onTap,
  });

  final String label;
  final bool open;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      key: const Key('desktop-nav-more'),
      borderRadius: BorderRadius.circular(8),
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12, 8, 8, 6),
        child: Row(
          children: [
            Expanded(
              child: Text(
                label.toUpperCase(),
                style: TextStyle(
                  fontSize: 11,
                  letterSpacing: 0.6,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textMuted,
                ),
              ),
            ),
            AnimatedRotation(
              turns: open ? 0 : -0.25,
              duration: const Duration(milliseconds: 160),
              child: Icon(
                Icons.expand_more_rounded,
                size: 18,
                color: AppColors.textMuted,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

enum _YouAction { system, light, dark, shortcuts, logout }

/// « Toi », en bas : la photo, le nom, et le menu « … » (thème, raccourcis,
/// déconnexion).
class _YouRow extends ConsumerWidget {
  const _YouRow({required this.compact});

  final bool compact;

  Future<void> _menu(BuildContext context, WidgetRef ref, Offset at) async {
    final l = L.of(context);
    final current = ref.read(appSettingsProvider).themeMode;
    String mark(ThemeMode mode, String label) =>
        current == mode ? '$label  ✓' : label;
    final choice = await showDesktopMenu<_YouAction>(
      context,
      globalPosition: at,
      entries: [
        DesktopMenuEntry(
          _YouAction.system,
          mark(ThemeMode.system, '${l.deskMenuTheme} · ${l.deskThemeSystem}'),
          Icons.brightness_auto_outlined,
        ),
        DesktopMenuEntry(
          _YouAction.light,
          mark(ThemeMode.light, '${l.deskMenuTheme} · ${l.deskThemeLight}'),
          Icons.light_mode_outlined,
        ),
        DesktopMenuEntry(
          _YouAction.dark,
          mark(ThemeMode.dark, '${l.deskMenuTheme} · ${l.deskThemeDark}'),
          Icons.dark_mode_outlined,
        ),
        DesktopMenuEntry(
          _YouAction.shortcuts,
          l.deskMenuShortcuts,
          Icons.keyboard_outlined,
        ),
        DesktopMenuEntry(
          _YouAction.logout,
          l.deskMenuLogout,
          Icons.logout,
          destructive: true,
        ),
      ],
    );
    if (!context.mounted) return;
    final settings = ref.read(appSettingsProvider.notifier);
    switch (choice) {
      case _YouAction.system:
        await settings.setThemeMode(ThemeMode.system);
      case _YouAction.light:
        await settings.setThemeMode(ThemeMode.light);
      case _YouAction.dark:
        await settings.setThemeMode(ThemeMode.dark);
      case _YouAction.shortcuts:
        await showDesktopShortcutsHelp(context);
      case _YouAction.logout:
        await ref.read(desktopSessionProvider.notifier).logout();
      case null:
        break;
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = L.of(context);
    final profile = ref.watch(desktopProfileProvider);
    final demo = ref.watch(desktopDemoModeProvider);
    final avatar = DesktopAvatar(
      name: profile.name.isEmpty ? l.navYou : profile.name,
      avatar: profile.avatar,
      size: 32,
    );
    return Builder(
      builder: (context) => InkWell(
        key: const Key('desktop-you'),
        onTap: () => _menu(context, ref, desktopMenuAnchor(context)),
        child: SizedBox(
          height: 60,
          child: compact
              ? Tooltip(
                  message: l.navYou,
                  child: Center(child: avatar),
                )
              : Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                  child: Row(
                    children: [
                      avatar,
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              l.navYou,
                              style: TextStyle(
                                fontWeight: FontWeight.w600,
                                color: AppColors.textPrimary,
                              ),
                            ),
                            if (profile.name.isNotEmpty)
                              Text(
                                profile.name,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: AppColors.textSecondary,
                                ),
                              ),
                          ],
                        ),
                      ),
                      if (demo) const DesktopDemoBadge(),
                      Icon(
                        Icons.more_horiz,
                        size: 20,
                        color: AppColors.textSecondary,
                        semanticLabel: l.deskYouMenu,
                      ),
                    ],
                  ),
                ),
        ),
      ),
    );
  }
}

/// Le badge « DÉMO », impossible à manquer.
class DesktopDemoBadge extends StatelessWidget {
  const DesktopDemoBadge({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(right: 6),
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: AppColors.brandOr,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        L.of(context).deskDemoBadge,
        style: const TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.w800,
          letterSpacing: 0.6,
          color: AppColors.brandEbene,
        ),
      ),
    );
  }
}
