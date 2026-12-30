import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/app_colors.dart';
import '../../../l10n/app_localizations.dart';
import '../../kory/presentation/kory_ui.dart';
import '../data/livraison_models.dart';
import 'livraison_controller.dart';
import 'livraison_shipment_screen.dart';

/// « En cours » : les envois Honam Livraison en cours, avec leurs étapes
/// Payé, Retiré, En route, Livré (LIV-1). Rien quand le service est fermé.
class LivraisonCurrentCards extends ConsumerWidget {
  const LivraisonCurrentCards({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = L.of(context);
    if (!ref.watch(livraisonOpenProvider)) return const SizedBox.shrink();
    final current = [
      for (final s
          in ref.watch(livraisonShipmentsProvider).valueOrNull ??
              const <Shipment>[])
        if (!s.isFinished && !s.isCourier) s,
    ];
    if (current.isEmpty) return const SizedBox.shrink();
    return Column(
      children: [
        for (final s in current)
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
            child: KoryCard(
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => LivraisonShipmentScreen(shipmentId: s.id),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          s.isAssime
                              ? l.livraisonCardAssime(s.productTitle ?? '')
                              : s.isRecipient
                              ? l.livraisonCardFrom(s.senderName ?? '')
                              : l.livraisonCardFor(s.recipientName ?? ''),
                          style: const TextStyle(fontWeight: FontWeight.w700),
                        ),
                      ),
                      Text(
                        livraisonStatusLabel(l, s),
                        style: TextStyle(
                          fontSize: 12,
                          color: AppColors.feedbackSuccess,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                  if (s.courier != null)
                    Text(
                      s.etaMinutes == null
                          ? (s.courier!.name ?? '')
                          : l.livraisonArrivesIn(
                              s.courier!.name ?? '',
                              s.etaMinutes!,
                            ),
                      style: TextStyle(color: AppColors.textSecondary),
                    ),
                  const SizedBox(height: 8),
                  LivraisonTrack(step: s.step),
                ],
              ),
            ),
          ),
      ],
    );
  }
}
