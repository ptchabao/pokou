import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:latlong2/latlong.dart';

import '../../../l10n/app_localizations.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/location/pokou_location.dart';
import '../../../core/providers.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/time/server_time.dart';

/// Rendu d'un message de type LOCATION (en tête-à-tête comme en groupe) :
/// une mini-carte OpenStreetMap avec un repère sur la position, l'étiquette
/// éventuelle, le lieu, et l'ouverture dans l'app de cartes du téléphone.
/// `payload` est la charge utile brute du message (voir
/// api/app/routes/polls.py::_location_payload).
///
/// Les tuiles OpenStreetMap ne demandent aucune clé, mais leur politique
/// d'usage s'impose : attribution « © OpenStreetMap » visible, User-Agent
/// qui nomme l'application, et aucun préchargement — la carte est figée
/// (pas de glisser ni de zoom), elle ne demande que les quelques tuiles de
/// sa vignette, que flutter_map garde en cache.
class LocationBubble extends ConsumerStatefulWidget {
  const LocationBubble({super.key, required this.payload});

  /// Coupé par les tests de widgets : ils n'ont pas de réseau, et une tuile
  /// qui échoue n'a rien à y vérifier.
  @visibleForTesting
  static bool showTiles = true;

  final Map<String, dynamic> payload;

  @override
  ConsumerState<LocationBubble> createState() => _LocationBubbleState();
}

class _LocationBubbleState extends ConsumerState<LocationBubble> {
  /// Le nom du lieu résolu par le serveur, quand la position n'en porte
  /// pas : on montre un quartier et une ville, pas des coordonnées.
  String? _place;
  Timer? _ticker;

  double? get _latitude => (widget.payload['latitude'] as num?)?.toDouble();
  double? get _longitude => (widget.payload['longitude'] as num?)?.toDouble();
  String? get _label => widget.payload['label'] as String?;

  DateTime? get _liveUntil {
    final raw = widget.payload['live_until'] as String?;
    return raw == null ? null : tryParseServerTime(raw);
  }

  bool get _isLive {
    final until = _liveUntil;
    return until != null && until.isAfter(DateTime.now());
  }

  @override
  void initState() {
    super.initState();
    _resolvePlace();
    // Le compte à rebours "En direct" doit avancer même si rien d'autre ne
    // reconstruit cette bulle (aucun nouvel événement WS entre deux points).
    if (_isLive) {
      _ticker = Timer.periodic(const Duration(minutes: 1), (_) {
        if (mounted) setState(() {});
      });
    }
  }

  @override
  void dispose() {
    _ticker?.cancel();
    super.dispose();
  }

  String _remaining(L l, DateTime until) {
    final diff = until.difference(DateTime.now());
    if (diff.inHours >= 1) return l.liveHoursLeft(diff.inHours);
    if (diff.inMinutes >= 1) return l.liveMinutesLeft(diff.inMinutes);
    return l.liveAlmostOver;
  }

  Future<void> _openInMaps() async {
    final lat = _latitude;
    final lon = _longitude;
    if (lat == null || lon == null) return;
    // `geo:` ouvre directement l'app de cartes installée (Android) ; le lien
    // https sert de repli universel (iOS, ou aucune app `geo:` enregistrée).
    final geoUri = Uri.parse('geo:$lat,$lon?q=$lat,$lon');
    if (await canLaunchUrl(geoUri)) {
      await launchUrl(geoUri);
      return;
    }
    await launchUrl(
      Uri.parse('https://maps.google.com/?q=$lat,$lon'),
      mode: LaunchMode.externalApplication,
    );
  }

  Future<void> _resolvePlace() async {
    final lat = _latitude;
    final lon = _longitude;
    if (lat == null || lon == null) return;
    final place = await placeLabel(ref.read(apiClientProvider), lat, lon);
    if (mounted && place != null) setState(() => _place = place);
  }

  /// La vignette : figée, un repère au centre, toucher ouvre l'app de
  /// cartes. Recréée si la position change (position en direct) : le
  /// centre initial d'une FlutterMap ne se relit pas.
  Widget _miniMap(LatLng point, Color accent) => Stack(
    children: [
      Positioned.fill(
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: _openInMaps,
          child: IgnorePointer(
            child: FlutterMap(
              key: ValueKey('${point.latitude},${point.longitude}'),
              options: MapOptions(
                initialCenter: point,
                initialZoom: 15,
                interactionOptions: const InteractionOptions(
                  flags: InteractiveFlag.none,
                ),
              ),
              children: [
                if (LocationBubble.showTiles)
                  TileLayer(
                    urlTemplate:
                        'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                    // User-Agent « flutter_map (com.pokou.pokou) » : la
                    // politique OSM exige d'identifier l'application.
                    userAgentPackageName: 'com.pokou.pokou',
                    // Aucune tuile hors de la vignette.
                    keepBuffer: 0,
                    panBuffer: 0,
                  ),
                MarkerLayer(
                  markers: [
                    Marker(
                      point: point,
                      width: 36,
                      height: 36,
                      alignment: Alignment.topCenter,
                      child: Icon(Icons.location_on, size: 36, color: accent),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
      // Attribution exigée par la licence ODbL, toujours visible ; la
      // toucher ouvre la page des droits d'OpenStreetMap.
      Positioned(
        right: 0,
        bottom: 0,
        child: GestureDetector(
          onTap: () => launchUrl(
            Uri.parse('https://www.openstreetmap.org/copyright'),
            mode: LaunchMode.externalApplication,
          ),
          child: Container(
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

  @override
  Widget build(BuildContext context) {
    final lat = _latitude;
    final lon = _longitude;
    final textColor = AppColors.chatTextReceived;
    final mutedColor = AppColors.chatIconMuted;
    final accent = AppColors.chatActionGreen;

    return ConstrainedBox(
      constraints: const BoxConstraints(minWidth: 200, maxWidth: 240),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Container(
              height: 120,
              width: double.infinity,
              color: AppColors.chatBubbleReceived,
              child: (lat == null || lon == null)
                  ? Icon(Icons.location_on, size: 36, color: accent)
                  : _miniMap(LatLng(lat, lon), accent),
            ),
          ),
          const SizedBox(height: 6),
          if (_isLive)
            Container(
              margin: const EdgeInsets.only(bottom: 4),
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(
                color: AppColors.chatActionGreen.withValues(alpha: 0.18),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.circle, size: 8, color: accent),
                  const SizedBox(width: 4),
                  // Flexible + ellipsis : "En direct · X h restantes" peut
                  // dépasser la largeur compacte de cette carte, tronquer
                  // vaut mieux qu'un débordement de rendu.
                  Flexible(
                    child: Text(
                      L
                          .of(context)
                          .liveLocation(_remaining(L.of(context), _liveUntil!)),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                        color: textColor,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          if (_label != null && _label!.trim().isNotEmpty)
            Text(
              _label!,
              style: TextStyle(color: textColor, fontWeight: FontWeight.w600),
            ),
          if (_place != null &&
              (_label == null || _label!.trim().isEmpty || _label != _place))
            Text(_place!, style: TextStyle(color: mutedColor, fontSize: 12)),
          const SizedBox(height: 6),
          InkWell(
            onTap: (lat == null || lon == null) ? null : _openInMaps,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.map_outlined, size: 16, color: accent),
                const SizedBox(width: 4),
                Text(
                  L.of(context).openInMaps,
                  style: TextStyle(
                    color: accent,
                    fontWeight: FontWeight.w600,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
