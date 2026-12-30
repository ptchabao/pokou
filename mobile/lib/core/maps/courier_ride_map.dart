import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';
import 'package:latlong2/latlong.dart';

import 'maps_models.dart';
import 'maps_repository.dart';
import 'ride_map.dart';

/// La position du téléphone, lue SANS jamais la demander (la demande est
/// faite par le suivi de la course existant). Rien n'est envoyé d'ici.
Future<LatLng?> readPositionIfAllowed() async {
  try {
    if (!await Geolocator.isLocationServiceEnabled()) return null;
    final permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied ||
        permission == LocationPermission.deniedForever) {
      return null;
    }
    final position = await Geolocator.getCurrentPosition(
      locationSettings: const LocationSettings(
        accuracy: LocationAccuracy.medium,
      ),
    );
    return LatLng(position.latitude, position.longitude);
  } catch (_) {
    return null;
  }
}

/// La carte de la course du COURSIER : sa position, le retrait puis la
/// remise, le tracé, distance et durée, et « Itinéraire », « Appeler »,
/// « Message ».
///
/// [requireGoogle] (Honam Pharmacie, lot 1) : sans Google Maps réglé dans la
/// console, rien n'apparaît et la position n'est même pas relue.
class CourierRideMapCard extends ConsumerStatefulWidget {
  const CourierRideMapCard({
    super.key,
    required this.ride,
    this.requireGoogle = false,
    this.transport,
    this.fallbackDestination,
    this.onCall,
    this.onMessage,
    this.height = 220,
  });

  final RideRef ride;
  final bool requireGoogle;
  final String? transport;
  final LatLng? fallbackDestination;
  final VoidCallback? onCall;
  final VoidCallback? onMessage;
  final double height;

  /// Remplacé dans les tests.
  static Future<LatLng?> Function() readPosition = readPositionIfAllowed;

  @override
  ConsumerState<CourierRideMapCard> createState() => _CourierRideMapCardState();
}

class _CourierRideMapCardState extends ConsumerState<CourierRideMapCard> {
  static const _period = Duration(seconds: 20);
  LatLng? _here;
  bool _tried = false;
  Timer? _timer;

  void _start() {
    if (_timer != null) return;
    unawaited(_read());
    _timer = Timer.periodic(_period, (_) => _read());
  }

  Future<void> _read() async {
    final here = await CourierRideMapCard.readPosition();
    if (!mounted) return;
    setState(() {
      _tried = true;
      if (here != null) _here = here;
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final config = ref.watch(mapsConfigProvider);
    final google = config.valueOrNull?.google ?? false;
    if (widget.requireGoogle && !google) {
      _timer?.cancel();
      _timer = null;
      return const SizedBox.shrink();
    }
    if (!config.hasValue) return const SizedBox.shrink();
    _start();
    if (!_tried) {
      return SizedBox(
        height: widget.height,
        child: const Center(
          child: SizedBox(
            width: 22,
            height: 22,
            child: CircularProgressIndicator(strokeWidth: 2),
          ),
        ),
      );
    }
    return RideMapView(
      ride: widget.ride,
      courierPosition: _here,
      sendOrigin: true,
      height: widget.height,
      actions: (context, route) => RideActionsBar(
        route: route,
        origin: _here,
        transport: widget.transport,
        fallbackDestination: widget.fallbackDestination,
        onCall: widget.onCall,
        onMessage: widget.onMessage,
      ),
    );
  }
}
