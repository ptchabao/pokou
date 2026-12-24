import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/location/pokou_location.dart';
import '../../../core/providers.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/pokou_context_menu.dart';
import '../../../l10n/app_localizations.dart';
import '../../kory/presentation/kory_ui.dart';
import '../data/honam_models.dart';
import 'honam_controller.dart';
import 'honam_send_screen.dart' show currentPosition, honamPharmacyLine;

/// Honam patient 9 · Chercher une pharmacie : la recherche manuelle (nom,
/// quartier), du plus proche au plus loin, toutes ou seulement de garde.
/// Sert quand un produit manque, ou pour choisir hors des six plus proches.
/// Renvoie la pharmacie choisie (le bouton du bas la nomme).
class HonamPharmacySearchScreen extends ConsumerStatefulWidget {
  const HonamPharmacySearchScreen({
    super.key,
    this.latitude,
    this.longitude,
    this.place,
    this.country,
    this.excludeId,
  });

  /// Le point autour duquel trier : sans lui, la position si elle est déjà
  /// autorisée (jamais demandée ici).
  final double? latitude;
  final double? longitude;

  /// Le nom du lieu (« Bè-Kpota »), s'il est déjà connu.
  final String? place;

  /// Les pharmacies d'un autre pays (commande pour un proche).
  final String? country;

  /// La pharmacie à écarter (celle à qui le produit manque).
  final int? excludeId;

  @override
  ConsumerState<HonamPharmacySearchScreen> createState() =>
      _HonamPharmacySearchScreenState();
}

class _HonamPharmacySearchScreenState
    extends ConsumerState<HonamPharmacySearchScreen> {
  final _query = TextEditingController();
  Timer? _debounce;
  double? _lat;
  double? _lng;
  String? _place;
  bool _onDuty = false;
  bool _loading = true;
  bool _failed = false;
  List<Pharmacy> _items = const [];
  int? _selected;

  @override
  void initState() {
    super.initState();
    _lat = widget.latitude;
    _lng = widget.longitude;
    _place = widget.place;
    _start();
  }

  Future<void> _start() async {
    if (_lat == null || _lng == null) {
      final position = await currentPosition(ask: false);
      _lat = position?.latitude;
      _lng = position?.longitude;
    }
    if (_place == null && _lat != null && _lng != null) {
      _place = await placeLabel(ref.read(apiClientProvider), _lat!, _lng!);
    }
    await _search();
  }

  Future<void> _search() async {
    if (!mounted) return;
    setState(() {
      _loading = true;
      _failed = false;
    });
    try {
      final items = await ref
          .read(honamRepositoryProvider)
          .pharmacies(
            lat: _lat,
            lng: _lng,
            country: widget.country,
            query: _query.text,
            onDuty: _onDuty,
          );
      if (!mounted) return;
      final shown = items.where((p) => p.id != widget.excludeId).toList();
      setState(() {
        _items = shown;
        if (!shown.any((p) => p.id == _selected)) {
          _selected = shown.firstOrNull?.id;
        }
        _loading = false;
      });
    } catch (_) {
      if (mounted) {
        setState(() {
          _loading = false;
          _failed = true;
        });
      }
    }
  }

  void _onQuery(String _) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 350), _search);
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _query.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final chosen = _items.where((p) => p.id == _selected).firstOrNull;
    return KoryPage(
      title: l.honamSearchTitle,
      subtitle: l.honamSearchSub,
      footer: KoryFooter(
        children: [
          KoryButton(
            label: chosen == null ? l.honamSubmit : l.honamPSendTo(chosen.name),
            onPressed: chosen == null
                ? null
                : () => Navigator.of(context).pop(chosen),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        children: [
          TextField(
            contextMenuBuilder: pokouContextMenuBuilder,
            controller: _query,
            autofocus: widget.excludeId == null,
            maxLength: 80,
            textInputAction: TextInputAction.search,
            onChanged: _onQuery,
            onSubmitted: (_) => _search(),
            decoration: InputDecoration(
              hintText: l.honamSearchHint,
              prefixIcon: const Icon(Icons.search),
              counterText: '',
            ),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            children: [
              ChoiceChip(
                label: Text(l.honamFilterNearest),
                selected: !_onDuty,
                onSelected: (_) {
                  setState(() => _onDuty = false);
                  _search();
                },
              ),
              ChoiceChip(
                label: Text(l.honamFilterOnDuty),
                selected: _onDuty,
                onSelected: (_) {
                  setState(() => _onDuty = true);
                  _search();
                },
              ),
            ],
          ),
          if (_lat != null) ...[
            const SizedBox(height: 8),
            Row(
              children: [
                Icon(
                  Icons.location_on_outlined,
                  size: 16,
                  color: AppColors.textSecondary,
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    _place == null
                        ? l.honamSortedFromPosition
                        : l.honamSearchAround(_place!),
                    style: TextStyle(
                      fontSize: 12.5,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ),
              ],
            ),
          ],
          const SizedBox(height: 10),
          if (_loading)
            const Center(
              child: Padding(
                padding: EdgeInsets.all(16),
                child: CircularProgressIndicator(),
              ),
            )
          else if (_failed)
            KoryNotice(tone: KoryTone.danger, text: l.honamFailed)
          else if (_items.isEmpty)
            KoryNotice(text: l.honamSearchNone)
          else
            for (final p in _items)
              KoryChoice(
                selected: p.id == _selected,
                title: p.name,
                subtitle: honamPharmacyLine(context, p),
                onTap: () => setState(() => _selected = p.id),
              ),
          const SizedBox(height: 8),
          KoryNotice(icon: Icons.info_outline, text: l.honamSearchStockNote),
        ],
      ),
    );
  }
}
