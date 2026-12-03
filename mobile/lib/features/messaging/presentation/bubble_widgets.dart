import 'package:emoji_picker_flutter/emoji_picker_flutter.dart';
import 'package:flutter/material.dart';

import '../../../l10n/app_localizations.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_radius.dart';
import '../data/direct_message_model.dart';
import '../../../core/widgets/pokou_sheet.dart';

/// Émojis de réaction rapide, façon barre WhatsApp — six choix courants
/// suffisent à la plupart des réactions, le bouton "plus" couvre le reste
/// sans qu'il faille embarquer un sélecteur d'émojis complet pour ça.
const List<String> kQuickReactionEmojis = ['👍', '❤️', '😂', '😮', '😢', '🙏'];

/// Barre d'émojis de réaction rapide, partagée par les bulles 1:1 et de
/// groupe — ouverte depuis l'appui long sur une bulle.
class ReactionQuickBar extends StatelessWidget {
  const ReactionQuickBar({
    super.key,
    required this.onPick,
    required this.onMore,
  });

  final void Function(String emoji) onPick;
  final VoidCallback onMore;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          for (final emoji in kQuickReactionEmojis)
            InkWell(
              onTap: () => onPick(emoji),
              customBorder: const CircleBorder(),
              child: Padding(
                padding: const EdgeInsets.all(6),
                child: Text(emoji, style: const TextStyle(fontSize: 24)),
              ),
            ),
          InkWell(
            onTap: onMore,
            customBorder: const CircleBorder(),
            child: const Padding(
              padding: EdgeInsets.all(6),
              child: Icon(
                Icons.add_circle_outline,
                color: AppColors.chatIconMuted,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Palette complète des émojis pour réagir à un message en un appui,
/// sans passer par une fenêtre de saisie manuelle.
Future<String?> pickReactionEmoji(BuildContext context) {
  final l = L.of(context);
  return showPokouSheet<String>(
    context: context,
    isScrollControlled: true,
    backgroundColor: AppColors.chatComposerBg,
    shape: const RoundedRectangleBorder(borderRadius: AppRadius.bottomSheet),
    builder: (sheetContext) => SafeArea(
      child: SizedBox(
        height: 360,
        child: EmojiPicker(
          onEmojiSelected: (_, emoji) => Navigator.pop(sheetContext, emoji.emoji),
          config: Config(
            height: 360,
            emojiViewConfig: EmojiViewConfig(
              backgroundColor: AppColors.chatComposerBg,
              columns: 8,
              emojiSizeMax: 30,
              verticalSpacing: 6,
              horizontalSpacing: 2,
              gridPadding: const EdgeInsets.fromLTRB(8, 6, 8, 8),
              noRecents: Padding(
                padding: const EdgeInsets.all(24),
                child: Text(
                  l.emojiNoRecents,
                  textAlign: TextAlign.center,
                  style: TextStyle(color: AppColors.textMuted, fontSize: 14),
                ),
              ),
            ),
            categoryViewConfig: CategoryViewConfig(
              backgroundColor: AppColors.chatComposerBg,
              indicatorColor: AppColors.accentPrimary,
              iconColorSelected: AppColors.accentPrimaryDark,
              iconColor: AppColors.textMuted,
              dividerColor: AppColors.border.withValues(alpha: 0.6),
              recentTabBehavior: RecentTabBehavior.RECENT,
              initCategory: Category.SMILEYS,
              extraTab: CategoryExtraTab.SEARCH,
            ),
            bottomActionBarConfig: const BottomActionBarConfig(enabled: false),
            searchViewConfig: SearchViewConfig(
              backgroundColor: AppColors.chatComposerBg,
              buttonIconColor: AppColors.textSecondary,
              hintText: l.emojiSearchHint,
              hintTextStyle: TextStyle(color: AppColors.textMuted),
              inputTextStyle: TextStyle(color: AppColors.textPrimary),
            ),
            skinToneConfig: const SkinToneConfig(enabled: true),
          ),
        ),
      ),
    ),
  );
}

/// Pastille de réaction superposée au coin de la bulle (façon WhatsApp/
/// iMessage) : émoji + compteur, liseré marqué si c'est ma propre réaction.
/// Toucher une pastille retire/pose la même réaction (bascule), comme
/// toucher un émoji dans la barre rapide.
class ReactionPillRow extends StatelessWidget {
  const ReactionPillRow({super.key, required this.reactions, this.onTap});

  final List<MessageReactionSummary> reactions;
  final void Function(String emoji)? onTap;

  @override
  Widget build(BuildContext context) {
    if (reactions.isEmpty) return const SizedBox.shrink();
    return Wrap(
      spacing: 4,
      children: [
        for (final reaction in reactions)
          GestureDetector(
            onTap: onTap == null ? null : () => onTap!(reaction.emoji),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: reaction.mine
                      ? AppColors.chatActionGreen
                      : AppColors.chatBubbleReceivedBorder,
                  width: reaction.mine ? 1.4 : 1,
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(reaction.emoji, style: const TextStyle(fontSize: 12)),
                  if (reaction.count > 1) ...[
                    const SizedBox(width: 3),
                    Text(
                      '${reaction.count}',
                      style: TextStyle(
                        fontSize: 10,
                        color: AppColors.textSecondary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
      ],
    );
  }
}

/// Bandeau de réponse citée, au-dessus du texte d'un message — bande
/// verticale + auteur + extrait tronqué, dans un ton dérivé de la bulle qui
/// la porte plutôt qu'une nouvelle couleur (voir contrainte de palette).
class ReplyPreviewBanner extends StatelessWidget {
  const ReplyPreviewBanner({
    super.key,
    required this.preview,
    required this.senderLabel,
    required this.isMine,
    this.onTap,
  });

  final MessageReplyPreview preview;

  /// Résolu par l'appelant : « Vous », le nom du contact, ou le nom du
  /// membre du groupe — cette bannière ne sait pas d'où vient le nom.
  final String senderLabel;
  final bool isMine;
  final VoidCallback? onTap;

  String _labelOf(L l) {
    final content = preview.content;
    if (content != null && content.trim().isNotEmpty) return content;
    return switch (preview.messageType) {
      'IMAGE' => l.mediaPhoto,
      'VIDEO' => l.mediaVideo,
      'AUDIO' => l.mediaVoiceNote,
      'DOCUMENT' => l.mediaDocument,
      'POLL' => l.mediaPoll,
      'LOCATION' => l.mediaLocation,
      'CONTACT' => l.mediaContact,
      'EVENT' => l.mediaEvent,
      'STICKER' => l.stickerLabel,
      _ => l.mediaMessage,
    };
  }

  @override
  Widget build(BuildContext context) {
    // Le bandeau de citation doit se détacher de la bulle QUI LE PORTE :
    // un voile olive sur la bulle envoyée (verte très claire), un voile
    // noir sur la bulle reçue (grise). Le noir à 16 % d'avant supposait un
    // fond vert saturé — sur la bulle claire il ferait une tache.
    final tint = isMine
        ? AppColors.chatActionGreen.withValues(alpha: 0.14)
        : Colors.black.withValues(alpha: 0.05);
    final barColor = AppColors.chatActionGreen;
    final textColor = AppColors.chatTextReceived;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        margin: const EdgeInsets.only(bottom: 6),
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
        decoration: BoxDecoration(
          color: tint,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 3,
              height: 32,
              color: barColor,
              margin: const EdgeInsets.only(right: 8),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    senderLabel,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: textColor,
                    ),
                  ),
                  Text(
                    _labelOf(L.of(context)),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 12,
                      color: textColor.withValues(alpha: 0.85),
                    ),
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

/// Libellé « modifié » à côté de l'heure, quand `editedAt` est renseigné.
class EditedLabel extends StatelessWidget {
  const EditedLabel({super.key, required this.color});

  final Color color;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 4),
      child: Text(
        L.of(context).convEdited,
        style: TextStyle(
          color: color,
          fontSize: 10,
          fontStyle: FontStyle.italic,
        ),
      ),
    );
  }
}

/// « ↪ Transféré » en tête d'une bulle transférée — « Transféré plusieurs
/// fois » à partir de 5 transferts de proche en proche, comme chez
/// WhatsApp : c'est le signal qui freine une rumeur en chaîne.
class ForwardedLabel extends StatelessWidget {
  const ForwardedLabel({super.key, required this.score, required this.color});

  /// `forward_score` du message (0 = message d'origine, rien n'est dessiné).
  final int score;
  final Color color;

  /// Le seuil de « plusieurs fois ».
  static const manyTimes = 5;

  @override
  Widget build(BuildContext context) {
    if (score <= 0) return const SizedBox.shrink();
    final l = L.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            score >= manyTimes ? Icons.fast_forward_rounded : Icons.forward,
            size: 13,
            color: color,
          ),
          const SizedBox(width: 4),
          Text(
            score >= manyTimes ? l.forwardedManyLabel : l.forwardedLabel,
            style: TextStyle(
              color: color,
              fontSize: 11,
              fontStyle: FontStyle.italic,
            ),
          ),
        ],
      ),
    );
  }
}

/// Une ligne du menu d'un message (Discussions · 3) : icône, libellé, et
/// une précision facultative dessous — la fenêtre de modification sous
/// « Modifier », les accusés sous « Infos du message ». Partagée par la
/// discussion à deux et le groupe.
class MessageActionTile extends StatelessWidget {
  const MessageActionTile({
    super.key,
    required this.icon,
    required this.label,
    required this.onTap,
    this.subtitle,
    this.destructive = false,
  });

  final IconData icon;
  final String label;
  final String? subtitle;
  final VoidCallback onTap;
  final bool destructive;

  @override
  Widget build(BuildContext context) {
    final color = destructive ? AppColors.semanticError : null;
    return ListTile(
      leading: Icon(icon, color: color),
      title: Text(label, style: TextStyle(color: color)),
      subtitle: subtitle == null
          ? null
          : Text(
              subtitle!,
              style: TextStyle(fontSize: 12, color: AppColors.textSecondary),
            ),
      onTap: onTap,
    );
  }
}
