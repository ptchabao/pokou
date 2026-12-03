import 'dart:convert';

import '../../../core/crypto/media_cipher.dart';

/// Filtre de couleur d'une photo ou d'une vidéo de statut.
///
/// Pour une photo, il est INCRUSTÉ dans l'image avant chiffrement (tous les
/// lecteurs voient la même chose, même une ancienne version). Pour une vidéo
/// ou un GIF — qu'on ne sait pas réencoder simplement sur le téléphone — il
/// voyage dans le contenu chiffré et s'applique à l'affichage.
enum StatusFilter {
  none('none'),
  warm('warm'),
  cool('cool'),
  mono('mono'),
  sepia('sepia');

  const StatusFilter(this.wire);
  final String wire;

  static StatusFilter fromWire(Object? raw) => StatusFilter.values.firstWhere(
    (value) => value.wire == raw,
    orElse: () => StatusFilter.none,
  );

  /// Matrice 4×5 de `ColorFilter.matrix` — `null` pour « aucun ».
  List<double>? get matrix => switch (this) {
    StatusFilter.none => null,
    StatusFilter.warm => const [
      1.10, 0, 0, 0, 12, //
      0, 1.02, 0, 0, 4, //
      0, 0, 0.88, 0, -6, //
      0, 0, 0, 1, 0,
    ],
    StatusFilter.cool => const [
      0.90, 0, 0, 0, -6, //
      0, 1.0, 0, 0, 2, //
      0, 0, 1.12, 0, 14, //
      0, 0, 0, 1, 0,
    ],
    StatusFilter.mono => const [
      0.2126, 0.7152, 0.0722, 0, 0, //
      0.2126, 0.7152, 0.0722, 0, 0, //
      0.2126, 0.7152, 0.0722, 0, 0, //
      0, 0, 0, 1, 0,
    ],
    StatusFilter.sepia => const [
      0.393, 0.769, 0.189, 0, 0, //
      0.349, 0.686, 0.168, 0, 0, //
      0.272, 0.534, 0.131, 0, 0, //
      0, 0, 0, 1, 0,
    ],
  };
}

/// Un texte posé par-dessus une photo ou une vidéo. Position et taille sont
/// RELATIVES au cadre du média (0–1) : le statut se lit sur des écrans de
/// toutes tailles, une position en pixels ne voudrait rien dire ailleurs.
class StatusOverlay {
  const StatusOverlay({
    required this.text,
    this.x = 0.5,
    this.y = 0.45,
    this.color = 0xFFFFFFFF,
    this.size = 0.08,
  });

  final String text;

  /// Centre du texte, en fraction de la largeur / hauteur du média.
  final double x;
  final double y;

  /// ARGB.
  final int color;

  /// Taille de police en fraction de la LARGEUR du média.
  final double size;

  StatusOverlay copyWith({
    String? text,
    double? x,
    double? y,
    int? color,
    double? size,
  }) => StatusOverlay(
    text: text ?? this.text,
    x: x ?? this.x,
    y: y ?? this.y,
    color: color ?? this.color,
    size: size ?? this.size,
  );

  Map<String, dynamic> toJson() => {
    't': text,
    'x': x,
    'y': y,
    'c': color,
    's': size,
  };

  static StatusOverlay? tryFromJson(Object? json) {
    if (json is! Map || json['t'] is! String) return null;
    final text = (json['t'] as String).trim();
    if (text.isEmpty) return null;
    double clamp(Object? v, double fallback, double lo, double hi) =>
        v is num ? v.toDouble().clamp(lo, hi) : fallback;
    return StatusOverlay(
      text: text.length > 200 ? text.substring(0, 200) : text,
      x: clamp(json['x'], 0.5, 0, 1),
      y: clamp(json['y'], 0.45, 0, 1),
      color: json['c'] is int ? json['c'] as int : 0xFFFFFFFF,
      size: clamp(json['s'], 0.08, 0.03, 0.25),
    );
  }
}

/// Ce que l'affichage doit appliquer au média : filtre, texte superposé,
/// rapport largeur/hauteur (pour placer le texte sur le cadre réel du média
/// avant même qu'il soit chargé).
class StatusEffects {
  const StatusEffects({
    this.filter = StatusFilter.none,
    this.overlay,
    this.aspectRatio,
  });

  final StatusFilter filter;
  final StatusOverlay? overlay;
  final double? aspectRatio;

  bool get isEmpty => filter == StatusFilter.none && overlay == null;

  Map<String, dynamic> toJson() => {
    if (filter != StatusFilter.none) 'f': filter.wire,
    if (overlay != null) 'o': overlay!.toJson(),
    if (aspectRatio != null) 'ar': aspectRatio,
  };

  static StatusEffects? tryFromJson(Object? json) {
    if (json is! Map) return null;
    final ratio = json['ar'];
    return StatusEffects(
      filter: StatusFilter.fromWire(json['f']),
      overlay: StatusOverlay.tryFromJson(json['o']),
      aspectRatio: ratio is num && ratio > 0.05 && ratio < 20
          ? ratio.toDouble()
          : null,
    );
  }
}

/// L'extrait musical d'un statut photo : la clé du fichier audio chiffré, et
/// la fenêtre lue (≤ 30 s). Le fichier n'est pas recoupé sur le téléphone
/// — il n'y a pas d'encodeur audio embarqué —, c'est la LECTURE qui est
/// bornée à la fenêtre.
class StatusAudioClip {
  const StatusAudioClip({
    required this.key,
    this.start = Duration.zero,
    this.duration = maxDuration,
  });

  static const maxDuration = Duration(seconds: 30);

  final MediaKey key;
  final Duration start;
  final Duration duration;

  Map<String, dynamic> toJson() => {
    'k': key.toJson(),
    's': start.inMilliseconds,
    'd': duration.inMilliseconds,
  };

  static StatusAudioClip? tryFromJson(Object? json) {
    if (json is! Map) return null;
    final key = MediaKey.tryFromJson(json['k']);
    if (key == null) return null;
    final start = json['s'] is int ? json['s'] as int : 0;
    final length = json['d'] is int
        ? json['d'] as int
        : maxDuration.inMilliseconds;
    return StatusAudioClip(
      key: key,
      start: Duration(milliseconds: start < 0 ? 0 : start),
      duration: Duration(
        milliseconds: length.clamp(1000, maxDuration.inMilliseconds),
      ),
    );
  }
}

/// Le clair d'un statut sk1 : TOUT ce qui le décrit voyage ici, chiffré une
/// fois avec la clé du statut — texte, clé du média, extrait audio, effets.
class StatusContent {
  const StatusContent({this.text, this.media, this.audio, this.effects});

  static const format = 'pokou-status-v2';

  /// Statut TEXTE : le texte encodé avec son style (StatusTextStyle) ;
  /// statut média : la légende.
  final String? text;
  final MediaKey? media;
  final StatusAudioClip? audio;
  final StatusEffects? effects;

  String encode() => jsonEncode({
    'pokou': format,
    if (text != null && text!.trim().isNotEmpty) 't': text,
    if (media != null) 'm': media!.toJson(),
    if (audio != null) 'a': audio!.toJson(),
    if (effects != null && !(effects!.isEmpty && effects!.aspectRatio == null))
      'fx': effects!.toJson(),
  });

  /// Lève [FormatException] si le clair n'est pas un contenu de statut.
  static StatusContent decode(String plaintext) {
    final json = jsonDecode(plaintext);
    if (json is! Map || json['pokou'] != format) {
      throw const FormatException('Contenu de statut v2 inconnu');
    }
    final rawMedia = json['m'];
    final media = rawMedia == null ? null : MediaKey.tryFromJson(rawMedia);
    if (rawMedia != null && media == null) {
      throw const FormatException('Clé de média de statut illisible');
    }
    return StatusContent(
      text: json['t'] is String ? json['t'] as String : null,
      media: media,
      audio: StatusAudioClip.tryFromJson(json['a']),
      effects: StatusEffects.tryFromJson(json['fx']),
    );
  }
}
