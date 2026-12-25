import 'dart:math' as math;

import 'package:flutter/widgets.dart';

/// La hauteur du clavier système, pour le panneau emoji et stickers qui le
/// remplace.
///
/// Retenue pour TOUTE l'application, pas par conversation : avant, chaque
/// conversation repartait d'une hauteur fixe de 280 points tant que le
/// clavier n'y avait pas été ouvert. Toucher directement le bouton emoji
/// donnait alors un panneau plus bas qu'un vrai clavier — la plainte « le
/// clavier des emojis est trop bas ».
///
/// ── On retient le SOMMET, jamais la descente ───────────────────────────
///
/// Sur Android, l'encart du clavier est rapporté image par image pendant
/// son animation, et les écrans appellent [remember] à chaque image. Une
/// mémoire « dernière valeur au-dessus de 120 » retenait donc la dernière
/// image de la DESCENTE — 130, 150 points selon l'image tombée juste
/// avant 120. Le panneau emoji, qui s'ouvre précisément pendant que le
/// clavier descend, recevait cette hauteur : sur un Galaxy S21 Ultra à
/// trois boutons, on n'en voyait plus que la barre d'onglets et le haut
/// des catégories, la grille passait sous la barre de navigation.
///
/// Ici, chaque ouverture du clavier est une « séance » dont on suit le
/// sommet ; la hauteur retenue ne change qu'au moment où le clavier
/// commence à redescendre (ou disparaît), et elle vaut ce sommet. Pendant
/// que le clavier MONTE, elle ne bouge pas non plus : c'est le moment où
/// le panneau lui cède la place, et une hauteur qui suivrait le clavier
/// ferait retomber la barre de saisie.
abstract final class KeyboardHeight {
  static double? _measured;

  /// Le plus haut encart vu depuis que le clavier a commencé à monter.
  static double _peak = 0;

  /// En deçà, ce n'est pas un clavier (barre de navigation, encart
  /// résiduel).
  static const _seuil = 120.0;

  /// À appeler à chaque reconstruction, avec l'encart du bas (celui du
  /// clavier, barre de navigation comprise).
  static void remember(double inset) {
    if (inset <= _seuil) {
      // Clavier fermé (ou presque) : la séance se termine sur son sommet.
      if (_peak > 0) _measured = _peak;
      _peak = 0;
      return;
    }
    if (inset >= _peak) {
      // Il monte, ou il est posé : on note, sans encore retenir.
      _peak = inset;
      return;
    }
    // Il redescend : la hauteur retenue est celle d'où il redescend.
    _measured = _peak;
  }

  /// Raccourci des écrans : l'encart lu dans `MediaQuery`, au-dessus du
  /// `Scaffold` (qui le remet à zéro pour son contenu).
  static void observe(BuildContext context) =>
      remember(MediaQuery.viewInsetsOf(context).bottom);

  /// La hauteur à donner au panneau : celle du dernier vrai clavier, sinon
  /// une estimation réaliste (≈ 38 % de l'écran, plus la barre du bas).
  ///
  /// Toujours bornée : assez haute pour montrer les catégories et quelques
  /// rangées d'emojis au-dessus de la barre de navigation, jamais plus de
  /// 55 % de l'écran — la conversation doit garder sa place.
  static double of(BuildContext context) {
    final bottom = MediaQuery.viewPaddingOf(context).bottom;
    final screen = MediaQuery.sizeOf(context).height;
    final ceiling = screen * 0.55;
    final floor = math.min(_minimumContent + bottom, ceiling);
    final measured = _measured ?? math.max(300.0, screen * 0.38) + bottom;
    return measured.clamp(floor, math.max(floor, ceiling));
  }

  /// Ce que le panneau doit pouvoir montrer au-dessus de la barre du bas :
  /// sa barre d'onglets (56), la rangée des catégories (46) et deux rangées
  /// d'emojis et demie.
  static const _minimumContent = 260.0;

  @visibleForTesting
  static double? get debugMeasured => _measured;

  @visibleForTesting
  static void reset() {
    _measured = null;
    _peak = 0;
  }
}
