import 'package:flutter/widgets.dart';

Brightness? _lastBrightness;

/// Au changement clair/sombre EN COURS d'utilisation (réglage Apparence, ou
/// bascule automatique du téléphone au coucher du soleil), force tout
/// l'arbre à se reconstruire.
///
/// `AppColors` est lu sans `BuildContext` : un widget `const`, ou un onglet
/// gardé en vie, ne dépend de rien qui change et ne se reconstruisait donc
/// pas. Il gardait ses surfaces claires sous un texte devenu clair — cartes
/// blanches au texte invisible dans « Plus », en-tête blanc dans Honam —
/// jusqu'au redémarrage de l'application.
void repaintTreeOnBrightnessChange(Brightness brightness) {
  final previous = _lastBrightness;
  _lastBrightness = brightness;
  if (previous == null || previous == brightness) return;
  WidgetsBinding.instance.addPostFrameCallback((_) {
    void visit(Element element) {
      element.markNeedsBuild();
      element.visitChildren(visit);
    }

    WidgetsBinding.instance.rootElement?.visitChildren(visit);
  });
}
