import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../features/auth/presentation/auth_controller.dart';
import '../platform/store_policy.dart';
import '../providers.dart';

/// Ce que Pokou ouvre dans le pays de la personne connectée (NAV-01).
///
/// La décision vient du serveur (`/config/country`) : chaque module, Kory et
/// HONAM compris, s'ouvre pays par pays depuis la console. Un pays sans
/// module de service se présente en Lot 1 (messagerie seule).
class CountryConfig {
  const CountryConfig({
    required this.country,
    required Set<String> modules,
    this.currency = 'XOF',
    this.vatRate = 0,
    this.deliveryPrice,
    this.emergencyNumbers = const {},
    this.koryPlusFeeHt,
    this.testOnly = false,
    this.discoverVideoUrl,
  }) : allModules = modules;

  /// Pays ouvert pour les testeurs seulement (la France) : paiements
  /// simulés, officines de démonstration.
  final bool testOnly;

  /// « Découvrir Pokou » (Accueil) : la vidéo de présentation, réglée depuis
  /// la console. `null` : l'entrée ne s'affiche pas.
  final String? discoverVideoUrl;

  static const defaultDiscoverVideoUrl =
      'https://youtu.be/Xv4O_RhYu1k?si=mat71UGwS5tZ0lxS';

  /// Kory Plus : les frais d'ouverture d'une tontine, HT, par membre
  /// (`null` si le serveur ne les a pas donnés).
  final int? koryPlusFeeHt;

  final String? country;

  /// Tous les modules ouverts dans le pays, selon le serveur.
  final Set<String> allModules;

  /// Ceux que CETTE application montre : sur iPhone, sans les fonctions
  /// masquées par la politique App Store (voir StorePolicy).
  Set<String> get modules => StorePolicy.countryModules(allModules);
  final String currency;
  final double vatRate;
  final int? deliveryPrice;
  final Map<String, String> emergencyNumbers;

  bool has(String module) => modules.contains(module);

  factory CountryConfig.fromJson(Map<String, dynamic> json) => CountryConfig(
    country: json['country'] as String?,
    modules: {
      for (final m in (json['modules'] as List? ?? const [])) m as String,
    },
    currency: json['currency'] as String? ?? 'XOF',
    vatRate: (json['vat_rate'] as num?)?.toDouble() ?? 0,
    deliveryPrice: json['delivery_price'] as int?,
    koryPlusFeeHt: json['kory_plus_fee_ht'] as int?,
    testOnly: json['test_only'] as bool? ?? false,
    discoverVideoUrl: switch ((json['discover_video_url'] as String?)?.trim()) {
      final url? when url.startsWith('https://') => url,
      _ => null,
    },
    emergencyNumbers: {
      for (final e in ((json['emergency_numbers'] as Map?) ?? const {}).entries)
        e.key as String: e.value as String,
    },
  );

  /// Ce qu'on suppose quand le serveur ne répond pas : les mêmes valeurs par
  /// défaut que le serveur (backend/app/core/countries.py). La même
  /// application partout : un autre indicatif a aussi Kory, Honam et Assimé,
  /// comme un pays que la console n'a pas encore configuré.
  factory CountryConfig.guessFromPhone(String? phone) {
    if (phone != null && phone.startsWith('+228')) {
      return const CountryConfig(
        country: 'TG',
        modules: {
          'discussions',
          'kory',
          'kory_plus',
          'honam',
          'assime',
          'certified',
        },
        // Aucune TVA au Togo (décision du 28 déc., BM-10).
        vatRate: 0,
        deliveryPrice: 1000,
        discoverVideoUrl: defaultDiscoverVideoUrl,
      );
    }
    if (phone != null && phone.startsWith('+225')) {
      return const CountryConfig(
        country: 'CI',
        modules: {
          'discussions',
          'kory',
          'kory_plus',
          'honam',
          'assime',
          'certified',
        },
        vatRate: 0.18,
        deliveryPrice: 1500,
        discoverVideoUrl: defaultDiscoverVideoUrl,
      );
    }
    // Pays de TEST (backend/app/core/countries.py) : les testeurs en France.
    if (phone != null && phone.startsWith('+33')) {
      return const CountryConfig(
        country: 'FR',
        modules: {
          'discussions',
          'kory',
          'kory_plus',
          'honam',
          'assime',
          'certified',
        },
        vatRate: 0,
        deliveryPrice: 1000,
        testOnly: true,
        discoverVideoUrl: defaultDiscoverVideoUrl,
      );
    }
    return const CountryConfig(
      country: null,
      modules: {'discussions', 'kory', 'kory_plus', 'honam', 'assime'},
      discoverVideoUrl: defaultDiscoverVideoUrl,
    );
  }
}

final countryConfigProvider = FutureProvider<CountryConfig>((ref) async {
  final phone = ref.watch(
    authControllerProvider.select((state) => state.user?.phone),
  );
  try {
    final json = await ref.watch(apiClientProvider).get('/config/country');
    return CountryConfig.fromJson(json as Map<String, dynamic>);
  } catch (_) {
    return CountryConfig.guessFromPhone(phone);
  }
});

/// La configuration à afficher MAINTENANT, sans attendre : la dernière
/// connue, ou la déduction par l'indicatif pendant le premier chargement.
final currentCountryConfigProvider = Provider<CountryConfig>((ref) {
  final phone = ref.watch(
    authControllerProvider.select((state) => state.user?.phone),
  );
  return ref.watch(countryConfigProvider).valueOrNull ??
      CountryConfig.guessFromPhone(phone);
});
