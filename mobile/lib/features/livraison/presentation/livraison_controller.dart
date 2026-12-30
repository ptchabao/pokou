import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../core/country/country_config.dart';
import '../../../core/providers.dart';
import '../../../l10n/app_localizations.dart';
import '../data/livraison_models.dart';
import '../data/livraison_repository.dart';

/// Le module de pays et de l'équipe (le serveur retire `honam_livraison`
/// de `/config/country` quand l'équipe l'a fermé).
const livraisonModule = 'honam_livraison';

final livraisonRepositoryProvider = Provider<LivraisonRepository>((ref) {
  return LivraisonRepository(apiClient: ref.watch(apiClientProvider));
});

/// Le service est-il ouvert pour cette personne ? Fermé (par l'équipe ou
/// dans son pays) : ni tuile, ni écran, ni « bientôt » (règle des stores).
final livraisonOpenProvider = Provider<bool>((ref) {
  return ref.watch(currentCountryConfigProvider).has(livraisonModule);
});

/// La configuration du service, ou `null` s'il est fermé (404) ou injoignable.
final livraisonConfigProvider = FutureProvider.autoDispose<LivraisonConfig?>((
  ref,
) async {
  if (!ref.watch(livraisonOpenProvider)) return null;
  try {
    return await ref.watch(livraisonRepositoryProvider).config();
  } catch (_) {
    return null;
  }
});

final livraisonShipmentsProvider = FutureProvider.autoDispose<List<Shipment>>((
  ref,
) async {
  if (!ref.watch(livraisonOpenProvider)) return const [];
  try {
    return await ref.watch(livraisonRepositoryProvider).shipments();
  } catch (_) {
    return const [];
  }
});

final livraisonShipmentProvider = FutureProvider.autoDispose
    .family<Shipment, int>((ref, id) {
      return ref.watch(livraisonRepositoryProvider).shipment(id);
    });

/// Un montant dans la devise du payeur : « 1 200 FCFA » ou « 1,83 € ».
String livraisonMoney(num amount, String currency) {
  if (currency == 'EUR') {
    return NumberFormat.currency(locale: 'fr', symbol: '€').format(amount);
  }
  return '${NumberFormat.decimalPattern('fr').format(amount.round())} FCFA';
}

/// « petit », « moyen », « grand ».
String livraisonSizeLabel(L l, String size) => switch (size) {
  'LARGE' => l.livraisonSizeLarge,
  'MEDIUM' => l.livraisonSizeMedium,
  _ => l.livraisonSizeSmall,
};

/// L'étape d'un envoi, en une phrase courte.
String livraisonStatusLabel(L l, Shipment s) => switch (s.status) {
  'AWAITING_RECIPIENT' => l.livraisonStAwaitingRecipient,
  'AWAITING_PAYMENT' => l.livraisonStAwaitingPayment,
  'SEARCHING' => l.livraisonStSearching,
  'ASSIGNED' => l.livraisonStAssigned,
  'PICKED_UP' => l.livraisonStPickedUp,
  'DELIVERED' => l.livraisonStDelivered,
  'REFUSED_PICKUP' => l.livraisonStRefusedPickup,
  'REFUSED_DELIVERY' => l.livraisonStRefusedDelivery,
  'RETURNING' => l.livraisonStReturning,
  'RETURNED' => l.livraisonStReturned,
  _ => l.livraisonStCancelled,
};

/// Les interdits (LIV-4, CGU art. 8) : titre et précision.
(String, String) livraisonForbiddenLabel(L l, String key) => switch (key) {
  'MEDICINES' => (l.livraisonNoMedicines, l.livraisonNoMedicinesSub),
  'CASH_JEWELS_PAPERS' => (l.livraisonNoValuables, l.livraisonNoValuablesSub),
  'WEAPONS_DRUGS_DANGEROUS' => (l.livraisonNoWeapons, l.livraisonNoWeaponsSub),
  'GAS_FLAMMABLE' => (l.livraisonNoGas, l.livraisonNoGasSub),
  'LIVE_ANIMALS' => (l.livraisonNoAnimals, ''),
  'FRESH_FOOD' => (l.livraisonNoFood, l.livraisonNoFoodSub),
  _ => (l.livraisonNoIllegal, l.livraisonNoIllegalSub),
};
