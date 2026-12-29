import '../../../core/media/media_repository.dart';

/// Un épisode Griot publié (les séries Pokou en vidéo, pour tous les âges).
///
/// La vidéo est soit un fichier téléversé depuis la console ([video]), soit un
/// lien YouTube ([youtubeUrl]) ; la vignette est celle de l'épisode ou, à
/// défaut, celle de sa série.
///
/// Griot 2 à 6 (maquette du 28 déc.) : catégorie, langue, mots-clés, nombre
/// de vues, et pour la personne connectée la reprise ([positionSeconds]),
/// « Vu » ([watched]) et « Ma liste » ([inMyList]).
class GriotEpisode {
  const GriotEpisode({
    required this.id,
    required this.seriesId,
    required this.seriesTitle,
    required this.number,
    required this.title,
    this.description,
    this.thumbnail,
    this.video,
    this.youtubeUrl,
    this.durationSeconds,
    this.publishedAt,
    this.category,
    this.language,
    this.keywords = const [],
    this.viewsCount = 0,
    this.positionSeconds = 0,
    this.watched = false,
    this.started = false,
    this.inMyList = false,
  });

  final int id;
  final int seriesId;
  final String? seriesTitle;
  final int number;
  final String title;
  final String? description;
  final MediaMeta? thumbnail;
  final MediaMeta? video;
  final String? youtubeUrl;
  final int? durationSeconds;
  final DateTime? publishedAt;
  final String? category;
  final String? language;
  final List<String> keywords;
  final int viewsCount;

  /// Où la personne s'est arrêtée (0 : pas commencé, ou déjà « Vu »).
  final int positionSeconds;

  /// « Vu » : lu jusqu'au bout (ou ouvert dans YouTube).
  final bool watched;

  /// Une progression existe pour la personne.
  final bool started;
  final bool inMyList;

  /// Commencé, pas fini : « en cours ».
  bool get inProgress => started && !watched && positionSeconds > 0;

  /// La part lue, de 0 à 1, pour la barre sous la vignette.
  double get progressRatio {
    if (watched) return 1;
    final total = durationSeconds ?? 0;
    if (total <= 0 || positionSeconds <= 0) return 0;
    return (positionSeconds / total).clamp(0.0, 1.0);
  }

  /// La durée en minutes, arrondie, ou `null` si elle n'est pas connue.
  int? get minutes => durationSeconds == null || durationSeconds! <= 0
      ? null
      : (durationSeconds! / 60).round().clamp(1, 9999);

  /// Le temps restant, en secondes (`null` sans durée connue).
  int? get remainingSeconds {
    final total = durationSeconds;
    if (total == null || total <= 0) return null;
    return (total - positionSeconds).clamp(0, total);
  }

  GriotEpisode copyWith({
    int? positionSeconds,
    bool? watched,
    bool? started,
    bool? inMyList,
  }) => GriotEpisode(
    id: id,
    seriesId: seriesId,
    seriesTitle: seriesTitle,
    number: number,
    title: title,
    description: description,
    thumbnail: thumbnail,
    video: video,
    youtubeUrl: youtubeUrl,
    durationSeconds: durationSeconds,
    publishedAt: publishedAt,
    category: category,
    language: language,
    keywords: keywords,
    viewsCount: viewsCount,
    positionSeconds: positionSeconds ?? this.positionSeconds,
    watched: watched ?? this.watched,
    started: started ?? this.started,
    inMyList: inMyList ?? this.inMyList,
  );

  factory GriotEpisode.fromJson(Map<String, dynamic> json) {
    MediaMeta? media(String key) {
      final raw = json[key];
      return raw is Map<String, dynamic> ? MediaMeta.fromJson(raw) : null;
    }

    final progress = json['progress'];
    final published = json['published_at'];
    return GriotEpisode(
      id: json['id'] as int,
      seriesId: json['series_id'] as int,
      seriesTitle: json['series_title'] as String?,
      number: json['number'] as int? ?? 1,
      title: json['title'] as String? ?? '',
      description: json['description'] as String?,
      thumbnail: media('thumbnail'),
      video: media('video'),
      youtubeUrl: json['youtube_url'] as String?,
      durationSeconds: json['duration_seconds'] as int?,
      publishedAt: published is String ? DateTime.tryParse(published) : null,
      category: json['category'] as String?,
      language: json['language'] as String?,
      keywords: [
        for (final k in (json['keywords'] as List?) ?? const [])
          if (k is String) k,
      ],
      viewsCount: json['views_count'] as int? ?? 0,
      positionSeconds: progress is Map<String, dynamic>
          ? progress['position_seconds'] as int? ?? 0
          : 0,
      watched: progress is Map<String, dynamic> &&
          progress['completed'] == true,
      started: progress is Map<String, dynamic>,
      inMyList: json['in_my_list'] == true,
    );
  }
}

class GriotSeries {
  const GriotSeries({
    required this.id,
    required this.title,
    this.description,
    this.episodesCount = 0,
    this.category,
  });

  final int id;
  final String title;
  final String? description;
  final int episodesCount;

  /// La catégorie (Griot 2) ; à défaut, le titre de la série.
  final String? category;

  String get categoryLabel =>
      (category?.trim().isNotEmpty ?? false) ? category!.trim() : title;

  factory GriotSeries.fromJson(Map<String, dynamic> json) => GriotSeries(
    id: json['id'] as int,
    title: json['title'] as String? ?? '',
    description: json['description'] as String?,
    episodesCount: json['episodes_count'] as int? ?? 0,
    category: json['category'] as String?,
  );
}

class GriotCatalog {
  const GriotCatalog({
    this.series = const [],
    this.episodes = const [],
    this.v2 = false,
    this.continueEpisodeId,
    this.myList = const [],
  });

  final List<GriotSeries> series;

  /// Du plus récent au plus ancien.
  final List<GriotEpisode> episodes;

  /// Griot 2 à 6 ouvert (interrupteur `griot_v2` de la console). `false` :
  /// Griot 1, tel qu'en production le 28 déc.
  final bool v2;

  /// « Reprendre » : l'épisode commencé, ou le suivant de sa série.
  final int? continueEpisodeId;

  /// « Ma liste », du plus récent ajout au plus ancien.
  final List<int> myList;

  bool get isEmpty => episodes.isEmpty;

  GriotEpisode? episode(int? id) {
    if (id == null) return null;
    for (final e in episodes) {
      if (e.id == id) return e;
    }
    return null;
  }

  GriotSeries? seriesById(int id) {
    for (final s in series) {
      if (s.id == id) return s;
    }
    return null;
  }

  /// Les épisodes d'une série, dans l'ordre (épisode 1, 2, 3…).
  List<GriotEpisode> seriesEpisodes(int seriesId) =>
      episodes.where((e) => e.seriesId == seriesId).toList()
        ..sort((a, b) => a.number != b.number
            ? a.number.compareTo(b.number)
            : a.id.compareTo(b.id));

  /// L'épisode suivant dans la série, ou `null` au dernier.
  GriotEpisode? nextInSeries(GriotEpisode episode) {
    final list = seriesEpisodes(episode.seriesId);
    final index = list.indexWhere((e) => e.id == episode.id);
    return index >= 0 && index + 1 < list.length ? list[index + 1] : null;
  }

  /// L'épisode à reprendre dans une série : le premier en cours, sinon le
  /// premier pas encore « Vu » (le premier épisode si rien n'est commencé).
  GriotEpisode? resumeInSeries(int seriesId) {
    final list = seriesEpisodes(seriesId);
    if (list.isEmpty) return null;
    for (final e in list) {
      if (e.inProgress) return e;
    }
    for (final e in list) {
      if (!e.watched) return e;
    }
    return list.first;
  }

  /// Les catégories et leur nombre d'épisodes (Griot 2), dans l'ordre des
  /// séries.
  List<({String label, int count})> get categories {
    final counts = <String, int>{};
    for (final s in series) {
      final label = s.categoryLabel;
      counts[label] = (counts[label] ?? 0) + s.episodesCount;
    }
    return [for (final e in counts.entries) (label: e.key, count: e.value)];
  }

  /// Les langues présentes, pour les filtres (Griot 3 et 5).
  List<String> get languages {
    final seen = <String>{};
    for (final e in episodes) {
      final language = e.language?.trim();
      if (language != null && language.isNotEmpty) seen.add(language);
    }
    return seen.toList()..sort();
  }

  /// Une copie où l'épisode [id] est remplacé (après une action locale).
  GriotCatalog withEpisode(int id, GriotEpisode Function(GriotEpisode) update) {
    final episodesUpdated = [
      for (final e in episodes) e.id == id ? update(e) : e,
    ];
    final changed = episode(id);
    final list = [...myList];
    if (changed != null) {
      final after = update(changed);
      if (after.inMyList && !list.contains(id)) list.insert(0, id);
      if (!after.inMyList) list.remove(id);
    }
    return GriotCatalog(
      series: series,
      episodes: episodesUpdated,
      v2: v2,
      continueEpisodeId: continueEpisodeId,
      myList: list,
    );
  }

  factory GriotCatalog.fromJson(Map<String, dynamic> json) {
    final cont = json['continue'];
    return GriotCatalog(
      series: [
        for (final s in (json['series'] as List?) ?? const [])
          GriotSeries.fromJson(s as Map<String, dynamic>),
      ],
      episodes: [
        for (final e in (json['episodes'] as List?) ?? const [])
          GriotEpisode.fromJson(e as Map<String, dynamic>),
      ],
      v2: json['v2'] == true,
      continueEpisodeId: cont is Map<String, dynamic>
          ? cont['episode_id'] as int?
          : null,
      myList: [
        for (final id in (json['my_list'] as List?) ?? const [])
          if (id is int) id,
      ],
    );
  }
}
