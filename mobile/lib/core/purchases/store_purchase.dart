import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../platform/store_policy.dart';

/// Un produit de l'App Store, avec son prix déjà formaté par Apple dans la
/// devise de la boutique de la personne.
class StoreProduct {
  const StoreProduct({required this.id, required this.displayPrice});

  final String id;
  final String displayPrice;
}

enum StorePurchaseStatus { purchased, pending, cancelled }

class StorePurchaseResult {
  const StorePurchaseResult(this.status, [this.signedTransaction]);

  final StorePurchaseStatus status;

  /// La transaction signée par Apple (JWS), à faire vérifier par le
  /// serveur avant toute activation.
  final String? signedTransaction;
}

/// Le point d'accroche COMMUN des achats intégrés iPhone (règle 3.1.1 d'Apple).
///
/// Il ne connaît aucun produit : Pokou certifié l'utilise aujourd'hui, Kory
/// Plus et la mise en avant Assimé s'y brancheront avec leurs propres
/// identifiants de produit. Le pont natif est dans
/// `ios/Runner/AppDelegate.swift` (StoreKit 2) ; sur Android, rien n'est
/// vendu dans l'application et ce service n'est jamais appelé.
class StorePurchaseService {
  StorePurchaseService({MethodChannel? channel})
    : _channel = channel ?? const MethodChannel('pokou/storekit');

  final MethodChannel _channel;

  bool get available => StorePolicy.buysInApp;

  Future<List<StoreProduct>> products(List<String> ids) async {
    final raw = await _channel.invokeListMethod<Map>('products', {'ids': ids});
    return [
      for (final item in raw ?? const <Map>[])
        StoreProduct(
          id: item['id'] as String,
          displayPrice: item['displayPrice'] as String,
        ),
    ];
  }

  Future<StorePurchaseResult> purchase(String productId) async {
    final raw = await _channel.invokeMapMethod<String, dynamic>('purchase', {
      'id': productId,
    });
    return switch (raw?['status']) {
      'purchased' => StorePurchaseResult(
        StorePurchaseStatus.purchased,
        raw!['signed'] as String?,
      ),
      'pending' => const StorePurchaseResult(StorePurchaseStatus.pending),
      _ => const StorePurchaseResult(StorePurchaseStatus.cancelled),
    };
  }

  /// Les transactions signées des abonnements en cours (« Restaurer mes
  /// achats »).
  Future<List<String>> restore() async {
    final raw = await _channel.invokeListMethod<String>('restore');
    return raw ?? const [];
  }
}

final storePurchaseServiceProvider = Provider<StorePurchaseService>(
  (ref) => StorePurchaseService(),
);
