import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_exceptions.dart';
import '../../../core/theme/app_colors.dart';
import '../../../l10n/app_localizations.dart';
import '../../honam/presentation/honam_send_screen.dart' show currentPosition;
import '../../kory/presentation/kory_controller.dart' show formatFcfa;
import '../../kory/presentation/kory_ui.dart';
import '../data/livraison_models.dart';
import 'livraison_controller.dart';
import 'livraison_shipment_screen.dart';

/// Honam Livraison dans Assimé (maquette 37 ; section 12.2). Quand le
/// service est fermé, rien de tout cela n'apparaît : Assimé reste tel quel.
final assimeDeliveryStateProvider = FutureProvider.autoDispose
    .family<AssimeDeliveryState?, int>((ref, threadId) async {
      if (!ref.watch(livraisonOpenProvider)) return null;
      try {
        return await ref
            .read(livraisonRepositoryProvider)
            .threadState(threadId);
      } catch (_) {
        return null;
      }
    });

/// La carte « Prix convenu » du fil (LIV-11) : « Se retrouver » ou « Faire
/// livrer ». [fallback] : la bulle de texte, quand le service est fermé.
class LivraisonAgreedCard extends ConsumerWidget {
  const LivraisonAgreedCard({
    super.key,
    required this.threadId,
    required this.price,
    required this.isBuyer,
    required this.fallback,
  });

  final int threadId;
  final int price;
  final bool isBuyer;
  final Widget fallback;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = L.of(context);
    if (!ref.watch(livraisonOpenProvider)) return fallback;
    final state = ref.watch(assimeDeliveryStateProvider(threadId)).valueOrNull;
    final shipment = state?.shipment;
    return Center(
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 6),
        padding: const EdgeInsets.all(12),
        constraints: const BoxConstraints(maxWidth: 320),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppColors.border),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.check, size: 18, color: AppColors.feedbackSuccess),
                const SizedBox(width: 6),
                Text(
                  l.livraisonAgreedPrice(formatFcfa(price)),
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
              ],
            ),
            const SizedBox(height: 8),
            if (shipment != null)
              TextButton(
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) =>
                        LivraisonShipmentScreen(shipmentId: shipment.id),
                  ),
                ),
                child: Text(l.livraisonSeeDelivery),
              )
            else if (isBuyer)
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () => koryToast(context, l.livraisonMeetInfo),
                      icon: const Icon(Icons.people_outline, size: 18),
                      label: Text(l.livraisonMeet),
                    ),
                  ),
                  if (state?.deliveryAllowed ?? false) ...[
                    const SizedBox(width: 8),
                    Expanded(
                      child: FilledButton.icon(
                        onPressed: () =>
                            orderAssimeDelivery(context, ref, threadId),
                        icon: const Icon(Icons.two_wheeler, size: 18),
                        label: Text(l.livraisonDeliverIt),
                      ),
                    ),
                  ],
                ],
              )
            else
              Text(
                (state?.deliveryAllowed ?? false)
                    ? l.livraisonAgreedSellerBoth
                    : l.livraisonAgreedSellerHand,
                style: TextStyle(fontSize: 12, color: AppColors.textSecondary),
              ),
          ],
        ),
      ),
    );
  }
}

/// « Faire livrer » (LIV-12) : la position de l'acheteuse fixe le prix,
/// puis l'écran de l'envoi propose le paiement.
Future<void> orderAssimeDelivery(
  BuildContext context,
  WidgetRef ref,
  int threadId,
) async {
  final l = L.of(context);
  final here = await currentPosition();
  if (!context.mounted) return;
  if (here == null) {
    koryToast(context, l.livraisonNoPosition);
    return;
  }
  try {
    final shipment = await ref
        .read(livraisonRepositoryProvider)
        .orderAssime(
          threadId,
          address: l.livraisonAtHome,
          lat: here.latitude,
          lng: here.longitude,
        );
    ref.invalidate(assimeDeliveryStateProvider(threadId));
    if (!context.mounted) return;
    await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => LivraisonShipmentScreen(shipmentId: shipment.id),
      ),
    );
  } on ApiException catch (error) {
    if (context.mounted) koryToast(context, error.message);
  } catch (_) {
    if (context.mounted) koryFailed(context);
  }
}

/// L'étape « Livraison payée » posée dans le fil : elle ouvre l'envoi.
class LivraisonThreadCard extends ConsumerWidget {
  const LivraisonThreadCard({
    super.key,
    required this.shipmentId,
    required this.fallback,
  });

  final int? shipmentId;
  final Widget fallback;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = L.of(context);
    if (!ref.watch(livraisonOpenProvider) || shipmentId == null) {
      return fallback;
    }
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: ActionChip(
          avatar: Icon(
            Icons.lock_outline,
            size: 18,
            color: AppColors.feedbackSuccess,
          ),
          label: Text(l.livraisonPaidChip),
          onPressed: () => Navigator.of(context).push(
            MaterialPageRoute(
              builder: (_) => LivraisonShipmentScreen(shipmentId: shipmentId!),
            ),
          ),
        ),
      ),
    );
  }
}

/// Le geste de la vendeuse : poser le prix convenu, une seule fois.
class LivraisonAgreedPriceAction extends ConsumerWidget {
  const LivraisonAgreedPriceAction({
    super.key,
    required this.threadId,
    required this.onDone,
  });

  final int threadId;
  final VoidCallback onDone;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = L.of(context);
    if (!ref.watch(livraisonOpenProvider)) return const SizedBox.shrink();
    final state = ref.watch(assimeDeliveryStateProvider(threadId)).valueOrNull;
    if (state == null || state.agreedPrice != null) {
      return const SizedBox.shrink();
    }
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 4, 12, 0),
      child: Align(
        alignment: AlignmentDirectional.centerStart,
        child: TextButton.icon(
          icon: const Icon(Icons.handshake_outlined),
          label: Text(l.livraisonSetAgreedPrice),
          onPressed: () async {
            final controller = TextEditingController();
            final ok = await showDialog<bool>(
              context: context,
              builder: (d) => AlertDialog(
                title: Text(l.livraisonSetAgreedPrice),
                content: TextField(
                  controller: controller,
                  keyboardType: TextInputType.number,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  decoration: InputDecoration(
                    suffixText: 'FCFA',
                    helperText: l.livraisonAgreedOnce,
                  ),
                ),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.pop(d, false),
                    child: Text(l.actionCancel),
                  ),
                  FilledButton(
                    onPressed: () => Navigator.pop(d, true),
                    child: Text(l.livraisonChoose),
                  ),
                ],
              ),
            );
            final price = int.tryParse(controller.text);
            controller.dispose();
            if (ok != true || price == null || price <= 0) return;
            try {
              await ref
                  .read(livraisonRepositoryProvider)
                  .setAgreedPrice(threadId, price);
              ref.invalidate(assimeDeliveryStateProvider(threadId));
              onDone();
            } on ApiException catch (error) {
              if (context.mounted) koryToast(context, error.message);
            } catch (_) {
              if (context.mounted) koryFailed(context);
            }
          },
        ),
      ),
    );
  }
}

/// « Remise de l'article » d'une annonce (maquette 37, écran 10 ; LIV-10).
/// Montrée dans l'éditeur de l'annonce quand le service est ouvert.
class LivraisonRemiseRow extends ConsumerWidget {
  const LivraisonRemiseRow({super.key, required this.productId});

  final int productId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = L.of(context);
    if (!ref.watch(livraisonOpenProvider)) return const SizedBox.shrink();
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: const Icon(Icons.two_wheeler),
      title: Text(l.livraisonRemiseTitle),
      subtitle: Text(l.livraisonRemiseSub),
      trailing: const Icon(Icons.chevron_right),
      onTap: () => Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) => LivraisonRemiseScreen(productId: productId),
        ),
      ),
    );
  }
}

class LivraisonRemiseScreen extends ConsumerStatefulWidget {
  const LivraisonRemiseScreen({super.key, required this.productId});

  final int productId;

  @override
  ConsumerState<LivraisonRemiseScreen> createState() =>
      _LivraisonRemiseScreenState();
}

class _LivraisonRemiseScreenState extends ConsumerState<LivraisonRemiseScreen> {
  bool? _allowed;
  bool _showLandmark = true;
  final _landmark = TextEditingController();
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    ref
        .read(livraisonRepositoryProvider)
        .productDelivery(widget.productId)
        .then(
          (value) {
            if (!mounted) return;
            setState(() {
              _allowed = value.allowed;
              _landmark.text = value.landmark ?? '';
            });
          },
          onError: (_) {
            if (mounted) setState(() => _allowed = false);
          },
        );
  }

  @override
  void dispose() {
    _landmark.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final l = L.of(context);
    setState(() => _busy = true);
    try {
      final here = _allowed == true ? await currentPosition() : null;
      await ref
          .read(livraisonRepositoryProvider)
          .setProductDelivery(
            widget.productId,
            allowed: _allowed ?? false,
            landmark: _showLandmark ? _landmark.text.trim() : null,
            lat: here?.latitude,
            lng: here?.longitude,
          );
      if (mounted) {
        koryToast(context, l.livraisonRemiseSaved);
        Navigator.of(context).maybePop();
      }
    } on ApiException catch (error) {
      if (mounted) koryToast(context, error.message);
    } catch (_) {
      if (mounted) koryFailed(context);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    return KoryPage(
      title: l.livraisonRemiseTitle,
      loading: _allowed == null,
      footer: KoryFooter(
        children: [
          KoryButton(
            label: l.livraisonSave,
            busy: _busy,
            onPressed: _busy ? null : _save,
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        children: [
          KoryChoice(
            selected: _allowed == false,
            title: l.livraisonHandOnly,
            subtitle: l.livraisonHandOnlySub,
            onTap: () => setState(() => _allowed = false),
          ),
          const SizedBox(height: 8),
          KoryChoice(
            selected: _allowed == true,
            title: l.livraisonHandOrDelivery,
            subtitle: l.livraisonHandOrDeliverySub,
            onTap: () => setState(() => _allowed = true),
          ),
          if (_allowed == true) ...[
            const SizedBox(height: 8),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              value: _showLandmark,
              onChanged: (v) => setState(() => _showLandmark = v),
              title: Text(l.livraisonPickupLandmark),
              subtitle: Text(l.livraisonPickupLandmarkSub),
            ),
            if (_showLandmark)
              TextField(
                controller: _landmark,
                maxLength: 200,
                decoration: InputDecoration(hintText: l.livraisonLandmarkHint),
              ),
          ],
          const SizedBox(height: 10),
          KoryNotice(
            tone: KoryTone.success,
            icon: Icons.lock_outline,
            text: l.livraisonRemiseSecure,
          ),
          const SizedBox(height: 8),
          Text(
            l.livraisonRemiseHandNote,
            style: TextStyle(fontSize: 12, color: AppColors.textSecondary),
          ),
        ],
      ),
    );
  }
}
