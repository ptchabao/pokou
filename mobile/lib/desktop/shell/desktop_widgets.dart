import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/widgets/contact_avatar.dart';
import '../../core/media/media_repository.dart' show MediaMeta;

/// Rend [builder] avec `hovered` vrai quand la souris est au-dessus.
class DesktopHover extends StatefulWidget {
  const DesktopHover({super.key, required this.builder, this.cursor});

  final Widget Function(BuildContext context, bool hovered) builder;
  final MouseCursor? cursor;

  @override
  State<DesktopHover> createState() => _DesktopHoverState();
}

class _DesktopHoverState extends State<DesktopHover> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: widget.cursor ?? MouseCursor.defer,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: widget.builder(context, _hovered),
    );
  }
}

/// La pastille de non-lus : terre cuite, chiffre blanc.
class DesktopUnreadBadge extends StatelessWidget {
  const DesktopUnreadBadge({
    super.key,
    required this.count,
    this.muted = false,
  });

  final int count;

  /// Discussion en sourdine : la pastille passe au gris, comme sur le
  /// téléphone — elle signale sans réclamer.
  final bool muted;

  @override
  Widget build(BuildContext context) {
    if (count <= 0) return const SizedBox.shrink();
    return Container(
      constraints: const BoxConstraints(minWidth: 20),
      height: 20,
      padding: const EdgeInsets.symmetric(horizontal: 6),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: muted ? AppColors.textMuted : AppColors.actionButtonBackground,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        count > 99 ? '99+' : '$count',
        style: TextStyle(
          color: muted ? AppColors.surface : AppColors.actionButtonForeground,
          fontSize: 11.5,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

/// Un bouton-icône de la coquille : 36 points, survol doux, info-bulle.
class DesktopIconButton extends StatelessWidget {
  const DesktopIconButton({
    super.key,
    required this.icon,
    required this.tooltip,
    required this.onPressed,
    this.color,
    this.size = 20,
    this.filled = false,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback? onPressed;
  final Color? color;
  final double size;

  /// Bouton plein (le « + » des discussions).
  final bool filled;

  @override
  Widget build(BuildContext context) {
    if (filled) {
      return Tooltip(
        message: tooltip,
        child: Material(
          color: AppColors.actionButtonBackground,
          shape: const CircleBorder(),
          child: InkWell(
            customBorder: const CircleBorder(),
            onTap: onPressed,
            child: SizedBox.square(
              dimension: 36,
              child: Icon(
                icon,
                size: size,
                color: AppColors.actionButtonForeground,
              ),
            ),
          ),
        ),
      );
    }
    return IconButton(
      onPressed: onPressed,
      tooltip: tooltip,
      iconSize: size,
      visualDensity: VisualDensity.compact,
      color: color ?? AppColors.textSecondary,
      icon: Icon(icon),
    );
  }
}

/// Une entrée de menu contextuel.
class DesktopMenuEntry<T> {
  const DesktopMenuEntry(
    this.value,
    this.label,
    this.icon, {
    this.destructive = false,
  });

  final T value;
  final String label;
  final IconData icon;
  final bool destructive;
}

/// Un menu contextuel à la position de la souris (clic droit) ou sous un
/// bouton.
Future<T?> showDesktopMenu<T>(
  BuildContext context, {
  required Offset globalPosition,
  required List<DesktopMenuEntry<T>> entries,
}) {
  final overlay = Overlay.of(context).context.findRenderObject() as RenderBox;
  final local = overlay.globalToLocal(globalPosition);
  return showMenu<T>(
    context: context,
    position: RelativeRect.fromLTRB(
      local.dx,
      local.dy,
      overlay.size.width - local.dx,
      overlay.size.height - local.dy,
    ),
    color: AppColors.surface,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(10),
      side: BorderSide(color: AppColors.border),
    ),
    items: [
      for (final entry in entries)
        PopupMenuItem<T>(
          value: entry.value,
          height: 40,
          child: Row(
            children: [
              Icon(
                entry.icon,
                size: 18,
                color: entry.destructive
                    ? AppColors.securityCritical
                    : AppColors.textSecondary,
              ),
              const SizedBox(width: 12),
              Flexible(
                child: Text(
                  entry.label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 14,
                    color: entry.destructive
                        ? AppColors.securityCritical
                        : AppColors.textPrimary,
                  ),
                ),
              ),
            ],
          ),
        ),
    ],
  );
}

/// Le coin bas-gauche d'un widget, pour y ouvrir un menu.
Offset desktopMenuAnchor(BuildContext context) {
  final box = context.findRenderObject() as RenderBox?;
  if (box == null) return Offset.zero;
  return box.localToGlobal(Offset(0, box.size.height));
}

/// Avatar d'une personne ou d'un groupe : la photo, ou un monogramme sur
/// une teinte stable tirée du nom — la liste reste lisible même sans photo.
class DesktopAvatar extends StatelessWidget {
  const DesktopAvatar({
    super.key,
    required this.name,
    this.avatar,
    this.size = 48,
    this.group = false,
    this.square = false,
  });

  final String name;
  final MediaMeta? avatar;
  final double size;
  final bool group;

  /// Communauté : avatar carré à coins doux (maquette COM-1).
  final bool square;

  static const _tints = [
    Color(0xFFA4512A),
    Color(0xFF8A5A00),
    Color(0xFF245C9E),
    Color(0xFF1E7A46),
    Color(0xFF7B1FA2),
    Color(0xFFAD1457),
    Color(0xFF00796B),
    Color(0xFF5D4037),
  ];

  Color get _tint =>
      _tints[name.runes.fold<int>(0, (sum, rune) => sum + rune) %
          _tints.length];

  @override
  Widget build(BuildContext context) {
    if (square) {
      return Container(
        width: size,
        height: size,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: _tint,
          borderRadius: BorderRadius.circular(size * 0.28),
        ),
        child: Icon(
          Icons.groups_rounded,
          color: Colors.white,
          size: size * 0.55,
        ),
      );
    }
    return ContactAvatar(
      avatar: avatar,
      displayName: name,
      size: size,
      fallbackBackgroundColor: _tint,
      fallbackIcon: group && avatar == null ? Icons.group_rounded : null,
    );
  }
}
