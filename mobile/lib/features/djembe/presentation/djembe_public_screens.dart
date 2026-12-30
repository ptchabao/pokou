import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/app_colors.dart';
import '../../../l10n/app_localizations.dart';
import '../../honam/presentation/honam_ui.dart';
import '../../modules/shared/module_payment.dart';
import '../../modules/shared/module_ui.dart';
import '../../officine/presentation/officine_ui.dart';
import '../../parental/presentation/qr_view.dart';
import '../application/djembe_code.dart';
import '../data/djembe_models.dart';
import '../data/djembe_repository.dart';
import 'djembe_ui.dart';

/// Djembé · 1. Les spectacles de la ville (DJE-1).
class DjembeShowsScreen extends ConsumerStatefulWidget {
  const DjembeShowsScreen({super.key});

  @override
  ConsumerState<DjembeShowsScreen> createState() => _DjembeShowsScreenState();
}

class _DjembeShowsScreenState extends ConsumerState<DjembeShowsScreen> {
  final _search = TextEditingController();
  Timer? _debounce;
  String? _city;
  String? _category;
  bool _week = true;
  bool _loading = true;
  Object? _error;
  List<DjembeShow> _shows = const [];
  List<String> _cities = const [];

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _search.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    setState(() => _loading = true);
    try {
      final result = await ref
          .read(djembeRepositoryProvider)
          .shows(
            city: _city,
            category: _category,
            query: _search.text,
            week: _week,
          );
      if (!mounted) return;
      setState(() {
        _shows = result.shows;
        _cities = result.cities;
        _error = null;
        _loading = false;
      });
    } catch (e) {
      if (mounted) {
        setState(() {
          _error = e;
          _loading = false;
        });
      }
    }
  }

  Future<void> _pickCity() async {
    final l = L.of(context);
    final picked = await showModalBottomSheet<String>(
      context: context,
      builder: (context) => SafeArea(
        child: ListView(
          shrinkWrap: true,
          children: [
            ListTile(
              title: Text(l.djembeAllCities),
              onTap: () => Navigator.pop(context, ''),
            ),
            for (final c in _cities)
              ListTile(title: Text(c), onTap: () => Navigator.pop(context, c)),
          ],
        ),
      ),
    );
    if (picked == null) return;
    setState(() => _city = picked.isEmpty ? null : picked);
    _load();
  }

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final filters = <(String, String?, bool)>[
      (l.djembeThisWeek, null, true),
      (l.djembeCatConcert, 'CONCERT', false),
      (l.djembeCatHumour, 'HUMOUR', false),
      (l.djembeCatTheatre, 'THEATRE', false),
      (l.djembeCatFestival, 'FESTIVAL', false),
    ];
    return OfficinePage(
      title: l.djembeTitle,
      subtitle: l.djembeSubtitle,
      onRefresh: _load,
      actions: [
        IconButton(
          tooltip: l.djembeMyTickets,
          icon: const Icon(Icons.confirmation_number_outlined),
          onPressed: () => Navigator.of(context).push(
            MaterialPageRoute(builder: (_) => const DjembeTicketsScreen()),
          ),
        ),
      ],
      children: [
        ModuleCard(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              Icon(Icons.place_outlined, color: AppColors.accentPrimary),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _city ?? l.djembeAllCities,
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                    Text(
                      l.djembeFromPosition,
                      style: TextStyle(
                        fontSize: 12,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              OfficineOutlineButton(
                label: l.djembeChange,
                expanded: false,
                onPressed: _pickCity,
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        TextField(
          controller: _search,
          textInputAction: TextInputAction.search,
          decoration: InputDecoration(
            prefixIcon: const Icon(Icons.search),
            hintText: l.djembeSearchHint,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(24)),
            isDense: true,
          ),
          onChanged: (_) {
            _debounce?.cancel();
            _debounce = Timer(const Duration(milliseconds: 400), _load);
          },
        ),
        const SizedBox(height: 10),
        SizedBox(
          height: 40,
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: [
              for (final (label, category, week) in filters)
                Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    label: Text(label),
                    selected: week
                        ? _week && _category == null
                        : _category == category,
                    onSelected: (_) {
                      setState(() {
                        if (week) {
                          _week = !_week;
                          _category = null;
                        } else {
                          _week = false;
                          _category = _category == category ? null : category;
                        }
                      });
                      _load();
                    },
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        if (_loading && _shows.isEmpty)
          const Padding(
            padding: EdgeInsets.all(40),
            child: Center(child: CircularProgressIndicator()),
          )
        else if (_error != null && _shows.isEmpty)
          ModuleEmptyState(
            icon: Icons.cloud_off,
            title: l.honamFailed,
            message: officineError(l, _error!),
            action: HonamPrimaryButton(
              label: l.actionRetry,
              expanded: false,
              onPressed: _load,
            ),
          )
        else if (_shows.isEmpty)
          ModuleEmptyState(
            icon: Icons.theater_comedy_outlined,
            title: l.djembeEmpty,
            message: l.djembeEmptyBody,
          )
        else
          for (final show in _shows)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: DjembeShowCard(show: show),
            ),
        const SizedBox(height: 4),
        Text(
          l.djembeOrganizersCertified,
          style: TextStyle(fontSize: 12, color: AppColors.textMuted),
        ),
      ],
    );
  }
}

class DjembeShowCard extends StatelessWidget {
  const DjembeShowCard({super.key, required this.show, this.onTap});

  final DjembeShow show;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    return ModuleCard(
      padding: const EdgeInsets.all(10),
      onTap:
          onTap ??
          () => Navigator.of(context).push(
            MaterialPageRoute(
              builder: (_) => DjembeShowScreen(showId: show.id),
            ),
          ),
      child: Row(
        children: [
          const DjembePoster(),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  [show.title, ?show.artist].join(' · '),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                Text(
                  '${djembeDate(context, show.startsAt)} · ${djembeTime(context, show.startsAt)}',
                  style: TextStyle(
                    fontSize: 12,
                    color: AppColors.textSecondary,
                  ),
                ),
                Text(
                  '${show.venue}, ${show.city}',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 12,
                    color: AppColors.textSecondary,
                  ),
                ),
                Text(
                  show.cancelled
                      ? l.djembeCancelled
                      : show.free
                      ? l.djembeFreeBooking
                      : l.djembeFrom(formatMoney(show.minPrice)),
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: AppColors.accentPrimary,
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

/// Djembé · 2. Un spectacle et ses billets (DJE-2), puis 3. le paiement.
class DjembeShowScreen extends ConsumerStatefulWidget {
  const DjembeShowScreen({super.key, required this.showId});

  final int showId;

  @override
  ConsumerState<DjembeShowScreen> createState() => _DjembeShowScreenState();
}

class _DjembeShowScreenState extends ConsumerState<DjembeShowScreen> {
  int? _categoryId;
  int _quantity = 2;

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final async = ref.watch(djembeShowProvider(widget.showId));
    final show = async.valueOrNull;
    if (show == null) {
      return OfficinePage(
        title: l.djembeTitle,
        children: [
          if (async.hasError)
            ModuleEmptyState(
              icon: Icons.cloud_off,
              title: l.honamFailed,
              message: officineError(l, async.error!),
            )
          else
            const Padding(
              padding: EdgeInsets.all(40),
              child: Center(child: CircularProgressIndicator()),
            ),
        ],
      );
    }
    final categories = show.categories;
    final selected =
        categories.where((c) => c.id == _categoryId).firstOrNull ??
        categories.where((c) => c.remaining > 0).firstOrNull;
    final maxQty = (selected?.remaining ?? 0).clamp(0, 10);
    final quantity = _quantity.clamp(1, maxQty < 1 ? 1 : maxQty);
    final total = (selected?.price ?? 0) * quantity;
    final canBuy = show.onSale && selected != null && selected.remaining > 0;
    return OfficinePage(
      title: show.title,
      subtitle: '${djembeDate(context, show.startsAt)} · ${show.venue}',
      onRefresh: () async => ref.invalidate(djembeShowProvider(widget.showId)),
      primary: HonamPrimaryButton(
        label: !show.onSale
            ? (show.cancelled ? l.djembeCancelled : l.djembeSalesClosed)
            : selected == null || selected.remaining == 0
            ? l.djembeSoldOut
            : l.djembeBuyCta(
                quantity,
                total == 0 ? l.djembeFreeBooking : formatMoney(total),
              ),
        onPressed: canBuy
            ? () => Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => DjembePayScreen(
                    show: show,
                    category: selected,
                    quantity: quantity,
                  ),
                ),
              )
            : null,
      ),
      children: [
        Container(
          height: 150,
          decoration: BoxDecoration(
            color: AppColors.brandEbene,
            borderRadius: BorderRadius.circular(18),
          ),
          child: Stack(
            children: [
              const Positioned.fill(
                child: DjembePoster(size: double.infinity, radius: 18),
              ),
              Positioned(
                left: 16,
                bottom: 14,
                right: 16,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _categoryLabel(l, show.category).toUpperCase(),
                      style: const TextStyle(
                        color: AppColors.brandOr,
                        fontSize: 11,
                        letterSpacing: 1.5,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      show.title,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    if (show.artist != null)
                      Text(
                        show.artist!,
                        style: const TextStyle(color: Colors.white70),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        ModuleCard(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _InfoRow(
                Icons.event_outlined,
                show.endsAt == null
                    ? '${djembeDate(context, show.startsAt)} · ${djembeTime(context, show.startsAt)}'
                    : '${djembeDate(context, show.startsAt)} · ${djembeTime(context, show.startsAt)} – ${djembeTime(context, show.endsAt!)}',
              ),
              _InfoRow(Icons.place_outlined, '${show.venue}, ${show.city}'),
              Row(
                children: [
                  Expanded(
                    child: _InfoRow(
                      Icons.person_outline,
                      show.organizerName ?? '',
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 3,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.brandEbene,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      l.djembeCertifiedPro,
                      style: const TextStyle(
                        color: AppColors.brandOr,
                        fontSize: 10.5,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
              if (show.postponedFrom != null)
                _InfoRow(
                  Icons.update,
                  l.djembePostponed(djembeDate(context, show.startsAt)),
                ),
            ],
          ),
        ),
        if (show.description != null && show.description!.isNotEmpty) ...[
          const SizedBox(height: 10),
          Text(show.description!),
        ],
        ModuleSectionTitle(l.djembeYourTickets),
        for (final c in categories)
          OfficineChoice<int>(
            value: c.id,
            group: selected?.id,
            onChanged: c.remaining > 0
                ? (id) => setState(() => _categoryId = id)
                : (_) {},
            title: c.name,
            subtitle: [
              c.price == 0 ? l.djembeFreeBooking : formatMoney(c.price),
              ?c.description,
              if (c.remaining == 0) l.djembeSoldOut,
            ].join(' · '),
          ),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              child: Text(
                l.djembeTicketCount,
                style: const TextStyle(fontWeight: FontWeight.w700),
              ),
            ),
            IconButton.outlined(
              onPressed: quantity > 1
                  ? () => setState(() => _quantity = quantity - 1)
                  : null,
              icon: const Icon(Icons.remove),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Text(
                '$quantity',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            IconButton.filled(
              style: IconButton.styleFrom(
                backgroundColor: AppColors.accentPrimary,
              ),
              onPressed: quantity < maxQty
                  ? () => setState(() => _quantity = quantity + 1)
                  : null,
              icon: const Icon(Icons.add),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Text(
          l.djembePriceIsPaid,
          style: TextStyle(fontSize: 12, color: AppColors.textSecondary),
        ),
      ],
    );
  }
}

String _categoryLabel(L l, String category) => switch (category) {
  'CONCERT' => l.djembeCatConcert,
  'HUMOUR' => l.djembeCatHumour,
  'THEATRE' => l.djembeCatTheatre,
  'FESTIVAL' => l.djembeCatFestival,
  _ => l.djembeCatOther,
};

class _InfoRow extends StatelessWidget {
  const _InfoRow(this.icon, this.text);

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        children: [
          Icon(icon, size: 16, color: AppColors.accentPrimary),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              style: TextStyle(fontSize: 13, color: AppColors.textSecondary),
            ),
          ),
        ],
      ),
    );
  }
}

/// Djembé · 3. Payer, pour soi ou pour un proche (DJE-3).
class DjembePayScreen extends ConsumerStatefulWidget {
  const DjembePayScreen({
    super.key,
    required this.show,
    required this.category,
    required this.quantity,
  });

  final DjembeShow show;
  final DjembeCategory category;
  final int quantity;

  @override
  ConsumerState<DjembePayScreen> createState() => _DjembePayScreenState();
}

class _DjembePayScreenState extends ConsumerState<DjembePayScreen> {
  bool _gift = false;
  PokouContactChoice? _beneficiary;
  String _method = 'mobile_money';
  bool _busy = false;

  int get _total => widget.category.price * widget.quantity;

  Future<void> _pay() async {
    final l = L.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final navigator = Navigator.of(context);
    if (_gift && _beneficiary == null) {
      await _chooseBeneficiary();
      if (_beneficiary == null) return;
    }
    setState(() => _busy = true);
    try {
      final result = await ref
          .read(djembeRepositoryProvider)
          .buy(
            widget.show.id,
            categoryId: widget.category.id,
            quantity: widget.quantity,
            method: _method,
            beneficiaryUserId: _gift ? _beneficiary?.userId : null,
          );
      HapticFeedback.lightImpact();
      final payment = result['payment'];
      if (payment is Map<String, dynamic>) {
        if (!mounted) return;
        final done = await openPaymentResponse(
          context,
          payment,
          pendingMessage: l.djembePaymentPending,
        );
        ref.invalidate(djembeTicketsProvider);
        if (done && mounted) {
          navigator.pushReplacement(
            MaterialPageRoute(builder: (_) => const DjembeTicketsScreen()),
          );
        }
      } else {
        messenger.showSnackBar(SnackBar(content: Text(l.djembeBooked)));
        ref.invalidate(djembeTicketsProvider);
        navigator.pushReplacement(
          MaterialPageRoute(builder: (_) => const DjembeTicketsScreen()),
        );
      }
    } catch (e) {
      messenger.showSnackBar(SnackBar(content: Text(officineError(l, e))));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _chooseBeneficiary() async {
    final l = L.of(context);
    final picked = await pickPokouContact(
      context,
      title: l.djembeChooseContact,
    );
    if (picked != null && mounted) setState(() => _beneficiary = picked);
  }

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final free = _total == 0;
    return OfficinePage(
      title: l.djembePayTitle,
      subtitle:
          '${widget.show.title} · ${djembeDate(context, widget.show.startsAt)}',
      primary: HonamPrimaryButton(
        label: free ? l.djembeBookCta : l.djembePayCta(formatMoney(_total)),
        busy: _busy,
        onPressed: _busy ? null : _pay,
      ),
      children: [
        ModuleCard(
          padding: const EdgeInsets.all(12),
          child: Column(
            children: [
              DjembeAmountLine(
                '${widget.category.name} × ${widget.quantity}',
                free ? l.djembeFreeBooking : formatMoney(_total),
              ),
              DjembeAmountLine(
                l.djembeToPay,
                formatMoney(_total),
                strong: true,
              ),
            ],
          ),
        ),
        ModuleSectionTitle(l.djembeForWhom),
        OfficineChoice<bool>(
          value: false,
          group: _gift,
          onChanged: (v) => setState(() => _gift = v),
          title: l.djembeForMe,
          subtitle: l.djembeForMeHint,
        ),
        OfficineChoice<bool>(
          value: true,
          group: _gift,
          onChanged: (v) {
            setState(() => _gift = v);
            if (_beneficiary == null) _chooseBeneficiary();
          },
          title: _gift && _beneficiary != null
              ? '${l.djembeGift} · ${_beneficiary!.name}'
              : l.djembeGift,
          subtitle: l.djembeGiftHint,
        ),
        if (!free) ...[
          ModuleSectionTitle(l.djembePayWith),
          OfficineChoice<String>(
            value: 'mobile_money',
            group: _method,
            onChanged: (v) => setState(() => _method = v),
            title: l.djembeMobileMoney,
            subtitle: l.djembeMobileMoneyHint,
          ),
          OfficineChoice<String>(
            value: 'card',
            group: _method,
            onChanged: (v) => setState(() => _method = v),
            title: l.djembeCard,
            subtitle: l.djembeCardHint,
          ),
          const SizedBox(height: 10),
          ModuleCallout(tone: CalloutTone.green, text: l.djembeEscrowNote),
        ] else ...[
          const SizedBox(height: 10),
          ModuleCallout(tone: CalloutTone.beige, text: l.djembeFreeCommission),
        ],
      ],
    );
  }
}

/// Djembé · 4. Mes billets : un code qui change (DJE-4). Le code se calcule
/// sur le téléphone, même sans réseau ; il change toutes les 30 secondes.
class DjembeTicketsScreen extends ConsumerStatefulWidget {
  const DjembeTicketsScreen({super.key});

  @override
  ConsumerState<DjembeTicketsScreen> createState() =>
      _DjembeTicketsScreenState();
}

class _DjembeTicketsScreenState extends ConsumerState<DjembeTicketsScreen> {
  Timer? _tick;
  DateTime _now = DateTime.now();

  @override
  void initState() {
    super.initState();
    _tick = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted) setState(() => _now = DateTime.now());
    });
  }

  @override
  void dispose() {
    _tick?.cancel();
    super.dispose();
  }

  Future<void> _give(DjembeTicket ticket) async {
    final l = L.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final picked = await pickPokouContact(context, title: l.djembeGiveTicket);
    if (picked == null) return;
    try {
      await ref.read(djembeRepositoryProvider).give(ticket.id, picked.userId);
      HapticFeedback.lightImpact();
      messenger.showSnackBar(SnackBar(content: Text(l.djembeGiven)));
      ref.invalidate(djembeTicketsProvider);
    } catch (e) {
      messenger.showSnackBar(SnackBar(content: Text(officineError(l, e))));
    }
  }

  Future<void> _refund(int orderId) async {
    final l = L.of(context);
    final messenger = ScaffoldMessenger.of(context);
    try {
      await ref.read(djembeRepositoryProvider).refund(orderId);
      messenger.showSnackBar(SnackBar(content: Text(l.djembeRefundRequested)));
      ref.invalidate(djembeTicketsProvider);
    } catch (e) {
      messenger.showSnackBar(SnackBar(content: Text(officineError(l, e))));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final async = ref.watch(djembeTicketsProvider);
    final tickets = async.valueOrNull ?? const <DjembeTicket>[];
    return OfficinePage(
      title: l.djembeMyTickets,
      subtitle: tickets.isEmpty ? null : tickets.first.show.title,
      onRefresh: () async => ref.invalidate(djembeTicketsProvider),
      children: [
        if (async.isLoading && tickets.isEmpty)
          const Padding(
            padding: EdgeInsets.all(40),
            child: Center(child: CircularProgressIndicator()),
          )
        else if (tickets.isEmpty)
          ModuleEmptyState(
            icon: Icons.confirmation_number_outlined,
            title: l.djembeNoTickets,
            message: l.djembeNoTicketsBody,
          )
        else ...[
          for (final ticket in tickets) ...[
            DjembeTicketCard(ticket: ticket, now: _now),
            if (ticket.refundOrderId != null && ticket.seq == 1)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: OfficineOutlineButton(
                  label: l.djembeRequestRefund,
                  onPressed: () => _refund(ticket.refundOrderId!),
                ),
              ),
            if (ticket.status == 'VALID')
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: ModuleCard(
                  onTap: () => _give(ticket),
                  child: Row(
                    children: [
                      HonamThumb(
                        size: 40,
                        child: const Icon(Icons.person_outline),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              l.djembeGiveTicket,
                              style: const TextStyle(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            Text(
                              l.djembeGiveHint,
                              style: TextStyle(
                                fontSize: 12,
                                color: AppColors.textSecondary,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Icon(Icons.chevron_right),
                    ],
                  ),
                ),
              ),
            const SizedBox(height: 14),
          ],
          ModuleCallout(tone: CalloutTone.beige, text: l.djembeScreenshotNote),
        ],
      ],
    );
  }
}

class DjembeTicketCard extends StatelessWidget {
  const DjembeTicketCard({super.key, required this.ticket, required this.now});

  final DjembeTicket ticket;
  final DateTime now;

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final show = ticket.show;
    final secret = ticket.secret;
    final valid = ticket.status == 'VALID' && secret != null;
    return ModuleCard(
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  l
                      .djembeTicketOf(
                        ticket.seq,
                        ticket.count,
                        ticket.category ?? '',
                      )
                      .toUpperCase(),
                  style: TextStyle(
                    color: AppColors.accentPrimary,
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              Text(
                ticket.holderName ?? '',
                style: TextStyle(fontSize: 12, color: AppColors.textMuted),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Center(
            child: valid
                ? PairingQr(
                    key: ValueKey(DjembeCode.windowAt(now)),
                    data: DjembeCode.codeAt(secret, ticket.id, now),
                    size: 190,
                  )
                : Padding(
                    padding: const EdgeInsets.all(24),
                    child: Text(
                      ticket.status == 'USED'
                          ? l.djembeTicketUsed
                          : l.djembeTicketCancelled,
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                  ),
          ),
          if (valid) ...[
            const SizedBox(height: 6),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                  Icons.timer_outlined,
                  size: 16,
                  color: AppColors.feedbackSuccess,
                ),
                const SizedBox(width: 4),
                Text(
                  '${l.djembeCodeChanges} · ${DjembeCode.secondsLeft(now)} s',
                  style: const TextStyle(
                    color: AppColors.feedbackSuccess,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ],
          const SizedBox(height: 10),
          _InfoRow(
            Icons.event_outlined,
            show.doorsAt != null
                ? l.djembeDoors(
                    djembeDate(context, show.startsAt),
                    djembeTime(context, show.doorsAt!),
                  )
                : '${djembeDate(context, show.startsAt)} · ${djembeTime(context, show.startsAt)}',
          ),
          _InfoRow(Icons.place_outlined, '${show.venue}, ${show.city}'),
          if (ticket.given) _InfoRow(Icons.card_giftcard, l.djembeReceivedFrom),
        ],
      ),
    );
  }
}
