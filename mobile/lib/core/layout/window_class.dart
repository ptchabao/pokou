import 'dart:math' as math;
import 'dart:ui' show DisplayFeature, DisplayFeatureState, DisplayFeatureType;

import 'package:flutter/widgets.dart';

/// Les classes de taille de fenêtre de Material 3, sur la LARGEUR :
/// compacte sous 600 dp (un téléphone en portrait, un Fold plié), moyenne
/// de 600 à 839 dp (un Fold déplié tenu comme un livre, une petite
/// tablette), étendue à partir de 840 dp (un Fold déplié en paysage, un
/// iPad).
///
/// La classe compacte est l'application telle qu'elle a toujours été :
/// rien de ce qui dépend d'une classe plus grande ne doit s'y voir.
enum WindowClass {
  compact,
  medium,
  expanded;

  static const mediumMinWidth = 600.0;
  static const expandedMinWidth = 840.0;

  static WindowClass ofWidth(double width) => width >= expandedMinWidth
      ? WindowClass.expanded
      : width >= mediumMinWidth
      ? WindowClass.medium
      : WindowClass.compact;
}

/// Les dimensions communes des mises en page larges.
abstract final class AdaptiveLayout {
  /// La largeur visée pour la liste des discussions, à gauche.
  static const listPaneWidth = 360.0;

  /// En dessous, la liste n'est plus lisible.
  static const listPaneMin = 280.0;

  /// La discussion, à droite, ne descend jamais sous cette largeur.
  static const detailPaneMin = 320.0;

  /// Le rail de navigation de la classe étendue.
  static const railWidth = 80.0;

  /// La largeur maximale d'un contenu à une colonne (Accueil, Réglages,
  /// formulaires) sur un grand écran : au-delà, les lignes deviennent trop
  /// longues pour être lues.
  static const contentMaxWidth = 720.0;

  /// Un petit écran extérieur (Flex Window du Galaxy Z Flip, environ
  /// 260 × 320 dp) : on y resserre ce qui, d'ordinaire, prend ses aises.
  static const coverScreenMaxWidth = 320.0;
  static const coverScreenMaxHeight = 420.0;
}

/// Ce que la fenêtre est, lu sur `MediaQuery` : sa taille, sa classe, et les
/// plis ou charnières que signale le système (`displayFeatures`).
///
/// L'utilitaire UNIQUE des mises en page adaptatives : tout écran qui se
/// demande « suis-je sur un grand écran, y a-t-il une charnière, le
/// téléphone est-il posé à moitié plié ? » passe par ici.
@immutable
class WindowLayout {
  const WindowLayout({
    required this.size,
    this.displayFeatures = const [],
    this.padding = EdgeInsets.zero,
  });

  /// Lit la fenêtre sur le `MediaQuery` le plus proche. Dépend de sa
  /// taille, de ses plis et de ses marges système, et de rien d'autre : le
  /// clavier qui s'ouvre ne reconstruit pas l'appelant.
  factory WindowLayout.of(BuildContext context) => WindowLayout(
    size: MediaQuery.sizeOf(context),
    displayFeatures: MediaQuery.displayFeaturesOf(context),
    padding: MediaQuery.paddingOf(context),
  );

  final Size size;
  final List<DisplayFeature> displayFeatures;
  final EdgeInsets padding;

  WindowClass get windowClass => WindowClass.ofWidth(size.width);

  bool get isCompact => windowClass == WindowClass.compact;

  /// Moyenne ou étendue : la liste et le détail côte à côte.
  bool get isTwoPane => !isCompact;

  /// Étendue : le rail remplace la barre du bas.
  bool get usesRail => windowClass == WindowClass.expanded;

  /// Un petit écran extérieur (Flex Window), ou toute fenêtre aussi
  /// étroite et basse.
  bool get isCoverScreen =>
      size.width <= AdaptiveLayout.coverScreenMaxWidth &&
      size.height <= AdaptiveLayout.coverScreenMaxHeight;

  /// Les plis et charnières, sans les encoches de caméra.
  Iterable<DisplayFeature> get _folds => displayFeatures.where(
    (feature) => feature.type != DisplayFeatureType.cutout,
  );

  /// Le pli ou la charnière VERTICAL qui partage la fenêtre en une moitié
  /// gauche et une moitié droite (Fold déplié tenu comme un livre), ou
  /// `null`. Un pli à plat compte aussi : sa ligne se voit, et la
  /// séparation des colonnes s'y aligne.
  DisplayFeature? get verticalFold {
    for (final feature in _folds) {
      final bounds = feature.bounds;
      if (bounds.top <= 0 &&
          bounds.bottom >= size.height &&
          bounds.left > 0 &&
          bounds.right < size.width) {
        return feature;
      }
    }
    return null;
  }

  /// Le pli ou la charnière HORIZONTAL qui partage la fenêtre en une moitié
  /// haute et une moitié basse, ou `null`.
  DisplayFeature? get horizontalFold {
    for (final feature in _folds) {
      final bounds = feature.bounds;
      if (bounds.left <= 0 &&
          bounds.right >= size.width &&
          bounds.top > 0 &&
          bounds.bottom < size.height) {
        return feature;
      }
    }
    return null;
  }

  /// Le mode « table » (Flex mode) : le téléphone posé, à moitié plié, la
  /// charnière à l'horizontale. Le haut sert à regarder, le bas à toucher.
  /// Rend les limites du pli, ou `null` hors de cette posture.
  Rect? get tabletopFold {
    final fold = horizontalFold;
    if (fold == null) return null;
    if (fold.state != DisplayFeatureState.postureHalfOpened) return null;
    return fold.bounds;
  }

  bool get isTabletop => tabletopFold != null;

  /// La géométrie de la liste et du détail, côte à côte, après un rail de
  /// [leading] dp (du côté où commence le texte).
  ///
  /// Avec un pli vertical, la séparation s'y aligne et le détail commence
  /// après lui : aucun texte ni bouton ne tombe sur la charnière. Sinon, la
  /// liste prend environ 360 dp, en laissant au détail au moins
  /// [AdaptiveLayout.detailPaneMin].
  TwoPaneGeometry twoPane({
    double leading = 0,
    TextDirection direction = TextDirection.ltr,
  }) {
    final fold = verticalFold;
    if (fold != null) {
      final bounds = fold.bounds;
      // Mesuré depuis le bord où commence le texte : à droite en arabe.
      final startEdge = direction == TextDirection.ltr
          ? bounds.left
          : size.width - bounds.right;
      final list = startEdge - leading;
      final detail = size.width - startEdge - bounds.width;
      if (list >= AdaptiveLayout.listPaneMin * 0.75 &&
          detail >= AdaptiveLayout.listPaneMin * 0.75) {
        return TwoPaneGeometry(
          listWidth: list,
          gap: bounds.width,
          alignedOnFold: true,
        );
      }
    }
    final available = size.width - leading;
    final list = math.min(
      AdaptiveLayout.listPaneWidth,
      math.max(
        AdaptiveLayout.listPaneMin,
        math.min(available * 0.45, available - AdaptiveLayout.detailPaneMin),
      ),
    );
    return TwoPaneGeometry(listWidth: list, gap: 0, alignedOnFold: false);
  }
}

/// La largeur de la liste, et l'espace entre elle et le détail (la largeur
/// de la charnière, ou 0).
@immutable
class TwoPaneGeometry {
  const TwoPaneGeometry({
    required this.listWidth,
    required this.gap,
    required this.alignedOnFold,
  });

  final double listWidth;
  final double gap;

  /// Vrai quand la séparation suit un pli signalé par le système.
  final bool alignedOnFold;
}

/// Une colonne de la fenêtre traitée comme une fenêtre à part : son
/// `MediaQuery` dit SA largeur (les bulles d'une discussion se calent sur
/// `MediaQuery.sizeOf`), ne garde que les marges système du bord qu'elle
/// touche, et ne voit plus les plis — ils sont entre les colonnes.
class SubWindow extends StatelessWidget {
  const SubWindow({
    super.key,
    required this.child,
    this.touchesLeft = true,
    this.touchesRight = true,
  });

  final Widget child;
  final bool touchesLeft;
  final bool touchesRight;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final data = MediaQuery.of(context);
        final sub = data
            .removePadding(removeLeft: !touchesLeft, removeRight: !touchesRight)
            .removeViewPadding(
              removeLeft: !touchesLeft,
              removeRight: !touchesRight,
            )
            .copyWith(
              size: Size(constraints.maxWidth, data.size.height),
              displayFeatures: const [],
            );
        return MediaQuery(data: sub, child: child);
      },
    );
  }
}

/// Un contenu à une colonne, centré et limité à [maxWidth] sur un grand
/// écran ; sans effet là où la fenêtre est plus étroite.
///
/// La structure de l'arbre ne change pas avec la largeur : plier ou déplier
/// garde l'état de ce qui est dedans (défilement, saisie). Quand la largeur
/// n'est pas limitée, le `MediaQuery` transmis est celui d'au-dessus, tel
/// quel — un téléphone ne voit aucune différence.
class ContentWidth extends StatelessWidget {
  const ContentWidth({
    super.key,
    required this.child,
    this.maxWidth = AdaptiveLayout.contentMaxWidth,
    this.backgroundColor,
  });

  final Widget child;
  final double maxWidth;

  /// La couleur des marges de part et d'autre, ou rien (transparent).
  final Color? backgroundColor;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final data = MediaQuery.of(context);
        final available = constraints.maxWidth;
        final limited = available.isFinite && available > maxWidth;
        final side = limited ? (available - maxWidth) / 2 : 0.0;
        final MediaQueryData inner;
        if (limited) {
          final frame = Rect.fromLTWH(0, 0, maxWidth, data.size.height);
          inner = data
              .removePadding(removeLeft: true, removeRight: true)
              .removeViewPadding(removeLeft: true, removeRight: true)
              .copyWith(
                size: Size(maxWidth, data.size.height),
                // Les plis, ramenés dans le repère du cadre.
                displayFeatures: [
                  for (final feature in data.displayFeatures)
                    if (feature.bounds.shift(Offset(-side, 0)).overlaps(frame))
                      DisplayFeature(
                        bounds: feature.bounds
                            .shift(Offset(-side, 0))
                            .intersect(frame),
                        type: feature.type,
                        state: feature.state,
                      ),
                ],
              );
        } else {
          inner = data;
        }
        Widget framed = Padding(
          padding: EdgeInsets.symmetric(horizontal: side),
          child: MediaQuery(data: inner, child: child),
        );
        if (backgroundColor != null) {
          // Toujours présent (l'arbre ne change pas), mais transparent tant
          // qu'il n'y a pas de marges à peindre.
          framed = ColoredBox(
            color: limited ? backgroundColor! : const Color(0x00000000),
            child: framed,
          );
        }
        return framed;
      },
    );
  }
}

/// Le mode « table » : [top] au-dessus de la charnière, [bottom] en
/// dessous, quand le téléphone est posé à moitié plié ; [child] sinon.
///
/// À poser à la racine d'un écran plein écran (le corps d'un `Scaffold`
/// sans barre), là où le repère local est celui de la fenêtre. Chaque
/// moitié garde la marge système de son bord : la barre d'état en haut, la
/// barre de navigation en bas.
class TabletopLayout extends StatelessWidget {
  const TabletopLayout({
    super.key,
    required this.top,
    required this.bottom,
    required this.child,
  });

  final Widget top;
  final Widget bottom;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final fold = WindowLayout.of(context).tabletopFold;
    if (fold == null) return child;
    return SizedBox.expand(
      key: const Key('tabletop-layout'),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            key: const Key('tabletop-top'),
            height: fold.top,
            child: MediaQuery.removePadding(
              context: context,
              removeBottom: true,
              child: _withoutFolds(context, top, fold.top),
            ),
          ),
          SizedBox(height: fold.height),
          Expanded(
            key: const Key('tabletop-bottom'),
            child: MediaQuery.removePadding(
              context: context,
              removeTop: true,
              child: _withoutFolds(
                context,
                bottom,
                MediaQuery.sizeOf(context).height - fold.bottom,
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Chaque moitié se voit comme une fenêtre sans pli, à sa hauteur.
  Widget _withoutFolds(BuildContext context, Widget half, double height) {
    return Builder(
      builder: (context) {
        final data = MediaQuery.of(context);
        return MediaQuery(
          data: data.copyWith(
            size: Size(data.size.width, height),
            displayFeatures: const [],
          ),
          child: half,
        );
      },
    );
  }
}
