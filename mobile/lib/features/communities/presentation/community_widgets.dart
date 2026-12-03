import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/media/media_repository.dart';
import '../../../core/providers.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_radius.dart';
import '../../../core/widgets/contact_avatar.dart' show monogramOf;
import '../../../l10n/app_localizations.dart';

/// Les briques des écrans « Communautés » (maquette COM-1 à COM-25).
///
/// Réunies ici plutôt que recopiées écran par écran : vingt-cinq écrans qui
/// dessinent chacun leur carte finissent avec vingt-cinq arrondis.

/// Le fond pastel d'un monogramme, choisi par le nom : le même nom garde la
/// même teinte d'un écran à l'autre (PF vert, RK sable…).
(Color, Color) monogramColors(String name) {
  final palette = <(Color, Color)>[
    (
      AppColors.feedbackSuccess.withValues(alpha: 0.12),
      AppColors.feedbackSuccess,
    ),
    (AppColors.brandOr.withValues(alpha: 0.18), AppColors.feedbackWarning),
    (AppColors.feedbackInfo.withValues(alpha: 0.12), AppColors.feedbackInfo),
    (AppColors.terracottaTint, AppColors.accentPrimaryDark),
    (AppColors.surfaceElevated, AppColors.textPrimary),
  ];
  final hash = name.codeUnits.fold<int>(0, (a, b) => (a * 31 + b) & 0xFFFF);
  return palette[hash % palette.length];
}

/// Avatar d'un groupe (rond) ou d'une communauté (carré arrondi) : « carré,
/// pour la distinguer d'un groupe » (COM-5). Photo si elle existe, sinon le
/// monogramme sur fond pastel.
class CommunityAvatar extends ConsumerStatefulWidget {
  const CommunityAvatar({
    super.key,
    required this.name,
    this.avatar,
    this.size = 48,
    this.square = true,
    this.icon,
  });

  final String name;
  final MediaMeta? avatar;
  final double size;
  final bool square;

  /// À la place du monogramme — le porte-voix d'Annonces.
  final IconData? icon;

  @override
  ConsumerState<CommunityAvatar> createState() => _CommunityAvatarState();
}

class _CommunityAvatarState extends ConsumerState<CommunityAvatar> {
  File? _file;
  bool _started = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_started) {
      _started = true;
      _load();
    }
  }

  @override
  void didUpdateWidget(CommunityAvatar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.avatar?.id != widget.avatar?.id) {
      _file = null;
      _load();
    }
  }

  Future<void> _load() async {
    final media = widget.avatar;
    if (media == null) return;
    try {
      final file = await ref
          .read(mediaRepositoryProvider)
          .resolveLocalFile(
            media.id,
            extension: mediaExtension(media),
            largeur: MediaRepository.vignettePour(
              widget.size,
              MediaQuery.devicePixelRatioOf(context),
            ),
          );
      if (mounted) setState(() => _file = file);
    } catch (_) {
      // Reste sur le monogramme.
    }
  }

  @override
  Widget build(BuildContext context) {
    final radius = widget.square
        ? BorderRadius.circular(widget.size * 0.28)
        : BorderRadius.circular(widget.size);
    final file = _file;
    final (background, foreground) = widget.icon != null
        ? (AppColors.terracottaTint, AppColors.accentPrimaryDark)
        : monogramColors(widget.name);
    return ClipRRect(
      borderRadius: radius,
      child: SizedBox(
        width: widget.size,
        height: widget.size,
        child: file != null && widget.icon == null
            ? Image.file(
                file,
                fit: BoxFit.cover,
                cacheWidth:
                    (widget.size * MediaQuery.devicePixelRatioOf(context))
                        .round(),
                errorBuilder: (_, _, _) => _fallback(background, foreground),
              )
            : _fallback(background, foreground),
      ),
    );
  }

  Widget _fallback(Color background, Color foreground) => ColoredBox(
    color: background,
    child: Center(
      child: widget.icon != null
          ? Icon(widget.icon, size: widget.size * 0.44, color: foreground)
          : Text(
              monogramOf(widget.name),
              style: TextStyle(
                color: foreground,
                fontWeight: FontWeight.w700,
                fontSize: widget.size * 0.34,
              ),
            ),
    ),
  );
}

/// En-tête blanc des écrans de communauté : retour, avatar facultatif,
/// titre, sous-titre, actions.
class CommunityAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CommunityAppBar({
    super.key,
    required this.title,
    this.subtitle,
    this.leading,
    this.actions = const [],
    this.subtitleIcon,
    this.showBack = true,
  });

  final String title;
  final String? subtitle;
  final Widget? leading;
  final List<Widget> actions;
  final IconData? subtitleIcon;
  final bool showBack;

  @override
  Size get preferredSize => const Size.fromHeight(64);

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surface,
      child: SafeArea(
        bottom: false,
        child: DecoratedBox(
          decoration: BoxDecoration(
            border: Border(bottom: BorderSide(color: AppColors.border)),
          ),
          child: SizedBox(
            height: 64,
            child: Row(
              children: [
                if (showBack)
                  IconButton(
                    icon: const Icon(Icons.chevron_left, size: 30),
                    color: AppColors.textPrimary,
                    tooltip: L.of(context).a11yBack,
                    onPressed: () => Navigator.of(context).maybePop(),
                  )
                else
                  const SizedBox(width: 16),
                if (leading != null) ...[leading!, const SizedBox(width: 10)],
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 19,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textPrimary,
                          height: 1.15,
                        ),
                      ),
                      if (subtitle != null)
                        Row(
                          children: [
                            if (subtitleIcon != null) ...[
                              Icon(
                                subtitleIcon,
                                size: 13,
                                color: AppColors.textSecondary,
                              ),
                              const SizedBox(width: 4),
                            ],
                            Flexible(
                              child: Text(
                                subtitle!,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontSize: 13,
                                  color: AppColors.textSecondary,
                                ),
                              ),
                            ),
                          ],
                        ),
                    ],
                  ),
                ),
                ...actions,
                const SizedBox(width: 6),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Titre de section en petites capitales : « TES GROUPES · 3 ».
class CommunitySectionLabel extends StatelessWidget {
  const CommunitySectionLabel(this.text, {super.key, this.count});

  final String text;
  final int? count;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(4, 18, 4, 10),
      child: Text(
        (count == null ? text : '$text · $count').toUpperCase(),
        style: TextStyle(
          fontSize: 12.5,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.6,
          color: AppColors.textSecondary,
        ),
      ),
    );
  }
}

/// Une carte blanche, ses lignes séparées par un filet.
class CommunityCard extends StatelessWidget {
  const CommunityCard({super.key, required this.children, this.padding});

  final List<Widget> children;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    return Container(
      clipBehavior: Clip.antiAlias,
      padding: padding,
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: AppRadius.card,
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (var i = 0; i < children.length; i++) ...[
            if (i > 0 && padding == null)
              Divider(height: 1, thickness: 1, color: AppColors.border),
            children[i],
          ],
        ],
      ),
    );
  }
}

enum CalloutTone { beige, green, white }

/// Encadré d'explication : beige (règle), vert (vie privée), blanc (info).
class CommunityCallout extends StatelessWidget {
  const CommunityCallout({
    super.key,
    required this.text,
    this.tone = CalloutTone.beige,
    this.icon,
  });

  final String text;
  final CalloutTone tone;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final (bg, fg, border) = switch (tone) {
      CalloutTone.beige => (
        AppColors.surfaceElevated,
        AppColors.textPrimary,
        Colors.transparent,
      ),
      CalloutTone.green => (
        AppColors.feedbackSuccess.withValues(alpha: 0.1),
        AppColors.feedbackSuccess,
        Colors.transparent,
      ),
      CalloutTone.white => (
        AppColors.surface,
        AppColors.textPrimary,
        AppColors.border,
      ),
    };
    final iconColor = tone == CalloutTone.white
        ? AppColors.accentPrimaryDark
        : fg;
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: border),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            icon ??
                (tone == CalloutTone.green
                    ? Icons.verified_user_outlined
                    : Icons.info_outline),
            size: 18,
            color: iconColor,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: TextStyle(fontSize: 13.5, height: 1.4, color: fg),
            ),
          ),
        ],
      ),
    );
  }
}

/// Une ligne de carte : icône ou avatar, titre, sous-titre, et à droite une
/// valeur, un chevron ou un bouton.
class CommunityTile extends StatelessWidget {
  const CommunityTile({
    super.key,
    required this.title,
    this.subtitle,
    this.leading,
    this.trailing,
    this.value,
    this.onTap,
    this.chevron = false,
    this.danger = false,
    this.dense = false,
  });

  final String title;
  final String? subtitle;
  final Widget? leading;
  final Widget? trailing;
  final String? value;
  final VoidCallback? onTap;
  final bool chevron;
  final bool danger;
  final bool dense;

  @override
  Widget build(BuildContext context) {
    final titleColor = danger
        ? AppColors.feedbackDanger
        : AppColors.textPrimary;
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: 14,
            vertical: dense ? 12 : 14,
          ),
          child: Row(
            children: [
              if (leading != null) ...[leading!, const SizedBox(width: 12)],
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: titleColor,
                      ),
                    ),
                    if (subtitle != null) ...[
                      const SizedBox(height: 2),
                      Text(
                        subtitle!,
                        style: TextStyle(
                          fontSize: 13.5,
                          height: 1.3,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              if (value != null) ...[
                const SizedBox(width: 8),
                Text(
                  value!,
                  style: TextStyle(
                    fontSize: 14.5,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
              if (trailing != null) ...[const SizedBox(width: 8), trailing!],
              if (chevron) ...[
                const SizedBox(width: 6),
                Icon(Icons.chevron_right, color: AppColors.textSecondary),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

/// Icône de ligne dans une carte de réglages.
Widget communityLineIcon(IconData icon, {bool danger = false}) => Icon(
  icon,
  size: 22,
  color: danger ? AppColors.feedbackDanger : AppColors.textSecondary,
);

/// Le petit bouton à bord terre cuite : « Rejoindre », « Demander ».
class CommunityPillButton extends StatelessWidget {
  const CommunityPillButton({
    super.key,
    required this.label,
    required this.onPressed,
  });

  final String label;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: onPressed,
      style: OutlinedButton.styleFrom(
        foregroundColor: AppColors.accentPrimaryDark,
        side: const BorderSide(color: AppColors.accentPrimary),
        shape: const StadiumBorder(),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        minimumSize: const Size(0, 38),
        textStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
      ),
      child: Text(label),
    );
  }
}

/// Le pied d'écran : un bouton principal (et un lien en dessous).
class CommunityFooter extends StatelessWidget {
  const CommunityFooter({
    super.key,
    required this.label,
    required this.onPressed,
    this.secondaryLabel,
    this.onSecondary,
    this.danger = false,
    this.busy = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final String? secondaryLabel;
  final VoidCallback? onSecondary;
  final bool danger;
  final bool busy;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppColors.surface,
        border: Border(top: BorderSide(color: AppColors.border)),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              CommunityPrimaryButton(
                label: label,
                onPressed: busy ? null : onPressed,
                danger: danger,
                busy: busy,
              ),
              if (secondaryLabel != null)
                TextButton(
                  onPressed: onSecondary,
                  style: TextButton.styleFrom(
                    foregroundColor: AppColors.accentPrimaryDark,
                    minimumSize: const Size.fromHeight(48),
                    textStyle: const TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 16,
                    ),
                  ),
                  child: Text(secondaryLabel!),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class CommunityPrimaryButton extends StatelessWidget {
  const CommunityPrimaryButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.danger = false,
    this.busy = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final bool danger;
  final bool busy;

  @override
  Widget build(BuildContext context) {
    return FilledButton(
      onPressed: onPressed,
      style: FilledButton.styleFrom(
        backgroundColor: danger
            ? AppColors.feedbackDanger
            : AppColors.accentPrimary,
        foregroundColor: Colors.white,
        minimumSize: const Size.fromHeight(52),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        textStyle: const TextStyle(fontWeight: FontWeight.w700, fontSize: 17),
      ),
      child: busy
          ? const SizedBox(
              width: 20,
              height: 20,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                color: Colors.white,
              ),
            )
          : Text(label),
    );
  }
}

/// La feuille du bas des maquettes (COM-15, 18, 21, 24) : titre, croix,
/// contenu.
class CommunitySheetFrame extends StatelessWidget {
  const CommunitySheetFrame({
    super.key,
    required this.title,
    required this.children,
  });

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    title,
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                    ),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.close),
                  tooltip: L.of(context).actionClose,
                  onPressed: () => Navigator.of(context).pop(),
                ),
              ],
            ),
            const SizedBox(height: 8),
            ...children,
          ],
        ),
      ),
    );
  }
}

/// Une case des grilles « Copier / Partager / Code QR ».
class CommunityActionBox extends StatelessWidget {
  const CommunityActionBox({
    super.key,
    required this.icon,
    required this.label,
    required this.onTap,
    this.badge = 0,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final int badge;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: AppColors.border),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 4),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Badge(
                isLabelVisible: badge > 0,
                label: Text('$badge'),
                backgroundColor: AppColors.accentPrimary,
                child: Icon(icon, color: AppColors.accentPrimaryDark),
              ),
              const SizedBox(height: 6),
              Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 14.5,
                  color: AppColors.textPrimary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Pastille des non-lus, terre cuite.
class CommunityUnreadDot extends StatelessWidget {
  const CommunityUnreadDot(this.count, {super.key});
  final int count;

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(minWidth: 22),
      height: 22,
      padding: const EdgeInsets.symmetric(horizontal: 6),
      alignment: Alignment.center,
      decoration: const BoxDecoration(
        color: AppColors.accentPrimary,
        borderRadius: BorderRadius.all(Radius.circular(11)),
      ),
      child: Text(
        '$count',
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.w700,
          fontSize: 12,
        ),
      ),
    );
  }
}

/// Montre un message d'erreur sans planter : celui du serveur s'il en a un.
void communitySnack(BuildContext context, String message) {
  if (!context.mounted) return;
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
}
