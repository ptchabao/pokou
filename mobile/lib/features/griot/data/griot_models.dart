import '../../../core/media/media_repository.dart';

/// Un épisode Griot publié (les séries Pokou en vidéo, pour tous les âges).
///
/// La vidéo est soit un fichier téléversé depuis la console ([video]), soit un
/// lien YouTube ([youtubeUrl]) ; la vignette est celle de l'épisode ou, à
/// défaut, celle de sa série.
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

  /// La durée en minutes, arrondie, ou `null` si elle n'est pas connue.
  int? get minutes => durationSeconds == null || durationSeconds! <= 0
      ? null
      : (durationSeconds! / 60).round().clamp(1, 9999);

  factory GriotEpisode.fromJson(Map<String, dynamic> json) {
    MediaMeta? media(String key) {
      final raw = json[key];
      return raw is Map<String, dynamic> ? MediaMeta.fromJson(raw) : null;
    }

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
    );
  }
}

class GriotSeries {
  const GriotSeries({
    required this.id,
    required this.title,
    this.description,
    this.episodesCount = 0,
  });

  final int id;
  final String title;
  final String? description;
  final int episodesCount;

  factory GriotSeries.fromJson(Map<String, dynamic> json) => GriotSeries(
    id: json['id'] as int,
    title: json['title'] as String? ?? '',
    description: json['description'] as String?,
    episodesCount: json['episodes_count'] as int? ?? 0,
  );
}

class GriotCatalog {
  const GriotCatalog({this.series = const [], this.episodes = const []});

  final List<GriotSeries> series;

  /// Du plus récent au plus ancien.
  final List<GriotEpisode> episodes;

  bool get isEmpty => episodes.isEmpty;

  factory GriotCatalog.fromJson(Map<String, dynamic> json) => GriotCatalog(
    series: [
      for (final s in (json['series'] as List?) ?? const [])
        GriotSeries.fromJson(s as Map<String, dynamic>),
    ],
    episodes: [
      for (final e in (json['episodes'] as List?) ?? const [])
        GriotEpisode.fromJson(e as Map<String, dynamic>),
    ],
  );
}
