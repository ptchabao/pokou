import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/widgets/pokou_illustration.dart';
import '../../l10n/app_localizations.dart';

/// Colonne 3, quand rien n'est ouvert : « Pokou pour ordinateur », comme
/// l'écran d'accueil de WhatsApp Desktop, avec la garantie de chiffrement
/// en pied.
class DesktopEmptyPane extends StatelessWidget {
  const DesktopEmptyPane({super.key, this.title, this.message});

  /// Remplace le titre (« Pokou pour ordinateur ») — la colonne de droite
  /// d'un Fold déplié ou d'une tablette reprend cet écran.
  final String? title;

  /// Remplace le texte d'accueil (« Choisis un élément dans la liste »).
  final String? message;

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    return ColoredBox(
      key: const Key('desktop-empty-pane'),
      color: AppColors.chatBackground,
      child: Column(
        children: [
          Expanded(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(32),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 460),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const PokouIllustration(
                        PokouIllustrations.discussionsEmpty,
                        height: 180,
                      ),
                      const SizedBox(height: 24),
                      Text(
                        title ?? l.deskEmptyTitle,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontFamily: 'Outfit',
                          fontWeight: FontWeight.w600,
                          fontSize: 28,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        message ?? l.deskEmptyBody,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 14.5,
                          height: 1.45,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 20),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.lock_outline, size: 14, color: AppColors.textMuted),
                const SizedBox(width: 6),
                Flexible(
                  child: Text(
                    l.deskEncrypted,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 12.5,
                      color: AppColors.textMuted,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
