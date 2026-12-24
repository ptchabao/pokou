import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/providers.dart';
import '../../../core/purchases/store_purchase.dart';
import '../../../core/theme/app_colors.dart';
import '../../../l10n/app_localizations.dart';
import '../../auth/presentation/auth_controller.dart';
import '../../modules/shared/module_ui.dart';

/// Pokou certifié par l'App Store (iPhone · 1, maquette du 21 déc.) : le
/// choix « Au mois » / « À l'année » au prix de l'App Store, puis l'achat
/// intégré, que le SERVEUR vérifie (POST /certified/app-store/verify).
///
/// Android n'affiche jamais ce bloc : rien ne s'y achète dans l'application.
class CertifiedIosPurchase extends ConsumerStatefulWidget {
  const CertifiedIosPurchase({
    super.key,
    required this.onDone,
    this.defaultYearly = false,
    this.showHeader = true,
  });

  /// Appelé une fois l'abonnement vérifié par le serveur.
  final VoidCallback onDone;

  /// « À l'année » présélectionné (fin de l'essai).
  final bool defaultYearly;
  final bool showHeader;

  @override
  ConsumerState<CertifiedIosPurchase> createState() =>
      _CertifiedIosPurchaseState();
}

class _CertifiedIosPurchaseState extends ConsumerState<CertifiedIosPurchase> {
  late bool _yearly = widget.defaultYearly;
  // plan serveur -> produit App Store
  Map<String, StoreProduct> _products = {};
  bool _loading = true;
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final listing = await ref
          .read(apiClientProvider)
          .get('/certified/app-store/products');
      final byPlan = {
        for (final item
            in ((listing as Map<String, dynamic>)['products'] as List)
                .cast<Map<String, dynamic>>())
          item['plan'] as String: item['product_id'] as String,
      };
      final store = await ref
          .read(storePurchaseServiceProvider)
          .products(byPlan.values.toList());
      if (!mounted) return;
      setState(() {
        _products = {
          for (final entry in byPlan.entries)
            if (store.any((p) => p.id == entry.value))
              entry.key: store.firstWhere((p) => p.id == entry.value),
        };
        _loading = false;
      });
    } catch (_) {
      if (mounted) setState(() => _loading = false);
    }
  }

  void _message(String text) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));
  }

  Future<void> _verify(String signed) async {
    await ref
        .read(apiClientProvider)
        .post(
          '/certified/app-store/verify',
          body: {'signed_transaction': signed},
        );
    await ref.read(authControllerProvider.notifier).reloadProfile();
    widget.onDone();
  }

  Future<void> _buy() async {
    final l = L.of(context);
    final product =
        _products[_yearly ? 'PARTICULIER_YEARLY' : 'PARTICULIER_MONTHLY'];
    if (product == null) {
      _message(l.certStoreUnavailable);
      return;
    }
    setState(() => _busy = true);
    try {
      final result = await ref
          .read(storePurchaseServiceProvider)
          .purchase(product.id);
      switch (result.status) {
        case StorePurchaseStatus.purchased:
          await _verify(result.signedTransaction!);
        case StorePurchaseStatus.pending:
          _message(l.certPurchasePending);
        case StorePurchaseStatus.cancelled:
          break;
      }
    } catch (_) {
      _message(l.certPurchaseFailed);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _restore() async {
    final l = L.of(context);
    setState(() => _busy = true);
    try {
      // Les droits en cours peuvent concerner d'autres options (Kory Plus,
      // mise en avant) : on présente chacun au serveur, qui ne retient que
      // l'abonnement Pokou certifié.
      final signed = await ref.read(storePurchaseServiceProvider).restore();
      var restored = false;
      for (final transaction in signed) {
        try {
          await _verify(transaction);
          restored = true;
          break;
        } catch (_) {
          continue;
        }
      }
      if (!restored) _message(l.certPurchaseFailed);
    } catch (_) {
      _message(l.certPurchaseFailed);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Widget _choice({
    required bool selected,
    required VoidCallback onTap,
    required String title,
    required String? subtitle,
  }) => Padding(
    padding: const EdgeInsets.only(bottom: 8),
    child: ModuleCard(
      onTap: onTap,
      child: Row(
        children: [
          Icon(
            selected ? Icons.radio_button_checked : Icons.radio_button_off,
            color: selected ? AppColors.accentPrimary : AppColors.textMuted,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                if (subtitle != null)
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 12,
                      color: AppColors.textSecondary,
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    ),
  );

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    if (_loading) {
      return const Padding(
        padding: EdgeInsets.all(16),
        child: Center(child: CircularProgressIndicator()),
      );
    }
    final monthly = _products['PARTICULIER_MONTHLY'];
    final yearly = _products['PARTICULIER_YEARLY'];
    final chosen = _yearly ? yearly : monthly;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (widget.showHeader) ...[ModuleSectionTitle(l.certAfterTrial)],
        if (monthly != null)
          _choice(
            selected: !_yearly,
            onTap: () => setState(() => _yearly = false),
            title: l.certMonthlyLabel,
            subtitle: l.certPricePerMonth(monthly.displayPrice),
          ),
        if (yearly != null)
          _choice(
            selected: _yearly,
            onTap: () => setState(() => _yearly = true),
            title: l.certYearlyLabel,
            subtitle:
                '${l.certPricePerYear(yearly.displayPrice)} · ${l.certMonthsOffered(2)}',
          ),
        const SizedBox(height: 6),
        ModuleActionButton(
          label: chosen == null
              ? l.certStoreUnavailable
              : l.certSubscribeIos(chosen.displayPrice),
          busy: _busy,
          onPressed: _busy || chosen == null ? null : _buy,
        ),
        Center(
          child: TextButton(
            onPressed: _busy ? null : _restore,
            child: Text(l.certRestorePurchases),
          ),
        ),
      ],
    );
  }
}
