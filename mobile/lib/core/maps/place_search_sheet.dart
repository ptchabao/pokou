import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:latlong2/latlong.dart';

import '../../l10n/app_localizations.dart';
import '../theme/app_colors.dart';
import '../theme/app_radius.dart';
import '../widgets/pokou_sheet.dart';
import 'maps_models.dart';
import 'maps_repository.dart';

/// « Chercher une adresse » avec propositions au fil de la frappe (Places
/// API (New) par notre serveur ; sans Google, la recherche OpenStreetMap).
/// Rend le lieu choisi (libellé et position), ou null.
Future<MapPlace?> showPlaceSearchSheet(
  BuildContext context, {
  String? country,
  LatLng? near,
  String? initialText,
}) => showPokouSheet<MapPlace>(
  context: context,
  isScrollControlled: true,
  backgroundColor: AppColors.surface,
  shape: const RoundedRectangleBorder(borderRadius: AppRadius.bottomSheet),
  builder: (_) =>
      PlaceSearchSheet(country: country, near: near, initialText: initialText),
);

class PlaceSearchSheet extends ConsumerStatefulWidget {
  const PlaceSearchSheet({
    super.key,
    this.country,
    this.near,
    this.initialText,
  });

  final String? country;
  final LatLng? near;
  final String? initialText;

  @override
  ConsumerState<PlaceSearchSheet> createState() => _PlaceSearchSheetState();
}

class _PlaceSearchSheetState extends ConsumerState<PlaceSearchSheet> {
  late final _query = TextEditingController(text: widget.initialText ?? '');
  final _session = newPlacesSession();
  Timer? _debounce;
  List<PlaceSuggestion>? _results;
  bool _busy = false;
  int _generation = 0;

  @override
  void dispose() {
    _debounce?.cancel();
    _query.dispose();
    super.dispose();
  }

  void _changed(String _) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 400), _search);
  }

  Future<void> _search() async {
    final text = _query.text.trim();
    if (text.length < 3) return;
    final generation = ++_generation;
    setState(() => _busy = true);
    try {
      final results = await ref
          .read(mapsRepositoryProvider)
          .autocomplete(
            text,
            session: _session,
            country: widget.country,
            near: widget.near,
          );
      if (mounted && generation == _generation) {
        setState(() => _results = results);
      }
    } catch (_) {
      if (mounted && generation == _generation) setState(() => _results = []);
    } finally {
      if (mounted && generation == _generation) setState(() => _busy = false);
    }
  }

  Future<void> _pick(PlaceSuggestion s) async {
    final navigator = Navigator.of(context);
    final messenger = ScaffoldMessenger.maybeOf(context);
    final l = L.of(context);
    if (s.lat != null && s.lng != null) {
      navigator.pop(
        MapPlace(
          label: s.label,
          address: s.secondary,
          lat: s.lat!,
          lng: s.lng!,
          countryCode: s.countryCode,
        ),
      );
      return;
    }
    if (s.placeId == null) return;
    setState(() => _busy = true);
    try {
      final place = await ref
          .read(mapsRepositoryProvider)
          .place(s.placeId!, session: _session);
      navigator.pop(place);
    } catch (_) {
      if (mounted) setState(() => _busy = false);
      messenger?.showSnackBar(SnackBar(content: Text(l.mapsPlaceFailed)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final results = _results;
    final fromGoogle = results?.any((r) => r.placeId != null) ?? false;
    return Padding(
      padding: EdgeInsets.fromLTRB(
        16,
        16,
        16,
        16 + MediaQuery.viewInsetsOf(context).bottom,
      ),
      child: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              l.mapsPlaceSearchTitle,
              style: TextStyle(
                fontFamily: 'Outfit',
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              key: const ValueKey('place-search-field'),
              controller: _query,
              autofocus: true,
              maxLength: 120,
              textInputAction: TextInputAction.search,
              onChanged: _changed,
              onSubmitted: (_) => _search(),
              decoration: InputDecoration(
                hintText: l.mapsPlaceSearchHint,
                counterText: '',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _busy
                    ? const Padding(
                        padding: EdgeInsets.all(14),
                        child: SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        ),
                      )
                    : null,
              ),
            ),
            const SizedBox(height: 8),
            if (results != null && results.isEmpty && !_busy)
              Padding(
                padding: const EdgeInsets.all(12),
                child: Text(
                  l.mapsPlaceNone,
                  textAlign: TextAlign.center,
                  style: TextStyle(color: AppColors.textSecondary),
                ),
              )
            else if (results != null)
              ConstrainedBox(
                constraints: const BoxConstraints(maxHeight: 300),
                child: ListView(
                  shrinkWrap: true,
                  children: [
                    for (final place in results)
                      ListTile(
                        leading: const Icon(Icons.location_on_outlined),
                        title: Text(place.label),
                        subtitle: place.secondary == null
                            ? null
                            : Text(
                                place.secondary!,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                        onTap: _busy ? null : () => _pick(place),
                      ),
                  ],
                ),
              ),
            if (fromGoogle)
              // Propositions Google hors d'une carte Google : l'attribution
              // « Google Maps » est exigée.
              Align(
                alignment: AlignmentDirectional.centerEnd,
                child: Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: Semantics(
                    label: 'Google Maps',
                    child: const ExcludeSemantics(
                      child: Text(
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
          ],
        ),
      ),
    );
  }
}
