import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_radius.dart';
import '../../../l10n/app_localizations.dart';
import '../../modules/shared/module_ui.dart';
import '../data/griot_models.dart';
import '../data/griot_providers.dart';
import 'griot_home_v2.dart';
import 'griot_player_screen.dart';
import 'griot_widgets.dart';

/// Griot · 1 (maquette p.98) : les séries Pokou, depuis l'accueil, pour tous
/// les âges. Un bandeau, des filtres par série, la liste des épisodes. Rien
/// n'est codé en dur : les séries viennent de la console.
class GriotScreen extends ConsumerStatefulWidget {
  const GriotScreen({super.key});

  @override
  ConsumerState<GriotScreen> createState() => _GriotScreenState();
}

class _GriotScreenState extends ConsumerState<GriotScreen> {
  /// La série filtrée, ou `null` pour « Tout ».
  int? _series;

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final catalog = ref.watch(griotCatalogProvider);
    // Griot 2 à 6 (maquette du 28 déc.), derrière l'interrupteur `griot_v2`
    // de la console ; éteint, Griot 1 tel qu'en production.
    final v2 = catalog.valueOrNull?.v2 ?? false;
    return ModuleScaffold(
      title: l.griotTitle,
      subtitle: l.griotSubtitle,
      actions: v2
          ? [
              IconButton(
                key: const Key('griot-open-my-list'),
                tooltip: l.griotOpenMyList,
                icon: const Icon(Icons.playlist_play_rounded),
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => const GriotMyListScreen()),
                ),
              ),
            ]
          : null,
      child: catalog.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (_, _) => Center(
          child: Padding(
            padding: const EdgeInsets.all(32),
            child: Text(l.griotLoadFailed, textAlign: TextAlign.center),
          ),
        ),
        data: (data) {
          if (data.v2) return GriotHomeV2(catalog: data);
          final episodes = _series == null
              ? data.episodes
              : data.episodes.where((e) => e.seriesId == _series).toList();
          return RefreshIndicator(
            onRefresh: () async => ref.refresh(griotCatalogProvider.future),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
              children: [
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: const Color(0xFF2A1E16),
                    borderRadius: BorderRadius.circular(AppRadius.lg),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l.griotHeroKicker.toUpperCase(),
                        style: const TextStyle(
                          color: Color(0xFFD9A441),
                          fontSize: 10.5,
                          letterSpacing: 1,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        l.griotHeroTitle,
                        style: const TextStyle(
                          fontFamily: 'Outfit',
                          color: Colors.white,
                          fontSize: 19,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        l.griotHeroBody,
                        style: const TextStyle(
                          color: Color(0xFFE9DCCB),
                          fontSize: 12.5,
                        ),
                      ),
                    ],
                  ),
                ),
                if (data.series.length > 1) ...[
                  const SizedBox(height: 12),
                  SizedBox(
                    height: 40,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: [
                        _Chip(
                          label: l.griotAll,
                          selected: _series == null,
                          onTap: () => setState(() => _series = null),
                        ),
                        for (final s in data.series)
                          _Chip(
                            label: s.title,
                            selected: _series == s.id,
                            onTap: () => setState(() => _series = s.id),
                          ),
                      ],
                    ),
                  ),
                ],
                const SizedBox(height: 8),
                if (episodes.isEmpty)
                  Padding(
                    padding: const EdgeInsets.all(32),
                    child: Text(
                      l.griotEmpty,
                      textAlign: TextAlign.center,
                      style: TextStyle(color: AppColors.textSecondary),
                    ),
                  ),
                for (final ep in episodes) _EpisodeRow(episode: ep),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _Chip extends StatelessWidget {
  const _Chip({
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
      selectedColor: const Color(0xFF2A1E16),
      labelStyle: TextStyle(
        color: selected ? Colors.white : AppColors.textPrimary,
        fontWeight: FontWeight.w600,
      ),
      showCheckmark: false,
    ),
  );
}

class _EpisodeRow extends StatelessWidget {
  const _EpisodeRow({required this.episode});

  final GriotEpisode episode;

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    return Padding(
      padding: const EdgeInsets.only(top: 10),
      child: ModuleCard(
        padding: const EdgeInsets.all(8),
        onTap: () => Navigator.of(context).push(
          MaterialPageRoute(
            builder: (_) => GriotPlayerScreen(episode: episode),
          ),
        ),
        child: Row(
          children: [
            GriotThumb(episode: episode),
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
                    l.griotEpisodeOf(episode.seriesTitle ?? '', episode.number),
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
