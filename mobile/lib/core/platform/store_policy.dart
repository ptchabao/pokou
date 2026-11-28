import 'dart:io' show Platform;

import 'package:flutter/foundation.dart';

/// Ce que la version App Store ne montre pas — et pourquoi.
///
/// ── Les achats numériques (règle 3.1.1 d'Apple) ────────────────────────
///
/// Sur iPhone, une fonction numérique payante (un badge, un abonnement, un
/// module, la mise en avant d'une annonce) doit passer par l'achat intégré
/// d'Apple. Pokou les fait payer en mobile money : tant que l'achat intégré
/// n'est pas branché, ces fonctions sont MASQUÉES sur iPhone. Les paiements
/// de biens et de services physiques (une commande en pharmacie, un objet
/// vendu sur Assimé) ne sont pas concernés.
///
/// ── HONAM (règles 1.4.3 et 5.1.1 ix) ───────────────────────────────────
///
/// Un service de santé doit être publié par l'organisation qui le fournit,
/// avec les justificatifs des pharmacies partenaires. Le compte développeur
/// est individuel et ces documents n'existent pas encore : HONAM est
/// masqué sur iPhone jusque-là.
///
/// Android n'est pas concerné. Pour rouvrir une fonction sur iPhone, la
/// retirer des listes ci-dessous.
abstract final class StorePolicy {
  /// Pour les tests : force la plateforme.
  @visibleForTesting
  static bool? debugIsIOS;

  static bool get _ios => debugIsIOS ?? (!kIsWeb && Platform.isIOS);

  /// Modules de pays masqués sur iPhone.
  static const iosHiddenCountryModules = {'honam', 'kory_plus', 'certified'};

  /// Modules du catalogue (Plus › Modules) qui se paient : masqués sur
  /// iPhone.
  static const iosHiddenAddOns = {
    'vip_room',
    'spark',
    'truth_market',
    'social_tax',
    'hype_train',
    'streak_lock',
  };

  /// Les fonctions numériques payantes sont-elles masquées ici ?
  static bool get hidesPaidFeatures => _ios;

  /// HONAM est-il masqué ici ?
  static bool get hidesHonam => _ios;

  static Set<String> countryModules(Set<String> modules) =>
      _ios ? modules.difference(iosHiddenCountryModules) : modules;

  static bool showsAddOn(String slug) =>
      !_ios || !iosHiddenAddOns.contains(slug);
}
