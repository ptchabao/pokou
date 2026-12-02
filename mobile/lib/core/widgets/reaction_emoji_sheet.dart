import 'package:emoji_picker_flutter/emoji_picker_flutter.dart';
import 'package:flutter/material.dart';

import '../../l10n/app_localizations.dart';
import '../theme/app_colors.dart';
import 'pokou_sheet.dart';

/// Émojis de réaction rapide, façon barre WhatsApp — six choix courants
/// suffisent à la plupart des réactions ; le « + » ouvre la palette entière
/// (voir [pickReactionEmoji]). Partagés par les bulles 1:1, de groupe et la
/// visionneuse d'image : la même rangée partout.
const List<String> kQuickReactionEmojis = ['👍', '❤️', '😂', '😮', '😢', '🙏'];

/// La palette COMPLÈTE des émojis pour réagir, dans une feuille du bas.
///
/// Avant, le « + » ouvrait une boîte où il fallait TAPER l'émoji au
/// clavier : peu de gens savent basculer leur clavier sur ses émojis, et
/// la boîte acceptait n'importe quel texte. Le sélecteur est celui du
/// panneau de la barre de saisie (emoji_panel.dart), mêmes couleurs, mêmes
/// récents — sans l'onglet recherche, qui ferait monter le clavier
/// par-dessus une feuille faite pour un seul geste.
///
/// Renvoie l'émoji choisi, ou `null` si la feuille est fermée sans choix.
Future<String?> pickReactionEmoji(BuildContext context) {
  final height = MediaQuery.sizeOf(context).height * 0.5;
  return showPokouSheet<String>(
    context: context,
    isScrollControlled: true,
    backgroundColor: AppColors.chatComposerBg,
    builder: (sheetContext) {
      final l = L.of(sheetContext);
      return SafeArea(
        child: Column(
          key: const ValueKey('reaction-emoji-sheet'),
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
              child: Text(
                l.reactWith,
                style: TextStyle(
                  color: AppColors.textPrimary,
                  fontWeight: FontWeight.w600,
                  fontSize: 15,
                ),
              ),
            ),
            SizedBox(
              height: height,
              child: EmojiPicker(
                onEmojiSelected: (_, emoji) =>
                    Navigator.pop(sheetContext, emoji.emoji),
                config: Config(
                  height: height,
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
                        style: TextStyle(
                          color: AppColors.textMuted,
                          fontSize: 14,
                        ),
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
                    // Les visages d'abord : l'onglet des récents est vide la
                    // première fois.
                    initCategory: Category.SMILEYS,
                  ),
                  bottomActionBarConfig: const BottomActionBarConfig(
                    enabled: false,
                  ),
                  skinToneConfig: const SkinToneConfig(enabled: true),
                ),
              ),
            ),
          ],
        ),
      );
    },
  );
}
