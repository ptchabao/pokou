import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:latlong2/latlong.dart';

import '../../../core/api/api_exceptions.dart';
import '../../../core/maps/courier_ride_map.dart';
import '../../../core/maps/maps_models.dart';
import '../../../core/theme/app_colors.dart';
import '../../../l10n/app_localizations.dart';
import '../../honam/data/honam_models.dart';
import '../../honam/presentation/courier_ride_screens.dart'
    show CourierLocationBeacon, openInMaps;
import '../../honam/presentation/honam_controller.dart'
    show courierStatusProvider;
import '../../honam/presentation/honam_send_screen.dart' show currentPosition;
import '../../honam/presentation/honam_tracking.dart' show honamRelayedCall;
import '../../honam/presentation/honam_ui.dart';
import '../../kory/presentation/kory_controller.dart' show formatFcfa;
import '../../kory/presentation/kory_ui.dart';
import '../data/livraison_models.dart';
import 'livraison_controller.dart';

/// Les courses colis et achats du coursier (Win Pokou pour trois services,
/// maquette 38). Les ordonnances Honam Pharmacie restent dans la liste
/// existante, au-dessus (WIN-02 : une ordonnance passe avant un colis).
final livraisonCourierRidesProvider =
    FutureProvider.autoDispose<LivraisonCourierRides?>((ref) async {
      if (!ref.watch(livraisonOpenProvider)) return null;
      final status = ref.watch(courierStatusProvider).valueOrNull;
      final here = status?.available == true
          ? await currentPosition(ask: false)
          : null;
      try {
        return await ref
            .read(livraisonRepositoryProvider)
            .courierRides(lat: here?.latitude, lng: here?.longitude);
      } catch (_) {
        // Fermé (404) ou hors ligne : rien de plus dans le mode coursier.
        return null;
      }
    });

/// La section ajoutée au mode coursier : types de courses (LIV-15), gains
/// du mois par type, courses en cours, courses proposées (LIV-16). Fermé,
/// elle ne montre rien.
class LivraisonCourierSection extends ConsumerStatefulWidget {
  const LivraisonCourierSection({
    super.key,
    required this.status,
    required this.ended,
  });

  final CourierStatus status;
  final bool ended;

  @override
  ConsumerState<LivraisonCourierSection> createState() =>
      _LivraisonCourierSectionState();
}

class _LivraisonCourierSectionState
    extends ConsumerState<LivraisonCourierSection> {
  Timer? _poll;
  final _shown = <int>{};

  @override
  void initState() {
    super.initState();
    // Disponible, on relit les courses proposées toutes les 20 secondes.
    _poll = Timer.periodic(const Duration(seconds: 20), (_) {
      if (mounted && widget.status.available) {
        ref.invalidate(livraisonCourierRidesProvider);
      }
    });
  }

  @override
  void dispose() {
    _poll?.cancel();
    super.dispose();
  }

  void _openOffer(LivraisonOffer offer) {
    _shown.add(offer.id);
    Navigator.of(context).push(
      MaterialPageRoute(
        fullscreenDialog: true,
        builder: (_) => LivraisonOfferScreen(offer: offer),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    if (!ref.watch(livraisonOpenProvider)) return const SizedBox.shrink();
    final rides = ref.watch(livraisonCourierRidesProvider).valueOrNull;
    if (rides == null) return const SizedBox.shrink();
    final active = [
      for (final s in rides.mine)
        if (!s.isFinished) s,
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SizedBox(height: 10),
        KoryCard(
          padding: EdgeInsets.zero,
          child: HonamLinkRow(
            icon: Icons.tune,
            title: l.livraisonCourierTypesTitle,
            subtitle: l.livraisonCourierTypesSummary(
              rides.colisRides,
              rides.assimeRides,
              formatFcfa(rides.monthTotal),
            ),
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => LivraisonCourierTypesScreen(
                  status: widget.status,
                  initial: rides.types,
                ),
              ),
            ),
          ),
        ),
        if (active.isNotEmpty) ...[
          KorySection(l.livraisonCourierMyRides),
          for (final s in active)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: KoryCard(
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => LivraisonRideScreen(shipmentId: s.id),
                  ),
                ),
                child: KoryPersonRow(
                  name: s.isAssime
                      ? l.livraisonKindAssime
                      : l.livraisonKindColis(livraisonSizeLabel(l, s.size)),
                  subtitle: livraisonStatusLabel(l, s),
                  trailing: Text(formatFcfa(s.courierEarns ?? 0)),
                ),
              ),
            ),
        ],
        if (!widget.ended)
          for (final offer in rides.available)
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Material(
                color: AppColors.feedbackSuccess,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: ListTile(
                  leading: const Icon(
                    Icons.inventory_2_outlined,
                    color: Colors.white,
                  ),
                  title: Text(
                    offer.kind == 'ASSIME'
                        ? l.livraisonNewAssimeRide
                        : l.livraisonNewColisRide,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  subtitle: Text(
                    '${formatFcfa(offer.earns)} · ${l.livraisonCredits(offer.credits)}',
                    style: const TextStyle(color: Colors.white70),
                  ),
                  trailing: const Icon(
                    Icons.chevron_right,
                    color: Colors.white,
                  ),
                  onTap: () => _openOffer(offer),
                ),
              ),
            ),
      ],
    );
  }
}

/// Mode coursier : les courses que tu acceptes (maquette 38, écran 15).
class LivraisonCourierTypesScreen extends ConsumerStatefulWidget {
  const LivraisonCourierTypesScreen({
    super.key,
    required this.status,
    required this.initial,
  });

  final CourierStatus status;
  final Set<String> initial;

  @override
  ConsumerState<LivraisonCourierTypesScreen> createState() =>
      _LivraisonCourierTypesScreenState();
}

class _LivraisonCourierTypesScreenState
    extends ConsumerState<LivraisonCourierTypesScreen> {
  late Set<String> _types = {...widget.initial};
  bool _busy = false;

  Future<void> _toggle(String type, bool on) async {
    final next = {..._types};
    on ? next.add(type) : next.remove(type);
    setState(() {
      _types = next;
      _busy = true;
    });
    try {
      final saved = await ref
          .read(livraisonRepositoryProvider)
          .setCourierTypes(next);
      if (mounted) setState(() => _types = saved);
      ref.invalidate(livraisonCourierRidesProvider);
    } catch (_) {
      if (mounted) koryFailed(context);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final status = widget.status;
    final rides = ref.watch(livraisonCourierRidesProvider).valueOrNull;
    final pack = status.packs
        .where((p) => p.code == status.currentPack)
        .firstOrNull;
    Widget row(String type, String title, String subtitle) => SwitchListTile(
      value: _types.contains(type),
      onChanged: _busy ? null : (v) => _toggle(type, v),
      activeTrackColor: AppColors.feedbackSuccess,
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w700)),
      subtitle: Text(subtitle),
    );
    return KoryPage(
      title: l.honamCourierMode,
      subtitle: l.livraisonCourierTypesTitle,
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        children: [
          if (status.packRides != null)
            KoryCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l.livraisonPackLine(
                      pack?.label ?? '',
                      status.ridesLeft,
                      status.packRides!,
                    ),
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    l.livraisonCreditRule,
                    style: TextStyle(color: AppColors.textSecondary),
                  ),
                ],
              ),
            ),
          KorySection(l.livraisonRidesYouAccept),
          KoryCard(
            padding: EdgeInsets.zero,
            child: Column(
              children: [
                row(
                  'PHARMACIE',
                  l.livraisonTypePharmacy,
                  l.livraisonTypePharmacySub,
                ),
                row('COLIS', l.livraisonTypeColis, l.livraisonTypeColisSub),
                row('ASSIME', l.livraisonTypeAssime, l.livraisonTypeAssimeSub),
              ],
            ),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: KoryCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l.livraisonMonthEarnings,
                        style: TextStyle(color: AppColors.textSecondary),
                      ),
                      Text(
                        formatFcfa(
                          status.monthEarnings + (rides?.monthTotal ?? 0),
                        ),
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Text(
                        l.livraisonEarningsByType(
                          status.monthPaidRides,
                          rides?.colisRides ?? 0,
                          rides?.assimeRides ?? 0,
                        ),
                        style: TextStyle(
                          fontSize: 12,
                          color: AppColors.textMuted,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: KoryCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l.courierDefaults,
                        style: TextStyle(color: AppColors.textSecondary),
                      ),
                      Text(
                        l.courierCountOf(
                          status.defaultsCount,
                          status.maxDefaults,
                        ),
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Text(
                        l.livraisonAllRidesCount,
                        style: TextStyle(
                          fontSize: 12,
                          color: AppColors.textMuted,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Proposition : un colis ou un achat (maquette 38, écran 16 ; LIV-16) —
/// plein écran, 30 secondes pour répondre, comme les ordonnances.
class LivraisonOfferScreen extends ConsumerStatefulWidget {
  const LivraisonOfferScreen({super.key, required this.offer});

  final LivraisonOffer offer;

  @override
  ConsumerState<LivraisonOfferScreen> createState() =>
      _LivraisonOfferScreenState();
}

class _LivraisonOfferScreenState extends ConsumerState<LivraisonOfferScreen> {
  late int _left = widget.offer.secondsLeft.clamp(1, 30);
  Timer? _timer;
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_left > 1) {
        setState(() => _left--);
      } else {
        timer.cancel();
        _decline();
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _decline() {
    _timer?.cancel();
    ref
        .read(livraisonRepositoryProvider)
        .courierAction(widget.offer.id, 'decline')
        .then<void>((_) {}, onError: (_) {});
    ref.invalidate(livraisonCourierRidesProvider);
    if (mounted) Navigator.of(context).maybePop();
  }

  Future<void> _accept() async {
    _timer?.cancel();
    setState(() => _busy = true);
    try {
      await ref
          .read(livraisonRepositoryProvider)
          .courierAction(widget.offer.id, 'accept');
      HapticFeedback.lightImpact();
      ref.invalidate(livraisonCourierRidesProvider);
      ref.invalidate(courierStatusProvider);
      if (!mounted) return;
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (_) => LivraisonRideScreen(shipmentId: widget.offer.id),
        ),
      );
    } on ApiException catch (error) {
      if (mounted) {
        koryToast(context, error.message);
        Navigator.of(context).maybePop();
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
    final o = widget.offer;
    return KoryPage(
      title: l.livraisonNewRide,
      subtitle: l.livraisonAnswerIn30,
      footer: KoryFooter(
        children: [
          Row(
            children: [
              Expanded(
                child: KoryButton(
                  label: l.livraisonPass,
                  outlined: true,
                  onPressed: _busy ? null : _decline,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.feedbackSuccess,
                    minimumSize: const Size(64, 52),
                    shape: const StadiumBorder(),
                  ),
                  onPressed: _busy ? null : _accept,
                  child: Text(l.livraisonAccept),
                ),
              ),
            ],
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      formatFcfa(o.earns),
                      style: const TextStyle(
                        fontFamily: 'Outfit',
                        fontSize: 32,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      l.livraisonOfferTier(o.tierFrom, o.tierTo, o.credits),
                      style: TextStyle(color: AppColors.textSecondary),
                    ),
                  ],
                ),
              ),
              Container(
                width: 56,
                height: 56,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.accentPrimary, width: 3),
                ),
                child: Text(
                  '$_left',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: AppColors.accentPrimary,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: HonamPill(
              o.kind == 'ASSIME'
                  ? l.livraisonChipAssime
                  : l.livraisonChipColis(livraisonSizeLabel(l, o.size)),
            ),
          ),
          const SizedBox(height: 12),
          KoryCard(
            child: Column(
              children: [
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: Icon(
                    Icons.place_outlined,
                    color: AppColors.accentPrimary,
                  ),
                  title: Text(l.livraisonPickupLine(o.pickupName ?? '')),
                  subtitle: Text(
                    [
                      if (o.pickupArea != null) o.pickupArea!,
                      if (o.toPickupKm != null)
                        l.livraisonFromYou(o.toPickupKm!.toStringAsFixed(1)),
                    ].join(' · '),
                  ),
                ),
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: Icon(
                    Icons.people_outline,
                    color: AppColors.accentPrimary,
                  ),
                  title: Text(l.livraisonDropoffLine(o.dropoffName ?? '')),
                  subtitle: Text(
                    [
                      if (o.dropoffArea != null) o.dropoffArea!,
                      if (o.distanceKm != null)
                        l.livraisonAfterPickup(
                          o.distanceKm!.toStringAsFixed(1),
                        ),
                    ].join(' · '),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          Text(
            l.livraisonAlreadyPaid(o.payerName ?? '', o.dropoffName ?? ''),
            style: TextStyle(fontSize: 13, color: AppColors.textSecondary),
          ),
        ],
      ),
    );
  }
}

/// La course en cours (maquette 38, écrans 17 et 18) : retrait avec la
/// vérification du colis (ou le refus motivé), remise au code, destinataire
/// absent (10 minutes et deux appels relayés).
class LivraisonRideScreen extends ConsumerStatefulWidget {
  const LivraisonRideScreen({super.key, required this.shipmentId});

  final int shipmentId;

  @override
  ConsumerState<LivraisonRideScreen> createState() =>
      _LivraisonRideScreenState();
}

class _LivraisonRideScreenState extends ConsumerState<LivraisonRideScreen> {
  bool _sizeOk = false;
  bool _nothingForbidden = false;
  bool _busy = false;
  final _code = TextEditingController();
  final _pickupCode = TextEditingController();
  Timer? _tick;

  @override
  void initState() {
    super.initState();
    _tick = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    _tick?.cancel();
    _code.dispose();
    _pickupCode.dispose();
    super.dispose();
  }

  void _refresh() {
    ref.invalidate(livraisonShipmentProvider(widget.shipmentId));
    ref.invalidate(livraisonCourierRidesProvider);
    ref.invalidate(courierStatusProvider);
  }

  Future<void> _act(
    String action, {
    Map<String, dynamic>? body,
    String? done,
  }) async {
    setState(() => _busy = true);
    try {
      await ref
          .read(livraisonRepositoryProvider)
          .courierAction(widget.shipmentId, action, body: body);
      _refresh();
      if (done != null && mounted) koryToast(context, done);
    } on ApiException catch (error) {
      if (mounted) koryToast(context, error.message);
      _refresh();
    } catch (_) {
      if (mounted) koryFailed(context);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _refuse() async {
    final l = L.of(context);
    final reasons = {
      'TOO_BIG': l.livraisonRefuseTooBig,
      'PACKAGING': l.livraisonRefusePackaging,
      'FORBIDDEN': l.livraisonRefuseForbidden,
      'NOT_SHOWN': l.livraisonRefuseNotShown,
      'OTHER': l.livraisonIncidentOther,
    };
    final reason = await showDialog<String>(
      context: context,
      builder: (d) => SimpleDialog(
        title: Text(l.livraisonRefuseWithReason),
        children: [
          for (final e in reasons.entries)
            SimpleDialogOption(
              onPressed: () => Navigator.pop(d, e.key),
              child: Text(e.value),
            ),
        ],
      ),
    );
    if (reason != null) await _act('refuse', body: {'reason': reason});
  }

  Future<void> _call(Shipment s) async {
    final target = s.recipientUserId;
    await _act('call');
    if (target != null && mounted) await honamRelayedCall(context, ref, target);
  }

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final s = ref
        .watch(livraisonShipmentProvider(widget.shipmentId))
        .valueOrNull;
    if (s == null) {
      return KoryPage(
        title: l.livraisonName,
        loading: true,
        body: const SizedBox.shrink(),
      );
    }
    final pickupName = s.isAssime ? (s.sellerName ?? '') : (s.senderName ?? '');
    final who = s.recipientName ?? '';
    switch (s.status) {
      case 'ASSIGNED':
        return KoryPage(
          title: l.livraisonPickupAt(pickupName),
          subtitle: s.isAssime
              ? l.livraisonKindAssime
              : l.livraisonParcelFor(who),
          footer: KoryFooter(
            children: [
              KoryButton(
                label: l.livraisonPickedUp,
                busy: _busy,
                onPressed:
                    !_sizeOk ||
                        !_nothingForbidden ||
                        _busy ||
                        (s.isAssime && _pickupCode.text.trim().length < 3)
                    ? null
                    : () => _act(
                        'pickup',
                        body: {
                          'size_ok': _sizeOk,
                          'nothing_forbidden': _nothingForbidden,
                          if (s.isAssime)
                            'pickup_code': _pickupCode.text.trim(),
                        },
                      ),
              ),
            ],
          ),
          body: ListView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
            children: [
              KoryNotice(
                tone: KoryTone.success,
                icon: Icons.verified_user_outlined,
                text: l.livraisonAtPickup(pickupName, s.pickupAddress),
              ),
              if (s.pickupLandmark != null) ...[
                const SizedBox(height: 8),
                Text(
                  s.pickupLandmark!,
                  style: TextStyle(color: AppColors.textSecondary),
                ),
              ],
              if (s.pickupLat != null)
                TextButton.icon(
                  onPressed: () => openInMaps(s.pickupLat!, s.pickupLng!),
                  icon: const Icon(Icons.map_outlined),
                  label: Text(l.livraisonOpenMaps),
                ),
              _rideMap(s),
              KorySection(l.livraisonBeforeLeaving),
              CheckboxListTile(
                value: _sizeOk,
                onChanged: (v) => setState(() => _sizeOk = v ?? false),
                controlAffinity: ListTileControlAffinity.leading,
                contentPadding: EdgeInsets.zero,
                title: Text(
                  l.livraisonSizeMatches(livraisonSizeLabel(l, s.size)),
                ),
              ),
              CheckboxListTile(
                value: _nothingForbidden,
                onChanged: (v) =>
                    setState(() => _nothingForbidden = v ?? false),
                controlAffinity: ListTileControlAffinity.leading,
                contentPadding: EdgeInsets.zero,
                title: Text(l.livraisonNothingForbidden),
              ),
              if (s.isAssime) ...[
                KorySection(l.livraisonAskPickupCode),
                HonamCodeBoxes(
                  controller: _pickupCode,
                  length: 3,
                  onCompleted: (_) => setState(() {}),
                ),
              ],
              const SizedBox(height: 10),
              KoryNotice(
                tone: KoryTone.success,
                icon: Icons.lock_outline,
                text: l.livraisonCourseHeld(
                  formatFcfa(s.courierEarns ?? 0),
                  who,
                ),
              ),
              const SizedBox(height: 10),
              KoryCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l.livraisonRefuseParcel,
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      l.livraisonRefuseParcelBody,
                      style: TextStyle(color: AppColors.textSecondary),
                    ),
                    const SizedBox(height: 8),
                    KoryButton(
                      label: l.livraisonRefuseWithReason,
                      outlined: true,
                      onPressed: _busy ? null : _refuse,
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      case 'PICKED_UP':
        final absent = s.absentStartedAt;
        if (absent != null) return _absentPage(l, s, absent);
        return KoryPage(
          title: l.livraisonDeliveryTo(who),
          subtitle: s.isAssime ? l.livraisonKindAssime : l.livraisonName,
          footer: KoryFooter(
            children: [
              KoryButton(
                label: l.livraisonValidateCode,
                busy: _busy,
                onPressed: _code.text.trim().length < 4 || _busy
                    ? null
                    : () => _act(
                        'deliver',
                        body: {'code': _code.text.trim()},
                        done: l.livraisonStDelivered,
                      ),
              ),
              TextButton(
                onPressed: _busy
                    ? null
                    : () async {
                        final here = await currentPosition(ask: false);
                        await _act(
                          'absent',
                          body: {
                            'latitude': here?.latitude ?? s.dropoffLat ?? 0,
                            'longitude': here?.longitude ?? s.dropoffLng ?? 0,
                          },
                        );
                      },
                child: Text(l.livraisonRecipientNoAnswer(who)),
              ),
            ],
          ),
          body: ListView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
            children: [
              _rideMap(s),
              const SizedBox(height: 8),
              if (s.dropoffLat != null)
                KoryCard(
                  padding: EdgeInsets.zero,
                  child: HonamLinkRow(
                    icon: Icons.map_outlined,
                    title: s.dropoffAddress ?? l.livraisonOpenMaps,
                    subtitle: s.dropoffLandmark,
                    onTap: () => openInMaps(s.dropoffLat!, s.dropoffLng!),
                  ),
                ),
              KorySection(l.livraisonAskCode(who)),
              HonamCodeBoxes(
                controller: _code,
                length: 4,
                onCompleted: (_) => setState(() {}),
              ),
              const SizedBox(height: 10),
              KoryNotice(
                icon: Icons.info_outline,
                text: l.livraisonCodeOnlyInHand,
              ),
            ],
          ),
        );
      case 'RETURNING':
        return KoryPage(
          title: l.livraisonReturnTitle,
          subtitle: l.livraisonPickupAt(pickupName),
          footer: KoryFooter(
            children: [
              KoryButton(
                label: l.livraisonReturnedButton,
                busy: _busy,
                onPressed: _busy ? null : () => _act('returned'),
              ),
            ],
          ),
          body: ListView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
            children: [
              KoryNotice(
                icon: Icons.undo,
                text: l.livraisonReturnBody(pickupName),
              ),
              if (s.pickupLat != null)
                TextButton.icon(
                  onPressed: () => openInMaps(s.pickupLat!, s.pickupLng!),
                  icon: const Icon(Icons.map_outlined),
                  label: Text(l.livraisonOpenMaps),
                ),
              _rideMap(s),
            ],
          ),
        );
      default:
        return KoryPage(
          title: l.livraisonName,
          subtitle: livraisonStatusLabel(l, s),
          body: ListView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
            children: [
              KoryNotice(
                tone: s.status == 'DELIVERED'
                    ? KoryTone.success
                    : KoryTone.neutral,
                icon: Icons.info_outline,
                text:
                    s.status == 'DELIVERED' ||
                        s.status == 'RETURNED' ||
                        s.status == 'REFUSED_DELIVERY'
                    ? l.livraisonCourierPaidOnCode(
                        formatFcfa(s.courierEarns ?? 0),
                      )
                    : livraisonStatusLabel(l, s),
              ),
            ],
          ),
        );
    }
  }

  /// La carte de la course : le coursier, le retrait puis la remise, le
  /// tracé (Google Maps si la console l'a réglé, sinon OpenStreetMap et
  /// ligne droite), « Itinéraire » et l'appel relayé par Pokou. Écran
  /// ouvert, pendant la course, la position part toutes les 15 s pour le
  /// suivi côté client (même règle que Honam Pharmacie).
  Widget _rideMap(Shipment s) {
    final pickup = s.pickupLat == null
        ? null
        : LatLng(s.pickupLat!, s.pickupLng!);
    final dropoff = s.dropoffLat == null
        ? null
        : LatLng(s.dropoffLat!, s.dropoffLng!);
    final toDropoff = s.status == 'PICKED_UP';
    final contact = toDropoff
        ? s.recipientUserId
        : (s.isAssime ? s.sellerUserId : s.senderUserId);
    return Padding(
      padding: const EdgeInsets.only(top: 8, bottom: 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (s.status == 'ASSIGNED' || s.status == 'PICKED_UP')
            CourierLocationBeacon(
              orderIds: [s.id],
              send: (ref, id, lat, lng) => ref
                  .read(livraisonRepositoryProvider)
                  .sendLocation(id, lat, lng),
            ),
          CourierRideMapCard(
            key: ValueKey('livraison-ride-map-${s.id}-${s.status}'),
            ride: RideRef('livraison', s.id),
            fallbackDestination: toDropoff ? dropoff : pickup,
            onCall: contact == null
                ? null
                : () => honamRelayedCall(context, ref, contact),
          ),
        ],
      ),
    );
  }

  Widget _absentPage(L l, Shipment s, DateTime started) {
    final who = s.recipientName ?? '';
    final elapsed = DateTime.now().toUtc().difference(started.toUtc());
    const wait = Duration(minutes: 10);
    final left = wait - elapsed;
    final waited = left.isNegative;
    String mmss(Duration d) =>
        '${d.inMinutes}:${(d.inSeconds % 60).toString().padLeft(2, '0')}';
    final canDeclare = waited && s.absentCalls >= 2;
    return KoryPage(
      title: l.livraisonDeliveryTo(who),
      subtitle: s.isAssime ? l.livraisonKindAssime : l.livraisonName,
      footer: KoryFooter(
        children: [
          KoryButton(
            label: l.livraisonCallName(who),
            busy: _busy,
            onPressed: _busy ? null : () => _call(s),
          ),
          TextButton(
            onPressed: canDeclare && !_busy
                ? () => _act('absent/declare')
                : null,
            child: Text(
              canDeclare
                  ? l.livraisonDeclareAbsent
                  : l.livraisonDeclareAbsentIn(
                      mmss(waited ? Duration.zero : left),
                    ),
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        children: [
          Center(
            child: Container(
              width: 120,
              height: 120,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.accentPrimary, width: 5),
              ),
              child: Text(
                mmss(waited ? wait : elapsed),
                style: const TextStyle(
                  fontFamily: 'Outfit',
                  fontSize: 28,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
          const SizedBox(height: 10),
          Text(
            l.livraisonNoAnswerTitle(who),
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontFamily: 'Outfit',
              fontSize: 19,
              fontWeight: FontWeight.w700,
            ),
          ),
          Text(
            l.livraisonPositionRecorded,
            textAlign: TextAlign.center,
            style: TextStyle(color: AppColors.textSecondary),
          ),
          const SizedBox(height: 12),
          KoryCard(
            child: Column(
              children: [
                KoryLine(
                  l.livraisonCallN(1),
                  s.absentCalls >= 1
                      ? l.livraisonCallDone
                      : l.livraisonCallToDo,
                ),
                KoryLine(
                  l.livraisonCallN(2),
                  s.absentCalls >= 2
                      ? l.livraisonCallDone
                      : l.livraisonCallToDo,
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          KoryNotice(
            icon: Icons.info_outline,
            text: s.isAssime
                ? l.livraisonAbsentRuleAssime(s.sellerName ?? '', who)
                : l.livraisonAbsentRuleColis,
          ),
        ],
      ),
    );
  }
}
