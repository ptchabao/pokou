import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/app_colors.dart';
import '../../../l10n/app_localizations.dart';
import '../../kory/presentation/kory_ui.dart';
import '../data/livraison_models.dart';
import 'livraison_controller.dart';
import 'livraison_send_screen.dart';
import 'livraison_shipment_screen.dart';

/// Une tuile de service de l'onglet Honam (maquette 36, écran 1 ; APP-4).
class HonamServiceTile {
  const HonamServiceTile({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;
}

/// Les tuiles de l'onglet Honam : Pharmacie, Médecin, Livraison. Une tuile
/// n'apparaît que si son service est ouvert dans le pays (APP-4).
///
/// Conteneur minimal posé par le chantier Honam Livraison : le chantier
/// Honam Médecin y ajoute sa tuile (`extra`) à la fusion. L'onglet ne
/// l'affiche que si au moins un service du lot 2 est ouvert ; sinon il garde
/// son en-tête du lot 1, inchangé.
class HonamServiceTiles extends ConsumerWidget {
  const HonamServiceTiles({
    super.key,
    required this.onPharmacy,
    this.extra = const [],
  });

  final VoidCallback onPharmacy;

  /// Les tuiles d'autres services ouverts (Médecin…), entre Pharmacie et
  /// Livraison.
  final List<HonamServiceTile> extra;

  /// Vrai quand l'onglet doit montrer les tuiles plutôt que l'en-tête du lot 1.
  static bool shown(WidgetRef ref) => ref.watch(livraisonOpenProvider);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = L.of(context);
    final tiles = [
      HonamServiceTile(
        title: l.livraisonTilePharmacy,
        subtitle: l.livraisonTilePharmacySub,
        icon: Icons.receipt_long_outlined,
        color: AppColors.accentPrimary,
        onTap: onPharmacy,
      ),
      ...extra,
      if (ref.watch(livraisonOpenProvider))
        HonamServiceTile(
          title: l.livraisonTileDelivery,
          subtitle: l.livraisonTileDeliverySub,
          icon: Icons.inventory_2_outlined,
          color: const Color(0xFF2B1A10),
          onTap: () => Navigator.of(context).push(
            MaterialPageRoute(builder: (_) => const LivraisonSendScreen()),
          ),
        ),
    ];
    return Row(
      children: [
        for (var i = 0; i < tiles.length; i++) ...[
          if (i > 0) const SizedBox(width: 8),
          Expanded(child: _Tile(tile: tiles[i])),
        ],
      ],
    );
  }
}

class _Tile extends StatelessWidget {
  const _Tile({required this.tile});

  final HonamServiceTile tile;

  @override
  Widget build(BuildContext context) => Material(
    color: tile.color,
    borderRadius: BorderRadius.circular(18),
    clipBehavior: Clip.antiAlias,
    child: InkWell(
      onTap: tile.onTap,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.18),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(tile.icon, color: Colors.white, size: 20),
            ),
            const SizedBox(height: 18),
            Text(
              tile.title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w700,
                fontSize: 15,
              ),
            ),
            Text(
              tile.subtitle,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(color: Colors.white70, fontSize: 12),
            ),
          ],
        ),
      ),
    ),
  );
}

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
