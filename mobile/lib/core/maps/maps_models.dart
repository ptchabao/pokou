import 'package:latlong2/latlong.dart';

/// Ce que la console a réglé (page « Google Maps »), lu par `GET /maps/config`.
///
/// Sans clé, sans réseau ou interrupteur éteint : [MapsConfig.off], et les
/// écrans gardent exactement leurs cartes actuelles (OpenStreetMap, ligne
/// droite).
class MapsConfig {
  const MapsConfig({required this.google, required this.places, this.tiles});

  static const off = MapsConfig(google: false, places: false);

  /// Itinéraires Google (Routes API) par notre serveur.
  final bool google;

  /// Recherche d'adresse Google (Places API) par notre serveur.
  final bool places;

  /// Les tuiles Google (Map Tiles API) ; null : tuiles OpenStreetMap.
  final GoogleTiles? tiles;

  factory MapsConfig.fromJson(Map<String, dynamic> json) => MapsConfig(
    google: json['google'] as bool? ?? false,
    places: json['places'] as bool? ?? false,
    tiles: json['tiles'] is Map
        ? GoogleTiles.fromJson((json['tiles'] as Map).cast<String, dynamic>())
        : null,
  );
}

/// Une session de la Map Tiles API (roadmap 2D) et la clé des tuiles,
/// restreinte à cette seule API par la console.
class GoogleTiles {
  const GoogleTiles({
    required this.urlTemplate,
    required this.viewportUrl,
    required this.session,
    required this.key,
    this.headers = const {},
    this.maxZoom = 20,
  });

  final String urlTemplate;
  final String viewportUrl;
  final String session;
  final String key;
  final Map<String, String> headers;
  final int maxZoom;

  factory GoogleTiles.fromJson(Map<String, dynamic> json) => GoogleTiles(
    urlTemplate: json['url_template'] as String,
    viewportUrl: json['viewport_url'] as String? ?? '',
    session: json['session'] as String,
    key: json['key'] as String,
    headers: {
      for (final e in ((json['headers'] as Map?) ?? const {}).entries)
        e.key as String: e.value as String,
    },
    maxZoom: json['max_zoom'] as int? ?? 20,
  );
}

/// Une course sur la carte : `honam`, `livraison` ou `grocery`, et son id.
class RideRef {
  const RideRef(this.kind, this.id);

  final String kind;
  final int id;

  @override
  bool operator ==(Object other) =>
      other is RideRef && other.kind == kind && other.id == id;

  @override
  int get hashCode => Object.hash(kind, id);
}

/// Un repère de la course : le coursier, le retrait ou la remise.
class MapStop {
  const MapStop(this.kind, this.point);

  /// `courier`, `pickup` ou `dropoff`.
  final String kind;
  final LatLng point;

  factory MapStop.fromJson(Map<String, dynamic> json) => MapStop(
    json['kind'] as String,
    LatLng((json['lat'] as num).toDouble(), (json['lng'] as num).toDouble()),
  );
}

/// Le tracé d'une course pour la personne qui la regarde (`POST /maps/route`).
class RideRoute {
  const RideRoute({
    required this.provider,
    required this.stops,
    required this.path,
    this.role,
    this.transport,
    this.next,
    this.polyline,
    this.distanceM,
    this.durationS,
    this.reason,
  });

  /// `google` (tracé de la route), `straight` (ligne droite) ou `none`.
  final String provider;
  final String? reason;
  final String? role;
  final String? transport;
  final List<MapStop> stops;
  final List<LatLng> path;
  final MapStop? next;
  final String? polyline;
  final int? distanceM;
  final int? durationS;

  bool get isGoogle => provider == 'google' && polyline != null;

  factory RideRoute.fromJson(Map<String, dynamic> json) => RideRoute(
    provider: json['provider'] as String? ?? 'none',
    reason: json['reason'] as String?,
    role: json['role'] as String?,
    transport: json['transport'] as String?,
    stops: [
      for (final s in (json['stops'] as List? ?? const []))
        MapStop.fromJson((s as Map).cast<String, dynamic>()),
    ],
    path: [
      for (final p in (json['path'] as List? ?? const []))
        LatLng(((p as List)[0] as num).toDouble(), (p[1] as num).toDouble()),
    ],
    next: json['next'] is Map
        ? MapStop.fromJson((json['next'] as Map).cast<String, dynamic>())
        : null,
    polyline: json['polyline'] as String?,
    distanceM: (json['distance_m'] as num?)?.round(),
    durationS: (json['duration_s'] as num?)?.round(),
  );
}

/// Une proposition d'adresse : Google (à préciser par son `placeId`) ou
/// OpenStreetMap (position déjà connue).
class PlaceSuggestion {
  const PlaceSuggestion({
    required this.label,
    this.secondary,
    this.placeId,
    this.lat,
    this.lng,
    this.countryCode,
  });

  final String label;
  final String? secondary;
  final String? placeId;
  final double? lat;
  final double? lng;
  final String? countryCode;

  factory PlaceSuggestion.fromJson(Map<String, dynamic> json) =>
      PlaceSuggestion(
        label: json['label'] as String? ?? '',
        secondary: json['secondary'] as String?,
        placeId: json['place_id'] as String?,
        lat: (json['lat'] as num?)?.toDouble(),
        lng: (json['lng'] as num?)?.toDouble(),
        countryCode: json['country_code'] as String?,
      );
}

/// Un lieu choisi : son libellé et sa position.
class MapPlace {
  const MapPlace({
    required this.label,
    required this.lat,
    required this.lng,
    this.address,
    this.countryCode,
  });

  final String label;
  final String? address;
  final double lat;
  final double lng;
  final String? countryCode;

  factory MapPlace.fromJson(Map<String, dynamic> json) => MapPlace(
    label: json['label'] as String? ?? '',
    address: json['address'] as String?,
    lat: (json['lat'] as num).toDouble(),
    lng: (json['lng'] as num).toDouble(),
    countryCode: json['country_code'] as String?,
  );
}
