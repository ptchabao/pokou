import 'package:flutter/material.dart';

import '../data/status_content.dart';

/// Le style d'un texte posé sur un média, pour un cadre de largeur [width].
///
/// Partagé par l'éditeur, la visionneuse et l'incrustation dans la photo :
/// le texte doit avoir la même taille relative partout, sinon ce que
/// l'auteur a placé ne serait pas ce que voient ses contacts.
TextStyle statusOverlayTextStyle(StatusOverlay overlay, double width) =>
    TextStyle(
      color: Color(overlay.color),
      fontSize: (overlay.size * width).clamp(10, 400),
      fontWeight: FontWeight.w800,
      height: 1.15,
      shadows: const [
        Shadow(color: Color(0x99000000), blurRadius: 6, offset: Offset(0, 1)),
      ],
    );

/// Place un texte de taille [textSize] dans un cadre [frame] : la position
/// relative (0–1) suit la sémantique d'[Align] — 0 colle au bord gauche/haut,
/// 1 au bord droit/bas. Même calcul pour l'affichage et l'incrustation.
Offset statusOverlayOffset(StatusOverlay overlay, Size frame, Size textSize) =>
    Offset(
      (frame.width - textSize.width) * overlay.x,
      (frame.height - textSize.height) * overlay.y,
    );

/// Un média avec son filtre de couleur et son texte superposé, à la
/// proportion du média : le texte est placé sur le CADRE du média, pas sur
/// l'écran (sinon il glisserait d'un téléphone à l'autre).
class StatusEffectsFrame extends StatelessWidget {
  const StatusEffectsFrame({
    super.key,
    required this.child,
    this.effects,
    this.aspectRatio,
    this.overlayBuilder,
  });

  final Widget child;
  final StatusEffects? effects;
  final double? aspectRatio;

  /// Remplace l'affichage du texte (l'éditeur le rend déplaçable).
  final Widget Function(BoxConstraints frame)? overlayBuilder;

  @override
  Widget build(BuildContext context) {
    final matrix = effects?.filter.matrix;
    final filtered = matrix == null
        ? child
        : ColorFiltered(colorFilter: ColorFilter.matrix(matrix), child: child);
    final ratio = aspectRatio ?? effects?.aspectRatio;
    final overlay = effects?.overlay;
    if (ratio == null || (overlay == null && overlayBuilder == null)) {
      return Center(child: filtered);
    }
    return Center(
      child: AspectRatio(
        aspectRatio: ratio,
        child: LayoutBuilder(
          builder: (context, frame) => Stack(
            fit: StackFit.expand,
            children: [
              filtered,
              if (overlayBuilder != null)
                overlayBuilder!(frame)
              else if (overlay != null)
                IgnorePointer(
                  child: Align(
                    alignment: Alignment(overlay.x * 2 - 1, overlay.y * 2 - 1),
                    child: Padding(
                      padding: const EdgeInsets.all(4),
                      child: Text(
                        overlay.text,
                        textAlign: TextAlign.center,
                        style: statusOverlayTextStyle(overlay, frame.maxWidth),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
