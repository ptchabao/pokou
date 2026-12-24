import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/media_image.dart';
import '../../../l10n/app_localizations.dart';
import '../data/griot_models.dart';

/// L'ocre de Griot : la carte de l'accueil et le bandeau de l'écran.
const griotOcre = Color(0xFF7A4E10);

/// La vignette d'un épisode, avec sa durée en bas à gauche. Sans vignette,
/// un aplat ocre avec le bouton de lecture (jamais d'image inventée).
class GriotThumb extends StatelessWidget {
  const GriotThumb({
    super.key,
    required this.episode,
    this.width = 64,
    this.height = 56,
  });

  final GriotEpisode episode;
  final double width;
  final double height;

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final minutes = episode.minutes;
    final fallback = ColoredBox(
      color: AppColors.accentPrimary,
      child: const Center(
        child: Icon(Icons.play_arrow_rounded, color: Colors.white, size: 26),
      ),
    );
    return ClipRRect(
      borderRadius: BorderRadius.circular(10),
      child: SizedBox(
        width: width,
        height: height,
        child: Stack(
          fit: StackFit.expand,
          children: [
            if (episode.thumbnail != null)
              MediaImage.meta(
                episode.thumbnail!,
                decodeWidth: width,
                placeholder: fallback,
                error: fallback,
              )
            else
              fallback,
            const Center(
              child: Icon(Icons.play_arrow_rounded, color: Colors.white, size: 26),
            ),
            if (minutes != null)
              Positioned(
                left: 4,
                bottom: 4,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.62),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    l.griotMinutes(minutes),
                    style: const TextStyle(color: Colors.white, fontSize: 9.5),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
