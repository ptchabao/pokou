import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../core/api/api_exceptions.dart';
import '../../../core/sync/pokou_sync_engine.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/media_image.dart';
import '../../../core/widgets/pokou_context_menu.dart';
import '../../../l10n/app_localizations.dart';
import '../../livraison/presentation/livraison_assime.dart';
import '../../modules/shared/module_ui.dart';
import '../data/assime_thread_model.dart';
import '../data/product_model.dart';
import 'assime_contact_panel.dart';
import 'assime_sale_screens.dart';
import 'marketplace_controller.dart';
import 'product_detail_screen.dart';

// « Mes discussions Assimé » : un fil par annonce et par acheteur, à part
// des discussions Pokou — comme le fil d'une commande Honam
// (honam_order_messages.dart). Les messages n'y sont PAS chiffrés de bout
// en bout : le serveur y pose les étapes de la vente (code de remise, vente
// clôturée). Aucun numéro de téléphone n'y est jamais montré.

/// Rafraîchit [ref] à chaque `assime:thread` : un message ou une étape de
/// vente vient d'arriver dans l'un de mes fils.
void _liveAssime(Ref ref) => listenDurableEventTypes(ref, (type) {
  if (type == 'assime:thread') ref.invalidateSelf();
});

final assimeThreadsProvider =
    FutureProvider.autoDispose<({List<AssimeThread> items, int unread})>((ref) {
      _liveAssime(ref);
      return ref.watch(marketplaceRepositoryProvider).threads();
    });

/// La pastille de l'onglet Assimé : messages non lus dans mes fils.
final assimeThreadsUnreadProvider = FutureProvider.autoDispose<int>((ref) {
  _liveAssime(ref);
  return ref.watch(marketplaceRepositoryProvider).threadsUnread();
});

final assimeThreadProvider = FutureProvider.autoDispose
    .family<AssimeThreadPage, int>((ref, threadId) {
      _liveAssime(ref);
      return ref.watch(marketplaceRepositoryProvider).thread(threadId);
    });

/// « Contacter le vendeur » : ouvre (ou rouvre) le fil Assimé de cette
/// annonce. Rien ne part tant que l'acheteur n'a pas écrit.
Future<void> openAssimeThreadForProduct(
  BuildContext context,
  WidgetRef ref,
  int productId,
) async {
  final messenger = ScaffoldMessenger.of(context);
  final failed = L.of(context).assimeThreadOpenFailed;
  try {
    final thread = await ref
        .read(marketplaceRepositoryProvider)
        .openThread(productId);
    if (!context.mounted) return;
    await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => AssimeThreadScreen(threadId: thread.id),
      ),
    );
  } on ApiException catch (error) {
    messenger.showSnackBar(SnackBar(content: Text(error.message)));
  } catch (_) {
    messenger.showSnackBar(SnackBar(content: Text(failed)));
  }
}

/// « Message » depuis le profil d'un vendeur : un fil Assimé porte sur UNE
/// annonce — l'acheteur choisit laquelle.
Future<void> pickListingAndContact(
  BuildContext context,
  WidgetRef ref,
  List<MarketplaceProduct> products,
) async {
  final l = L.of(context);
  final available = [
    for (final p in products)
      if (p.soldAt == null) p,
  ];
  final chosen = await showModuleSheet<MarketplaceProduct>(
    context: context,
    builder: (sheetContext) => SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ModuleSheetTitle(l.assimeThreadPickListing),
          if (available.isEmpty)
            Padding(
              padding: const EdgeInsets.all(16),
              child: Text(l.assimeThreadNoListing),
            ),
          Flexible(
            child: ListView(
              shrinkWrap: true,
              children: [
                for (final p in available)
                  ListTile(
                    leading: _ProductThumb(product: p, size: 44),
                    title: Text(
                      p.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    subtitle: Text('${p.price} ${p.currency}'),
                    onTap: () => Navigator.of(sheetContext).pop(p),
                  ),
              ],
            ),
          ),
        ],
      ),
    ),
  );
  if (chosen == null || !context.mounted) return;
  await openAssimeThreadForProduct(context, ref, chosen.id);
}

String _price(int? value, String fallback) =>
    value == null ? fallback : '$value FCFA';

class _ProductThumb extends StatelessWidget {
  const _ProductThumb({required this.product, this.size = 48});

  final MarketplaceProduct product;
  final double size;

  @override
  Widget build(BuildContext context) {
    final image = product.image;
    return ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: SizedBox(
        width: size,
        height: size,
        child: image == null
            ? ColoredBox(
                color: AppColors.accentPrimaryLight,
                child: const Icon(
                  Icons.shopping_bag_outlined,
                  color: Colors.white,
                ),
              )
            : MediaImage.meta(
                image,
                decodeWidth: size.round() + 8,
                placeholder: ColoredBox(color: AppColors.surfaceElevated),
              ),
      ),
    );
  }
}

// ── La boîte « Messages Assimé » (écran 25, maquette du 21 déc.) ────────

/// « Messages Assimé » : les échanges sur les annonces, à part des
/// discussions Pokou, en deux listes — « J'achète » et « Je vends » — avec
/// une recherche sur l'article et la personne.
class AssimeThreadsScreen extends ConsumerStatefulWidget {
  const AssimeThreadsScreen({super.key});

  @override
  ConsumerState<AssimeThreadsScreen> createState() =>
      _AssimeThreadsScreenState();
}

class _AssimeThreadsScreenState extends ConsumerState<AssimeThreadsScreen> {
  /// 0 : J'achète, 1 : Je vends. Vide tant que la personne n'a pas choisi :
  /// on ouvre alors la liste qui a des échanges (J'achète d'abord).
  int? _tab;
  bool _searching = false;
  final _search = TextEditingController();

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  String _preview(L l, AssimeThreadPreview? last) {
    if (last == null) return '';
    return switch (last.kind) {
      'handover' => l.assXDelivered,
      'sold' => l.assimeThreadSaleClosed,
      _ => last.body,
    };
  }

  /// « 18:07 » aujourd'hui, « Hier », « lun. » dans la semaine, « 3 nov. »
  /// au-delà.
  String _when(L l, String locale, DateTime at) {
    final now = DateTime.now();
    final day = DateUtils.dateOnly(at);
    final days = DateUtils.dateOnly(now).difference(day).inDays;
    if (days <= 0) return DateFormat.Hm(locale).format(at);
    if (days == 1) return l.dayYesterday;
    if (days < 7) {
      final name = DateFormat.E(locale).format(at);
      return name.isEmpty ? name : name[0].toUpperCase() + name.substring(1);
    }
    return DateFormat.MMMd(locale).format(at);
  }

  Future<void> _open(AssimeThread thread) async {
    await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => AssimeThreadScreen(threadId: thread.id),
      ),
    );
    ref.invalidate(assimeThreadsProvider);
    ref.invalidate(assimeThreadsUnreadProvider);
  }

  Widget _row(L l, String locale, AssimeThread thread) {
    final unread = thread.unread > 0;
    final product = thread.product;
    return InkWell(
      key: ValueKey('assime-thread-${thread.id}'),
      onTap: () => _open(thread),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12, 12, 12, 12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _ProductThumb(product: product, size: 44),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    [
                      product.name,
                      if (thread.sale.isSold)
                        l.assimeThreadSoldBadge
                      else
                        '${product.price} ${product.currency}',
                    ].join(' · '),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 11.5,
                      fontWeight: FontWeight.w600,
                      color: AppColors.accentPrimaryDark,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    thread.otherName,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontWeight: unread ? FontWeight.w800 : FontWeight.w700,
                    ),
                  ),
                  if (thread.lastMessage != null)
                    Text(
                      _preview(l, thread.lastMessage),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 12.5,
                        color: unread
                            ? AppColors.textPrimary
                            : AppColors.textSecondary,
                        fontWeight: unread
                            ? FontWeight.w600
                            : FontWeight.normal,
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  _when(l, locale, thread.lastMessageAt.toLocal()),
                  style: TextStyle(fontSize: 11, color: AppColors.textMuted),
                ),
                if (unread) ...[
                  const SizedBox(height: 6),
                  Badge(
                    label: Text('${thread.unread}'),
                    backgroundColor: AppColors.accentPrimary,
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final async = ref.watch(assimeThreadsProvider);
    final locale = Localizations.localeOf(context).toLanguageTag();
    final Widget body;
    if (async.hasValue) {
      final all = async.requireValue.items;
      final buying = [
        for (final t in all)
          if (!t.isSeller) t,
      ];
      final selling = [
        for (final t in all)
          if (t.isSeller) t,
      ];
      final tab = _tab ?? (buying.isEmpty && selling.isNotEmpty ? 1 : 0);
      final query = _search.text.trim().toLowerCase();
      final shown = [
        for (final t in tab == 0 ? buying : selling)
          if (query.isEmpty ||
              t.product.name.toLowerCase().contains(query) ||
              t.otherName.toLowerCase().contains(query))
            t,
      ];
      body = ListView(
        padding: const EdgeInsets.symmetric(vertical: 12),
        children: [
          ModuleSegmented(
            labels: [
              l.assimeMessagesBuying(buying.length),
              l.assimeMessagesSelling(selling.length),
            ],
            index: tab,
            onChanged: (i) => setState(() => _tab = i),
          ),
          const SizedBox(height: 12),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: shown.isEmpty
                ? Padding(
                    padding: const EdgeInsets.symmetric(vertical: 24),
                    child: Text(
                      query.isEmpty
                          ? l.assimeThreadsEmpty
                          : l.assimeMessagesNoMatch,
                      textAlign: TextAlign.center,
                      style: TextStyle(color: AppColors.textSecondary),
                    ),
                  )
                : ModuleCard(
                    padding: EdgeInsets.zero,
                    child: Column(
                      children: [
                        for (var i = 0; i < shown.length; i++) ...[
                          if (i > 0)
                            Divider(height: 1, color: AppColors.border),
                          _row(l, locale, shown[i]),
                        ],
                      ],
                    ),
                  ),
          ),
          const SizedBox(height: 12),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: ModuleCard(
              padding: const EdgeInsets.all(12),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.info_outline,
                    size: 16,
                    color: AppColors.accentPrimaryDark,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      l.assimeMessagesNote,
                      style: TextStyle(
                        fontSize: 12,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      );
    } else if (async.hasError) {
      body = ModuleEmptyState(
        icon: Icons.cloud_off,
        title: l.assimeThreadsTitle,
        message: l.modulesCheckNetwork,
      );
    } else {
      body = const Center(child: CircularProgressIndicator());
    }
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: _searching
            ? TextField(
                key: const ValueKey('assime-threads-search'),
                controller: _search,
                autofocus: true,
                decoration: InputDecoration(
                  hintText: l.assimeMessagesSearchHint,
                  border: InputBorder.none,
                ),
                onChanged: (_) => setState(() {}),
              )
            : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(l.assimeThreadsTitle),
                  Text(
                    l.assimeMessagesSubtitle,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
        actions: [
          IconButton(
            tooltip: _searching
                ? MaterialLocalizations.of(context).closeButtonTooltip
                : MaterialLocalizations.of(context).searchFieldLabel,
            icon: Icon(_searching ? Icons.close : Icons.search),
            onPressed: () => setState(() {
              _searching = !_searching;
              if (!_searching) _search.clear();
            }),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async => ref.invalidate(assimeThreadsProvider),
        child: body,
      ),
    );
  }
}

// ── Un fil : l'annonce en tête, la vente, les messages ─────────────────

class AssimeThreadScreen extends ConsumerStatefulWidget {
  const AssimeThreadScreen({super.key, required this.threadId});

  final int threadId;

  @override
  ConsumerState<AssimeThreadScreen> createState() => _AssimeThreadScreenState();
}

class _AssimeThreadScreenState extends ConsumerState<AssimeThreadScreen> {
  final _input = TextEditingController();
  final _inputFocus = FocusNode();
  final _scroll = ScrollController();
  final _code = TextEditingController();
  bool _sending = false;
  bool _busy = false;
  String? _codeError;
  int _lastCount = -1;

  @override
  void dispose() {
    _input.dispose();
    _inputFocus.dispose();
    _scroll.dispose();
    _code.dispose();
    super.dispose();
  }

  void _refresh() {
    ref.invalidate(assimeThreadProvider(widget.threadId));
    ref.invalidate(assimeThreadsUnreadProvider);
  }

  void _toast(String text) =>
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));

  Future<void> _send() async {
    final body = _input.text.trim();
    if (body.isEmpty || _sending) return;
    setState(() => _sending = true);
    try {
      await ref
          .read(marketplaceRepositoryProvider)
          .sendThreadMessage(widget.threadId, body);
      _input.clear();
      _refresh();
    } on ApiException catch (error) {
      if (mounted) _toast(error.message);
    } catch (_) {
      if (mounted) _toast(L.of(context).koryActionFailed);
    } finally {
      if (mounted) setState(() => _sending = false);
    }
  }

  /// « Commande validée et livrée » — le vendeur, en face de l'acheteur.
  /// Le code part dans le fil, pour l'acheteur seul.
  Future<void> _startHandover(AssimeThread thread) async {
    final l = L.of(context);
    final price = TextEditingController(
      text: (double.tryParse(thread.product.price)?.round() ?? '').toString(),
    );
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l.assXDelivered),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l.assXInPersonInfo, style: const TextStyle(fontSize: 13)),
            const SizedBox(height: 12),
            TextField(
              contextMenuBuilder: pokouContextMenuBuilder,
              controller: price,
              keyboardType: TextInputType.number,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              decoration: InputDecoration(
                labelText: l.annSoldFinalPrice,
                suffixText: 'FCFA',
                helperText: l.annSoldPriceHelp,
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: Text(l.actionCancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: Text(l.actionConfirm),
          ),
        ],
      ),
    );
    final finalPrice = int.tryParse(price.text);
    price.dispose();
    if (confirmed != true || !mounted) return;
    await _sale(
      () => ref
          .read(marketplaceRepositoryProvider)
          .startHandover(
            thread.product.id,
            buyerId: thread.buyerId,
            finalPrice: finalPrice,
          ),
    );
  }

  Future<void> _newCode(AssimeThread thread) => _sale(
    () => ref
        .read(marketplaceRepositoryProvider)
        .startHandover(
          thread.product.id,
          buyerId: thread.buyerId,
          finalPrice: thread.sale.finalPrice,
        ),
  );

  Future<void> _cancelHandover(AssimeThread thread) => _sale(
    () => ref
        .read(marketplaceRepositoryProvider)
        .cancelHandover(thread.product.id),
  );

  Future<void> _sale(Future<Object?> Function() action) async {
    setState(() {
      _busy = true;
      _codeError = null;
    });
    try {
      await action();
      _code.clear();
      _refresh();
    } on ApiException catch (error) {
      if (mounted) _toast(error.message);
    } catch (_) {
      if (mounted) _toast(L.of(context).koryActionFailed);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  /// « Clôturer la vente » avec le code que l'acheteur vient de donner.
  Future<void> _closeSale(AssimeThread thread) async {
    final l = L.of(context);
    setState(() {
      _busy = true;
      _codeError = null;
    });
    try {
      await ref
          .read(marketplaceRepositoryProvider)
          .confirmHandover(thread.product.id, _code.text.trim());
      if (!mounted) return;
      _code.clear();
      _toast(l.assXSaleClosed(thread.otherName));
      _refresh();
      ref.invalidate(myProductsProvider);
    } on ApiException catch (error) {
      if (!mounted) return;
      setState(
        () => _codeError = error.code == 'handover_wrong_code'
            ? l.assXWrongCode(error.attemptsLeft ?? 0)
            : error.message,
      );
      _refresh();
    } catch (_) {
      if (mounted) _toast(l.koryActionFailed);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _rate(AssimeThread thread) async {
    await Navigator.of(context).push<bool>(
      MaterialPageRoute(
        builder: (_) => AssimeRateSaleScreen(productId: thread.product.id),
      ),
    );
    _refresh();
  }

  void _scrollToEndIfGrown(int count) {
    if (count == _lastCount) return;
    _lastCount = count;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scroll.hasClients) {
        _scroll.jumpTo(_scroll.position.maxScrollExtent);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final async = ref.watch(assimeThreadProvider(widget.threadId));
    final page = async.valueOrNull;
    final thread = page?.thread;
    if (page != null) _scrollToEndIfGrown(page.messages.length);
    final Widget messages;
    if (page != null) {
      messages = ListView.separated(
        controller: _scroll,
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
        itemCount: page.messages.length,
        separatorBuilder: (_, _) => const SizedBox(height: 8),
        itemBuilder: (_, i) => _MessageTile(
          message: page.messages[i],
          thread: page.thread,
          onRate: () => _rate(page.thread),
        ),
      );
    } else if (async.hasError) {
      messages = Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Text(
            l.modulesCheckNetwork,
            textAlign: TextAlign.center,
            style: TextStyle(color: AppColors.textSecondary),
          ),
        ),
      );
    } else {
      messages = const Center(child: CircularProgressIndicator());
    }
    return Scaffold(
      backgroundColor: AppColors.background,
      // Maquette du 21 déc. : plus de bandeau épinglé — l'article et son
      // prix passent SOUS LE NOM de l'autre personne, dans l'en-tête.
      appBar: AppBar(
        toolbarHeight: 64,
        title: thread == null
            ? Text(l.assimeThreadsTitle)
            : _ThreadTitle(thread: thread),
      ),
      body: Column(
        children: [
          if (thread != null && thread.isSeller) _sellerActions(l, thread),
          if (thread != null && thread.isSeller && thread.productAvailable)
            LivraisonAgreedPriceAction(threadId: thread.id, onDone: _refresh),
          Expanded(child: messages),
          // Assimé 4 : à chaque nouveau fil, les conseils « Avant
          // d'acheter » et les réponses rapides, tant que l'acheteur n'a
          // rien écrit.
          if (thread != null && !thread.isSeller && page!.messages.isEmpty)
            AssimeContactPanel(
              onQuickReply: (text) {
                _input.text = text;
                _inputFocus.requestFocus();
              },
            ),
          _composer(l),
        ],
      ),
    );
  }

  Widget _composer(L l) => SafeArea(
    top: false,
    child: Padding(
      padding: const EdgeInsets.fromLTRB(12, 6, 12, 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Expanded(
            child: TextField(
              key: const ValueKey('assime-thread-input'),
              contextMenuBuilder: pokouContextMenuBuilder,
              controller: _input,
              focusNode: _inputFocus,
              maxLength: 1000,
              minLines: 1,
              maxLines: 4,
              textCapitalization: TextCapitalization.sentences,
              decoration: InputDecoration(
                hintText: l.composerWriteHint,
                counterText: '',
                isDense: true,
                filled: true,
                fillColor: AppColors.surfaceElevated,
              ),
              onSubmitted: (_) => _send(),
            ),
          ),
          const SizedBox(width: 8),
          IconButton(
            onPressed: _sending ? null : _send,
            tooltip: l.actionSend,
            style: IconButton.styleFrom(
              backgroundColor: AppColors.actionButtonBackground,
              foregroundColor: AppColors.actionButtonForeground,
              minimumSize: const Size(48, 48),
            ),
            icon: const Icon(Icons.send, size: 20),
          ),
        ],
      ),
    ),
  );

  /// Les actions de vente du VENDEUR, selon l'état de la vente dans ce fil.
  Widget _sellerActions(L l, AssimeThread thread) {
    final sale = thread.sale;
    if (sale.isSold) return const SizedBox.shrink();
    if (sale.isPending) {
      return Padding(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 4),
        child: ModuleCard(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                l.assXAskCode(thread.otherName, '15'),
                style: const TextStyle(fontSize: 13),
              ),
              const SizedBox(height: 8),
              TextField(
                key: const ValueKey('assime-thread-code'),
                contextMenuBuilder: pokouContextMenuBuilder,
                controller: _code,
                keyboardType: TextInputType.number,
                maxLength: 6,
                textAlign: TextAlign.center,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                onChanged: (_) => setState(() => _codeError = null),
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 6,
                  fontFeatures: [FontFeature.tabularFigures()],
                ),
                decoration: InputDecoration(
                  labelText: l.assXCodeLabel,
                  errorText: _codeError,
                  counterText: '',
                  isDense: true,
                ),
              ),
              const SizedBox(height: 8),
              ModuleActionButton(
                label: l.assXCloseSale,
                busy: _busy,
                onPressed: _busy || _code.text.trim().length < 6
                    ? null
                    : () => _closeSale(thread),
              ),
              Wrap(
                alignment: WrapAlignment.center,
                spacing: 8,
                children: [
                  TextButton(
                    onPressed: _busy ? null : () => _newCode(thread),
                    child: Text(l.assXNewCode),
                  ),
                  TextButton(
                    onPressed: _busy ? null : () => _cancelHandover(thread),
                    child: Text(l.assXCancelHandover),
                  ),
                ],
              ),
            ],
          ),
        ),
      );
    }
    if (!thread.productAvailable) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 4),
      child: ModuleActionButton(
        key: const ValueKey('assime-thread-delivered'),
        label: l.assXDelivered,
        icon: Icons.handshake_outlined,
        busy: _busy,
        onPressed: _busy ? null : () => _startHandover(thread),
      ),
    );
  }
}

/// L'en-tête du fil : le nom de l'autre personne, et dessous la miniature de
/// l'article avec « nom · prix » (touchable : ouvre la fiche).
class _ThreadTitle extends StatelessWidget {
  const _ThreadTitle({required this.thread});

  final AssimeThread thread;

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final product = thread.product;
    final detail = thread.sale.isSold
        ? l.assimeThreadSoldBadge
        : (!thread.productAvailable
              ? l.assimeThreadUnavailable
              : '${product.name} · ${product.price} ${product.currency}');
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(thread.otherName, maxLines: 1, overflow: TextOverflow.ellipsis),
        const SizedBox(height: 2),
        InkWell(
          onTap: thread.productAvailable
              ? () => Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => ProductDetailScreen(product: product),
                  ),
                )
              : null,
          child: Row(
            children: [
              _ProductThumb(product: product, size: 18),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  detail,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                    color: AppColors.textSecondary,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _MessageTile extends StatelessWidget {
  const _MessageTile({
    required this.message,
    required this.thread,
    required this.onRate,
  });

  final AssimeThreadMessage message;
  final AssimeThread thread;
  final VoidCallback onRate;

  @override
  Widget build(BuildContext context) => switch (message.kind) {
    'handover' => _handover(context),
    'sold' => _sold(context),
    // Honam Livraison (lot 2) : rendus seulement quand le service est
    // ouvert ; sinon la bulle de texte, comme avant.
    'agreed' when message.agreedPrice != null => LivraisonAgreedCard(
      threadId: thread.id,
      price: message.agreedPrice!,
      isBuyer: !thread.isSeller,
      fallback: _text(context),
    ),
    'livraison' => LivraisonThreadCard(
      shipmentId: message.shipmentId,
      fallback: _text(context),
    ),
    _ => _text(context),
  };

  Widget _text(BuildContext context) {
    final locale = Localizations.localeOf(context).toLanguageTag();
    final mine = message.mine;
    return Align(
      alignment: mine
          ? AlignmentDirectional.centerEnd
          : AlignmentDirectional.centerStart,
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: MediaQuery.sizeOf(context).width * 0.8,
        ),
        child: Container(
          padding: const EdgeInsets.fromLTRB(14, 10, 14, 8),
          decoration: BoxDecoration(
            color: mine ? AppColors.accentPrimary : AppColors.surface,
            borderRadius: BorderRadius.circular(14),
            border: mine ? null : Border.all(color: AppColors.border),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                message.body,
                style: TextStyle(
                  fontSize: 14.5,
                  height: 1.4,
                  color: mine ? Colors.white : AppColors.textPrimary,
                ),
              ),
              Text(
                DateFormat.Hm(locale).format(message.createdAt.toLocal()),
                style: TextStyle(
                  fontSize: 11,
                  color: mine ? Colors.white70 : AppColors.textMuted,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _card(List<Widget> children, {IconData icon = Icons.handshake}) =>
      ModuleCard(
        padding: const EdgeInsets.all(12),
        backgroundColor: AppColors.surfaceElevated,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, size: 18, color: AppColors.textSecondary),
            const SizedBox(width: 8),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: children,
              ),
            ),
          ],
        ),
      );

  /// « Commande validée et livrée » : pour l'acheteur, le code à donner
  /// au vendeur (lui seul le reçoit) ; pour le vendeur, l'étape franchie.
  Widget _handover(BuildContext context) {
    final l = L.of(context);
    final status = message.handoverStatus;
    final code = message.code;
    const title = TextStyle(fontWeight: FontWeight.w700);
    if (!thread.isSeller && status == 'PENDING' && code != null) {
      // Maquette Assimé 27 : « Boutique Mensah a validé la remise de
      // l'article. Voici ton code de validation : » — un chiffre par case.
      return _card([
        Text(l.assimeCodeIntro(thread.otherName)),
        const SizedBox(height: 10),
        Center(
          child: Semantics(
            label: code,
            child: Row(
              key: const ValueKey('assime-thread-buyer-code'),
              mainAxisSize: MainAxisSize.min,
              children: [
                for (final digit in code.split(''))
                  Container(
                    width: 40,
                    height: 48,
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: AppColors.border),
                    ),
                    child: ExcludeSemantics(
                      child: Text(
                        digit,
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w800,
                          fontFeatures: [FontFeature.tabularFigures()],
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 10),
        Text(
          l.assimeCodeGive(thread.otherName),
          style: const TextStyle(fontSize: 13),
        ),
        if (message.expiresAt != null)
          Center(
            child: Text(
              l.assXCodeUntil(
                DateFormat.Hm().format(message.expiresAt!.toLocal()),
              ),
              style: TextStyle(fontSize: 12, color: AppColors.textSecondary),
            ),
          ),
      ], icon: Icons.lock_outline);
    }
    final String? detail = switch (status) {
      'DONE' => l.assimeThreadCodeUsed,
      'PENDING' =>
        thread.isSeller ? l.assXAskCode(thread.otherName, '15') : null,
      _ => thread.isSeller ? null : l.assXCodeExpired,
    };
    return _card([
      Text(l.assXDelivered, style: title),
      if (detail != null) ...[
        const SizedBox(height: 4),
        Text(detail, style: const TextStyle(fontSize: 13)),
      ],
    ]);
  }

  /// Vente clôturée — maquette Assimé 19 : l'acheteur est invité à noter.
  Widget _sold(BuildContext context) {
    final l = L.of(context);
    final price = _price(message.finalPrice, '');
    if (thread.isSeller) {
      return _card([
        Text(l.assimeThreadSoldSeller(thread.otherName, price)),
      ], icon: Icons.shopping_bag_outlined);
    }
    return _card([
      Text(l.assimeRateInviteCode(price, thread.otherName)),
      const SizedBox(height: 6),
      if (message.reviewed == true)
        Text(
          l.annRateAlready,
          style: TextStyle(fontSize: 12.5, color: AppColors.textSecondary),
        )
      else ...[
        // Maquette Assimé 19 : cinq étoiles vides, qui ouvrent la notation.
        InkWell(
          onTap: onRate,
          child: Row(
            children: [
              for (var i = 0; i < 5; i++)
                Icon(Icons.star_border, color: AppColors.brandOr),
            ],
          ),
        ),
        const SizedBox(height: 8),
        ModuleActionButton(
          key: const ValueKey('assime-thread-rate'),
          label: l.annRateTitle,
          onPressed: onRate,
        ),
      ],
    ], icon: Icons.shopping_bag_outlined);
  }
}
