import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';
import 'package:latlong2/latlong.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../l10n/app_localizations.dart';
import '../theme/app_colors.dart';
import 'directions.dart';
import 'maps_models.dart';
import 'maps_repository.dart';
import 'polyline.dart';

/// La carte d'une course (Win Pokou : Honam Pharmacie, Honam Livraison,
/// Grocery ; et le suivi côté client).
///
/// - Fond de carte : les tuiles officielles Google (Map Tiles API, session et
///   clé des tuiles données par notre serveur) quand la console les a
///   réglées, sinon les tuiles OpenStreetMap ; une tuile Google refusée en
///   série fait repasser à OpenStreetMap sans rien casser.
/// - Le tracé : la route calculée par notre serveur (Routes API), sinon la
///   ligne droite d'aujourd'hui entre les mêmes étapes.
/// - Attribution : « Google Maps » et le copyright de la vue (viewport), ou
///   « © OpenStreetMap ».
///
/// La position affichée du coursier est celle que l'écran a déjà (son
/// téléphone pour le coursier, le suivi existant pour le client) : la carte
/// n'envoie aucune position et n'ajoute aucun suivi.
class RideMapView extends ConsumerStatefulWidget {
  const RideMapView({
    super.key,
    required this.ride,
    this.courierPosition,
    this.sendOrigin = false,
    this.requireGoogle = false,
    this.height = 220,
    this.bare = false,
    this.showSummary = true,
    this.actions,
  });

  final RideRef ride;

  /// La position du coursier connue de l'écran (marqueur en direct).
  final LatLng? courierPosition;

  /// Le coursier : sa position sert de départ au tracé.
  final bool sendOrigin;

  /// Lot 1 (Honam Pharmacie) : sans Google réglé dans la console, rien
  /// n'apparaît — l'écran reste exactement celui d'aujourd'hui.
  final bool requireGoogle;
  final double height;

  /// Sans carte ni marge autour (la carte plein-largeur du suivi client).
  final bool bare;
  final bool showSummary;

  /// Les boutons sous la carte, construits avec le tracé reçu.
  final Widget Function(BuildContext context, RideRoute? route)? actions;

  /// Faux dans les tests : aucune tuile chargée depuis le réseau.
  static bool showTiles = true;

  /// Un nouveau tracé au plus toutes les 3 min, et seulement si le coursier
  /// a bougé de plus de 300 m : le reste du temps, il avance sur le tracé
  /// déjà reçu (et le serveur garde ses tracés 2 min en cache).
  static const refreshEvery = Duration(minutes: 3);
  static const refreshDistanceM = 300.0;

  @override
  ConsumerState<RideMapView> createState() => _RideMapViewState();
}

class _RideMapViewState extends ConsumerState<RideMapView> {
  final _controller = MapController();
  RideRoute? _route;
  LatLng? _routeOrigin;
  DateTime? _routeAt;
  DateTime? _lastAttempt;
  bool _loading = false;
  bool _fitted = false;
  bool _mapReady = false;
  bool _googleTilesFailed = false;
  int _tileErrors = 0;
  String? _copyright;
  Timer? _viewportDebounce;

  @override
  void initState() {
    super.initState();
    unawaited(_load());
  }

  @override
  void didUpdateWidget(RideMapView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.ride != widget.ride) {
      _fitted = false;
      unawaited(_load());
      return;
    }
    final at = _routeAt;
    final here = widget.courierPosition;
    final from = _routeOrigin;
    if (at == null || here == null || _route!.path.isEmpty) {
      // Pas encore de tracé (position arrivée depuis, erreur) : un nouvel
      // essai toutes les 30 s au plus, même si l'écran se redessine.
      final last = _lastAttempt;
      if ((_route == null || here != null) &&
          (last == null ||
              DateTime.now().difference(last) >= const Duration(seconds: 30))) {
        unawaited(_load());
      }
      return;
    }
    final moved = from == null
        ? double.infinity
        : const Distance().as(LengthUnit.Meter, from, here);
    if (DateTime.now().difference(at) >= RideMapView.refreshEvery &&
        moved > RideMapView.refreshDistanceM) {
      unawaited(_load());
    }
  }

  @override
  void dispose() {
    _viewportDebounce?.cancel();
    _controller.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    if (_loading) return;
    _loading = true;
    _lastAttempt = DateTime.now();
    final origin = widget.courierPosition;
    try {
      final route = await ref
          .read(mapsRepositoryProvider)
          .route(widget.ride, origin: widget.sendOrigin ? origin : null);
      if (!mounted) return;
      setState(() {
        _route = route;
        _routeOrigin = origin ?? _courierStop(route);
        _routeAt = DateTime.now();
      });
      _fit();
    } catch (_) {
      // Hors ligne ou course finie : la carte garde ce qu'elle a.
    } finally {
      _loading = false;
    }
  }

  static LatLng? _courierStop(RideRoute? route) =>
      route?.stops.where((s) => s.kind == 'courier').firstOrNull?.point;

  List<LatLng> _points() {
    final route = _route;
    return [
      ?widget.courierPosition,
      for (final s in route?.stops ?? const <MapStop>[])
        if (s.kind != 'courier' || widget.courierPosition == null) s.point,
    ];
  }

  void _fit() {
    if (_fitted || !_mapReady) return;
    final points = _points();
    if (points.isEmpty) return;
    _fitted = true;
    if (points.length == 1) {
      _controller.move(points.first, 15);
    } else {
      _controller.fitCamera(
        CameraFit.coordinates(
          coordinates: points,
          padding: const EdgeInsets.all(36),
          maxZoom: 16,
        ),
      );
    }
  }

  void _onTileError(TileImage tile, Object error, StackTrace? stackTrace) {
    _tileErrors++;
    // Clé refusée, quota atteint : tout le fond repasse à OpenStreetMap.
    if (_tileErrors >= 6 && !_googleTilesFailed && mounted) {
      setState(() => _googleTilesFailed = true);
    }
  }

  void _scheduleViewport(GoogleTiles tiles) {
    _viewportDebounce?.cancel();
    _viewportDebounce = Timer(const Duration(milliseconds: 700), () async {
      if (!mounted || !_mapReady) return;
      final camera = _controller.camera;
      final b = camera.visibleBounds;
      final uri = Uri.parse(tiles.viewportUrl).replace(
        queryParameters: {
          'session': tiles.session,
          'zoom': camera.zoom.round().clamp(0, 22).toString(),
          'north': b.north.clamp(-89.9, 89.9).toStringAsFixed(5),
          'south': b.south.clamp(-89.9, 89.9).toStringAsFixed(5),
          'east': b.east.clamp(-179.9, 179.9).toStringAsFixed(5),
          'west': b.west.clamp(-179.9, 179.9).toStringAsFixed(5),
        },
      );
      try {
        final response = await http
            .get(uri, headers: {...tiles.headers, 'X-Goog-Api-Key': tiles.key})
            .timeout(const Duration(seconds: 6));
        if (response.statusCode != 200 || !mounted) return;
        final text =
            (jsonDecode(response.body) as Map<String, dynamic>)['copyright']
                as String?;
        if (text != null && text != _copyright) {
          setState(() => _copyright = text);
        }
      } catch (_) {
        // L'attribution « Google Maps » reste affichée.
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final config = ref.watch(mapsConfigProvider).valueOrNull;
    if (widget.requireGoogle && !(config?.google ?? false)) {
      return const SizedBox.shrink();
    }
    final l = L.of(context);
    final route = _route;
    final tiles = _googleTilesFailed ? null : config?.tiles;
    final points = _points();
    final map = SizedBox(
      height: widget.height,
      child: points.isEmpty
          ? Container(
              color: AppColors.surfaceElevated,
              alignment: Alignment.center,
              child: route == null
                  ? const SizedBox(
                      width: 22,
                      height: 22,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : Icon(Icons.map_outlined, color: AppColors.textSecondary),
            )
          : _map(context, l, route, tiles, points),
    );
    final summary = widget.showSummary ? _summary(context, l, route) : null;
    final actions = widget.actions?.call(context, route);
    if (widget.bare) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [map, ?summary, ?actions],
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ClipRRect(borderRadius: BorderRadius.circular(14), child: map),
        if (summary != null) ...[const SizedBox(height: 8), summary],
        if (actions != null) ...[const SizedBox(height: 8), actions],
      ],
    );
  }

  Widget? _summary(BuildContext context, L l, RideRoute? route) {
    final meters = route?.distanceM;
    if (route == null || meters == null) return null;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final km = NumberFormat.decimalPatternDigits(
      locale: locale,
      decimalDigits: 1,
    ).format(meters / 1000);
    final minutes = route.durationS == null
        ? null
        : (route.durationS! / 60).ceil().clamp(1, 999);
    final text = [
      minutes == null
          ? l.mapsDistance(km)
          : l.mapsDistanceDuration(km, minutes),
      if (!route.isGoogle) l.mapsAsTheCrowFlies,
      if (route.next != null)
        route.next!.kind == 'pickup' ? l.mapsNextPickup : l.mapsNextDropoff,
    ].join(' · ');
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: widget.bare ? 16 : 0),
      child: Row(
        children: [
          Icon(Icons.route_outlined, size: 18, color: AppColors.accentPrimary),
          const SizedBox(width: 6),
          Expanded(
            child: Text(
              text,
              style: TextStyle(fontSize: 13, color: AppColors.textSecondary),
            ),
          ),
        ],
      ),
    );
  }

  Widget _map(
    BuildContext context,
    L l,
    RideRoute? route,
    GoogleTiles? tiles,
    List<LatLng> points,
  ) {
    final line = route == null
        ? const <LatLng>[]
        : route.isGoogle
        ? decodePolyline(route.polyline!)
        : [
            ?widget.courierPosition,
            for (final (i, p) in route.path.indexed)
              if (i > 0 || widget.courierPosition == null) p,
          ];
    final pickupIcon = switch (widget.ride.kind) {
      'honam' => Icons.local_hospital,
      'grocery' => Icons.shopping_basket,
      _ => Icons.inventory_2,
    };
    return Stack(
      children: [
        FlutterMap(
          mapController: _controller,
          options: MapOptions(
            initialCenter: points.first,
            initialZoom: 15,
            maxZoom: 19,
            interactionOptions: const InteractionOptions(
              flags: InteractiveFlag.all & ~InteractiveFlag.rotate,
            ),
            onMapReady: () {
              _mapReady = true;
              _fit();
              if (tiles != null) _scheduleViewport(tiles);
            },
            onMapEvent: (event) {
              if (tiles != null &&
                  (event is MapEventMoveEnd ||
                      event is MapEventFlingAnimationEnd ||
                      event is MapEventDoubleTapZoomEnd ||
                      event is MapEventScrollWheelZoom)) {
                _scheduleViewport(tiles);
              }
            },
          ),
          children: [
            if (RideMapView.showTiles)
              tiles != null
                  ? TileLayer(
                      key: const ValueKey('google-tiles'),
                      urlTemplate: tiles.urlTemplate,
                      additionalOptions: {
                        'session': tiles.session,
                        'key': tiles.key,
                      },
                      maxNativeZoom: tiles.maxZoom,
                      tileProvider: NetworkTileProvider(headers: tiles.headers),
                      errorTileCallback: _onTileError,
                      userAgentPackageName: 'com.pokou.pokou',
                    )
                  : TileLayer(
                      key: const ValueKey('osm-tiles'),
                      urlTemplate:
                          'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                      userAgentPackageName: 'com.pokou.pokou',
                    ),
            if (line.length >= 2)
              PolylineLayer(
                polylines: [
                  Polyline(
                    points: line,
                    strokeWidth: route!.isGoogle ? 5 : 3,
                    color: AppColors.accentPrimary,
                    borderStrokeWidth: route.isGoogle ? 1.5 : 0,
                    borderColor: Colors.white,
                    pattern: route.isGoogle
                        ? const StrokePattern.solid()
                        : StrokePattern.dashed(segments: const [8, 6]),
                  ),
                ],
              ),
            MarkerLayer(
              markers: [
                for (final s in route?.stops ?? const <MapStop>[])
                  if (s.kind != 'courier')
                    _marker(
                      s.point,
                      s.kind == 'pickup' ? pickupIcon : Icons.location_on,
                      s.kind == 'pickup'
                          ? AppColors.feedbackSuccess
                          : AppColors.accentPrimaryDark,
                      s.kind == 'pickup' ? l.mapsPickup : l.mapsDropoff,
                    ),
                if ((widget.courierPosition ?? _courierStop(route)) != null)
                  _marker(
                    (widget.courierPosition ?? _courierStop(route))!,
                    Icons.delivery_dining,
                    AppColors.accentPrimary,
                    l.mapsCourier,
                  ),
              ],
            ),
          ],
        ),
        if (tiles != null) ...[
          // Le logo « Google Maps » (texte, permis quand la place manque) et
          // l'attribution de la vue, séparés, jamais recouverts.
          PositionedDirectional(
            start: 6,
            bottom: 4,
            child: Semantics(
              label: 'Google Maps',
              child: ExcludeSemantics(
                child: Container(
                  key: const ValueKey('google-maps-logo'),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 5,
                    vertical: 1,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.85),
                    borderRadius: BorderRadius.circular(3),
                  ),
                  child: const Text(
                    'Google Maps',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF5F6368),
                    ),
                  ),
                ),
              ),
            ),
          ),
          if (_copyright != null && _copyright!.isNotEmpty)
            PositionedDirectional(
              end: 4,
              bottom: 4,
              child: Container(
                constraints: const BoxConstraints(maxWidth: 200),
                padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
                color: Colors.white.withValues(alpha: 0.8),
                child: Text(
                  _copyright!,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.end,
                  style: const TextStyle(fontSize: 9, color: Colors.black87),
                ),
              ),
            ),
        ] else
          PositionedDirectional(
            end: 0,
            bottom: 0,
            child: GestureDetector(
              onTap: () => launchUrl(
                Uri.parse('https://www.openstreetmap.org/copyright'),
                mode: LaunchMode.externalApplication,
              ),
              child: Container(
                key: const ValueKey('osm-attribution'),
                padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
                color: Colors.white.withValues(alpha: 0.8),
                child: const Text(
                  '© OpenStreetMap',
                  style: TextStyle(fontSize: 9, color: Colors.black87),
                ),
              ),
            ),
          ),
      ],
    );
  }

  Marker _marker(LatLng point, IconData icon, Color color, String label) =>
      Marker(
        point: point,
        width: 34,
        height: 34,
        child: Semantics(
          label: label,
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              border: Border.all(color: color, width: 2.5),
            ),
            child: Icon(icon, size: 18, color: color),
          ),
        ),
      );
}

/// « Itinéraire », « Appeler », « Message » sous la carte du coursier.
///
/// - Itinéraire : Google Maps (application si installée, sinon navigateur)
///   vers la prochaine étape, au mode de l'engin du coursier.
/// - Appeler : l'appel relayé par Pokou, fourni par l'écran (jamais le
///   numéro du client).
/// - Message : la discussion de la course, fournie par l'écran (le
///   chiffrement reste celui de cette discussion).
class RideActionsBar extends StatelessWidget {
  const RideActionsBar({
    super.key,
    required this.route,
    this.origin,
    this.transport,
    this.fallbackDestination,
    this.onCall,
    this.onMessage,
  });

  final RideRoute? route;
  final LatLng? origin;
  final String? transport;

  /// La destination si le tracé n'est pas encore là (l'étape que l'écran
  /// connaît déjà).
  final LatLng? fallbackDestination;
  final VoidCallback? onCall;
  final VoidCallback? onMessage;

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final destination = route?.next?.point ?? fallbackDestination;
    Widget button(
      Key key,
      IconData icon,
      String label,
      VoidCallback? onPressed,
    ) => Expanded(
      child: OutlinedButton.icon(
        key: key,
        onPressed: onPressed,
        icon: Icon(icon, size: 18),
        label: Text(label, overflow: TextOverflow.ellipsis),
        style: OutlinedButton.styleFrom(
          minimumSize: const Size.fromHeight(46),
          padding: const EdgeInsets.symmetric(horizontal: 8),
        ),
      ),
    );
    return Row(
      children: [
        button(
          const ValueKey('ride-directions'),
          Icons.near_me_outlined,
          l.mapsItinerary,
          destination == null
              ? null
              : () async {
                  final messenger = ScaffoldMessenger.maybeOf(context);
                  final opened = await openDirections(
                    destination: destination,
                    origin: origin,
                    transport: transport ?? route?.transport,
                  );
                  if (!opened) {
                    messenger?.showSnackBar(
                      SnackBar(content: Text(l.mapsDirectionsFailed)),
                    );
                  }
                },
        ),
        if (onCall != null) ...[
          const SizedBox(width: 8),
          button(
            const ValueKey('ride-call'),
            Icons.call_outlined,
            l.mapsCall,
            onCall,
          ),
        ],
        if (onMessage != null) ...[
          const SizedBox(width: 8),
          button(
            const ValueKey('ride-message'),
            Icons.chat_bubble_outline,
            l.mapsMessage,
            onMessage,
          ),
        ],
      ],
    );
  }
}
