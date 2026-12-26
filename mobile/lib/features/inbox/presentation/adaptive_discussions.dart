import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/layout/window_class.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/pokou_bottom_nav.dart';
import '../../../core/widgets/pokou_tab_page.dart';
import '../../../desktop/shell/desktop_conversation_pane.dart';
import '../../../desktop/shell/desktop_shell_state.dart' show desktopChatKey;
import '../../../l10n/app_localizations.dart';
import '../../contacts/data/conversation_summary.dart';
import '../../contacts/presentation/open_discussion.dart';

/// Les Discussions sur un grand écran : la liste à gauche, la discussion
/// choisie à droite, dans la même page — comme WhatsApp sur un Galaxy Fold.
///
/// ── Le principe ────────────────────────────────────────────────────────
///
/// La discussion ouverte est un ÉTAT ([adaptiveDiscussionProvider]), pas
/// une route. Son écran porte une `GlobalKey` ([AdaptiveSelection.key]) :
/// quand la fenêtre change de classe (on plie, on déplie), il change de
/// place dans l'arbre SANS être reconstruit — le fil, sa position, le
/// brouillon en cours de saisie, la réponse citée, tout est conservé.
///
/// - Téléphone (classe compacte) : `openDiscussion` pousse la discussion en
///   plein écran, exactement comme avant ([RoutedDiscussion]) ; on note
///   seulement qu'elle est ouverte, et dans une route.
/// - On déplie : la route cède son écran à la colonne de droite de la
///   coquille, dans la même image, puis s'efface sans animation.
/// - Grand écran : `openDiscussion` choisit la discussion, la coquille
///   l'affiche à droite. Aucune route.
/// - On plie : la coquille montre la discussion seule, en plein écran, par
///   dessus ses onglets ; le retour la referme.
///
/// La même mécanique que la troisième colonne de l'ordinateur
/// (`lib/desktop/shell/`), dont l'aiguillage vers le bon écran
/// ([buildDiscussionScreen]) et l'écran vide ([DesktopEmptyPane]) sont
/// repris tels quels.

/// La discussion ouverte dans la coquille.
@immutable
class AdaptiveSelection {
  AdaptiveSelection({
    required this.discussion,
    required this.myUserId,
    required this.inRoute,
    GlobalKey? key,
  }) : key = key ?? GlobalKey(debugLabel: 'discussion-${discussion.name}');

  final ConversationSummary discussion;
  final int myUserId;

  /// Vrai tant qu'elle est affichée par une route poussée (téléphone).
  final bool inRoute;

  /// La clé de son écran : la même d'un bout à l'autre, d'une place à
  /// l'autre de l'arbre.
  final GlobalKey key;

  /// Vrai si c'est [other] qui est ouverte (le résumé de la liste est un
  /// nouvel objet à chaque rechargement : on compare les clés).
  bool shows(ConversationSummary other) =>
      desktopChatKey(other) == desktopChatKey(discussion);

  AdaptiveSelection copyWith({bool? inRoute}) => AdaptiveSelection(
    discussion: discussion,
    myUserId: myUserId,
    inRoute: inRoute ?? this.inRoute,
    key: key,
  );
}

/// La discussion ouverte, ou `null`.
final adaptiveDiscussionProvider =
    StateProvider.autoDispose<AdaptiveSelection?>((ref) => null);

/// Ce que `openDiscussion` doit savoir de la coquille : si elle est montée,
/// et si elle affiche deux colonnes. Tenu par `InboxScreen`, à chaque
/// construction — une simple lecture, rien ne s'y abonne.
class AdaptiveDiscussionsHost {
  int _mounted = 0;

  bool get isMounted => _mounted > 0;

  /// La coquille montre la liste et la discussion côte à côte.
  bool twoPane = false;

  void attach() => _mounted++;

  void detach() {
    _mounted--;
    if (_mounted == 0) twoPane = false;
  }
}

final adaptiveDiscussionsHostProvider = Provider<AdaptiveDiscussionsHost>(
  (ref) => AdaptiveDiscussionsHost(),
);

/// Construit l'écran d'une discussion — [buildDiscussionScreen], sauf dans
/// les tests, qui y mettent une discussion factice.
typedef DiscussionScreenBuilder =
    Widget? Function(ConversationSummary discussion, int myUserId);

final discussionScreenBuilderProvider = Provider<DiscussionScreenBuilder>(
  (ref) => buildDiscussionScreen,
);

/// L'écran de la discussion choisie, sous sa `GlobalKey`.
class AdaptiveDiscussionView extends ConsumerWidget {
  AdaptiveDiscussionView({required this.selection}) : super(key: selection.key);

  final AdaptiveSelection selection;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final builder = ref.watch(discussionScreenBuilderProvider);
    return builder(selection.discussion, selection.myUserId) ??
        const SizedBox.shrink();
  }
}

/// La colonne de droite quand rien n'est ouvert.
class AdaptiveEmptyPane extends StatelessWidget {
  const AdaptiveEmptyPane({super.key});

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    return DesktopEmptyPane(
      key: const Key('adaptive-empty-pane'),
      title: l.foldEmptyTitle,
      message: l.foldEmptyBody,
    );
  }
}

/// La discussion poussée en plein écran sur un téléphone.
///
/// Tant que la fenêtre est compacte, c'est l'écran de la discussion, et
/// rien d'autre. Dès qu'elle s'élargit, la coquille (en dessous) prend
/// l'écran à son compte dans la même image ; la route s'efface ensuite.
class RoutedDiscussion extends ConsumerStatefulWidget {
  const RoutedDiscussion({super.key, required this.selection});

  final AdaptiveSelection selection;

  @override
  ConsumerState<RoutedDiscussion> createState() => _RoutedDiscussionState();
}

class _RoutedDiscussionState extends ConsumerState<RoutedDiscussion> {
  bool _handingOver = false;

  bool _handsOver(AdaptiveSelection? current) =>
      current?.key == widget.selection.key &&
      ref.read(adaptiveDiscussionsHostProvider).isMounted &&
      WindowLayout.of(context).isTwoPane;

  void _handOver() {
    _handingOver = false;
    if (!mounted) return;
    final current = ref.read(adaptiveDiscussionProvider);
    if (!_handsOver(current)) {
      // Replié entre-temps : la route garde la discussion.
      setState(() {});
      return;
    }
    ref.read(adaptiveDiscussionProvider.notifier).state = current!.copyWith(
      inRoute: false,
    );
    ref.read(pokouCurrentTabProvider.notifier).state = PokouTab.discussions;
    final route = ModalRoute.of(context);
    if (route != null && route.isActive) {
      Navigator.of(context).removeRoute(route);
    }
  }

  @override
  Widget build(BuildContext context) {
    final current = ref.watch(adaptiveDiscussionProvider);
    if (_handsOver(current)) {
      if (!_handingOver) {
        _handingOver = true;
        WidgetsBinding.instance.addPostFrameCallback((_) => _handOver());
      }
      // La coquille affiche déjà la discussion (même clé) : ici, un fond.
      return ColoredBox(color: AppColors.background);
    }
    return AdaptiveDiscussionView(selection: widget.selection);
  }
}
