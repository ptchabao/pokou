import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../core/identity/identity_providers.dart' show Presence;
import '../../../core/layout/window_class.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_radius.dart';
import '../../../l10n/app_localizations.dart';

/// L'en-tête d'une discussion, à deux ou de groupe.
///
/// ── La maquette du 21 décembre (Lot 1 · 2b et Discussions · 1) ─────────
///
/// Flèche retour, petite photo ronde, le nom en gras et UNE ligne dessous
/// (« ● en ligne », « vu aujourd'hui à 09:13 », « écrit… », « 9 membres »),
/// puis les boutons d'appel et le ⋮.
///
/// L'en-tête d'avant empilait deux lignes sous le nom — « 🔒 Chiffré de
/// bout … », coupé, puis la présence — et entourait la photo d'un anneau
/// permanent. Sur un téléphone de 411 points de large, le nom était serré
/// entre la photo et trois boutons, et le chiffrement s'y lisait tronqué.
/// La garantie de chiffrement est dite, en entier, par l'encadré en tête de
/// la conversation (voir `EncryptionBanner`), qui reste.
///
/// Un seul widget pour les deux écrans : les deux en-têtes avaient déjà
/// divergé (graisse du nom, marges), c'est ce qui donne à une application
/// l'air d'avoir été assemblée par plusieurs équipes.
class ChatHeaderBar extends StatelessWidget {
  const ChatHeaderBar({
    super.key,
    required this.onBack,
    required this.backTooltip,
    required this.title,
    this.actions = const [],
  });

  final VoidCallback onBack;
  final String backTooltip;
  final Widget title;
  final List<Widget> actions;

  @override
  Widget build(BuildContext context) {
    return Container(
      // Barre opaque, et non transparente sur le papier peint : elle porte
      // le nom, l'état et les boutons d'appel — de l'information qui doit
      // rester lisible quel que soit le motif qui défile dessous. Elle gère
      // elle-même l'encoche, pour que son blanc monte jusqu'en haut.
      color: AppColors.surface,
      padding: EdgeInsets.only(top: MediaQuery.paddingOf(context).top),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(4, 6, 4, 6),
        child: Row(
          children: [
            ChatHeaderIconButton(
              icon: Icons.arrow_back,
              onPressed: onBack,
              tooltip: backTooltip,
            ),
            Expanded(child: title),
            ...actions,
          ],
        ),
      ),
    );
  }
}

/// La photo, le nom et la ligne d'état.
class ChatHeaderTitle extends StatelessWidget {
  const ChatHeaderTitle({
    super.key,
    required this.avatar,
    required this.name,
    this.badges = const [],
    this.status,
    this.onTap,
  });

  final Widget avatar;
  final String name;

  /// À côté du nom, jamais sur une ligne à lui : badge certifié, robot,
  /// mode preuve.
  final List<Widget> badges;

  /// La ligne unique sous le nom, ou rien.
  final Widget? status;

  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    // Sur un petit écran extérieur, le nom passe avant la photo : avec elle,
    // il n'en restait que quelques points.
    final showAvatar = !WindowLayout.of(context).isCoverScreen;
    return InkWell(
      borderRadius: BorderRadius.circular(AppRadius.md),
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
        child: Row(
          children: [
            if (showAvatar) ...[avatar, const SizedBox(width: 10)],
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    children: [
                      Flexible(
                        child: Text(
                          name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 16,
                            height: 1.25,
                            color: AppColors.textPrimary,
                          ),
                        ),
                      ),
                      for (final badge in badges) ...[
                        const SizedBox(width: 5),
                        badge,
                      ],
                    ],
                  ),
                  ?status,
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// La ligne sous le nom : une seule, qui s'abrège plutôt que de déborder.
class ChatHeaderStatusLine extends StatelessWidget {
  const ChatHeaderStatusLine({
    super.key,
    required this.text,
    this.color,
    this.dotColor,
    this.emphasized = false,
  });

  final String text;
  final Color? color;

  /// Le point devant « en ligne » — jamais seul : le mot dit l'état, la
  /// couleur ne fait que l'accompagner.
  final Color? dotColor;

  final bool emphasized;

  @override
  Widget build(BuildContext context) {
    final dot = dotColor;
    return Row(
      children: [
        if (dot != null) ...[
          Container(
            width: 7,
            height: 7,
            decoration: BoxDecoration(color: dot, shape: BoxShape.circle),
          ),
          const SizedBox(width: 5),
        ],
        Flexible(
          child: Text(
            text,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 12,
              height: 1.3,
              fontWeight: emphasized ? FontWeight.w500 : FontWeight.w400,
              color: color ?? AppColors.textSecondary,
            ),
          ),
        ),
      ],
    );
  }
}

/// La ligne d'état d'une discussion à deux, dans l'ordre où elle compte :
/// « écrit… » pendant la saisie, sinon la présence (« en ligne », « vu
/// aujourd'hui à 09:13 ») si la personne accepte de la dire, sinon le mode
/// preuve s'il est actif. Rien du tout plutôt qu'une ligne vide.
ChatHeaderStatusLine? directChatStatusLine(
  L l, {
  required bool typing,
  required Presence? presence,
  required bool proofOn,
  DateTime? now,
}) {
  if (typing) {
    return ChatHeaderStatusLine(
      text: l.chatsTyping,
      color: AppColors.accentPrimary,
      emphasized: true,
    );
  }
  if (presence?.isOnline == true) {
    return ChatHeaderStatusLine(
      text: l.presenceOnlineNow,
      dotColor: AppColors.feedbackSuccess,
    );
  }
  final seen = presence?.lastSeenAt?.toLocal();
  if (seen != null) {
    final today = now ?? DateTime.now();
    final sameDay =
        seen.year == today.year &&
        seen.month == today.month &&
        seen.day == today.day;
    return ChatHeaderStatusLine(
      text: sameDay
          ? l.presenceLastSeenToday(DateFormat.Hm().format(seen))
          : l.presenceLastSeenOn(DateFormat.MMMd().format(seen)),
    );
  }
  if (proofOn) return ChatHeaderStatusLine(text: l.proofDirectHeaderSubtitle);
  return null;
}

/// Un bouton rond de l'en-tête, à la taille de cible tactile minimale.
class ChatHeaderIconButton extends StatelessWidget {
  const ChatHeaderIconButton({
    super.key,
    required this.icon,
    this.onPressed,
    this.tooltip,
  });

  final IconData icon;
  final VoidCallback? onPressed;

  /// Le libellé lu par un lecteur d'écran, et affiché à l'appui long :
  /// sans lui, TalkBack et VoiceOver annoncent « bouton » sans dire lequel.
  final String? tooltip;

  @override
  Widget build(BuildContext context) {
    final side = WindowLayout.of(context).isCoverScreen
        ? 40.0
        : kMinInteractiveDimension;
    final button = Material(
      color: Colors.transparent,
      shape: const CircleBorder(),
      child: InkWell(
        customBorder: const CircleBorder(),
        splashColor: AppColors.chatActionGreen.withValues(alpha: 0.3),
        highlightColor: AppColors.chatActionGreen.withValues(alpha: 0.15),
        onTap: onPressed,
        child: SizedBox(
          // Sur un petit écran extérieur (Flex Window), 40 points au lieu
          // de 48 : quatre boutons y laissent encore la place du nom.
          width: side,
          height: side,
          child: Icon(icon, size: 22, color: AppColors.chatIconMuted),
        ),
      ),
    );
    final label = tooltip;
    return label == null ? button : Tooltip(message: label, child: button);
  }
}

/// Le mode preuve, à côté du nom : la même icône que son bandeau.
class ChatHeaderProofBadge extends StatelessWidget {
  const ChatHeaderProofBadge({super.key});

  @override
  Widget build(BuildContext context) {
    final label = L.of(context).proofModeTitle;
    return Tooltip(
      message: label,
      child: Semantics(
        label: label,
        child: Icon(
          Icons.gavel_outlined,
          size: 14,
          color: AppColors.textSecondary,
        ),
      ),
    );
  }
}
