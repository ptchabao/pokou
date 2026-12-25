import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../core/theme/app_colors.dart';
import '../../../l10n/app_localizations.dart';
import '../../honam/presentation/honam_ui.dart';
import '../../modules/shared/module_ui.dart';
import '../data/officine_models.dart';
import 'officine_controller.dart';
import 'officine_shell.dart';
import 'officine_ui.dart';

/// Pharmacie · 5. Abonnement (maquette du 21 déc.) : la formule Wétri HONAM
/// au mois et ÉPÉ HONAM à l'année, avec leurs montants de lancement et
/// d'après, puis le crédit prépayé. Les montants sont donnés à titre
/// d'information : la facture est envoyée par le commercial Pokou, l'appli
/// n'a ni lien de paiement ni bouton payer. Un montant que le pays n'a pas
/// fixé ne s'affiche pas (jamais « 0 FCFA »).
class OfficineSubscriptionTab extends ConsumerWidget {
  const OfficineSubscriptionTab({super.key, required this.me});

  final OfficineMe me;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = L.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();
    final activeWetri = me.subscribed && me.plan == 'WETRI';
    final activeEpe = me.subscribed && me.plan == 'EPE';
    final wetri = me.pricesHt['WETRI'];
    final epe = me.pricesHt['EPE'];
    final wetriAfter = me.pricesAfterHt['WETRI'];
    final epeAfter = me.pricesAfterHt['EPE'];
    final months = me.launchMonths;
    const epeInk = Color(0xFFE6D9BD);

    // « Pendant 6 mois, puis 10 000 FCFA par mois », et « à partir du … »
    // seulement quand le serveur a pu dater la fin de l'offre.
    String? wetriThen;
    if (wetri != null && wetriAfter != null && months != null) {
      wetriThen = me.launchEndsOn == null
          ? l.offiPriceWetriThen(months, fcfa(wetriAfter))
          : l.offiPriceWetriThenFrom(
              months,
              fcfa(wetriAfter),
              DateFormat.yMMMMd(locale).format(me.launchEndsOn!),
            );
    }

    final wetriCard = ModuleCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  l.offiPlanWetri,
                  style: const TextStyle(
                    fontFamily: 'Outfit',
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              if (activeWetri)
                OfficineTag(l.offiActive, tone: OfficineTone.success),
            ],
          ),
          if (wetri != null)
            Text(
              months != null
                  ? l.offiPriceLaunchPerMonth(fcfa(wetri))
                  : l.offiPricePerMonth(fcfa(wetri)),
              style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
            ),
          if (wetriThen != null)
            Padding(
              padding: const EdgeInsets.only(top: 2),
              child: Text(
                wetriThen,
                style: TextStyle(fontSize: 12, color: AppColors.textSecondary),
              ),
            ),
          if (activeWetri && me.subscriptionUntil != null)
            Padding(
              padding: const EdgeInsets.only(top: 6),
              child: Text(
                l.offiNextPayment(
                  honamDateTime(context, me.subscriptionUntil!),
                ),
                style: TextStyle(fontSize: 12, color: AppColors.textSecondary),
              ),
            ),
          if (activeWetri) ...[
            const SizedBox(height: 8),
            Center(
              child: Text(
                l.offiInvoiceBySalesShort,
                style: TextStyle(fontSize: 11, color: AppColors.textMuted),
              ),
            ),
          ],
        ],
      ),
    );

    final epeCard = Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.brandEbene,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  l.offiPlanEpe,
                  style: const TextStyle(
                    fontFamily: 'Outfit',
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
              ),
              if (activeEpe)
                OfficineTag(l.offiActive, tone: OfficineTone.success)
              else
                HonamPill(
                  l.officineRegPerYear,
                  background: AppColors.brandOr,
                  ink: AppColors.brandEbene,
                ),
            ],
          ),
          if (epe != null)
            Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Text(
                epeAfter != null
                    ? l.offiPriceEpeThen(fcfa(epe), fcfa(epeAfter))
                    : l.offiPricePerYear(fcfa(epe)),
                style: const TextStyle(color: epeInk, fontSize: 13),
              ),
            ),
          if (activeEpe && me.subscriptionUntil != null)
            Padding(
              padding: const EdgeInsets.only(top: 6),
              child: Text(
                l.offiNextPayment(
                  honamDateTime(context, me.subscriptionUntil!),
                ),
                style: const TextStyle(color: epeInk, fontSize: 12),
              ),
            ),
          if (activeEpe) ...[
            const SizedBox(height: 8),
            Center(
              child: Text(
                l.offiInvoiceBySalesShort,
                style: const TextStyle(color: epeInk, fontSize: 11),
              ),
            ),
          ],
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
                wetriCard,
                officineGap,
                epeCard,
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
