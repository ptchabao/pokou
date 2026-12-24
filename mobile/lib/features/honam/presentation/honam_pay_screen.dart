import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../core/widgets/pokou_context_menu.dart';
import '../../../l10n/app_localizations.dart';
import '../../../core/theme/app_colors.dart';
import '../../kory/presentation/kory_controller.dart' show formatFcfa;
import '../../kory/presentation/kory_ui.dart';
import '../../kory/presentation/kory_wallet.dart';
import '../data/honam_models.dart';
import 'honam_controller.dart';
import 'honam_ui.dart';

/// Payer la pharmacie (maquette Honam patient 4), de wallet à wallet,
/// comme dans Kory : Pokou ne touche pas l'argent. L'écran donne le
/// montant, le numéro de la pharmacie et le code USSD de son opérateur ;
/// la référence du SMS aide la pharmacie à retrouver l'envoi.
class HonamPayScreen extends ConsumerStatefulWidget {
  const HonamPayScreen({super.key, required this.order});

  final HonamOrder order;

  @override
  ConsumerState<HonamPayScreen> createState() => _HonamPayScreenState();
}

class _HonamPayScreenState extends ConsumerState<HonamPayScreen> {
  final _reference = TextEditingController();
  bool _busy = false;

  @override
  void dispose() {
    _reference.dispose();
    super.dispose();
  }

  Future<void> _declare() async {
    setState(() => _busy = true);
    try {
      await ref
          .read(honamRepositoryProvider)
          .action(
            widget.order.id,
            'declare-paid',
            body: {
              if (_reference.text.trim().isNotEmpty)
                'reference': _reference.text.trim(),
            },
          );
      HapticFeedback.lightImpact();
      ref.invalidate(honamOrderProvider(widget.order.id));
      ref.invalidate(honamOrdersProvider);
      if (mounted) Navigator.of(context).pop(true);
    } catch (_) {
      if (!mounted) return;
      setState(() => _busy = false);
      koryToast(context, L.of(context).honamFailed);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final order = widget.order;
    final pharmacy = order.pharmacy?.name ?? l.honamUiPharmacy;
    final wallet = KoryWallet.of(order.payToPhone);
    return KoryPage(
      title: l.honamPPayTitle,
      subtitle: l.honamPOrderOf(pharmacy),
      footer: KoryFooter(
        children: [
          KoryButton(
            label: l.honamDeclarePaid,
            busy: _busy,
            onPressed: _declare,
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        children: [
          KoryCard(
            child: KoryFigure(
              label: l.honamPAmountToSend,
              amount: order.total ?? 0,
              caption: [
                l.honamPToPharmacy(pharmacy),
                if (wallet != null) wallet.label,
              ].join(' · '),
            ),
          ),
          const SizedBox(height: 12),
          // Les trois chemins vers son wallet (maquette Honam patient 4) :
          // l'appli de l'opérateur, son menu USSD, ou le numéro à coller.
          if (wallet != null)
            KoryRowsCard(
              children: [
                if (wallet.operator != null)
                  KoryChevronRow(
                    label: l.koryMqOpenOperatorApp(wallet.operator!),
                    onTap: () async {
                      final ok = await wallet.openApp();
                      if (!ok && context.mounted) koryFailed(context);
                    },
                  ),
                if (wallet.ussd != null)
                  KoryChevronRow(
                    label: l.koryMqDialUssd,
                    trailing: l.koryMqPrefilled,
                    onTap: () async {
                      // Le numéro se copie d'abord : le menu de l'opérateur
                      // le demande après le montant.
                      await Clipboard.setData(
                        ClipboardData(text: wallet.phone),
                      );
                      final ok = await wallet.dialUssd();
                      if (!ok && context.mounted) koryFailed(context);
                    },
                  ),
                KoryChevronRow(
                  label: l.koryCopyPhone,
                  onTap: () async {
                    await Clipboard.setData(ClipboardData(text: wallet.phone));
                    if (context.mounted) koryToast(context, l.koryCopied);
                  },
                ),
              ],
            ),
          // Honam patient 4b : un proche à l'étranger paie par un service
          // de transfert vers Mobile Money.
          const SizedBox(height: 12),
          KoryCard(
            padding: EdgeInsets.zero,
            child: HonamLinkRow(
              icon: Icons.public,
              title: l.honamAbroadLink,
              subtitle: l.honamAbroadLinkSub,
              onTap: () async {
                final done = await Navigator.of(context).push<bool>(
                  MaterialPageRoute(
                    builder: (_) => HonamAbroadPayScreen(order: order),
                  ),
                );
                if (done == true && context.mounted) {
                  Navigator.of(context).pop(true);
                }
              },
            ),
          ),
          if (order.paymentNotReceived) ...[
            const SizedBox(height: 12),
            KoryNotice(tone: KoryTone.danger, text: l.honamPaymentNotReceived),
          ],
          KorySection(l.koryXTransactionRef),
          TextField(
            contextMenuBuilder: pokouContextMenuBuilder,
            controller: _reference,
            maxLength: 64,
            textCapitalization: TextCapitalization.characters,
            decoration: InputDecoration(
              hintText: 'XXXX-0000',
              helperText: l.honamPReferenceHelp(wallet?.operator ?? ''),
              helperMaxLines: 2,
            ),
          ),
          const SizedBox(height: 8),
          KoryNotice(
            tone: KoryTone.warning,
            icon: Icons.warning_amber_rounded,
            text: l.honamPCheckRecipient(pharmacy),
          ),
        ],
      ),
    );
  }
}

/// Honam patient 4b · Payer depuis l'étranger : le montant que la pharmacie
/// doit recevoir en FCFA, sa contre-valeur dans la devise de la personne
/// (euro : parité fixe, hors frais), les trois étapes avec son service de
/// transfert vers Mobile Money, puis « J'ai envoyé le paiement ». Pokou ne
/// transfère pas l'argent : la pharmacie confirme à réception.
class HonamAbroadPayScreen extends ConsumerStatefulWidget {
  const HonamAbroadPayScreen({super.key, required this.order});

  final HonamOrder order;

  @override
  ConsumerState<HonamAbroadPayScreen> createState() =>
      _HonamAbroadPayScreenState();
}

class _HonamAbroadPayScreenState extends ConsumerState<HonamAbroadPayScreen> {
  final _reference = TextEditingController();
  late final Future<HonamAbroad> _info = ref
      .read(honamRepositoryProvider)
      .abroad(widget.order.id);
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    _reference.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _reference.dispose();
    super.dispose();
  }

  Future<void> _declare() async {
    setState(() => _busy = true);
    try {
      await ref
          .read(honamRepositoryProvider)
          .action(
            widget.order.id,
            'declare-paid',
            body: {
              if (_reference.text.trim().isNotEmpty)
                'reference': _reference.text.trim(),
            },
          );
      HapticFeedback.lightImpact();
      ref.invalidate(honamOrderProvider(widget.order.id));
      ref.invalidate(honamOrdersProvider);
      if (mounted) Navigator.of(context).pop(true);
    } catch (_) {
      if (!mounted) return;
      setState(() => _busy = false);
      koryToast(context, L.of(context).honamFailed);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final pharmacy = widget.order.pharmacy?.name ?? l.honamUiPharmacy;
    return KoryPage(
      title: l.honamAbroadTitle,
      subtitle: l.honamPOrderOf(pharmacy),
      footer: KoryFooter(
        children: [
          KoryButton(
            label: l.honamAbroadSent,
            busy: _busy,
            onPressed: _declare,
          ),
        ],
      ),
      body: FutureBuilder<HonamAbroad>(
        future: _info,
        builder: (context, snapshot) {
          final info = snapshot.data;
          if (snapshot.hasError) {
            return Padding(
              padding: const EdgeInsets.all(16),
              child: KoryNotice(tone: KoryTone.danger, text: l.honamFailed),
            );
          }
          if (info == null) {
            return const Center(child: CircularProgressIndicator());
          }
          final wallet = KoryWallet.of(info.payToPhone);
          final amount = formatFcfa(info.amount);
          final local = info.amountLocal;
          final euro = local == null
              ? null
              : NumberFormat.currency(
                  locale: Localizations.localeOf(context).toLanguageTag(),
                  symbol: '€',
                  decimalDigits: 2,
                ).format(local);
          Widget step(int n, String title, String body) => Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  radius: 12,
                  backgroundColor: AppColors.terracottaTint,
                  child: Text(
                    '$n',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: AppColors.accentPrimaryDark,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      Text(
                        body,
                        style: TextStyle(
                          fontSize: 12.5,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
          return ListView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
            children: [
              KoryCard(
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 18,
                      backgroundColor: AppColors.terracottaTint,
                      child: Text(
                        info.currency == 'EUR' ? '€' : 'F',
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                          color: AppColors.accentPrimaryDark,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            l.honamAbroadCurrency(info.dial ?? ''),
                            style: TextStyle(
                              fontSize: 12,
                              color: AppColors.textSecondary,
                            ),
                          ),
                          Text(
                            info.currency == 'EUR'
                                ? l.honamCurrencyEur
                                : info.currency == 'XOF' ||
                                      info.currency == 'XAF'
                                ? l.honamCurrencyXof
                                : info.currency,
                            style: TextStyle(
                              fontWeight: FontWeight.w700,
                              color: AppColors.textPrimary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              KoryCard(
                child: KoryFigure(
                  label: l.honamAbroadAmount,
                  amount: info.amount,
                  caption: [
                    if (euro != null) l.honamAbroadRate(euro),
                    [
                      l.honamPToPharmacy(info.pharmacyName ?? pharmacy),
                      if (wallet != null) wallet.label,
                    ].join(' · '),
                  ].join('\n'),
                ),
              ),
              const SizedBox(height: 12),
              KoryCard(
                child: Column(
                  children: [
                    step(1, l.honamAbroadStep1, l.honamAbroadStep1Sub),
                    step(
                      2,
                      l.honamAbroadStep2,
                      l.honamAbroadStep2Sub(wallet?.label ?? '', amount),
                    ),
                    step(
                      3,
                      l.honamAbroadStep3,
                      _reference.text.trim().isEmpty
                          ? l.honamAbroadStep3Empty
                          : l.honamAbroadStep3Sub(_reference.text.trim()),
                    ),
                  ],
                ),
              ),
              if (wallet != null) ...[
                const SizedBox(height: 8),
                KoryRowsCard(
                  children: [
                    KoryChevronRow(
                      label: l.koryCopyPhone,
                      onTap: () async {
                        await Clipboard.setData(
                          ClipboardData(text: wallet.phone),
                        );
                        if (context.mounted) koryToast(context, l.koryCopied);
                      },
                    ),
                  ],
                ),
              ],
              KorySection(l.koryXTransactionRef),
              TextField(
                contextMenuBuilder: pokouContextMenuBuilder,
                controller: _reference,
                maxLength: 64,
                textCapitalization: TextCapitalization.characters,
                decoration: const InputDecoration(hintText: 'XXXX-0000'),
              ),
              const SizedBox(height: 8),
              KoryNotice(
                tone: KoryTone.warning,
                icon: Icons.warning_amber_rounded,
                text: l.honamAbroadNote,
              ),
            ],
          );
        },
      ),
    );
  }
}
