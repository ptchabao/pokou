import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/app_colors.dart';
import '../../../l10n/app_localizations.dart';
import '../../modules/shared/module_ui.dart';
import '../data/griot_models.dart';
import '../data/griot_providers.dart';
import '../data/griot_query.dart';
import 'griot_home_v2.dart';
import 'griot_player_screen.dart';
import 'griot_widgets.dart';

/// Griot · 4 (évolution) : une série, dans l'ordre des épisodes, avec
/// « Vu », la reprise et « Reprendre l'épisode N » ; tri et filtres
/// (Griot · 5) depuis « Ordre des épisodes » et « Filtrer ».
class GriotSeriesScreen extends ConsumerStatefulWidget {
  const GriotSeriesScreen({super.key, required this.seriesId});

  final int seriesId;

  @override
  ConsumerState<GriotSeriesScreen> createState() => _GriotSeriesScreenState();
}

class _GriotSeriesScreenState extends ConsumerState<GriotSeriesScreen> {
  GriotQuery _query = const GriotQuery();

  Future<void> _openSheet(List<GriotEpisode> all, List<String> languages) async {
    final result = await showGriotSortFilterSheet(
      context,
      initial: _query,
      episodes: all,
      languages: languages,
    );
    if (result != null) setState(() => _query = result);
  }

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final catalog = ref.watch(griotCatalogProvider).valueOrNull;
    final series = catalog?.seriesById(widget.seriesId);
    final all = catalog?.seriesEpisodes(widget.seriesId) ?? const <GriotEpisode>[];
    final episodes = griotApply(all, _query);
    final resume = catalog?.resumeInSeries(widget.seriesId);
    final languages = {
      for (final e in all)
        if ((e.language ?? '').trim().isNotEmpty) e.language!.trim(),
    }.toList()..sort();
    return ModuleScaffold(
      title: series?.title ?? l.griotTitle,
      subtitle: l.griotEpisodesCount(all.length),
      actions: resume == null
          ? null
          : [
              IconButton(
                tooltip: l.griotShare,
                icon: const Icon(Icons.share_outlined),
                onPressed: () => griotShareEpisode(context, ref, resume),
              ),
            ],
      child: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
              children: [
                Row(
                  children: [
                    OutlinedButton.icon(
                      key: const Key('griot-sort-button'),
                      onPressed: () => _openSheet(all, languages),
                      icon: const Icon(Icons.expand_more, size: 18),
                      label: Text(griotSortLabel(l, _query.sort)),
                    ),
                    const SizedBox(width: 8),
                    OutlinedButton.icon(
                      key: const Key('griot-filter-button'),
                      onPressed: () => _openSheet(all, languages),
                      icon: const Icon(Icons.filter_list, size: 18),
                      label: Text(l.griotFilter),
                    ),
                  ],
                ),
                for (final e in episodes) GriotEpisodeTile(episode: e),
                if (episodes.isEmpty)
                  Padding(
                    padding: const EdgeInsets.all(24),
                    child: Text(
                      l.griotSearchEmpty,
                      textAlign: TextAlign.center,
                      style: TextStyle(color: AppColors.textSecondary),
                    ),
                  ),
                const SizedBox(height: 12),
                ModuleCard(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(Icons.info_outline, size: 16, color: AppColors.accentPrimary),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          l.griotSeriesNote,
                          style: TextStyle(
                            fontSize: 12,
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          if (resume != null)
            SafeArea(
              top: false,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                child: ModuleActionButton(
                  key: const Key('griot-series-resume'),
                  icon: Icons.play_arrow_rounded,
                  label: resume.inProgress
                      ? l.griotResumeEpisode(resume.number)
                      : l.griotStartEpisode(resume.number),
                  onPressed: () => openGriotEpisode(context, resume),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// Le libellé d'un tri.
String griotSortLabel(L l, GriotSort sort) => switch (sort) {
  GriotSort.episodeOrder => l.griotSortOrder,
  GriotSort.recent => l.griotSortRecent,
  GriotSort.popular => l.griotSortPopular,
  GriotSort.shortest => l.griotSortShortest,
};

/// Griot · 5 : « Trier et filtrer » — tri, langue, durée, et « Voir N
/// épisodes ». Rend le nouveau choix, ou `null` si la feuille est fermée.
Future<GriotQuery?> showGriotSortFilterSheet(
  BuildContext context, {
  required GriotQuery initial,
  required List<GriotEpisode> episodes,
  required List<String> languages,
}) => showModalBottomSheet<GriotQuery>(
  context: context,
  isScrollControlled: true,
  showDragHandle: true,
  builder: (context) => _SortFilterSheet(
    initial: initial,
    episodes: episodes,
    languages: languages,
  ),
);

class _SortFilterSheet extends StatefulWidget {
  const _SortFilterSheet({
    required this.initial,
    required this.episodes,
    required this.languages,
  });

  final GriotQuery initial;
  final List<GriotEpisode> episodes;
  final List<String> languages;

  @override
  State<_SortFilterSheet> createState() => _SortFilterSheetState();
}

class _SortFilterSheetState extends State<_SortFilterSheet> {
  late GriotQuery _query = widget.initial;

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final count = griotApply(widget.episodes, _query).length;
    TextStyle section() => TextStyle(
      fontSize: 12.5,
      fontWeight: FontWeight.w700,
      color: AppColors.textSecondary,
    );
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    l.griotSortFilterTitle,
                    style: const TextStyle(
                      fontFamily: 'Outfit',
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                TextButton(
                  onPressed: () => setState(() => _query = const GriotQuery()),
                  child: Text(l.griotClear),
                ),
              ],
            ),
            Text(l.griotSortBy, style: section()),
            RadioGroup<GriotSort>(
              groupValue: _query.sort,
              onChanged: (value) {
                if (value != null) {
                  setState(() => _query = _query.copyWith(sort: value));
                }
              },
              child: Column(
                children: [
                  for (final sort in GriotSort.values)
                    RadioListTile<GriotSort>(
                      key: Key('griot-sort-${sort.name}'),
                      value: sort,
                      title: Text(griotSortLabel(l, sort)),
                      activeColor: AppColors.accentPrimary,
                      contentPadding: EdgeInsets.zero,
                    ),
                ],
              ),
            ),
            if (widget.languages.isNotEmpty) ...[
              const SizedBox(height: 8),
              Text(l.griotLanguage, style: section()),
              const SizedBox(height: 6),
              Wrap(
                runSpacing: 6,
                children: [
                  GriotChip(
                    label: l.griotAllLanguagesShort,
                    selected: _query.language == null,
                    onTap: () => setState(
                      () => _query = _query.copyWith(clearLanguage: true),
                    ),
                  ),
                  for (final language in widget.languages)
                    GriotChip(
                      label: language,
                      selected: _query.language == language,
                      onTap: () => setState(
                        () => _query = _query.copyWith(language: language),
                      ),
                    ),
                ],
              ),
            ],
            const SizedBox(height: 12),
            Text(l.griotDuration, style: section()),
            const SizedBox(height: 6),
            Wrap(
              runSpacing: 6,
              children: [
                for (final d in GriotDuration.values)
                  GriotChip(
                    label: griotDurationLabel(l, d),
                    selected: _query.duration == d,
                    onTap: () => setState(
                      () => _query = _query.duration == d
                          ? _query.copyWith(clearDuration: true)
                          : _query.copyWith(duration: d),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 16),
            ModuleActionButton(
              key: const Key('griot-sheet-apply'),
              label: l.griotShowEpisodes(count),
              onPressed: () => Navigator.of(context).pop(_query),
            ),
          ],
        ),
      ),
    );
  }
}
