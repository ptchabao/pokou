import 'package:flutter/widgets.dart';

import '../theme/app_colors.dart';
import 'window_class.dart';

/// Le nom des routes qu'on ne cadre jamais : les pages du routeur qui
/// gèrent elles-mêmes les grands écrans (la coquille, Baba), et l'écran de
/// démarrage, plein cadre.
const _unframedRouteNames = {'/', '/inbox'};

/// Le nom de route d'une discussion poussée par `openDiscussion` : elle
/// rejoint la colonne de droite dès que la fenêtre s'élargit, et n'est donc
/// jamais cadrée.
const adaptiveDiscussionRouteName = 'pokou-discussion';

/// Vrai si la page de [route] doit être cadrée sur un grand écran : une
/// page ordinaire, opaque, qui n'est ni une fenêtre plein écran
/// (`fullscreenDialog`) ni une page du routeur qui s'adapte déjà.
bool shouldFrameRoute(PageRoute<dynamic> route) {
  if (route.fullscreenDialog || !route.opaque) return false;
  final name = route.settings.name;
  if (name == null) return true;
  if (_unframedRouteNames.contains(name)) return false;
  if (name == adaptiveDiscussionRouteName) return false;
  if (name.startsWith('/chat/')) return false;
  return true;
}

/// Le cadre des pages poussées : sur un grand écran, une page à une colonne
/// (réglages, formulaires, fiches) est centrée et limitée à
/// [AdaptiveLayout.contentMaxWidth] au lieu de s'étirer sur toute la
/// largeur. Posé une fois pour toutes par la transition de page (voir
/// `page_transitions.dart`) : aucun écran n'a à s'en soucier.
///
/// Les écrans qui doivent occuper toute la fenêtre (appel, visionneuse de
/// statuts, lecteur) le disent en s'enveloppant dans [FullBleedPage].
class WidePageFrame extends StatefulWidget {
  const WidePageFrame({super.key, required this.child});

  final Widget child;

  @override
  State<WidePageFrame> createState() => _WidePageFrameState();
}

class _WidePageFrameState extends State<WidePageFrame> {
  int _fullBleedRequests = 0;

  void _request(bool fullBleed) {
    // Appelé depuis l'initState / le dispose d'un descendant : pas de
    // reconstruction pendant la construction en cours, on attend la fin de
    // l'image.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      setState(() => _fullBleedRequests += fullBleed ? 1 : -1);
    });
  }

  @override
  Widget build(BuildContext context) {
    // Le cadre ne sert qu'à partir de la classe étendue : sur une fenêtre
    // moyenne, il ne laisserait que des marges de quelques points.
    final framed = _fullBleedRequests == 0 && WindowLayout.of(context).usesRail;
    return _WidePageFrameScope(
      state: this,
      child: ContentWidth(
        // Pas de cadre : une largeur maximale infinie — mais le même arbre,
        // pour ne rien reconstruire quand la fenêtre change.
        maxWidth: framed ? AdaptiveLayout.contentMaxWidth : double.infinity,
        backgroundColor: AppColors.background,
        child: widget.child,
      ),
    );
  }
}

class _WidePageFrameScope extends InheritedWidget {
  const _WidePageFrameScope({required this.state, required super.child});

  final _WidePageFrameState state;

  @override
  bool updateShouldNotify(_WidePageFrameScope oldWidget) =>
      state != oldWidget.state;
}

/// Un écran qui occupe toute la fenêtre, même sur un grand écran : il
/// retire le cadre de [WidePageFrame] au-dessus de lui. Sans cadre
/// au-dessus (téléphone, colonne de droite), il ne fait rien.
class FullBleedPage extends StatefulWidget {
  const FullBleedPage({super.key, required this.child});

  final Widget child;

  @override
  State<FullBleedPage> createState() => _FullBleedPageState();
}

class _FullBleedPageState extends State<FullBleedPage> {
  _WidePageFrameState? _frame;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final frame = context
        .getInheritedWidgetOfExactType<_WidePageFrameScope>()
        ?.state;
    if (frame == _frame) return;
    _frame?._request(false);
    _frame = frame;
    _frame?._request(true);
  }

  @override
  void dispose() {
    _frame?._request(false);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
