import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_radius.dart';
import '../../../l10n/app_localizations.dart';
import '../../modules/shared/module_ui.dart';
import '../data/griot_models.dart';
import '../data/griot_providers.dart';
import '../data/griot_query.dart';
import 'griot_series_screen.dart';
import 'griot_widgets.dart';

/// « Encore 1 min 40 » : le temps restant d'un épisode commencé.
String griotRemaining(L l, int seconds) {
  final minutes = seconds ~/ 60;
  final rest = seconds % 60;
  if (minutes == 0) return l.griotRemainingMinSec(0, rest);
  return rest == 0
      ? l.griotRemainingMin(minutes)
      : l.griotRemainingMinSec(minutes, rest);
}

/// Griot · 2 (maquette p.98, évolution du 28 déc.) : le champ de recherche,
/// la reprise de la lecture en tête, les catégories avec leur nombre
/// d'épisodes, puis une rangée par série et les nouveautés.
class GriotHomeV2 extends ConsumerStatefulWidget {
  const GriotHomeV2({super.key, required this.catalog});

  final GriotCatalog catalog;

  @override
  ConsumerState<GriotHomeV2> createState() => _GriotHomeV2State();
}

class _GriotHomeV2State extends ConsumerState<GriotHomeV2> {
  /// La catégorie choisie, ou `null` pour « Tout ».
  String? _category;

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final catalog = widget.catalog;
    final resume = catalog.episode(catalog.continueEpisodeId);
    final categories = catalog.categories;
    final series = catalog.series
        .where((s) => _category == null || s.categoryLabel == _category)
        .toList();
    return RefreshIndicator(
      onRefresh: () async => ref.refresh(griotCatalogProvider.future),
      child: ListView(
        key: const Key('griot-v2-home'),
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
        children: [
          _SearchField(
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const GriotSearchScreen()),
            ),
          ),
          if (resume != null) ...[
            const SizedBox(height: 12),
            _ResumeCard(episode: resume),
          ],
          if (categories.length > 1) ...[
            const SizedBox(height: 12),
            SizedBox(
              height: 40,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  GriotChip(
                    label: l.griotAll,
                    selected: _category == null,
                    onTap: () => setState(() => _category = null),
                  ),
                  for (final c in categories)
                    GriotChip(
                      label: '${c.label} · ${c.count}',
                      selected: _category == c.label,
                      onTap: () => setState(() => _category = c.label),
                    ),
                ],
              ),
            ),
          ],
          if (catalog.isEmpty)
            Padding(
              padding: const EdgeInsets.all(32),
              child: Text(
                l.griotEmpty,
                textAlign: TextAlign.center,
                style: TextStyle(color: AppColors.textSecondary),
              ),
            ),
          for (final s in series)
            _Row(
              title: s.title,
              episodes: catalog.seriesEpisodes(s.id),
              onSeeAll: () => Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => GriotSeriesScreen(seriesId: s.id),
                ),
              ),
            ),
          if (_category == null && catalog.episodes.length > 1)
            _Row(
              title: l.griotNewest,
              episodes: catalog.episodes.take(10).toList(),
              onSeeAll: () => Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => const GriotSearchScreen(
                    initialSort: GriotSort.recent,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _SearchField extends StatelessWidget {
  const _SearchField({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    return Material(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(24),
      child: InkWell(
        key: const Key('griot-search-field'),
        borderRadius: BorderRadius.circular(24),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: AppColors.border),
          ),
          child: Row(
            children: [
              Icon(Icons.search, size: 20, color: AppColors.textSecondary),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  l.griotSearchHint,
                  style: TextStyle(color: AppColors.textSecondary),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// « Reprendre » : l'épisode commencé (avec le temps restant), ou le suivant
/// de la série quand le dernier est « Vu ».
class _ResumeCard extends StatelessWidget {
  const _ResumeCard({required this.episode});

  final GriotEpisode episode;

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final remaining = episode.remainingSeconds;
    final detail = [
      if (episode.inProgress && remaining != null) griotRemaining(l, remaining),
      if (!episode.inProgress) l.griotEpisodeNumber(episode.number),
      ?episode.seriesTitle,
    ].join(' · ');
    return Material(
      color: griotInk,
      borderRadius: BorderRadius.circular(AppRadius.lg),
      child: InkWell(
        key: const Key('griot-resume-card'),
        borderRadius: BorderRadius.circular(AppRadius.lg),
        onTap: () => openGriotEpisode(context, episode),
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Row(
            children: [
              GriotThumb(
                episode: episode,
                width: 96,
                height: 60,
                showProgress: true,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      (episode.inProgress ? l.griotResumeKicker : l.griotUpNext)
                          .toUpperCase(),
                      style: const TextStyle(
                        color: Color(0xFFD9A441),
                        fontSize: 10.5,
                        letterSpacing: 1,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      episode.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      detail,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Color(0xFFE9DCCB),
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Une rangée : le titre, « Tout voir », les épisodes en vignettes.
class _Row extends StatelessWidget {
  const _Row({
    required this.title,
    required this.episodes,
    required this.onSeeAll,
  });

  final String title;
  final List<GriotEpisode> episodes;
  final VoidCallback onSeeAll;

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    if (episodes.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(top: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontFamily: 'Outfit',
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              TextButton(
                onPressed: onSeeAll,
                child: Text(
                  l.homeSeeAll,
                  style: const TextStyle(
                    color: griotOcre,
                    decoration: TextDecoration.underline,
                    decorationColor: griotOcre,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(
            height: 132,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [for (final e in episodes) GriotEpisodeCard(episode: e)],
            ),
          ),
        ],
      ),
    );
  }
}

/// Griot · 3 (évolution) : la recherche sur les titres, les séries, les
/// langues et les mots-clés, avec ses filtres (langue, durée).
class GriotSearchScreen extends ConsumerStatefulWidget {
  const GriotSearchScreen({super.key, this.initialSort = GriotSort.episodeOrder});

  final GriotSort initialSort;

  @override
  ConsumerState<GriotSearchScreen> createState() => _GriotSearchScreenState();
}

class _GriotSearchScreenState extends ConsumerState<GriotSearchScreen> {
  final _controller = TextEditingController();
  late GriotQuery _query = GriotQuery(sort: widget.initialSort);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _pickLanguage(List<String> languages) async {
    final l = L.of(context);
    final picked = await showModalBottomSheet<String>(
      context: context,
      builder: (context) => SafeArea(
        child: ListView(
          shrinkWrap: true,
          children: [
            ListTile(
              title: Text(l.griotAllLanguages),
              onTap: () => Navigator.of(context).pop(''),
            ),
            for (final language in languages)
              ListTile(
                title: Text(language),
                onTap: () => Navigator.of(context).pop(language),
              ),
          ],
        ),
      ),
    );
    if (picked == null) return;
    setState(
      () => _query = picked.isEmpty
          ? _query.copyWith(clearLanguage: true)
          : _query.copyWith(language: picked),
    );
  }

  Future<void> _pickDuration() async {
    final l = L.of(context);
    final picked = await showModalBottomSheet<GriotDuration?>(
      context: context,
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (final d in GriotDuration.values)
              ListTile(
                title: Text(griotDurationLabel(l, d)),
                onTap: () => Navigator.of(context).pop(d),
              ),
          ],
        ),
      ),
    );
    setState(
      () => _query = picked == null
          ? _query.copyWith(clearDuration: true)
          : _query.copyWith(duration: picked),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final catalog = ref.watch(griotCatalogProvider).valueOrNull;
    final episodes = catalog == null
        ? const <GriotEpisode>[]
        : griotApply(catalog.episodes, _query);
    final series = catalog == null || _query.text.trim().isEmpty
        ? const <GriotSeries>[]
        : griotMatchingSeries(catalog, _query.text);
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(4, 4, 12, 0),
              child: Row(
                children: [
                  const BackButton(),
                  Expanded(
                    child: TextField(
                      key: const Key('griot-search-input'),
                      controller: _controller,
                      autofocus: true,
                      textInputAction: TextInputAction.search,
                      onChanged: (value) =>
                          setState(() => _query = _query.copyWith(text: value)),
                      decoration: InputDecoration(
                        hintText: l.griotSearchHint,
                        prefixIcon: const Icon(Icons.search),
                        suffixIcon: _controller.text.isEmpty
                            ? null
                            : IconButton(
                                tooltip: l.griotSearchClear,
                                icon: const Icon(Icons.close),
                                onPressed: () => setState(() {
                                  _controller.clear();
                                  _query = _query.copyWith(text: '');
                                }),
                              ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(24),
                          borderSide: const BorderSide(color: griotOcre),
                        ),
                        isDense: true,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 48,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
                children: [
                  GriotChip(
                    label: _query.language ?? l.griotAllLanguages,
                    selected: _query.language != null,
                    onTap: () => _pickLanguage(catalog?.languages ?? const []),
                  ),
                  GriotChip(
                    label: _query.duration == null
                        ? l.griotDuration
                        : griotDurationLabel(l, _query.duration!),
                    selected: _query.duration != null,
                    onTap: _pickDuration,
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
                children: [
                  if (!_query.isDefault)
                    Text(
                      l.griotSearchSummary(
                        l.griotSearchSeries(series.length),
                        l.griotEpisodesCount(episodes.length),
                      ),
                      style: TextStyle(
                        fontSize: 12,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  for (final s in series)
                    Padding(
                      padding: const EdgeInsets.only(top: 10),
                      child: ModuleCard(
                        backgroundColor: const Color(0xFFE3F1F3),
                        onTap: () => Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => GriotSeriesScreen(seriesId: s.id),
                          ),
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.list_rounded, color: griotOcre),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    s.title,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  Text(
                                    l.griotSeriesLabel(
                                      l.griotEpisodesCount(s.episodesCount),
                                    ),
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: AppColors.textSecondary,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const Icon(Icons.chevron_right),
                          ],
                        ),
                      ),
                    ),
                  for (final e in episodes) GriotEpisodeTile(episode: e),
                  if (episodes.isEmpty && series.isEmpty)
                    Padding(
                      padding: const EdgeInsets.all(24),
                      child: Text(
                        l.griotSearchEmpty,
                        textAlign: TextAlign.center,
                        style: TextStyle(color: AppColors.textSecondary),
                      ),
                    ),
                  const SizedBox(height: 12),
                  Text(
                    l.griotSearchNote,
                    style: TextStyle(
                      fontSize: 11.5,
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

/// « Ma liste » : les épisodes mis de côté (Griot 6), du plus récent ajout
/// au plus ancien.
class GriotMyListScreen extends ConsumerWidget {
  const GriotMyListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = L.of(context);
    final catalog = ref.watch(griotCatalogProvider).valueOrNull;
    final episodes = [
      for (final id in catalog?.myList ?? const <int>[]) ?catalog!.episode(id),
    ];
    return ModuleScaffold(
      title: l.griotMyList,
      subtitle: l.griotTitle,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 32),
        children: [
          if (episodes.isEmpty)
            Padding(
              padding: const EdgeInsets.all(32),
              child: Text(
                l.griotMyListEmpty,
                textAlign: TextAlign.center,
                style: TextStyle(color: AppColors.textSecondary),
              ),
            ),
          for (final e in episodes) GriotEpisodeTile(episode: e),
        ],
      ),
    );
  }
}

/// Le libellé d'une tranche de durée.
String griotDurationLabel(L l, GriotDuration duration) => switch (duration) {
  GriotDuration.short => l.griotDurationShort,
  GriotDuration.medium => l.griotDurationMedium,
  GriotDuration.long => l.griotDurationLong,
};
