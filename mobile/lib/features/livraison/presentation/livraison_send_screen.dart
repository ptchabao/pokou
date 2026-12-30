import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:latlong2/latlong.dart';

import '../../../core/maps/maps_repository.dart';
import '../../../core/maps/place_search_sheet.dart';
import '../../../core/api/api_exceptions.dart';
import '../../../core/theme/app_colors.dart';
import '../../../l10n/app_localizations.dart';
import '../../honam/presentation/honam_send_screen.dart' show currentPosition;
import '../../honam/presentation/honam_ui.dart';
import '../../kory/presentation/kory_ui.dart';
import '../../messaging/presentation/share_sheets.dart' show pickContactToShare;
import '../data/livraison_models.dart';
import 'livraison_controller.dart';
import 'livraison_shipment_screen.dart';

/// Faire livrer un colis (maquette 36, écrans 2 et 3 ; LIV-2 et LIV-3).
/// Étape 1 : où récupérer le colis et à qui le remettre ; étape 2 : la
/// taille, le contenu et l'engagement. Le récapitulatif et le paiement
/// (étape 3) suivent sur l'écran de l'envoi, une fois le prix fixé.
class LivraisonSendScreen extends ConsumerStatefulWidget {
  const LivraisonSendScreen({super.key});

  @override
  ConsumerState<LivraisonSendScreen> createState() =>
      _LivraisonSendScreenState();
}

class _LivraisonSendScreenState extends ConsumerState<LivraisonSendScreen> {
  int _step = 1;
  double? _lat;
  double? _lng;
  bool _locating = false;
  bool _otherAddress = false;
  bool _placePicked = false;
  final _address = TextEditingController();
  final _landmark = TextEditingController();
  final _content = TextEditingController();
  ({String name, String phone})? _recipient;
  String _size = 'MEDIUM';
  bool _ack = false;
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    _locate();
  }

  @override
  void dispose() {
    _address.dispose();
    _landmark.dispose();
    _content.dispose();
    super.dispose();
  }

  Future<void> _locate() async {
    setState(() => _locating = true);
    final here = await currentPosition();
    if (!mounted) return;
    setState(() {
      _locating = false;
      _lat = here?.latitude;
      _lng = here?.longitude;
    });
  }

  Future<void> _searchAddress() async {
    final place = await showPlaceSearchSheet(
      context,
      near: _lat == null ? null : LatLng(_lat!, _lng!),
      initialText: _address.text.trim().isEmpty ? null : _address.text.trim(),
    );
    if (place == null || !mounted) return;
    setState(() {
      _address.text = place.address?.isNotEmpty == true
          ? place.address!
          : place.label;
      _lat = place.lat;
      _lng = place.lng;
      _placePicked = true;
    });
  }

  Future<void> _pickContact() async {
    final picked = await pickContactToShare(context, ref);
    if (picked == null || !mounted) return;
    setState(
      () => _recipient = (name: picked.displayName, phone: picked.phone),
    );
  }

  Future<void> _typeNumber() async {
    final l = L.of(context);
    final name = TextEditingController();
    final phone = TextEditingController();
    final ok = await showDialog<bool>(
      context: context,
      builder: (dialog) => AlertDialog(
        title: Text(l.livraisonTypeNumber),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: name,
              decoration: InputDecoration(labelText: l.livraisonRecipientName),
              textCapitalization: TextCapitalization.words,
            ),
            TextField(
              controller: phone,
              decoration: InputDecoration(labelText: l.livraisonRecipientPhone),
              keyboardType: TextInputType.phone,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialog, false),
            child: Text(l.actionCancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialog, true),
            child: Text(l.livraisonChoose),
          ),
        ],
      ),
    );
    if (ok == true && phone.text.trim().length >= 6 && mounted) {
      setState(
        () => _recipient = (name: name.text.trim(), phone: phone.text.trim()),
      );
    }
    name.dispose();
    phone.dispose();
  }

  bool get _step1Ready => _lat != null && _recipient != null;
  bool get _step2Ready => _content.text.trim().length >= 2 && _ack;

  Future<void> _submit() async {
    final l = L.of(context);
    setState(() => _busy = true);
    try {
      final shipment = await ref.read(livraisonRepositoryProvider).create({
        'pickup_address': _otherAddress && _address.text.trim().length >= 2
            ? _address.text.trim()
            : l.livraisonMyPosition,
        'pickup_landmark': _landmark.text.trim(),
        'pickup_latitude': _lat,
        'pickup_longitude': _lng,
        'recipient_phone': _recipient!.phone,
        'recipient_name': _recipient!.name,
        'size': _size,
        'content': _content.text.trim(),
        'no_forbidden_ack': _ack,
      });
      ref.invalidate(livraisonShipmentsProvider);
      if (!mounted) return;
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (_) => LivraisonShipmentScreen(shipmentId: shipment.id),
        ),
      );
    } on ApiException catch (error) {
      if (!mounted) return;
      if (error.code == 'use_honam') {
        await showDialog<void>(
          context: context,
          builder: (dialog) => AlertDialog(
            title: Text(l.livraisonMedicineTitle),
            content: Text(l.livraisonMedicineWarning),
            actions: [
              FilledButton(
                onPressed: () => Navigator.pop(dialog),
                child: Text(l.livraisonUnderstood),
              ),
            ],
          ),
        );
      } else {
        koryToast(context, error.message);
      }
    } catch (_) {
      if (mounted) koryFailed(context);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final config = ref.watch(livraisonConfigProvider).valueOrNull;
    return KoryPage(
      title: _step == 1 ? l.livraisonSendTitle : l.livraisonParcelTitle,
      subtitle: l.livraisonStepOf(_step, 3),
      footer: KoryFooter(
        children: [
          KoryButton(
            label: l.livraisonContinue,
            busy: _busy,
            onPressed: _step == 1
                ? (_step1Ready ? () => setState(() => _step = 2) : null)
                : (_step2Ready && !_busy ? _submit : null),
          ),
        ],
      ),
      body: PopScope(
        canPop: _step == 1,
        onPopInvokedWithResult: (didPop, _) {
          if (!didPop && _step == 2) setState(() => _step = 1);
        },
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
          children: [
            LivraisonSteps(step: _step),
            const SizedBox(height: 12),
            if (_step == 1) ..._trajet(l) else ..._parcel(l, config),
          ],
        ),
      ),
    );
  }

  List<Widget> _trajet(L l) => [
    KorySection(l.livraisonWherePickup),
    KoryCard(
      child: Row(
        children: [
          Icon(Icons.place_outlined, color: AppColors.accentPrimary),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _locating
                      ? l.livraisonLocating
                      : _lat == null
                      ? l.livraisonNoPosition
                      : l.livraisonMyPosition,
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                TextField(
                  controller: _landmark,
                  maxLength: 200,
                  decoration: InputDecoration(
                    hintText: l.livraisonLandmarkHint,
                    counterText: '',
                    isDense: true,
                    border: InputBorder.none,
                  ),
                ),
              ],
            ),
          ),
          if (_lat == null && !_locating)
            TextButton(onPressed: _locate, child: Text(l.actionRetry)),
        ],
      ),
    ),
    const SizedBox(height: 8),
    if (_otherAddress)
      TextField(
        controller: _address,
        maxLength: 200,
        decoration: InputDecoration(
          labelText: l.livraisonOtherAddress,
          helperText: _placePicked
              ? l.mapsCourierComesToAddress
              : l.livraisonOtherAddressHelp,
          // Google Maps réglé dans la console : chercher l'adresse (et sa
          // position, qui devient le point de retrait).
          suffixIcon:
              (ref.watch(mapsConfigProvider).valueOrNull?.places ?? false)
              ? IconButton(
                  key: const ValueKey('livraison-search-address'),
                  tooltip: l.mapsSearchAddress,
                  icon: const Icon(Icons.search),
                  onPressed: _searchAddress,
                )
              : null,
        ),
      )
    else
      KoryButton(
        label: l.livraisonOtherAddress,
        outlined: true,
        onPressed: () => setState(() => _otherAddress = true),
      ),
    KorySection(l.livraisonWhoReceives),
    if (_recipient != null)
      KoryCard(
        child: KoryPersonRow(
          name: _recipient!.name.isEmpty ? _recipient!.phone : _recipient!.name,
          subtitle: l.livraisonRecipientConfirms,
          trailing: HonamPill(l.livraisonChosen),
        ),
      ),
    const SizedBox(height: 8),
    Row(
      children: [
        Expanded(
          child: KoryButton(
            label: l.livraisonPokouContact,
            outlined: true,
            onPressed: _pickContact,
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: KoryButton(
            label: l.livraisonTypeNumber,
            outlined: true,
            onPressed: _typeNumber,
          ),
        ),
      ],
    ),
    const SizedBox(height: 12),
    KoryNotice(
      icon: Icons.info_outline,
      text: l.livraisonRecipientInfo(_recipient?.name ?? ''),
    ),
    const SizedBox(height: 8),
    KoryNotice(
      tone: KoryTone.warning,
      icon: Icons.warning_amber_outlined,
      text: l.livraisonMedicineWarning,
    ),
  ];

  List<Widget> _parcel(L l, LivraisonConfig? config) {
    final large = config == null
        ? ''
        : ' · +${livraisonMoney(config.largeFee, config.currency)}';
    return [
      KorySection(l.livraisonWhichSize),
      KoryChoice(
        selected: _size == 'SMALL',
        title: l.livraisonSizeSmallTitle,
        subtitle: l.livraisonSizeSmallSub,
        onTap: () => setState(() => _size = 'SMALL'),
      ),
      const SizedBox(height: 8),
      KoryChoice(
        selected: _size == 'MEDIUM',
        title: l.livraisonSizeMediumTitle,
        subtitle: l.livraisonSizeMediumSub,
        onTap: () => setState(() => _size = 'MEDIUM'),
      ),
      const SizedBox(height: 8),
      KoryChoice(
        selected: _size == 'LARGE',
        title: l.livraisonSizeLargeTitle,
        subtitle: '${l.livraisonSizeLargeSub}$large',
        onTap: () => setState(() => _size = 'LARGE'),
      ),
      KorySection(l.livraisonWhatInside),
      TextField(
        controller: _content,
        maxLength: 200,
        onChanged: (_) => setState(() {}),
        decoration: InputDecoration(
          hintText: l.livraisonContentHint,
          helperText: l.livraisonCourierMayCheck,
        ),
      ),
      const SizedBox(height: 8),
      KoryCard(
        padding: EdgeInsets.zero,
        child: HonamLinkRow(
          icon: Icons.warning_amber_outlined,
          title: l.livraisonForbiddenTitle,
          onTap: () => Navigator.of(context).push(
            MaterialPageRoute(builder: (_) => const LivraisonForbiddenScreen()),
          ),
        ),
      ),
      const SizedBox(height: 8),
      CheckboxListTile(
        value: _ack,
        onChanged: (v) => setState(() => _ack = v ?? false),
        controlAffinity: ListTileControlAffinity.leading,
        contentPadding: EdgeInsets.zero,
        title: Text(l.livraisonAck, style: const TextStyle(fontSize: 14)),
      ),
    ];
  }
}

/// Trajet · Colis · Paiement (les trois étapes de l'envoi).
class LivraisonSteps extends StatelessWidget {
  const LivraisonSteps({super.key, required this.step});

  final int step;

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final labels = [
      l.livraisonStepRoute,
      l.livraisonStepParcel,
      l.livraisonStepPayment,
    ];
    return Row(
      children: [
        for (var i = 0; i < 3; i++) ...[
          if (i > 0) const SizedBox(width: 6),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  height: 4,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(2),
                    color: i + 1 < step
                        ? AppColors.feedbackSuccess
                        : i + 1 == step
                        ? AppColors.accentPrimary
                        : AppColors.border,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  labels[i],
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: i + 1 == step ? FontWeight.w700 : null,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}

/// Ce qu'on ne livre pas (maquette 36, écran 4 ; LIV-4).
class LivraisonForbiddenScreen extends ConsumerWidget {
  const LivraisonForbiddenScreen({super.key});

  static const _all = [
    'MEDICINES',
    'CASH_JEWELS_PAPERS',
    'WEAPONS_DRUGS_DANGEROUS',
    'GAS_FLAMMABLE',
    'LIVE_ANIMALS',
    'FRESH_FOOD',
    'ILLEGAL',
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = L.of(context);
    final keys = ref.watch(livraisonConfigProvider).valueOrNull?.forbidden;
    return KoryPage(
      title: l.livraisonForbiddenTitle,
      subtitle: l.livraisonName,
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        children: [
          Text(
            l.livraisonForbiddenIntro,
            style: TextStyle(color: AppColors.textSecondary),
          ),
          const SizedBox(height: 12),
          KoryCard(
            padding: EdgeInsets.zero,
            child: Column(
              children: [
                for (final key in (keys == null || keys.isEmpty ? _all : keys))
                  Builder(
                    builder: (context) {
                      final (title, sub) = livraisonForbiddenLabel(l, key);
                      return ListTile(
                        leading: CircleAvatar(
                          radius: 16,
                          backgroundColor: AppColors.securityCritical
                              .withValues(alpha: 0.12),
                          child: Icon(
                            Icons.close,
                            size: 18,
                            color: AppColors.securityCritical,
                          ),
                        ),
                        title: Text(
                          title,
                          style: const TextStyle(fontWeight: FontWeight.w700),
                        ),
                        subtitle: sub.isEmpty ? null : Text(sub),
                      );
                    },
                  ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          KoryNotice(icon: Icons.info_outline, text: l.livraisonValuablesNote),
        ],
      ),
    );
  }
}
