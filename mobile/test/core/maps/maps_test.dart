// Google Maps (cartes des courses Win Pokou et suivi client) : la
// polyligne, l'URL « Itinéraire » de Google Maps, les boutons Itinéraire /
// Appeler / Message, la carte avec et sans Google (tuiles Google ou
// OpenStreetMap, tracé ou ligne droite) et le lot 1 inchangé sans clé.
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:latlong2/latlong.dart';
import 'package:pokou/core/maps/courier_ride_map.dart';
import 'package:pokou/core/maps/directions.dart';
import 'package:pokou/core/maps/maps_models.dart';
import 'package:pokou/core/maps/maps_repository.dart';
import 'package:pokou/core/maps/place_search_sheet.dart';
import 'package:pokou/core/maps/polyline.dart';
import 'package:pokou/core/maps/ride_map.dart';
import 'package:pokou/l10n/app_localizations.dart';

const _pharmacy = LatLng(6.13, 1.22);
const _home = LatLng(6.158, 1.234);
const _here = LatLng(6.14, 1.225);

class _FakeMaps implements MapsRepository {
  _FakeMaps(this.result);

  final RideRoute result;
  final routeCalls = <(RideRef, LatLng?)>[];
  final searches = <String>[];

  @override
  Future<MapsConfig> config() async => MapsConfig.off;

  @override
  Future<RideRoute> route(RideRef ride, {LatLng? origin}) async {
    routeCalls.add((ride, origin));
    return result;
  }

  @override
  Future<List<PlaceSuggestion>> autocomplete(
    String query, {
    required String session,
    String? country,
    LatLng? near,
  }) async {
    searches.add(query);
    return const [
      PlaceSuggestion(
        label: 'Bè Kpota',
        secondary: 'Lomé, Togo',
        placeId: 'ChIJplaceBe123',
      ),
    ];
  }

  @override
  Future<MapPlace> place(String placeId, {required String session}) async =>
      const MapPlace(
        label: 'Bè Kpota',
        address: 'Bè Kpota, Lomé, Togo',
        lat: 6.131,
        lng: 1.229,
        countryCode: 'TG',
      );
}

RideRoute _route({bool google = true}) => RideRoute(
  provider: google ? 'google' : 'straight',
  role: 'courier',
  transport: 'MOTO',
  stops: const [
    MapStop('courier', _here),
    MapStop('pickup', _pharmacy),
    MapStop('dropoff', _home),
  ],
  path: const [_here, _pharmacy, _home],
  next: const MapStop('pickup', _pharmacy),
  polyline: google ? '_p~iF~ps|U_ulLnnqC_mqNvxq`@' : null,
  distanceM: 4321,
  durationS: 612,
);

const _googleTiles = MapsConfig(
  google: true,
  places: true,
  tiles: GoogleTiles(
    urlTemplate:
        'https://tile.googleapis.com/v1/2dtiles/{z}/{x}/{y}?session={session}&key={key}',
    viewportUrl: 'https://tile.googleapis.com/tile/v1/viewport',
    session: 'SESSION',
    key: 'TILESKEY',
  ),
);
const _googleNoTiles = MapsConfig(google: true, places: true);

Widget _app(
  Widget child, {
  required MapsConfig config,
  required _FakeMaps fake,
}) => ProviderScope(
  overrides: [
    mapsConfigProvider.overrideWith((ref) async => config),
    mapsRepositoryProvider.overrideWithValue(fake),
  ],
  child: MaterialApp(
    locale: const Locale('fr'),
    localizationsDelegates: L.localizationsDelegates,
    supportedLocales: L.supportedLocales,
    home: Scaffold(body: ListView(children: [child])),
  ),
);

void main() {
  setUp(() {
    RideMapView.showTiles = false;
    CourierRideMapCard.readPosition = () async => _here;
  });

  test('la polyligne encodée de Google est décodée', () {
    final points = decodePolyline('_p~iF~ps|U_ulLnnqC_mqNvxq`@');
    expect(points, hasLength(3));
    expect(points[0].latitude, closeTo(38.5, 1e-6));
    expect(points[0].longitude, closeTo(-120.2, 1e-6));
    expect(points[2].latitude, closeTo(43.252, 1e-6));
    expect(points[2].longitude, closeTo(-126.453, 1e-6));
  });

  test("« Itinéraire » construit l'URL universelle de Google Maps", () {
    final uri = directionsUri(
      origin: _here,
      destination: _pharmacy,
      transport: 'MOTO',
    );
    expect(uri.scheme, 'https');
    expect(uri.host, 'www.google.com');
    expect(uri.path, '/maps/dir/');
    expect(uri.queryParameters['api'], '1');
    expect(uri.queryParameters['origin'], '6.140000,1.225000');
    expect(uri.queryParameters['destination'], '6.130000,1.220000');
    expect(uri.queryParameters['travelmode'], 'two-wheeler');
    expect(uri.queryParameters.containsKey('key'), isFalse);

    final bike = directionsUri(destination: _home, transport: 'VELO');
    expect(bike.queryParameters['travelmode'], 'bicycling');
    expect(bike.queryParameters.containsKey('origin'), isFalse);
    expect(travelModeFor('PIED'), 'walking');
    expect(travelModeFor('AUTO'), 'driving');
    expect(travelModeFor(null), 'driving');
  });

  test('la réponse du serveur est lue (tracé, étapes, prochaine étape)', () {
    final route = RideRoute.fromJson({
      'provider': 'straight',
      'reason': 'cap',
      'role': 'client',
      'stops': [
        {'kind': 'courier', 'lat': 6.14, 'lng': 1.225},
        {'kind': 'dropoff', 'lat': 6.158, 'lng': 1.234},
      ],
      'path': [
        [6.14, 1.225],
        [6.158, 1.234],
      ],
      'next': null,
      'polyline': null,
      'distance_m': 2100,
      'duration_s': 300,
    });
    expect(route.isGoogle, isFalse);
    expect(route.path.last, _home);
    expect(route.stops.first.kind, 'courier');
    expect(route.reason, 'cap');
  });

  testWidgets('Itinéraire, Appeler et Message sont présents', (tester) async {
    var called = false;
    var messaged = false;
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('fr'),
        localizationsDelegates: L.localizationsDelegates,
        supportedLocales: L.supportedLocales,
        home: Scaffold(
          body: RideActionsBar(
            route: _route(),
            onCall: () => called = true,
            onMessage: () => messaged = true,
          ),
        ),
      ),
    );
    expect(find.text('Itinéraire'), findsOneWidget);
    expect(find.text('Appeler'), findsOneWidget);
    expect(find.text('Message'), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('ride-call')));
    await tester.tap(find.byKey(const ValueKey('ride-message')));
    expect(called && messaged, isTrue);
    final directions = tester.widget<OutlinedButton>(
      find.byKey(const ValueKey('ride-directions')),
    );
    expect(directions.onPressed, isNotNull);
  });

  testWidgets(
    'sans destination ni appel : Itinéraire désactivé, rien de plus',
    (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          locale: const Locale('fr'),
          localizationsDelegates: L.localizationsDelegates,
          supportedLocales: L.supportedLocales,
          home: const Scaffold(body: RideActionsBar(route: null)),
        ),
      );
      expect(
        tester
            .widget<OutlinedButton>(
              find.byKey(const ValueKey('ride-directions')),
            )
            .onPressed,
        isNull,
      );
      expect(find.byKey(const ValueKey('ride-call')), findsNothing);
      expect(find.byKey(const ValueKey('ride-message')), findsNothing);
    },
  );

  testWidgets('lot 1 sans Google réglé : la carte du coursier n’apparaît pas', (
    tester,
  ) async {
    final fake = _FakeMaps(_route());
    await tester.pumpWidget(
      _app(
        CourierRideMapCard(
          ride: const RideRef('honam', 7),
          requireGoogle: true,
          onCall: () {},
          onMessage: () {},
        ),
        config: MapsConfig.off,
        fake: fake,
      ),
    );
    await tester.pumpAndSettle();
    expect(find.byType(FlutterMap), findsNothing);
    expect(find.text('Itinéraire'), findsNothing);
    expect(fake.routeCalls, isEmpty);
  });

  testWidgets('avec Google : tuiles Google, tracé, distance, boutons', (
    tester,
  ) async {
    final fake = _FakeMaps(_route());
    await tester.pumpWidget(
      _app(
        CourierRideMapCard(
          ride: const RideRef('honam', 7),
          requireGoogle: true,
          onCall: () {},
          onMessage: () {},
        ),
        config: _googleTiles,
        fake: fake,
      ),
    );
    await tester.pumpAndSettle();
    expect(find.byType(FlutterMap), findsOneWidget);
    expect(find.byKey(const ValueKey('google-maps-logo')), findsOneWidget);
    expect(find.byKey(const ValueKey('osm-attribution')), findsNothing);
    final polyline = tester.widget<PolylineLayer>(find.byType(PolylineLayer));
    expect(polyline.polylines.single.points, hasLength(3));
    expect(find.textContaining('4,3 km · 11 min'), findsOneWidget);
    expect(find.textContaining('prochaine étape : le retrait'), findsOneWidget);
    expect(find.text('Itinéraire'), findsOneWidget);
    expect(find.text('Appeler'), findsOneWidget);
    expect(find.text('Message'), findsOneWidget);
    // Le coursier : la position de son téléphone sert de départ.
    expect(fake.routeCalls.single.$1, const RideRef('honam', 7));
    expect(fake.routeCalls.single.$2, _here);
  });

  testWidgets('repli : tuiles OpenStreetMap et ligne droite', (tester) async {
    final fake = _FakeMaps(_route(google: false));
    await tester.pumpWidget(
      _app(
        const CourierRideMapCard(ride: RideRef('livraison', 3)),
        config: MapsConfig.off,
        fake: fake,
      ),
    );
    await tester.pumpAndSettle();
    expect(find.byType(FlutterMap), findsOneWidget);
    expect(find.byKey(const ValueKey('osm-attribution')), findsOneWidget);
    expect(find.byKey(const ValueKey('google-maps-logo')), findsNothing);
    final line = tester
        .widget<PolylineLayer>(find.byType(PolylineLayer))
        .polylines
        .single;
    // La ligne droite part de la position en direct du coursier.
    expect(line.points, [_here, _pharmacy, _home]);
    expect(find.textContaining("à vol d'oiseau"), findsOneWidget);
  });

  testWidgets('Google sans clé des tuiles : tracé Google sur fond OSM', (
    tester,
  ) async {
    final fake = _FakeMaps(_route());
    await tester.pumpWidget(
      _app(
        const RideMapView(ride: RideRef('honam', 9), courierPosition: _here),
        config: _googleNoTiles,
        fake: fake,
      ),
    );
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('osm-attribution')), findsOneWidget);
    expect(find.textContaining("à vol d'oiseau"), findsNothing);
    // Le client n'envoie pas d'origine : le serveur prend la position du
    // coursier qu'il connaît déjà.
    expect(fake.routeCalls.single.$2, isNull);
  });

  testWidgets('recherche d’adresse : proposition Google puis lieu précis', (
    tester,
  ) async {
    final fake = _FakeMaps(_route());
    MapPlace? picked;
    await tester.pumpWidget(
      _app(
        Builder(
          builder: (context) => TextButton(
            onPressed: () async => picked = await showPlaceSearchSheet(context),
            child: const Text('ouvrir'),
          ),
        ),
        config: _googleNoTiles,
        fake: fake,
      ),
    );
    await tester.tap(find.text('ouvrir'));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.byKey(const ValueKey('place-search-field')),
      'Bè Kpo',
    );
    await tester.pump(const Duration(milliseconds: 450));
    await tester.pumpAndSettle();
    expect(fake.searches, ['Bè Kpo']);
    expect(find.text('Bè Kpota'), findsOneWidget);
    expect(find.text('Google Maps'), findsOneWidget);
    await tester.tap(find.text('Bè Kpota'));
    await tester.pumpAndSettle();
    expect(picked?.lat, 6.131);
    expect(picked?.countryCode, 'TG');
  });
}
