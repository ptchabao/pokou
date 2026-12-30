import 'package:latlong2/latlong.dart';
import 'package:url_launcher/url_launcher.dart';

/// Le mode de Google Maps selon l'engin du coursier (`MOTO`, `AUTO`,
/// `VELO`, `PIED`). « two-wheeler » n'existe que dans certains pays :
/// ailleurs, Google Maps propose ses modes habituels.
String travelModeFor(String? transport) => switch (transport?.toUpperCase()) {
  'VELO' => 'bicycling',
  'PIED' => 'walking',
  'MOTO' || 'MOTO_BOX' => 'two-wheeler',
  _ => 'driving',
};

String _coords(LatLng p) =>
    '${p.latitude.toStringAsFixed(6)},${p.longitude.toStringAsFixed(6)}';

/// L'URL universelle de Google Maps (aucune clé) : l'application si elle
/// est installée, sinon le navigateur.
/// https://developers.google.com/maps/documentation/urls/get-started
Uri directionsUri({
  required LatLng destination,
  LatLng? origin,
  String? transport,
}) => Uri.https('www.google.com', '/maps/dir/', {
  'api': '1',
  'origin': ?(origin == null ? null : _coords(origin)),
  'destination': _coords(destination),
  'travelmode': travelModeFor(transport),
});

/// « Itinéraire » : ouvre Google Maps vers la prochaine étape.
Future<bool> openDirections({
  required LatLng destination,
  LatLng? origin,
  String? transport,
}) async {
  final uri = directionsUri(
    destination: destination,
    origin: origin,
    transport: transport,
  );
  try {
    return await launchUrl(uri, mode: LaunchMode.externalApplication);
  } catch (_) {
    return false;
  }
}
