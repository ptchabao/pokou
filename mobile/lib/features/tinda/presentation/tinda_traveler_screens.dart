import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';

import '../../../core/platform/store_policy.dart';
import '../../../core/providers.dart';
import '../../../core/purchases/store_purchase.dart';
import '../../../core/theme/app_colors.dart';
import '../../../l10n/app_localizations.dart';
import '../../home/presentation/certified_identity_screens.dart';
import '../../home/presentation/certified_screen.dart';
import '../../modules/shared/module_ui.dart';
import '../data/tinda_models.dart';
import '../data/tinda_repository.dart';
import 'tinda_providers.dart';
import 'tinda_ui.dart';

/// « Tu voyages ? Vends tes kilos » : K4 avec un badge actif, sinon K3.
Future<void> openSellKilos(BuildContext context, WidgetRef ref) async {
  final l = L.of(context);
  final status = ref.read(tindaStatusProvider).valueOrNull;
  if (status == null) return;
  if (status.suspended) {
    tindaSnack(context, l.tindaSuspended);
    return;
  }
  await Navigator.of(context).push(
    MaterialPageRoute(
      builder: (_) => status.badgeActive
          ? const TindaMyKilosScreen()
          : const TindaSellerBadgeScreen(),
    ),
  );
}

/// TIN-K1 · Acheteur : Pokou certifié exigé. Statut seul, sans prix ni lien.
class TindaBuyerCertifiedScreen extends StatelessWidget {
  const TindaBuyerCertifiedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    return TindaPage(
      title: 'Tinda',
      subtitle: l.tindaKilosBetweenTravelers,
      footer: [
        ModuleActionButton(
          label: l.tindaSeeCertified,
          onPressed: () => Navigator.of(context).pushReplacement(
            MaterialPageRoute(builder: (_) => const CertifiedScreen()),
          ),
        ),
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(l.tindaLater),
        ),
      ],
      children: [
        TindaHero(
          icon: Icons.verified_user_outlined,
          title: l.tindaK1Title,
          body: l.tindaK1Body,
        ),
        ModuleCallout(
          tone: CalloutTone.amber,
          title: l.tindaCertifiedInactive,
          text: l.tindaCertifiedInactiveSub,
        ),
        const SizedBox(height: 12),
        TindaReasonCard([
          TindaReason(
            icon: Icons.person_outline,
            title: l.tindaK1R1,
            subtitle: l.tindaK1R1Sub,
          ),
          TindaReason(
            icon: Icons.inventory_2_outlined,
            title: l.tindaK1R2,
            subtitle: l.tindaK1R2Sub,
          ),
          TindaReason(
            icon: Icons.shield_outlined,
            title: l.tindaK1R3,
            subtitle: l.tindaK1R3Sub,
          ),
        ]),
      ],
    );
  }
}

/// TIN-K3 · Vendeur : badge Voyageur exigé.
class TindaSellerBadgeScreen extends StatelessWidget {
  const TindaSellerBadgeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    return TindaPage(
      title: 'Tinda',
      subtitle: l.tindaKilosBetweenTravelers,
      footer: [
        ModuleActionButton(
          label: l.tindaSeeBadge,
          onPressed: () => Navigator.of(context).pushReplacement(
            MaterialPageRoute(builder: (_) => const TindaBadgeScreen()),
          ),
        ),
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(l.tindaLater),
        ),
      ],
      children: [
        TindaHero(
          icon: Icons.verified_user_outlined,
          title: l.tindaK3Title,
          body: l.tindaK3Body,
        ),
        ModuleCallout(
          tone: CalloutTone.amber,
          title: l.tindaBadgeInactive,
          text: l.tindaBadgeInactiveSub,
        ),
        const SizedBox(height: 12),
        TindaReasonCard([
          TindaReason(
            icon: Icons.person_outline,
            title: l.tindaK3R1,
            subtitle: l.tindaK3R1Sub,
          ),
          TindaReason(
            icon: Icons.inventory_2_outlined,
            title: l.tindaK3R2,
            subtitle: l.tindaK3R2Sub,
          ),
          TindaReason(
            icon: Icons.shield_outlined,
            title: l.tindaK3R3,
            subtitle: l.tindaK3R3Sub,
          ),
        ]),
      ],
    );
  }
}

/// TIN-K3b · Badge Pokou certifié Voyageur, et TIN-K3c · déjà Pokou
/// certifié : seul le billet reste à vérifier. Aucun prix dans l'appli ;
/// sur iPhone, le mois se règle aussi par l'App Store (IPH-4).
class TindaBadgeScreen extends ConsumerStatefulWidget {
  const TindaBadgeScreen({super.key});

  @override
  ConsumerState<TindaBadgeScreen> createState() => _TindaBadgeScreenState();
}

class _TindaBadgeScreenState extends ConsumerState<TindaBadgeScreen> {
  StoreProduct? _product;
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    if (StorePolicy.buysInApp) _loadProduct();
  }

  Future<void> _loadProduct() async {
    try {
      final listing = await ref
          .read(apiClientProvider)
          .get('/tinda/badge/app-store/products');
      final id =
          (((listing as Map<String, dynamic>)['products'] as List).first
                  as Map<String, dynamic>)['product_id']
              as String;
      final products = await ref.read(storePurchaseServiceProvider).products([
        id,
      ]);
      if (mounted && products.isNotEmpty) {
        setState(() => _product = products.first);
      }
    } catch (_) {}
  }

  Future<void> _buy() async {
    final l = L.of(context);
    final product = _product;
    if (product == null) return;
    setState(() => _busy = true);
    try {
      final result = await ref
          .read(storePurchaseServiceProvider)
          .purchase(product.id);
      if (result.status == StorePurchaseStatus.purchased) {
        await ref
            .read(apiClientProvider)
            .post(
              '/tinda/badge/app-store/verify',
              body: {'signed_transaction': result.signedTransaction},
            );
        ref.invalidate(tindaStatusProvider);
      }
    } catch (e) {
      if (mounted) tindaSnack(context, tindaError(e, l.tindaActionFailed));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _start(TindaStatus status) async {
    final identityOk =
        status.certified ||
        status.identityStatus == 'APPROVED' ||
        status.identityStatus == 'PENDING';
    if (!identityOk) {
      await Navigator.of(context).push(
        MaterialPageRoute(builder: (_) => const CertifiedIdentityScreen()),
      );
      ref.invalidate(tindaStatusProvider);
      return;
    }
    await Navigator.of(
      context,
    ).push(MaterialPageRoute(builder: (_) => const TindaTicketScreen()));
    ref.invalidate(tindaStatusProvider);
  }

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final status = ref.watch(tindaStatusProvider).valueOrNull;
    if (status == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    final already = status.certified || status.identityStatus == 'APPROVED';
    final badge = status.badge;
    final pending = badge?.status == 'PENDING';
    final awaiting = badge?.awaitingPayment ?? false;
    return TindaPage(
      title: l.tindaBadgeTitle,
      subtitle: already ? l.tindaAlreadyCertified : l.tindaBadgeSubtitle,
      footer: [
        if (status.badgeActive)
          ModuleActionButton(
            label: l.tindaSellMyKilos,
            onPressed: () => Navigator.of(context).pushReplacement(
              MaterialPageRoute(builder: (_) => const TindaSellKilosScreen()),
            ),
          )
        else if (awaiting && StorePolicy.buysInApp && _product != null)
          ModuleActionButton(
            busy: _busy,
            label: l.tindaPayWithAppStore(_product!.displayPrice),
            onPressed: _buy,
          )
        else if (!pending && !awaiting)
          ModuleActionButton(
            label: already ? l.tindaAddTicket : l.tindaStartVerification,
            onPressed: () => _start(status),
          ),
      ],
      children: [
        if (already) ...[
          TindaOkBanner(l.tindaCertifiedIdentityOk),
          const SizedBox(height: 12),
        ],
        TindaHero(
          icon: Icons.flight,
          solid: true,
          title: already ? l.tindaK3cTitle : l.tindaBadgeName,
          body: already ? l.tindaK3cBody : l.tindaK3bBody,
        ),
        if (pending) ...[
          ModuleCallout(tone: CalloutTone.amber, text: l.tindaTicketPending),
          const SizedBox(height: 12),
        ],
        if (badge?.status == 'REJECTED' && badge?.reviewNote != null) ...[
          ModuleCallout(
            tone: CalloutTone.red,
            text: l.tindaTicketRejected(badge!.reviewNote!),
          ),
          const SizedBox(height: 12),
        ],
        if (awaiting) ...[
          ModuleCallout(
            tone: CalloutTone.amber,
            text: l.tindaBadgeAwaitingPayment,
          ),
          const SizedBox(height: 12),
        ],
        if (status.badgeActive) ...[
          TindaOkBanner(l.tindaBadgeActive),
          const SizedBox(height: 12),
        ],
        if (!already)
          TindaReasonCard([
            TindaReason(
              icon: Icons.person_outline,
              title: l.tindaK3bR1,
              subtitle: l.tindaK3bR1Sub,
            ),
            TindaReason(
              icon: Icons.inventory_2_outlined,
              title: l.tindaK3bR2,
              subtitle: l.tindaK3bR2Sub,
            ),
            TindaReason(
              icon: Icons.shield_outlined,
              title: l.tindaK3bR3,
              subtitle: l.tindaK3bR3Sub,
            ),
          ]),
        TindaLabel(already ? l.tindaWhatsLeft : l.tindaHowItWorks),
        TindaReasonCard([
          TindaReason(
            number: 1,
            done: already,
            title: l.tindaStepId,
            subtitle: already ? l.tindaStepIdDone : l.tindaStepIdSub,
          ),
          TindaReason(
            number: 2,
            title: l.tindaStepTicket,
            subtitle: l.tindaStepTicketSub,
          ),
          TindaReason(
            number: 3,
            title: l.tindaStepActive,
            subtitle: already
                ? l.tindaStepActiveSubCertified
                : l.tindaStepActiveSub,
          ),
        ]),
        if (already) ...[
          const SizedBox(height: 12),
          ModuleCallout(
            tone: CalloutTone.beige,
            text: l.tindaCertifiedContinues,
          ),
        ],
      ],
    );
  }
}

/// Le billet d'avion (étape 2 du badge) : photo, nom lu, vol, trajet, date.
class TindaTicketScreen extends ConsumerStatefulWidget {
  const TindaTicketScreen({super.key});

  @override
  ConsumerState<TindaTicketScreen> createState() => _TindaTicketScreenState();
}

class _TindaTicketScreenState extends ConsumerState<TindaTicketScreen> {
  final _name = TextEditingController();
  final _flight = TextEditingController();
  final _origin = TextEditingController(text: 'Paris');
  final _destination = TextEditingController(text: 'Lomé');
  DateTime? _date;
  int? _mediaId;
  bool _busy = false;

  @override
  void dispose() {
    for (final c in [_name, _flight, _origin, _destination]) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _photo() async {
    final l = L.of(context);
    try {
      final id = await tindaPickAndUpload(
        context,
        ref.read(mediaRepositoryProvider),
        source: ImageSource.gallery,
      );
      if (id != null && mounted) setState(() => _mediaId = id);
    } catch (e) {
      if (mounted) tindaSnack(context, tindaError(e, l.tindaUploadFailed));
    }
  }

  Future<void> _submit() async {
    final l = L.of(context);
    if (_mediaId == null || _date == null || _name.text.trim().length < 2) {
      tindaSnack(context, l.tindaFillForm);
      return;
    }
    setState(() => _busy = true);
    try {
      await ref.read(tindaRepositoryProvider).submitTicket({
        'ticket_media_id': _mediaId,
        'passenger_name': _name.text.trim(),
        'flight_number': _flight.text.trim(),
        'origin': _origin.text.trim(),
        'destination': _destination.text.trim(),
        'flight_date': _date!.toIso8601String().substring(0, 10),
      });
      ref.invalidate(tindaStatusProvider);
      if (mounted) {
        tindaSnack(context, l.tindaTicketSent);
        Navigator.pop(context);
      }
    } catch (e) {
      if (mounted) {
        setState(() => _busy = false);
        tindaSnack(context, tindaError(e, l.tindaActionFailed));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    return TindaPage(
      title: l.tindaStepTicket,
      subtitle: l.tindaBadgeTitle,
      footer: [
        ModuleActionButton(
          busy: _busy,
          label: l.tindaSendTicket,
          onPressed: _submit,
        ),
      ],
      children: [
        ModuleCard(
          onTap: _photo,
          child: Row(
            children: [
              Icon(
                _mediaId == null
                    ? Icons.add_a_photo_outlined
                    : Icons.check_circle,
                color: tindaTeal,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  _mediaId == null ? l.tindaTicketPhoto : l.tindaTicketPhotoOk,
                ),
              ),
            ],
          ),
        ),
        TindaLabel(l.tindaPassengerName),
        TextField(
          controller: _name,
          decoration: tindaInput(l.tindaPassengerNameHint),
        ),
        TindaLabel(l.tindaFlightNumber),
        TextField(controller: _flight, decoration: tindaInput('AF 820')),
        TindaLabel(l.tindaFrom),
        TextField(controller: _origin, decoration: tindaInput(null)),
        TindaLabel(l.tindaTo),
        TextField(controller: _destination, decoration: tindaInput(null)),
        TindaLabel(l.tindaFlightDate),
        ModuleCard(
          onTap: () async {
            final now = DateTime.now();
            final picked = await showDatePicker(
              context: context,
              firstDate: now,
              lastDate: now.add(const Duration(days: 365)),
              initialDate: _date ?? now,
            );
            if (picked != null) setState(() => _date = picked);
          },
          child: Row(
            children: [
              Expanded(child: Text(tindaDate(context, _date))),
              const Icon(Icons.calendar_today_outlined, size: 18),
            ],
          ),
        ),
        TindaHint(l.tindaTicketHint),
      ],
    );
  }
}

/// TIN-K4 · Vendre mes kilos : vol vérifié, kilos, prix, remise, provision
/// de douane (activable).
class TindaSellKilosScreen extends ConsumerStatefulWidget {
  const TindaSellKilosScreen({super.key});

  @override
  ConsumerState<TindaSellKilosScreen> createState() =>
      _TindaSellKilosScreenState();
}

class _TindaSellKilosScreenState extends ConsumerState<TindaSellKilosScreen> {
  final _kilos = TextEditingController();
  final _price = TextEditingController();
  final _handover = TextEditingController();
  final _arrival = TextEditingController();
  DateTime? _until;
  bool _airline = false;
  bool _openEach = false;
  bool _customs = false;

  @override
  void dispose() {
    for (final c in [_kilos, _price, _handover, _arrival]) {
      c.dispose();
    }
    super.dispose();
  }

  void _continue(TindaStatus status) {
    final l = L.of(context);
    final kilos = tindaParseNumber(_kilos.text);
    final price = tindaParseMinor(_price.text, status.currency);
    if (kilos == null ||
        price == null ||
        _until == null ||
        _handover.text.trim().length < 2 ||
        _arrival.text.trim().length < 2) {
      tindaSnack(context, l.tindaFillForm);
      return;
    }
    if (!_airline || !_openEach) {
      tindaSnack(context, l.tindaChecksRequired);
      return;
    }
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => TindaCommitmentsScreen(
          body: {
            'capacity_kg': kilos,
            'unit_price': price,
            'deposit_point': _handover.text.trim(),
            'deposit_deadline': _until!.toIso8601String(),
            'arrival_point': _arrival.text.trim(),
            'customs_provision': _customs,
            'checks': ['airline_allows', 'open_each'],
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final status = ref.watch(tindaStatusProvider).valueOrNull;
    final badge = status?.badge;
    if (status == null || badge == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    return TindaPage(
      title: l.tindaSellMyKilos,
      subtitle: l.tindaTravelerSubtitle,
      footer: [
        ModuleActionButton(
          label: l.tindaContinue,
          onPressed: () => _continue(status),
        ),
      ],
      children: [
        TindaOkBanner(l.tindaBadgeActiveFlight),
        TindaLabel(l.tindaYourFlight),
        ModuleCard(
          child: Text(
            '${badge.origin} → ${badge.destination} · ${tindaDate(context, badge.flightDate)}',
          ),
        ),
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TindaLabel(l.tindaKilosToSell),
                  TextField(
                    controller: _kilos,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    decoration: tindaInput(l.tindaKgHint),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TindaLabel(l.tindaPrice),
                  TextField(
                    controller: _price,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    decoration: tindaInput(
                      l.tindaPricePerKgHint(
                        status.currency == 'EUR' ? '€' : 'FCFA',
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        TindaLabel(l.tindaHandoverPlace),
        TextField(
          controller: _handover,
          decoration: tindaInput(l.tindaHandoverPlaceHint),
        ),
        const SizedBox(height: 8),
        ModuleCard(
          onTap: () async {
            final now = DateTime.now();
            final last = badge.flightDate.isAfter(now)
                ? badge.flightDate
                : now.add(const Duration(days: 1));
            final day = await showDatePicker(
              context: context,
              firstDate: now,
              lastDate: last,
              initialDate: last,
            );
            if (day != null) {
              setState(
                () => _until = DateTime(day.year, day.month, day.day, 19),
              );
            }
          },
          child: Row(
            children: [
              Expanded(
                child: Text(
                  _until == null
                      ? l.tindaHandoverUntil
                      : l.tindaHandoverUntilDate(tindaDate(context, _until)),
                ),
              ),
              const Icon(Icons.calendar_today_outlined, size: 18),
            ],
          ),
        ),
        TindaLabel(l.tindaArrivalHandover),
        TextField(
          controller: _arrival,
          decoration: tindaInput(l.tindaArrivalHandoverHint),
        ),
        const SizedBox(height: 8),
        TindaCheck(
          value: _airline,
          onChanged: (v) => setState(() => _airline = v),
          label: l.tindaAirlineAllows,
        ),
        TindaCheck(
          value: _openEach,
          onChanged: (v) => setState(() => _openEach = v),
          label: l.tindaOpenEach,
        ),
        const SizedBox(height: 8),
        ModuleCard(
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l.tindaCustomsProvision,
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    Text(
                      l.tindaCustomsSwitchSub,
                      style: TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
              Switch(
                value: _customs,
                onChanged: (v) => setState(() => _customs = v),
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        ModuleCallout(tone: CalloutTone.beige, text: l.tindaK4Info),
      ],
    );
  }
}

/// TIN-K4b · Avant de publier : les engagements du voyageur (TDA-06).
class TindaCommitmentsScreen extends ConsumerStatefulWidget {
  const TindaCommitmentsScreen({super.key, required this.body});

  final Map<String, dynamic> body;

  @override
  ConsumerState<TindaCommitmentsScreen> createState() =>
      _TindaCommitmentsScreenState();
}

class _TindaCommitmentsScreenState
    extends ConsumerState<TindaCommitmentsScreen> {
  bool _accepted = false;
  bool _busy = false;

  static const _keys = [
    'responsible',
    'open_check',
    'no_forbidden',
    'allowance',
    'declare_goods',
    'right_recipient',
    'warn_cancel',
  ];

  Future<void> _publish() async {
    final l = L.of(context);
    setState(() => _busy = true);
    try {
      await ref.read(tindaRepositoryProvider).publishKilos({
        ...widget.body,
        'commitments': _keys,
      });
      ref.invalidate(tindaMyKilosProvider);
      if (!mounted) return;
      tindaSnack(context, l.tindaPublished);
      Navigator.of(context)
        ..pop()
        ..pushReplacement(
          MaterialPageRoute(builder: (_) => const TindaMyKilosScreen()),
        );
    } catch (e) {
      if (mounted) {
        setState(() => _busy = false);
        tindaSnack(context, tindaError(e, l.tindaActionFailed));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final items = [
      (Icons.verified_user_outlined, l.tindaC1, l.tindaC1Sub),
      (Icons.inventory_2_outlined, l.tindaC2, l.tindaC2Sub),
      (Icons.warning_amber_outlined, l.tindaC3, l.tindaC3Sub),
      (Icons.flight, l.tindaC4, l.tindaC4Sub),
      (Icons.info_outline, l.tindaC5, l.tindaC5Sub),
      (Icons.person_outline, l.tindaC6, l.tindaC6Sub),
      (Icons.event_busy_outlined, l.tindaC7, l.tindaC7Sub),
    ];
    return TindaPage(
      title: l.tindaBeforePublish,
      subtitle: l.tindaCommitmentsSubtitle,
      footer: [
        ModuleActionButton(
          busy: _busy,
          label: l.tindaPublishKilos,
          onPressed: _accepted ? _publish : null,
        ),
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(l.tindaBackToOffer),
        ),
      ],
      children: [
        Text(
          l.tindaCommitmentsIntro,
          style: TextStyle(color: AppColors.textSecondary),
        ),
        const SizedBox(height: 10),
        TindaReasonCard([
          for (final (icon, title, sub) in items)
            TindaReason(icon: icon, title: title, subtitle: sub),
        ]),
        const SizedBox(height: 8),
        TindaCheck(
          value: _accepted,
          onChanged: (v) => setState(() => _accepted = v),
          label: l.tindaCommitmentsAccept,
        ),
        TindaHint(l.tindaNotCarrier),
      ],
    );
  }
}

/// Mes kilos : mes offres, leurs colis, « Scanner un colis » (K5), le code
/// du destinataire (K6), la quittance de douane.
class TindaMyKilosScreen extends ConsumerWidget {
  const TindaMyKilosScreen({super.key});

  Future<void> _scan(BuildContext context, WidgetRef ref) async {
    final l = L.of(context);
    final code = await Navigator.of(
      context,
    ).push<String>(MaterialPageRoute(builder: (_) => const TindaScanScreen()));
    if (code == null || !context.mounted) return;
    try {
      final booking = await ref
          .read(tindaRepositoryProvider)
          .byCode(code, pro: false);
      if (!context.mounted) return;
      await Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) => TindaHandoverScreen(booking: booking),
        ),
      );
      ref.invalidate(tindaMyKilosProvider);
    } catch (e) {
      if (context.mounted) {
        tindaSnack(context, tindaError(e, l.tindaUnknownCode));
      }
    }
  }

  Future<void> _deliver(
    BuildContext context,
    WidgetRef ref,
    TindaBooking b,
  ) async {
    final l = L.of(context);
    final controller = TextEditingController();
    final code = await showDialog<String>(
      context: context,
      builder: (dialog) => AlertDialog(
        title: Text(l.tindaEnterRecipientCode),
        content: TextField(
          controller: controller,
          keyboardType: TextInputType.number,
          maxLength: 6,
          decoration: tindaInput('123456'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialog),
            child: Text(MaterialLocalizations.of(dialog).cancelButtonLabel),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialog, controller.text.trim()),
            child: Text(l.tindaValidate),
          ),
        ],
      ),
    );
    if (code == null || code.isEmpty) return;
    try {
      final done = await ref
          .read(tindaRepositoryProvider)
          .deliver(b.id, code, pro: false);
      ref.invalidate(tindaMyKilosProvider);
      if (context.mounted) {
        await Navigator.of(context).push(
          MaterialPageRoute(builder: (_) => TindaPaidScreen(booking: done)),
        );
      }
    } catch (e) {
      if (context.mounted) tindaSnack(context, tindaError(e, l.tindaWrongCode));
    }
  }

  Future<void> _receipt(
    BuildContext context,
    WidgetRef ref,
    TindaBooking b,
  ) async {
    final l = L.of(context);
    final controller = TextEditingController();
    final amount = await showDialog<String>(
      context: context,
      builder: (dialog) => AlertDialog(
        title: Text(l.tindaCustomsReceipt),
        content: TextField(
          controller: controller,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          decoration: tindaInput(
            l.tindaReceiptAmount(b.currency == 'EUR' ? '€' : 'FCFA'),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialog),
            child: Text(MaterialLocalizations.of(dialog).cancelButtonLabel),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialog, controller.text),
            child: Text(l.tindaContinue),
          ),
        ],
      ),
    );
    final minor = amount == null ? null : tindaParseMinor(amount, b.currency);
    if (minor == null || !context.mounted) return;
    try {
      final media = await tindaPickAndUpload(
        context,
        ref.read(mediaRepositoryProvider),
      );
      if (media == null) return;
      await ref
          .read(apiClientProvider)
          .post(
            '/tinda/traveler/bookings/${b.id}/customs-receipt',
            body: {'media_id': media, 'amount': minor},
          );
      ref.invalidate(tindaMyKilosProvider);
      if (context.mounted) tindaSnack(context, l.tindaReceiptSent);
    } catch (e) {
      if (context.mounted) {
        tindaSnack(context, tindaError(e, l.tindaActionFailed));
      }
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = L.of(context);
    final async = ref.watch(tindaMyKilosProvider);
    final status = ref.watch(tindaStatusProvider).valueOrNull;
    return TindaPage(
      title: l.tindaMyKilos,
      subtitle: l.tindaTravelerSubtitle,
      footer: [
        ModuleActionButton(
          icon: Icons.qr_code_scanner,
          label: l.tindaScanParcel,
          onPressed: () => _scan(context, ref),
        ),
      ],
      children: [
        if (status?.warned ?? false) ...[
          ModuleCallout(tone: CalloutTone.amber, text: l.tindaWarned),
          const SizedBox(height: 10),
        ],
        async.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (e, _) => Text(l.tindaLoadFailed),
          data: (offers) => Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (offers.every((o) => o.status != 'OPEN') &&
                  (status?.badgeActive ?? false))
                ModuleActionButton(
                  label: l.tindaSellMyKilos,
                  onPressed: () => Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => const TindaSellKilosScreen(),
                    ),
                  ),
                ),
              for (final o in offers) ...[
                const SizedBox(height: 12),
                ModuleCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${o.origin} → ${o.destination} · ${tindaDate(context, o.departureDate)}',
                        style: const TextStyle(fontWeight: FontWeight.w700),
                      ),
                      Text(
                        l.tindaKilosSummary(
                          tindaKgFromGrams(o.reserved ?? 0),
                          tindaKgFromGrams(o.capacity),
                          tindaUnitPrice(o.unitPrice, o.currency),
                        ),
                        style: TextStyle(
                          color: AppColors.textSecondary,
                          fontSize: 12.5,
                        ),
                      ),
                      for (final b in o.bookings)
                        ListTile(
                          contentPadding: EdgeInsets.zero,
                          title: Text(
                            '${b.code} · ${b.senderName} → ${b.recipientName}',
                          ),
                          subtitle: Text(tindaStatusLabel(l, b.status)),
                          trailing: switch (b.status) {
                            'PAID' => TextButton(
                              onPressed: () => _deliver(context, ref, b),
                              child: Text(l.tindaHandOver),
                            ),
                            'DELIVERED' when b.customsStatus == 'HELD' =>
                              TextButton(
                                onPressed: () => _receipt(context, ref, b),
                                child: Text(l.tindaCustomsReceipt),
                              ),
                            'DELIVERED' => TextButton(
                              onPressed: () => Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (_) => TindaPaidScreen(booking: b),
                                ),
                              ),
                              child: Text(l.tindaSeePayout),
                            ),
                            _ => TindaStatusChip(b.status),
                          },
                        ),
                      if (o.status == 'OPEN')
                        Align(
                          alignment: Alignment.centerLeft,
                          child: TextButton(
                            onPressed: () async {
                              final ok = await showDialog<bool>(
                                context: context,
                                builder: (dialog) => AlertDialog(
                                  title: Text(l.tindaCancelTrip),
                                  content: Text(l.tindaCancelTripBody),
                                  actions: [
                                    TextButton(
                                      onPressed: () =>
                                          Navigator.pop(dialog, false),
                                      child: Text(l.tindaLater),
                                    ),
                                    TextButton(
                                      onPressed: () =>
                                          Navigator.pop(dialog, true),
                                      child: Text(l.tindaCancelTrip),
                                    ),
                                  ],
                                ),
                              );
                              if (ok != true) return;
                              await ref
                                  .read(tindaRepositoryProvider)
                                  .cancelKilos(o.id);
                              ref.invalidate(tindaMyKilosProvider);
                              ref.invalidate(tindaStatusProvider);
                            },
                            child: Text(l.tindaCancelTrip),
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

/// TIN-K5 · Remise du colis, ouvert et pesé : photo du contenu en mode
/// preuve, poids, cases, montant gardé par le prestataire, provision.
class TindaHandoverScreen extends ConsumerStatefulWidget {
  const TindaHandoverScreen({super.key, required this.booking});

  final TindaBooking booking;

  @override
  ConsumerState<TindaHandoverScreen> createState() =>
      _TindaHandoverScreenState();
}

class _TindaHandoverScreenState extends ConsumerState<TindaHandoverScreen> {
  final _weight = TextEditingController();
  int? _photo;
  bool _seen = false;
  bool _noForbidden = false;
  bool _declared = false;
  bool _busy = false;

  TindaBooking get b => widget.booking;

  @override
  void dispose() {
    _weight.dispose();
    super.dispose();
  }

  Future<void> _takePhoto() async {
    final l = L.of(context);
    try {
      final id = await tindaPickAndUpload(
        context,
        ref.read(mediaRepositoryProvider),
      );
      if (id != null && mounted) setState(() => _photo = id);
    } catch (e) {
      if (mounted) tindaSnack(context, tindaError(e, l.tindaUploadFailed));
    }
  }

  Future<void> _accept() async {
    final l = L.of(context);
    final kg = tindaParseNumber(_weight.text);
    if (kg == null || _photo == null) {
      tindaSnack(context, l.tindaFillForm);
      return;
    }
    setState(() => _busy = true);
    try {
      await ref.read(tindaRepositoryProvider).travelerAccept(b.id, {
        'weight_kg': kg,
        'photo_media_id': _photo,
        'seen_all': _seen,
        'no_forbidden': _noForbidden,
        'goods_declared': _declared,
      });
      if (mounted) {
        tindaSnack(context, l.tindaAccepted);
        Navigator.pop(context);
      }
    } catch (e) {
      if (mounted) {
        setState(() => _busy = false);
        tindaSnack(context, tindaError(e, l.tindaActionFailed));
      }
    }
  }

  Future<void> _refuse() async {
    final l = L.of(context);
    try {
      await ref
          .read(tindaRepositoryProvider)
          .refuse(b.id, l.tindaRefusedAtHandover, pro: false);
      if (mounted) Navigator.pop(context);
    } catch (e) {
      if (mounted) tindaSnack(context, tindaError(e, l.tindaActionFailed));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final offer = b.offer;
    final kg = tindaParseNumber(_weight.text);
    final amount = kg == null || offer == null
        ? null
        : (kg * offer.unitPrice).round();
    final ready =
        _photo != null &&
        kg != null &&
        _seen &&
        _noForbidden &&
        (!b.goodsForSale || _declared);
    return TindaPage(
      title: l.tindaParcelOf(b.senderName),
      subtitle: l.tindaCodeScanned,
      footer: [
        ModuleActionButton(
          busy: _busy,
          label: l.tindaAcceptParcel,
          onPressed: ready ? _accept : null,
        ),
        TextButton(onPressed: _refuse, child: Text(l.tindaRefuseParcel)),
      ],
      children: [
        ModuleCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '${b.senderName} → ${b.recipientName}',
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
              Text(
                l.tindaDeclared(
                  b.content,
                  tindaMoney(b.declaredValue, b.currency),
                ),
                style: TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 12.5,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        ModuleCard(
          onTap: _takePhoto,
          child: Row(
            children: [
              Icon(
                _photo == null
                    ? Icons.photo_camera_outlined
                    : Icons.check_circle,
                color: tindaTeal,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  _photo == null ? l.tindaContentPhoto : l.tindaContentPhotoOk,
                ),
              ),
            ],
          ),
        ),
        TindaLabel(l.tindaWeight),
        TextField(
          controller: _weight,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          decoration: tindaInput(l.tindaKgHint),
          onChanged: (_) => setState(() {}),
        ),
        TindaHint(l.tindaReservedKg(tindaKg(b.estimatedWeightKg))),
        TindaCheck(
          value: _seen,
          onChanged: (v) => setState(() => _seen = v),
          label: l.tindaSeenAll,
        ),
        TindaCheck(
          value: _noForbidden,
          onChanged: (v) => setState(() => _noForbidden = v),
          label: l.tindaNoForbidden,
        ),
        if (b.goodsForSale)
          TindaCheck(
            value: _declared,
            onChanged: (v) => setState(() => _declared = v),
            label: l.tindaGoodsDeclare,
          ),
        if (amount != null && offer != null) ...[
          const SizedBox(height: 8),
          ModuleCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  tindaMoney(amount, b.currency),
                  style: const TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                Text(
                  l.tindaHeldUntilHandover(
                    '${tindaKg(kg)} × ${tindaUnitPrice(offer.unitPrice, offer.currency)}',
                    b.senderName,
                  ),
                  style: TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 12,
                  ),
                ),
                if (b.customsProvision > 0) ...[
                  const Divider(),
                  TindaAmountRow(
                    l.tindaCustomsProvision,
                    tindaMoney(b.customsProvision, b.currency),
                  ),
                  Text(
                    l.tindaCustomsProvisionTraveler(b.senderName),
                    style: TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 12,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ],
    );
  }
}

/// TIN-K6 · Remis, voyageur payé : le décompte (commission HT, TVA sur la
/// commission, frais de paiement, versé).
class TindaPaidScreen extends ConsumerWidget {
  const TindaPaidScreen({super.key, required this.booking});

  final TindaBooking booking;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = L.of(context);
    final b = booking;
    final s = b.settlement;
    return TindaPage(
      title: b.offer?.flightLabel ?? l.tindaMyKilos,
      subtitle: l.tindaKilosSold,
      children: [
        const Icon(Icons.check_circle, color: tindaTeal, size: 44),
        const SizedBox(height: 6),
        Text(
          l.tindaHandedTo(b.recipientName),
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w700),
        ),
        Text(
          l.tindaCodeValidated,
          textAlign: TextAlign.center,
          style: TextStyle(color: AppColors.textSecondary),
        ),
        const SizedBox(height: 12),
        if (s != null)
          ModuleCard(
            child: Column(
              children: [
                TindaAmountRow(
                  l.tindaPaidBy(b.senderName),
                  tindaMoney(b.amount, b.currency),
                ),
                TindaAmountRow(
                  l.tindaCommission12,
                  '− ${tindaMoney(s.commission, b.currency)}',
                ),
                if (s.commissionVat > 0)
                  TindaAmountRow(
                    l.tindaCommissionVat,
                    '− ${tindaMoney(s.commissionVat, b.currency)}',
                  ),
                TindaAmountRow(
                  l.tindaPaymentFees,
                  '− ${tindaMoney(s.paymentFee, b.currency)}',
                ),
                const Divider(),
                TindaAmountRow(
                  l.tindaPaidToYou,
                  tindaMoney(s.net, b.currency),
                  bold: true,
                ),
              ],
            ),
          ),
        const SizedBox(height: 12),
        ModuleCallout(
          tone: CalloutTone.green,
          text: l.tindaPayoutInfo(b.senderName),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            if (b.ownerRating == null)
              Expanded(
                child: ModuleQuietButton(
                  icon: Icons.star_border,
                  label: l.tindaRate(b.senderName),
                  onPressed: () async {
                    await ref.read(tindaRepositoryProvider).rate(b.id, 5);
                    if (context.mounted) tindaSnack(context, l.tindaThanks);
                  },
                ),
              ),
            const SizedBox(width: 8),
            Expanded(
              child: ModuleQuietButton(
                icon: Icons.inventory_2_outlined,
                label: l.tindaMyKilos,
                onPressed: () => Navigator.pop(context),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
