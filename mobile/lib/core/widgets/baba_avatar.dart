// BABA, l'IA de Pokou — d'après le pack d'intégration v1.0.0
// (BABA_Pack_Integration_v1.0, guide « Guide_integration_BABA.pdf »).
//
// Yeux fermés au repos ; au toucher, BABA ouvre les yeux (350 ms) et passe à
// « actif ». Sans interaction pendant [BabaAvatar.idleTimeout], il les
// referme (400 ms). État « réflexion » : visuel pensif + bulle « … » animée.
//
// Ce qui change par rapport au composant du pack, et pourquoi :
// - `thinking` et `autoWake` déclaratifs : la plupart des écrans de Pokou
//   ont déjà l'état (« envoi en cours ») sous la main ; un booléen évite de
//   tenir un contrôleur pour le recopier ;
// - `interactive: false` pour les médaillons posés dans une tuile déjà
//   touchable (ListTile, carte) : BABA n'y vole pas le toucher de la tuile,
//   il ouvre seulement les yeux au passage du doigt ;
// - zone tactile portée à 44 dp minimum (règle du guide) quand BABA est un
//   bouton à lui seul ;
// - libellés d'accessibilité traduits (l10n) au lieu du français en dur.

import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../l10n/app_localizations.dart';

enum BabaState { inactif, reveil, actif, reflexion, repos }

/// Valeurs issues de baba_spec.json — ne pas modifier sans mettre à jour les
/// autres plateformes (une seule source de vérité, dit le guide).
abstract final class BabaSpec {
  static const openDuration = Duration(milliseconds: 350);
  static const closeDuration = Duration(milliseconds: 400);
  static const thinkIn = Duration(milliseconds: 200);
  static const thinkOut = Duration(milliseconds: 150);
  static const bubblePop = Duration(milliseconds: 220);
  static const dotsPeriodMs = 1200;
  static const dotsStaggerMs = 200;
  static const dotMinOpacity = 0.35;
  static const tapScale = 0.94;
  static const tapDuration = Duration(milliseconds: 120);
  static const defaultIdleTimeout = Duration(seconds: 8);

  /// Plus petit médaillon lisible, et plus petite zone tactile (guide § 7).
  static const minSize = 32.0;
  static const minTapTarget = 44.0;

  // Fondus pilotés par la progression des yeux (0 = fermés, 1 = ouverts).
  static const reveilInterval = Interval(0.0, 0.40, curve: Curves.easeInOut);
  static const actifInterval = Interval(0.57, 1.0, curve: Curves.easeInOut);

  // Bulle « … » (fractions de la taille du médaillon).
  static const bubbleWidth = 0.40;
  static const bubbleLeft = 0.80;
  static const bubbleTop = -0.14;
  static const bubbleAspect = 1.2;

  /// Pointe de la bulle : point d'ancrage de son apparition.
  static const bubbleTip = Alignment(-0.844, 0.8625);
  static const dotCx = 0.5365;
  static const dotCy = 0.4125;
  static const dotSpacing = 0.1927;
  static const dotDiameter = 0.15625;
  static const dotColor = Color(0xFFE6800D);

  static const assetDir = 'assets/baba';
}

/// Pilote BABA depuis l'extérieur (écran de discussion, service IA…).
class BabaController extends ChangeNotifier {
  _BabaAvatarState? _host;
  BabaState _state = BabaState.inactif;

  BabaState get state => _state;

  /// Ouvre les yeux puis passe à « actif ».
  void wake() => _host?._wake();

  /// Referme les yeux puis revient à « inactif ».
  void sleep() => _host?._sleep();

  /// Une demande est en cours de traitement (ouvre les yeux si besoin).
  void startThinking() => _host?._startThinking();

  /// Fin du traitement : retour à « actif ».
  void stopThinking() => _host?._stopThinking();

  void _update(BabaState s) {
    if (_state == s) return;
    _state = s;
    notifyListeners();
  }
}

/// Le médaillon de BABA, partout où l'assistant apparaît.
///
/// Le cadre doré fait partie des images : ne pas l'entourer d'un ClipOval,
/// qui couperait aussi la bulle « … » débordant en haut à droite (prévoir
/// environ 20 % de marge à droite et 14 % au-dessus).
class BabaAvatar extends StatefulWidget {
  const BabaAvatar({
    super.key,
    this.size = 64,
    this.controller,
    this.thinking = false,
    this.autoWake = false,
    this.interactive = true,
    this.onTap,
    this.onAwake,
    this.onOpen,
    this.onStateChanged,
    this.idleTimeout = BabaSpec.defaultIdleTimeout,
    this.semanticLabel,
  }) : assert(size >= BabaSpec.minSize, 'BABA : 32 dp minimum');

  /// Diamètre du médaillon (la bulle de réflexion déborde en haut à droite).
  final double size;
  final BabaController? controller;

  /// Une demande est en cours : BABA s'éveille si besoin et réfléchit.
  final bool thinking;

  /// Ouvre les yeux dès l'apparition (écran de discussion, guide § 7).
  final bool autoWake;

  /// Faux quand le médaillon est posé dans une tuile déjà touchable : il ne
  /// prend alors pas le toucher (la tuile garde le sien) et n'est pas annoncé
  /// comme bouton, mais il ouvre quand même les yeux sous le doigt.
  final bool interactive;

  /// Appelé à chaque toucher (navigation immédiate).
  final VoidCallback? onTap;

  /// Appelé quand les yeux sont complètement ouverts : le bon moment pour
  /// ouvrir la discussion.
  final VoidCallback? onAwake;

  /// Appelé après un toucher, dès que les yeux sont ouverts — tout de suite
  /// s'ils l'étaient déjà. [onAwake] seul ne suffit pas pour un bouton : un
  /// second toucher sur BABA encore éveillé ne le réveille pas, et
  /// n'ouvrirait donc rien.
  final VoidCallback? onOpen;
  final ValueChanged<BabaState>? onStateChanged;

  /// Délai avant que BABA referme les yeux. [Duration.zero] = jamais.
  final Duration idleTimeout;

  /// Par défaut « BABA, l'IA de Pokou » dans la langue de l'appli.
  final String? semanticLabel;

  @override
  State<BabaAvatar> createState() => _BabaAvatarState();
}

class _BabaAvatarState extends State<BabaAvatar> with TickerProviderStateMixin {
  late final AnimationController _eyes = AnimationController(
    vsync: this,
    duration: BabaSpec.openDuration,
    reverseDuration: BabaSpec.closeDuration,
  );
  late final AnimationController _think = AnimationController(
    vsync: this,
    duration: BabaSpec.thinkIn,
    reverseDuration: BabaSpec.thinkOut,
  );
  late final AnimationController _pop = AnimationController(
    vsync: this,
    duration: BabaSpec.bubblePop,
    reverseDuration: BabaSpec.thinkOut,
  );
  late final AnimationController _dots = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: BabaSpec.dotsPeriodMs),
  );

  late final Animation<double> _reveilOpacity = CurvedAnimation(
    parent: _eyes,
    curve: BabaSpec.reveilInterval,
  );
  late final Animation<double> _actifOpacity = CurvedAnimation(
    parent: _eyes,
    curve: BabaSpec.actifInterval,
  );
  late final Animation<double> _bubbleScale = CurvedAnimation(
    parent: _pop,
    curve: Curves.easeOutBack,
    reverseCurve: Curves.easeIn,
  );

  BabaController? _ownController;
  BabaController get _controller =>
      widget.controller ?? (_ownController ??= BabaController());

  BabaState _state = BabaState.inactif;
  bool _pressed = false;
  bool _wantThink = false;
  bool _precached = false;
  bool _openPending = false;
  Timer? _idle;

  bool get _reduceMotion => MediaQuery.maybeDisableAnimationsOf(context) ?? false;

  @override
  void initState() {
    super.initState();
    _controller._host = this;
    if (widget.thinking || widget.autoWake) {
      // Après la première image : MediaQuery (mouvement réduit) n'est pas
      // lisible dans initState.
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        if (widget.thinking) {
          _startThinking();
        } else if (widget.autoWake) {
          _wake();
        }
      });
    }
  }

  @override
  void didUpdateWidget(covariant BabaAvatar old) {
    super.didUpdateWidget(old);
    if (old.controller != widget.controller) {
      final previous = old.controller ?? _ownController;
      if (previous?._host == this) previous?._host = null;
      _controller._host = this;
      _controller._update(_state);
    }
    if (old.thinking != widget.thinking) {
      widget.thinking ? _startThinking() : _stopThinking();
    }
    if (old.idleTimeout != widget.idleTimeout) _restartIdle();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Préchargement des calques : pas de clignotement au premier toucher.
    if (_precached) return;
    _precached = true;
    for (final n in const [
      'inactif',
      'reveil',
      'actif',
      'reflexion',
      'bulle_vide',
    ]) {
      precacheImage(AssetImage('${BabaSpec.assetDir}/baba_$n.webp'), context);
    }
  }

  @override
  void dispose() {
    _idle?.cancel();
    if (_controller._host == this) _controller._host = null;
    _ownController?.dispose();
    _eyes.dispose();
    _think.dispose();
    _pop.dispose();
    _dots.dispose();
    super.dispose();
  }

  // ------------------------------------------------------------ machine à états
  void _setState(BabaState s) {
    if (_state == s || !mounted) return;
    setState(() => _state = s);
    _controller._update(s);
    widget.onStateChanged?.call(s);
  }

  Future<bool> _animateEyes(bool open) async {
    if (_reduceMotion) {
      _eyes.value = open ? 1 : 0;
      return true;
    }
    try {
      await (open ? _eyes.forward() : _eyes.reverse()).orCancel;
      return true;
    } on TickerCanceled {
      return false; // interrompu par une autre transition
    }
  }

  void _wake() {
    if (_state == BabaState.actif || _state == BabaState.reflexion) {
      _restartIdle();
      return;
    }
    if (_state == BabaState.reveil) return;
    _setState(BabaState.reveil);
    _animateEyes(true).then((ok) {
      if (!ok || !mounted) return;
      _setState(BabaState.actif);
      widget.onAwake?.call();
      if (_openPending) {
        _openPending = false;
        widget.onOpen?.call();
      }
      if (_wantThink) {
        _enterThink();
      } else {
        _restartIdle();
      }
    });
  }

  void _sleep() {
    if (_state == BabaState.inactif || _state == BabaState.repos) return;
    _wantThink = false;
    _idle?.cancel();
    _hideThinkVisuals();
    _setState(BabaState.repos);
    _animateEyes(false).then((ok) {
      if (ok && mounted) _setState(BabaState.inactif);
    });
  }

  void _startThinking() {
    _wantThink = true;
    _idle?.cancel();
    if (_state == BabaState.actif) {
      _enterThink();
    } else if (_state != BabaState.reflexion) {
      _wake(); // réflexion déclenchée à la fin de l'ouverture
    }
  }

  void _stopThinking() {
    _wantThink = false;
    if (_state != BabaState.reflexion) return;
    _hideThinkVisuals();
    _setState(BabaState.actif);
    _restartIdle();
  }

  void _enterThink() {
    _setState(BabaState.reflexion);
    if (_reduceMotion) {
      _think.value = 1;
      _pop.value = 1;
    } else {
      _think.forward();
      _pop.forward();
      _dots.repeat();
    }
  }

  void _hideThinkVisuals() {
    if (_reduceMotion) {
      _think.value = 0;
      _pop.value = 0;
    } else {
      _think.reverse();
      _pop.reverse();
    }
    _dots.stop();
  }

  void _restartIdle() {
    _idle?.cancel();
    if (widget.idleTimeout > Duration.zero && _state == BabaState.actif) {
      _idle = Timer(widget.idleTimeout, _sleep);
    }
  }

  void _handleTap() {
    HapticFeedback.selectionClick();
    widget.onTap?.call();
    if (_state == BabaState.actif || _state == BabaState.reflexion) {
      widget.onOpen?.call();
    } else {
      _openPending = true;
    }
    _touched();
  }

  void _touched() {
    if (_state == BabaState.inactif || _state == BabaState.repos) {
      _wake();
    } else {
      _restartIdle();
    }
  }

  void _setPressed(bool v) {
    if (_pressed != v) setState(() => _pressed = v);
  }

  // ------------------------------------------------------------------ rendu
  Widget _layer(String name, [Animation<double>? opacity]) {
    final img = Image.asset(
      '${BabaSpec.assetDir}/baba_$name.webp',
      width: widget.size,
      height: widget.size,
      fit: BoxFit.contain,
      gaplessPlayback: true,
      filterQuality: FilterQuality.medium,
      excludeFromSemantics: true,
    );
    return Positioned.fill(
      child: opacity == null ? img : FadeTransition(opacity: opacity, child: img),
    );
  }

  String _stateLabel(L l) => switch (_state) {
    BabaState.inactif => l.babaStateAsleep,
    BabaState.reveil => l.babaStateWaking,
    BabaState.actif => l.babaStateListening,
    BabaState.reflexion => l.babaStateThinking,
    BabaState.repos => l.babaStateFallingAsleep,
  };

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final s = widget.size;
    final bw = s * BabaSpec.bubbleWidth;
    final medallion = AnimatedScale(
      scale: _pressed ? BabaSpec.tapScale : 1.0,
      duration: _reduceMotion ? Duration.zero : BabaSpec.tapDuration,
      curve: Curves.easeOut,
      child: SizedBox(
        width: s,
        height: s,
        child: Stack(
          // La bulle « … » déborde du médaillon : surtout ne pas la couper.
          clipBehavior: Clip.none,
          children: [
            _layer('inactif'),
            _layer('reveil', _reveilOpacity),
            _layer('actif', _actifOpacity),
            _layer('reflexion', _think),
            Positioned(
              left: s * BabaSpec.bubbleLeft,
              top: s * BabaSpec.bubbleTop,
              width: bw,
              height: bw / BabaSpec.bubbleAspect,
              child: IgnorePointer(
                child: ScaleTransition(
                  scale: _bubbleScale,
                  alignment: BabaSpec.bubbleTip,
                  child: _BabaBubble(
                    width: bw,
                    dots: _dots,
                    animated: !_reduceMotion,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );

    final label = widget.semanticLabel ?? l.babaSemanticLabel;
    if (!widget.interactive) {
      // Listener et non GestureDetector : il voit passer le doigt sans
      // entrer dans l'arène des gestes, la tuile parente reçoit son toucher.
      return Semantics(
        label: label,
        value: _stateLabel(l),
        child: Listener(
          behavior: HitTestBehavior.translucent,
          onPointerDown: (_) => _touched(),
          child: medallion,
        ),
      );
    }

    final target = math.max(s, BabaSpec.minTapTarget);
    return Semantics(
      button: true,
      label: label,
      value: _stateLabel(l),
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTapDown: (_) => _setPressed(true),
        onTapUp: (_) => _setPressed(false),
        onTapCancel: () => _setPressed(false),
        onTap: _handleTap,
        child: SizedBox(
          width: target,
          height: target,
          child: Center(child: medallion),
        ),
      ),
    );
  }
}

class _BabaBubble extends StatelessWidget {
  const _BabaBubble({
    required this.width,
    required this.dots,
    required this.animated,
  });

  final double width;
  final Animation<double> dots;
  final bool animated;

  /// Chaque point s'allume puis s'éteint sur la moitié de la période, avec
  /// un décalage de 200 ms sur le précédent.
  static double _dotOpacity(double v, int i) {
    const per = BabaSpec.dotsPeriodMs;
    final ph =
        (((v * per - i * BabaSpec.dotsStaggerMs) % per) + per) % per / per;
    final k = ph < 0.5 ? math.sin(math.pi * ph / 0.5) : 0.0;
    return BabaSpec.dotMinOpacity + (1 - BabaSpec.dotMinOpacity) * k;
  }

  @override
  Widget build(BuildContext context) {
    final h = width / BabaSpec.bubbleAspect;
    final d = width * BabaSpec.dotDiameter;
    return SizedBox(
      width: width,
      height: h,
      child: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              '${BabaSpec.assetDir}/baba_bulle_vide.webp',
              fit: BoxFit.fill,
              excludeFromSemantics: true,
            ),
          ),
          for (var i = 0; i < 3; i++)
            Positioned(
              left:
                  (BabaSpec.dotCx + (i - 1) * BabaSpec.dotSpacing) * width -
                  d / 2,
              top: BabaSpec.dotCy * h - d / 2,
              width: d,
              height: d,
              child: AnimatedBuilder(
                animation: dots,
                builder: (_, child) => Opacity(
                  opacity: animated ? _dotOpacity(dots.value, i) : 1,
                  child: child,
                ),
                child: const DecoratedBox(
                  decoration: BoxDecoration(
                    color: BabaSpec.dotColor,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
