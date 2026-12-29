import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/media_image.dart';
import '../../../l10n/app_localizations.dart';
import '../../modules/shared/module_ui.dart';
import '../data/griot_models.dart';
import 'griot_player_screen.dart';

/// L'ocre de Griot : la carte de l'accueil et le bandeau de l'écran.
const griotOcre = Color(0xFF7A4E10);

/// Le brun profond des bandeaux et des puces choisies.
const griotInk = Color(0xFF2A1E16);

/// La vignette d'un épisode, avec sa durée en bas à gauche. Sans vignette,
/// un aplat ocre avec le bouton de lecture (jamais d'image inventée).
///
/// Griot 4 et 6 : [showProgress] ajoute la pastille « Vu » en haut à gauche
/// et la barre de lecture en bas.
class GriotThumb extends StatelessWidget {
  const GriotThumb({
    super.key,
    required this.episode,
    this.width = 64,
    this.height = 56,
    this.showProgress = false,
  });

  final GriotEpisode episode;
  final double width;
  final double height;
  final bool showProgress;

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
    final ratio = showProgress ? episode.progressRatio : 0.0;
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
            if (showProgress && episode.watched)
              Positioned(
                left: 4,
                top: 4,
                child: Container(
                  key: const Key('griot-seen-badge'),
                  padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.62),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.check, size: 10, color: Colors.white),
                      const SizedBox(width: 2),
                      Text(
                        l.griotSeen,
                        style: const TextStyle(color: Colors.white, fontSize: 9.5),
                      ),
                    ],
                  ),
                ),
              ),
            if (showProgress && ratio > 0 && !episode.watched)
              Align(
                alignment: Alignment.bottomCenter,
                child: LinearProgressIndicator(
                  value: ratio,
                  minHeight: 3,
                  backgroundColor: Colors.black26,
                  color: const Color(0xFFD9A441),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// Ouvre la lecture d'un épisode (Griot 6).
Future<void> openGriotEpisode(BuildContext context, GriotEpisode episode) =>
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => GriotPlayerScreen(episode: episode)),
    );

/// Une ligne d'épisode : vignette, titre, « Série · épisode N » (avec « en
/// cours » si commencé), « Vu » et la barre de lecture (Griot 3, 4 et 6).
class GriotEpisodeTile extends StatelessWidget {
  const GriotEpisodeTile({
    super.key,
    required this.episode,
    this.showProgress = true,
    this.onTap,
  });

  final GriotEpisode episode;
  final bool showProgress;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final series = episode.seriesTitle ?? '';
    return Padding(
      padding: const EdgeInsets.only(top: 10),
      child: ModuleCard(
        padding: const EdgeInsets.all(8),
        onTap: onTap ?? () => openGriotEpisode(context, episode),
        child: Row(
          children: [
            GriotThumb(
              episode: episode,
              width: 88,
              height: 60,
              showProgress: showProgress,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    episode.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 14.5,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text(
                    showProgress && episode.inProgress
                        ? l.griotEpisodeInProgress(series, episode.number)
                        : l.griotEpisodeOf(series, episode.number),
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
          ],
        ),
      ),
    );
  }
}

/// Une vignette verticale pour les rangées par série (Griot 2).
class GriotEpisodeCard extends StatelessWidget {
  const GriotEpisodeCard({super.key, required this.episode});

  final GriotEpisode episode;

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    return Padding(
      padding: const EdgeInsetsDirectional.only(end: 10),
      child: InkWell(
        borderRadius: BorderRadius.circular(10),
        onTap: () => openGriotEpisode(context, episode),
        child: SizedBox(
          width: 136,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              GriotThumb(
                episode: episode,
                width: 136,
                height: 84,
                showProgress: true,
              ),
              const SizedBox(height: 6),
              Text(
                episode.title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                ),
              ),
              Text(
                l.griotEpisodeNumber(episode.number),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(fontSize: 11.5, color: AppColors.textSecondary),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Une puce de filtre de Griot (choisie : brun profond, texte blanc).
class GriotChip extends StatelessWidget {
  const GriotChip({
    super.key,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsetsDirectional.only(end: 8),
    child: ChoiceChip(
      label: Text(label),
      selected: selected,
      onSelected: (_) => onTap(),
      selectedColor: griotInk,
      labelStyle: TextStyle(
        color: selected ? Colors.white : AppColors.textPrimary,
        fontWeight: FontWeight.w600,
      ),
      showCheckmark: false,
    ),
  );
}
