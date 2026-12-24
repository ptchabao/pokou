import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../l10n/app_localizations.dart';
import '../../honam/presentation/honam_ui.dart';
import '../../modules/shared/module_ui.dart';
import '../data/officine_models.dart';
import 'officine_controller.dart';
import 'officine_shell.dart';
import 'officine_ui.dart';

/// Pharmacie · 5. Abonnement : la formule (Wétri HONAM au mois, ÉPÉ HONAM à
/// l'année, selon l'offre de lancement) et le crédit prépayé. Décision du
/// 20 décembre : la facture est envoyée par le commercial Pokou ; l'appli
/// n'affiche ni montant de formule, ni lien de paiement, ni bouton payer.
class OfficineSubscriptionTab extends ConsumerWidget {
  const OfficineSubscriptionTab({super.key, required this.me});

  final OfficineMe me;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = L.of(context);
    final activeWetri = me.subscribed && me.plan == 'WETRI';
    final activeEpe = me.subscribed && me.plan == 'EPE';

    Widget plan(String title, bool active) => ModuleCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontFamily: 'Outfit',
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              if (active) OfficineTag(l.offiActive, tone: OfficineTone.success),
            ],
          ),
          if (active && me.subscriptionUntil != null)
            Text(
              l.offiNextPayment(honamDateTime(context, me.subscriptionUntil!)),
              style: const TextStyle(fontSize: 13),
            ),
        ],
      ),
    );

    return RefreshIndicator(
      onRefresh: () async => ref.invalidate(officineMeProvider),
      child: ListView(
        padding: const EdgeInsets.only(bottom: 24),
        children: [
          OfficineTabHeader(me: me, title: l.offiSubscriptionTitle),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (activeWetri || !activeEpe)
                  plan(l.offiPlanWetri, activeWetri),
                if (activeEpe || !activeWetri) ...[
                  officineGap,
                  plan(l.offiPlanEpe, activeEpe),
                ],
                ModuleSectionTitle(
                  l.offiCreditTitle,
                  subtitle: l.offiCreditSubtitle,
                ),
                ModuleCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      OfficineBigAmount(
                        label: l.offiCreditBalance,
                        amount: me.creditBalanceHt,
                        caption: l.offiOrdersLeft(me.ordersLeft),
                      ),
                      if (me.ordersLeft <= 10) ...[
                        const SizedBox(height: 8),
                        OfficineTag(
                          l.offiCreditLow,
                          tone: OfficineTone.warning,
                        ),
                      ],
                    ],
                  ),
                ),
                officineGap,
                OfficineNote(l.offiInvoiceBySales),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
