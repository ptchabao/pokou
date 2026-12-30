import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:latlong2/latlong.dart';

import '../../../core/api/api_exceptions.dart';
import '../../../core/maps/maps_models.dart';
import '../../../core/maps/ride_map.dart';
import '../../../core/theme/app_colors.dart';
import '../../../l10n/app_localizations.dart';
import '../../honam/presentation/honam_controller.dart' show openPayment;
import '../../honam/presentation/honam_send_screen.dart' show currentPosition;
import '../../honam/presentation/honam_tracking.dart' show honamRelayedCall;
import '../../kory/presentation/kory_ui.dart';
import '../../../core/widgets/pokou_sheet.dart';
import '../data/livraison_models.dart';
import 'livraison_controller.dart';
import 'livraison_send_screen.dart' show LivraisonSteps;

/// L'écran d'un envoi, pour chaque partie (maquette 36, écrans 5 à 9 ;
/// maquette 37, écrans 12 à 14) :
///
/// - l'expéditeur : récapitulatif et paiement sécurisé, recherche d'un
///   coursier, suivi, colis livré et note ;
/// - le destinataire : confirmer sa position, son code de livraison ;
/// - l'acheteuse Assimé : payer article, course et frais, puis vérifier
///   l'article devant le coursier et donner son code (ou le refuser) ;
/// - la vendeuse : livraison payée, code de retrait, « Article prêt ».
///
/// Relu toutes les 10 secondes pendant que l'écran est ouvert.
class LivraisonShipmentScreen extends ConsumerStatefulWidget {
  const LivraisonShipmentScreen({super.key, required this.shipmentId});

  final int shipmentId;

  @override
  ConsumerState<LivraisonShipmentScreen> createState() =>
      _LivraisonShipmentScreenState();
}

class _LivraisonShipmentScreenState
    extends ConsumerState<LivraisonShipmentScreen> {
  Timer? _poll;
  bool _busy = false;
  int _stars = 0;
  bool _packed = false;
  bool _checkedCourier = false;

  @override
  void initState() {
    super.initState();
    _poll = Timer.periodic(const Duration(seconds: 10), (_) {
      if (mounted) ref.invalidate(livraisonShipmentProvider(widget.shipmentId));
    });
  }

  @override
  void dispose() {
    _poll?.cancel();
    super.dispose();
  }

  void _refresh() {
    ref.invalidate(livraisonShipmentProvider(widget.shipmentId));
    ref.invalidate(livraisonShipmentsProvider);
  }

  Future<void> _run(Future<Object?> Function() action) async {
    setState(() => _busy = true);
    try {
      await action();
      _refresh();
    } on ApiException catch (error) {
      if (mounted) koryToast(context, error.message);
    } catch (_) {
      if (mounted) koryFailed(context);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _pay(Shipment s) async {
    final l = L.of(context);
    final method = await showPokouSheet<String>(
      context: context,
      backgroundColor: AppColors.surface,
      showDragHandle: true,
      builder: (sheet) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.phone_android),
              title: Text(l.livraisonPayMobileMoney),
              subtitle: Text(l.livraisonPayMobileMoneySub),
              onTap: () => Navigator.pop(sheet, 'mobile_money'),
            ),
            ListTile(
              leading: const Icon(Icons.credit_card),
              title: Text(l.livraisonPayCard),
              onTap: () => Navigator.pop(sheet, 'card'),
            ),
          ],
        ),
      ),
    );
    if (method == null || !mounted) return;
    final repository = ref.read(livraisonRepositoryProvider);
    final done = await openPayment(
      context,
      repository.pay(s.id, method: method),
    );
    if (mounted) _refresh();
    if (done && mounted) koryToast(context, l.livraisonPaidHeld);
  }

  Future<void> _confirmPosition(Shipment s) async {
    final l = L.of(context);
    final here = await currentPosition();
    if (here == null) {
      if (mounted) koryToast(context, l.livraisonNoPosition);
      return;
    }
    await _run(
      () => ref
          .read(livraisonRepositoryProvider)
          .confirmPosition(s.id, lat: here.latitude, lng: here.longitude),
    );
  }

  Future<void> _report(Shipment s) async {
    final l = L.of(context);
    final kinds = {
      'DAMAGED': l.livraisonIncidentDamaged,
      'NOT_DELIVERED': l.livraisonIncidentNotDelivered,
      'LATE': l.livraisonIncidentLate,
      'BEHAVIOUR': l.livraisonIncidentBehaviour,
      'OTHER': l.livraisonIncidentOther,
    };
    final kind = await showPokouSheet<String>(
      context: context,
      backgroundColor: AppColors.surface,
      showDragHandle: true,
      builder: (sheet) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (final e in kinds.entries)
              ListTile(
                title: Text(e.value),
                onTap: () => Navigator.pop(sheet, e.key),
              ),
          ],
        ),
      ),
    );
    if (kind == null || !mounted) return;
    await _run(
      () => ref.read(livraisonRepositoryProvider).incident(s.id, kind),
    );
    if (mounted) koryToast(context, l.livraisonIncidentSent);
  }

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final async = ref.watch(livraisonShipmentProvider(widget.shipmentId));
    final s = async.valueOrNull;
    if (s == null) {
      return KoryPage(
        title: l.livraisonName,
        loading: async.isLoading,
        body: Center(
          child: async.hasError
              ? TextButton(onPressed: _refresh, child: Text(l.actionRetry))
              : const SizedBox.shrink(),
        ),
      );
    }
    final view = _view(l, s);
    return KoryPage(
      title: view.title,
      subtitle: view.subtitle,
      footer: view.footer,
      body: RefreshIndicator(
        onRefresh: () async => _refresh(),
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
          children: view.children,
        ),
      ),
    );
  }

  ({String title, String? subtitle, List<Widget> children, Widget? footer})
  _view(L l, Shipment s) {
    if (s.isSeller) return _sellerView(l, s);
    if (s.isAssime) return _buyerView(l, s);
    if (s.isRecipient) return _recipientView(l, s);
    return _senderView(l, s);
  }

  // ── Expéditeur ────────────────────────────────────────────────────────

  ({String title, String? subtitle, List<Widget> children, Widget? footer})
  _senderView(L l, Shipment s) {
    final who = s.recipientName ?? '';
    switch (s.status) {
      case 'AWAITING_RECIPIENT':
        return (
          title: l.livraisonSummaryTitle,
          subtitle: l.livraisonStepOf(3, 3),
          children: [
            const LivraisonSteps(step: 3),
            const SizedBox(height: 12),
            KoryNotice(
              icon: Icons.hourglass_top,
              text: s.recipientOnPokou
                  ? l.livraisonWaitingPositionPokou(who)
                  : l.livraisonWaitingPositionSms(who),
            ),
            const SizedBox(height: 12),
            ..._route(l, s),
          ],
          footer: _cancelFooter(l, s),
        );
      case 'AWAITING_PAYMENT':
        return (
          title: l.livraisonSummaryTitle,
          subtitle: l.livraisonStepOf(3, 3),
          children: [
            const LivraisonSteps(step: 3),
            const SizedBox(height: 12),
            ..._route(l, s),
            const SizedBox(height: 10),
            _prices(l, s),
            if (s.recipientOnPokou && s.isSender) ...[
              KorySection(l.livraisonWhoPays),
              KoryChoice(
                selected: s.iPay,
                title: l.livraisonPayerMe,
                onTap: () => _run(
                  () => ref
                      .read(livraisonRepositoryProvider)
                      .action(s.id, 'payer', body: {'payer': 'SENDER'}),
                ),
              ),
              const SizedBox(height: 8),
              KoryChoice(
                selected: !s.iPay,
                title: l.livraisonPayerRecipient(who),
                subtitle: l.livraisonPayerRecipientSub,
                onTap: () => _run(
                  () => ref
                      .read(livraisonRepositoryProvider)
                      .action(s.id, 'payer', body: {'payer': 'RECIPIENT'}),
                ),
              ),
            ],
            const SizedBox(height: 12),
            _secureNotice(l, s),
          ],
          footer: s.iPay
              ? KoryFooter(
                  children: [
                    KoryButton(
                      label: l.livraisonPayAmount(
                        livraisonMoney(s.total, s.currency),
                      ),
                      busy: _busy,
                      onPressed: _busy ? null : () => _pay(s),
                    ),
                  ],
                )
              : _cancelFooter(l, s),
        );
      case 'SEARCHING':
        return (
          title: l.livraisonSearchingTitle,
          subtitle: l.livraisonParcelFor(who),
          children: [
            const SizedBox(height: 24),
            Center(
              child: Icon(
                Icons.two_wheeler,
                size: 56,
                color: AppColors.accentPrimary,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              l.livraisonSearchingHead,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontFamily: 'Outfit',
                fontSize: 20,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              l.livraisonSearchingBody,
              textAlign: TextAlign.center,
              style: TextStyle(color: AppColors.textSecondary),
            ),
            const SizedBox(height: 16),
            if (s.noCourier)
              KoryNotice(
                tone: KoryTone.warning,
                icon: Icons.timer_outlined,
                text: l.livraisonNoCourier,
                children: [
                  TextButton(
                    onPressed: _busy
                        ? null
                        : () => _run(
                            () => ref
                                .read(livraisonRepositoryProvider)
                                .action(s.id, 'relaunch'),
                          ),
                    child: Text(l.livraisonRetry),
                  ),
                ],
              )
            else
              KoryNotice(
                icon: Icons.timer_outlined,
                text: l.livraisonTenMinutes,
              ),
          ],
          footer: _cancelFooter(l, s, label: l.livraisonCancelRequest),
        );
      case 'ASSIGNED':
      case 'PICKED_UP':
        return (
          title: l.livraisonParcelFor(who),
          subtitle: livraisonStatusLabel(l, s),
          children: [
            _courierCard(l, s),
            const SizedBox(height: 10),
            LivraisonTrack(step: s.step),
            const SizedBox(height: 10),
            KoryCard(
              child: Column(
                children: [
                  KoryLine(
                    l.livraisonRecipientHasCode(who),
                    '',
                    caption: l.livraisonGivesCodeInHand,
                  ),
                  KoryLine(
                    l.livraisonSecurePayment,
                    livraisonMoney(s.total, s.currency),
                    caption: l.livraisonPaidToCourierOnCode,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
            Text(
              l.livraisonRelayedCallNote,
              style: TextStyle(fontSize: 12, color: AppColors.textMuted),
            ),
          ],
          footer: KoryFooter(
            children: [
              TextButton.icon(
                onPressed: () => _report(s),
                icon: const Icon(Icons.info_outline),
                label: Text(l.livraisonProblem),
              ),
            ],
          ),
        );
      case 'DELIVERED':
        return (
          title: l.livraisonDeliveredTitle,
          subtitle: l.livraisonName,
          children: [
            const SizedBox(height: 12),
            Center(
              child: CircleAvatar(
                radius: 32,
                backgroundColor: AppColors.feedbackSuccess.withValues(
                  alpha: 0.12,
                ),
                child: Icon(
                  Icons.check,
                  size: 32,
                  color: AppColors.feedbackSuccess,
                ),
              ),
            ),
            const SizedBox(height: 10),
            Text(
              l.livraisonDeliveredTo(who),
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontFamily: 'Outfit',
                fontSize: 20,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 12),
            KoryCard(
              child: Column(
                children: [
                  KoryLine(
                    '${livraisonSizeLabel(l, s.size)} · ${s.content}',
                    '',
                  ),
                  KoryLine(
                    l.livraisonCourseLabel,
                    livraisonMoney(s.coursePrice + s.largeFee, s.currency),
                    caption: l.livraisonPaidTo(s.courier?.name ?? ''),
                  ),
                ],
              ),
            ),
            KorySection(l.livraisonHowWasIt),
            _StarsRow(
              value: s.rating ?? _stars,
              onChanged: s.rating != null
                  ? null
                  : (v) => setState(() => _stars = v),
            ),
            const SizedBox(height: 10),
            KoryNotice(
              icon: Icons.info_outline,
              text: l.livraisonRatingNote(s.courier?.name ?? ''),
            ),
          ],
          footer: KoryFooter(
            children: [
              if (s.rating == null)
                KoryButton(
                  label: l.livraisonSendRating,
                  busy: _busy,
                  onPressed: _stars == 0 || _busy
                      ? null
                      : () => _run(
                          () => ref
                              .read(livraisonRepositoryProvider)
                              .action(s.id, 'rate', body: {'stars': _stars}),
                        ),
                ),
              TextButton(
                onPressed: () => _report(s),
                child: Text(l.livraisonReportProblem),
              ),
            ],
          ),
        );
      default:
        return (
          title: l.livraisonName,
          subtitle: livraisonStatusLabel(l, s),
          children: [_endNotice(l, s)],
          footer: null,
        );
    }
  }

  // ── Destinataire d'un colis ───────────────────────────────────────────

  ({String title, String? subtitle, List<Widget> children, Widget? footer})
  _recipientView(L l, Shipment s) {
    final sender = s.senderName ?? '';
    return (
      title: l.livraisonForYouTitle,
      subtitle: livraisonStatusLabel(l, s),
      children: [
        KoryCard(
          borderColor: AppColors.accentPrimary,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l.livraisonName.toUpperCase(),
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: AppColors.accentPrimary,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                l.livraisonSendsYou(sender, livraisonSizeLabel(l, s.size)),
                style: const TextStyle(fontWeight: FontWeight.w700),
              ),
              if (s.courier != null && s.etaMinutes != null)
                Text(
                  l.livraisonArrivesIn(s.courier!.name ?? '', s.etaMinutes!),
                ),
              if (s.deliveryCode != null) ...[
                const SizedBox(height: 10),
                LivraisonCodeBoxes(code: s.deliveryCode!),
                const SizedBox(height: 8),
                KoryNotice(
                  tone: KoryTone.warning,
                  text: l.livraisonGiveCodeOnlyInHand,
                ),
              ],
            ],
          ),
        ),
        const SizedBox(height: 10),
        if (s.recipientConfirmed)
          KoryNotice(
            icon: Icons.lock_outline,
            text: l.livraisonPositionConfirmed,
          )
        else
          KoryNotice(
            tone: KoryTone.warning,
            icon: Icons.place_outlined,
            text: l.livraisonConfirmPositionBody,
          ),
        if (s.courier != null) ...[
          const SizedBox(height: 10),
          _courierCard(l, s),
        ],
        if (s.status == 'AWAITING_PAYMENT' && s.iPay) ...[
          const SizedBox(height: 10),
          _prices(l, s),
        ],
        if (s.isFinished) ...[const SizedBox(height: 10), _endNotice(l, s)],
      ],
      footer: !s.recipientConfirmed && !s.isFinished
          ? KoryFooter(
              children: [
                KoryButton(
                  label: l.livraisonConfirmPosition,
                  busy: _busy,
                  onPressed: _busy ? null : () => _confirmPosition(s),
                ),
              ],
            )
          : s.status == 'AWAITING_PAYMENT' && s.iPay
          ? KoryFooter(
              children: [
                KoryButton(
                  label: l.livraisonPayAmount(
                    livraisonMoney(s.total, s.currency),
                  ),
                  busy: _busy,
                  onPressed: _busy ? null : () => _pay(s),
                ),
              ],
            )
          : null,
    );
  }

  // ── Achat Assimé : l'acheteuse ────────────────────────────────────────

  ({String title, String? subtitle, List<Widget> children, Widget? footer})
  _buyerView(L l, Shipment s) {
    final courier = s.courier?.name ?? '';
    if (s.status == 'AWAITING_PAYMENT') {
      return (
        title: l.livraisonAssimeOrderTitle,
        subtitle: '${s.productTitle ?? ''} · ${s.sellerName ?? ''}',
        children: [
          ..._route(l, s),
          const SizedBox(height: 10),
          _prices(l, s),
          const SizedBox(height: 10),
          KoryNotice(
            tone: KoryTone.success,
            icon: Icons.lock_outline,
            text: l.livraisonAssimeSecure(s.sellerName ?? ''),
          ),
          const SizedBox(height: 8),
          KoryNotice(
            icon: Icons.info_outline,
            text: l.livraisonAssimeRefuseInfo,
          ),
        ],
        footer: KoryFooter(
          children: [
            KoryButton(
              label: l.livraisonPayAmount(livraisonMoney(s.total, s.currency)),
              busy: _busy,
              onPressed: _busy ? null : () => _pay(s),
            ),
          ],
        ),
      );
    }
    if (s.status == 'PICKED_UP') {
      return (
        title: l.livraisonArrivedTitle,
        subtitle: '${s.productTitle ?? ''} · ${s.sellerName ?? ''}',
        children: [
          const SizedBox(height: 8),
          Center(
            child: Icon(
              Icons.two_wheeler,
              size: 40,
              color: AppColors.accentPrimary,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            l.livraisonCourierAtDoor(courier),
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontFamily: 'Outfit',
              fontSize: 19,
              fontWeight: FontWeight.w700,
            ),
          ),
          Text(
            l.livraisonOpenAndCheck,
            textAlign: TextAlign.center,
            style: TextStyle(color: AppColors.textSecondary),
          ),
          const SizedBox(height: 12),
          if (s.deliveryCode != null)
            KoryCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l.livraisonYourCodeIfOk,
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 8),
                  LivraisonCodeBoxes(code: s.deliveryCode!),
                ],
              ),
            ),
          const SizedBox(height: 10),
          KoryCard(
            child: Column(
              children: [
                KoryLine(
                  l.livraisonReceives(s.sellerName ?? ''),
                  livraisonMoney(s.sellerReceives ?? 0, s.currency),
                ),
                KoryLine(
                  l.livraisonReceives(courier),
                  livraisonMoney(s.courierReceives ?? 0, s.currency),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          KoryNotice(
            tone: KoryTone.warning,
            icon: Icons.warning_amber_outlined,
            text: l.livraisonAbsentInfo(courier),
          ),
        ],
        footer: KoryFooter(
          children: [
            KoryButton(
              label: l.livraisonAllGood,
              onPressed: () => koryToast(context, l.livraisonGiveCodeNow),
            ),
            TextButton(
              onPressed: _busy
                  ? null
                  : () async {
                      final ok = await showDialog<bool>(
                        context: context,
                        builder: (d) => AlertDialog(
                          title: Text(l.livraisonRefuseItem),
                          content: Text(l.livraisonRefuseItemBody),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(d, false),
                              child: Text(l.actionCancel),
                            ),
                            FilledButton(
                              onPressed: () => Navigator.pop(d, true),
                              child: Text(l.livraisonRefuseItem),
                            ),
                          ],
                        ),
                      );
                      if (ok == true) {
                        await _run(
                          () => ref
                              .read(livraisonRepositoryProvider)
                              .action(s.id, 'refuse-item'),
                        );
                      }
                    },
              child: Text(l.livraisonRefuseItem),
            ),
          ],
        ),
      );
    }
    return (
      title: s.productTitle ?? l.livraisonName,
      subtitle: livraisonStatusLabel(l, s),
      children: [
        if (s.courier != null) ...[
          _courierCard(l, s),
          const SizedBox(height: 10),
        ],
        LivraisonTrack(step: s.step),
        const SizedBox(height: 10),
        if (s.deliveryCode != null && !s.isFinished)
          KoryCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l.livraisonYourCodeIfOk,
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 8),
                LivraisonCodeBoxes(code: s.deliveryCode!),
              ],
            ),
          ),
        if (s.isFinished) _endNotice(l, s),
      ],
      footer: s.status == 'SEARCHING' ? _cancelFooter(l, s) : null,
    );
  }

  // ── Achat Assimé : la vendeuse ────────────────────────────────────────

  ({String title, String? subtitle, List<Widget> children, Widget? footer})
  _sellerView(L l, Shipment s) {
    final buyer = s.recipientName ?? '';
    return (
      title: l.livraisonPaidTitle,
      subtitle: '${s.productTitle ?? ''} · $buyer',
      children: [
        KoryNotice(
          tone: KoryTone.success,
          icon: Icons.lock_outline,
          text: l.livraisonSellerHeld(
            buyer,
            livraisonMoney(s.itemPrice, s.currency),
            livraisonMoney(s.sellerReceives ?? 0, s.currency),
            livraisonMoney(s.commission ?? 0, s.currency),
            livraisonMoney(s.paymentFee ?? 0, s.currency),
          ),
        ),
        const SizedBox(height: 10),
        if (s.courier != null) ...[
          _courierCard(l, s),
          const SizedBox(height: 10),
        ],
        if (s.pickupCode != null)
          KoryCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l.livraisonPickupCode,
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 8),
                LivraisonCodeBoxes(code: s.pickupCode!),
                const SizedBox(height: 6),
                Text(
                  l.livraisonPickupCodeSub,
                  style: TextStyle(fontSize: 12, color: AppColors.textMuted),
                ),
              ],
            ),
          ),
        if (!s.isFinished && s.status != 'PICKED_UP') ...[
          CheckboxListTile(
            value: _packed || s.itemReady,
            onChanged: s.itemReady
                ? null
                : (v) => setState(() => _packed = v ?? false),
            controlAffinity: ListTileControlAffinity.leading,
            contentPadding: EdgeInsets.zero,
            title: Text(l.livraisonPackedWithName(buyer)),
          ),
          CheckboxListTile(
            value: _checkedCourier,
            onChanged: (v) => setState(() => _checkedCourier = v ?? false),
            controlAffinity: ListTileControlAffinity.leading,
            contentPadding: EdgeInsets.zero,
            title: Text(l.livraisonCheckCourier),
          ),
        ],
        if (s.isFinished || s.status == 'PICKED_UP') ...[
          const SizedBox(height: 10),
          _endNotice(l, s),
        ],
      ],
      footer:
          !s.itemReady && (s.status == 'SEARCHING' || s.status == 'ASSIGNED')
          ? KoryFooter(
              children: [
                KoryButton(
                  label: l.livraisonItemReady,
                  busy: _busy,
                  onPressed: !_packed || _busy
                      ? null
                      : () => _run(
                          () => ref
                              .read(livraisonRepositoryProvider)
                              .action(s.id, 'ready'),
                        ),
                ),
              ],
            )
          : null,
    );
  }

  // ── Morceaux communs ──────────────────────────────────────────────────

  List<Widget> _route(L l, Shipment s) => [
    KoryCard(
      child: Column(
        children: [
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: Icon(Icons.place_outlined, color: AppColors.accentPrimary),
            title: Text(l.livraisonPickupLine(s.pickupAddress)),
            subtitle: s.pickupLandmark == null ? null : Text(s.pickupLandmark!),
          ),
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: Icon(Icons.people_outline, color: AppColors.accentPrimary),
            title: Text(
              l.livraisonDropoffLine(
                s.isAssime ? l.livraisonAtHome : (s.recipientName ?? ''),
              ),
            ),
            subtitle: Text(
              [
                if (s.dropoffAddress != null) s.dropoffAddress!,
                if (s.distanceKm != null)
                  l.livraisonKm(s.distanceKm!.toStringAsFixed(1)),
              ].join(' · '),
            ),
          ),
        ],
      ),
    ),
  ];

  Widget _prices(L l, Shipment s) => KoryCard(
    child: Column(
      children: [
        if (s.isAssime)
          KoryLine(
            l.livraisonItemLine(s.sellerName ?? ''),
            livraisonMoney(s.itemPrice, s.currency),
          ),
        KoryLine(
          s.tierFrom == null
              ? l.livraisonCourseLabel
              : l.livraisonCourseTier(s.tierFrom!, s.tierTo ?? 0),
          livraisonMoney(s.coursePrice, s.currency),
        ),
        if (s.largeFee > 0)
          KoryLine(
            l.livraisonLargeLine,
            livraisonMoney(s.largeFee, s.currency),
          ),
        KoryLine(
          l.livraisonServiceFee,
          livraisonMoney(s.serviceFee, s.currency),
        ),
        KoryLine(
          l.livraisonTotal,
          livraisonMoney(s.total, s.currency),
          strong: true,
        ),
      ],
    ),
  );

  Widget _secureNotice(L l, Shipment s) => KoryNotice(
    tone: KoryTone.success,
    icon: Icons.lock_outline,
    text: l.livraisonSecureNotice(s.recipientName ?? ''),
  );

  Widget _courierCard(L l, Shipment s) {
    final c = s.courier;
    if (c == null) return const SizedBox.shrink();
    final card = _courierPersonCard(l, s, c);
    // Pendant la course, la carte du suivi : la position du coursier et le
    // tracé jusqu'à toi (Google Maps si la console l'a réglé, sinon
    // OpenStreetMap et ligne droite). Ce que chacun voit est décidé par le
    // serveur : l'expéditeur ne voit jamais l'adresse du destinataire.
    if (s.courierLat == null ||
        !const {'ASSIGNED', 'PICKED_UP'}.contains(s.status)) {
      return card;
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        card,
        const SizedBox(height: 10),
        RideMapView(
          key: ValueKey('livraison-tracking-map-${s.id}-${s.status}'),
          ride: RideRef('livraison', s.id),
          courierPosition: LatLng(s.courierLat!, s.courierLng!),
          height: 200,
        ),
      ],
    );
  }

  Widget _courierPersonCard(L l, Shipment s, LivraisonCourier c) {
    return KoryCard(
      child: KoryPersonRow(
        name: c.name ?? '',
        subtitle: [
          if (c.verified) l.livraisonCourierVerified,
          if (s.etaMinutes != null) l.livraisonEtaMinutes(s.etaMinutes!),
        ].join(' · '),
        trailing: OutlinedButton.icon(
          onPressed: () => honamRelayedCall(context, ref, c.userId),
          icon: const Icon(Icons.call_outlined, size: 18),
          label: Text(l.livraisonCall),
        ),
      ),
    );
  }

  Widget _endNotice(L l, Shipment s) => KoryNotice(
    tone: s.status == 'DELIVERED' ? KoryTone.success : KoryTone.neutral,
    icon: Icons.info_outline,
    text: switch (s.status) {
      'REFUSED_PICKUP' => l.livraisonEndRefusedPickup,
      'REFUSED_DELIVERY' => l.livraisonEndRefusedDelivery,
      'RETURNED' || 'RETURNING' => l.livraisonEndReturned,
      'DELIVERED' => l.livraisonStDelivered,
      'PICKED_UP' => l.livraisonStPickedUp,
      _ => l.livraisonEndCancelled,
    },
  );

  Widget? _cancelFooter(L l, Shipment s, {String? label}) {
    if (!(s.isSender || s.iPay) ||
        !const {
          'AWAITING_RECIPIENT',
          'AWAITING_PAYMENT',
          'SEARCHING',
        }.contains(s.status)) {
      return null;
    }
    return KoryFooter(
      children: [
        KoryButton(
          label: label ?? l.livraisonCancel,
          outlined: true,
          busy: _busy,
          onPressed: _busy
              ? null
              : () => _run(
                  () => ref
                      .read(livraisonRepositoryProvider)
                      .action(s.id, 'cancel'),
                ),
        ),
      ],
    );
  }
}

/// Payé · Retiré · En route · Livré (LIV-1, LIV-7).
class LivraisonTrack extends StatelessWidget {
  const LivraisonTrack({super.key, required this.step});

  final int step;

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final labels = [
      l.livraisonTrackPaid,
      l.livraisonTrackPicked,
      l.livraisonTrackOnTheWay,
      l.livraisonTrackDelivered,
    ];
    return Row(
      children: [
        for (var i = 0; i < 4; i++) ...[
          if (i > 0) const SizedBox(width: 4),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  height: 4,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(2),
                    color: i < step
                        ? AppColors.feedbackSuccess
                        : i == step
                        ? AppColors.accentPrimary
                        : AppColors.border,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  labels[i],
                  style: TextStyle(
                    fontSize: 11,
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

/// Un code en grandes cases (« 7 3 1 9 »), lu chiffre par chiffre.
class LivraisonCodeBoxes extends StatelessWidget {
  const LivraisonCodeBoxes({super.key, required this.code});

  final String code;

  @override
  Widget build(BuildContext context) => Semantics(
    label: code.split('').join(' '),
    child: ExcludeSemantics(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          for (final digit in code.split(''))
            Container(
              width: 48,
              height: 56,
              margin: const EdgeInsets.symmetric(horizontal: 4),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: AppColors.terracottaTint,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColors.border),
              ),
              child: Text(
                digit,
                style: TextStyle(
                  fontFamily: 'Outfit',
                  fontSize: 26,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
            ),
        ],
      ),
    ),
  );
}

class _StarsRow extends StatelessWidget {
  const _StarsRow({required this.value, this.onChanged});

  final int value;
  final ValueChanged<int>? onChanged;

  @override
  Widget build(BuildContext context) => Row(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      for (var i = 1; i <= 5; i++)
        IconButton(
          tooltip: '$i',
          onPressed: onChanged == null ? null : () => onChanged!(i),
          icon: Icon(
            i <= value ? Icons.star_rounded : Icons.star_outline_rounded,
            size: 36,
            color: const Color(0xFFD4952A),
          ),
        ),
    ],
  );
}
