import 'griot_models.dart';

/// Le tri d'une liste d'épisodes (Griot 5).
enum GriotSort { episodeOrder, recent, popular, shortest }

/// Les tranches de durée (Griot 3 et 5).
enum GriotDuration { short, medium, long }

/// Ce que la personne a choisi dans « Trier et filtrer » ou la recherche.
class GriotQuery {
  const GriotQuery({
    this.text = '',
    this.sort = GriotSort.episodeOrder,
    this.language,
    this.duration,
  });

  final String text;
  final GriotSort sort;

  /// `null` : toutes les langues.
  final String? language;

  /// `null` : toutes les durées.
  final GriotDuration? duration;

  bool get isDefault =>
      text.trim().isEmpty &&
      sort == GriotSort.episodeOrder &&
      language == null &&
      duration == null;

  GriotQuery copyWith({
    String? text,
    GriotSort? sort,
    String? language,
    bool clearLanguage = false,
    GriotDuration? duration,
    bool clearDuration = false,
  }) => GriotQuery(
    text: text ?? this.text,
    sort: sort ?? this.sort,
    language: clearLanguage ? null : (language ?? this.language),
    duration: clearDuration ? null : (duration ?? this.duration),
  );
}

/// Sans accents ni casse : « Éwé » se trouve en tapant « ewe ».
String griotFold(String value) {
  const from = 'àâäáãåçèéêëìíîïñòóôöõùúûüýÿœæɖɛƒɣŋɔʋ';
  const to = 'aaaaaaceeeeiiiinooooouuuuyyoedefgnov';
  final buffer = StringBuffer();
  for (final rune in value.toLowerCase().runes) {
    final char = String.fromCharCode(rune);
    final index = from.indexOf(char);
    buffer.write(index >= 0 ? to[index] : char);
  }
  return buffer.toString();
}

bool _matchesText(GriotEpisode e, String text) {
  final needle = griotFold(text.trim());
  if (needle.isEmpty) return true;
  final haystack = griotFold(
    [
      e.title,
      e.seriesTitle ?? '',
      e.category ?? '',
      e.language ?? '',
      ...e.keywords,
    ].join(' '),
  );
  return needle.split(RegExp(r'\s+')).every(haystack.contains);
}

bool _matchesDuration(GriotEpisode e, GriotDuration? duration) {
  if (duration == null) return true;
  final seconds = e.durationSeconds;
  if (seconds == null || seconds <= 0) return false;
  return switch (duration) {
    GriotDuration.short => seconds < 180,
    GriotDuration.medium => seconds >= 180 && seconds <= 600,
    GriotDuration.long => seconds > 600,
  };
}

/// Filtre puis trie [episodes] selon [query].
List<GriotEpisode> griotApply(List<GriotEpisode> episodes, GriotQuery query) {
  final language = query.language == null ? null : griotFold(query.language!);
  final result = episodes.where((e) {
    if (!_matchesText(e, query.text)) return false;
    if (language != null && griotFold(e.language ?? '') != language) {
      return false;
    }
    return _matchesDuration(e, query.duration);
  }).toList();
  int byOrder(GriotEpisode a, GriotEpisode b) {
    if (a.seriesId != b.seriesId) return a.seriesId.compareTo(b.seriesId);
    if (a.number != b.number) return a.number.compareTo(b.number);
    return a.id.compareTo(b.id);
  }

  result.sort(switch (query.sort) {
    GriotSort.episodeOrder => byOrder,
    GriotSort.recent => (a, b) {
      final da = a.publishedAt, db = b.publishedAt;
      if (da == null && db == null) return b.id.compareTo(a.id);
      if (da == null) return 1;
      if (db == null) return -1;
      final c = db.compareTo(da);
      return c != 0 ? c : b.id.compareTo(a.id);
    },
    GriotSort.popular => (a, b) {
      final c = b.viewsCount.compareTo(a.viewsCount);
      return c != 0 ? c : byOrder(a, b);
    },
    GriotSort.shortest => (a, b) {
      final da = a.durationSeconds ?? 1 << 30, db = b.durationSeconds ?? 1 << 30;
      final c = da.compareTo(db);
      return c != 0 ? c : byOrder(a, b);
    },
  });
  return result;
}

/// Les séries dont le titre, la catégorie ou un épisode répond à [text]
/// (Griot 3 : « 1 série et 4 épisodes »).
List<GriotSeries> griotMatchingSeries(GriotCatalog catalog, String text) {
  final needle = griotFold(text.trim());
  if (needle.isEmpty) return const [];
  return catalog.series.where((s) {
    final label = griotFold('${s.title} ${s.categoryLabel}');
    return needle.split(RegExp(r'\s+')).every(label.contains);
  }).toList();
}
