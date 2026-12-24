import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/widgets/pokou_context_menu.dart';
import '../../../l10n/app_localizations.dart';
import '../../kory/presentation/kory_ui.dart';
import '../../kory/presentation/kory_wallet.dart';
import '../data/honam_models.dart';
import 'honam_controller.dart';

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
