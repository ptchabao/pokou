import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/backup/backup_service.dart';
import '../../../core/country/country_config.dart';
import '../../../core/layout/window_class.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/providers.dart';
import '../../settings/presentation/backup_screens.dart';
import '../../../core/widgets/pokou_background.dart';
import '../../../core/widgets/pokou_bottom_nav.dart';
import '../../../core/widgets/pokou_tab_page.dart';
import '../../calls/presentation/call_log_screen.dart';
import '../../calls/presentation/missed_calls_badge.dart';
import '../../contacts/presentation/contacts_screen.dart';
import '../../home/presentation/home_screen.dart';
import '../../honam/presentation/honam_screen.dart';
import '../../home/presentation/more_screen.dart';
import '../../kory/presentation/kory_screen.dart';
import '../../parental/application/age_gate.dart';
import '../../status/presentation/status_list_screen.dart';
import 'adaptive_discussions.dart';

/// Coquille persistante de l'app — Accueil | Discussions | Kory | Honam |
/// Plus dans l'application complète (section 6.1), Discussions | Statuts |
/// Appels | Réglages au lot 1 (section 6.3).
///
/// Les onglets suivent les modules ouverts dans le pays (NAV-01) : Kory
/// n'apparaît pas là où il n'est pas lancé. L'onglet courant est retenu par
/// son identité (`PokouTab`), pas par sa position, pour qu'un onglet qui
/// apparaît au chargement de la configuration ne décale pas la sélection.
/// Il vit dans `pokouCurrentTabProvider`, pour qu'un écran ouvert par-dessus
/// avec la barre du bas (`PokouTabPage`) puisse changer d'onglet.
class InboxScreen extends ConsumerStatefulWidget {
  const InboxScreen({super.key});

  @override
  ConsumerState<InboxScreen> createState() => _InboxScreenState();
}

class _InboxScreenState extends ConsumerState<InboxScreen> {
  /// Les onglets déjà ouverts au moins une fois.
  ///
  /// `IndexedStack` construit TOUS ses enfants. On ne construit donc un
  /// onglet qu'à sa première visite, et on le garde monté ensuite : la
  /// position de défilement de chaque onglet est conservée (NAV-02), sans
  /// faire démarrer tous les écrans — et toutes leurs requêtes — d'un coup.
  final Set<PokouTab> _visited = {};

  /// La coquille et ses onglets, sous une clé stable : plier ou déplier la
  /// déplace dans l'arbre (seule, à côté d'un rail, à gauche d'une
  /// discussion) sans rien reconstruire — chaque onglet garde son état.
  final _shellKey = GlobalKey(debugLabel: 'inbox-shell');

  late final AdaptiveDiscussionsHost _host;

  @override
  void initState() {
    super.initState();
    _host = ref.read(adaptiveDiscussionsHostProvider)..attach();
    WidgetsBinding.instance.addPostFrameCallback(
      (_) => _offerRestoreOrBackup(),
    );
  }

  /// CNX-2 : sur un téléphone VIDE, avec une sauvegarde au compte, la
  /// restauration est proposée une fois. Sinon, la sauvegarde quotidienne
  /// part en silence (MSG-12).
  Future<void> _offerRestoreOrBackup() async {
    final service = ref.read(backupServiceProvider);
    try {
      final empty =
          await ref.read(pokouMessageStoreProvider).messageCount() == 0;
      if (empty &&
          !await service.hasPassword() &&
          await service.takeRestoreOffer()) {
        // Une sauvegarde chez Pokou, ou sur le compte Google déjà connecté.
        // Sinon, sur Android, on propose quand même de la chercher sur
        // Google Drive (comme WhatsApp).
        final backup = await service.serverInfo() ?? await service.driveInfo();
        if ((backup != null || Platform.isAndroid) && mounted) {
          await Navigator.of(context).push(
            MaterialPageRoute(
              builder: (_) => WelcomeBackScreen(backup: backup),
            ),
          );
          return;
        }
      }
      await service.backupIfDue();
    } catch (_) {
      // Hors ligne : rien à proposer maintenant.
    }
  }

  @override
  void dispose() {
    _host.detach();
    super.dispose();
  }

  void _open(PokouTab tab) {
    ref.read(pokouCurrentTabProvider.notifier).state = tab;
  }

  /// Un onglet. Hors Discussions, son contenu est centré et limité en
  /// largeur sur un grand écran (classe étendue) : l'Accueil, Kory, Honam
  /// ou les Réglages ne s'étirent pas sur un iPad. Sur un téléphone, sans
  /// effet.
  Widget _tabBody(PokouTab tab, bool wide) {
    final screen = _build(tab);
    if (tab == PokouTab.discussions) return screen;
    return ContentWidth(
      maxWidth: wide ? AdaptiveLayout.contentMaxWidth : double.infinity,
      child: screen,
    );
  }

  Widget _build(PokouTab tab) => switch (tab) {
    PokouTab.home => HomeScreen(onOpenTab: _open),
    PokouTab.discussions => const ContactsScreen(),
    // Kory et Honam s'ouvrent à 18 ans : un mineur voit l'écran « réservé »,
    // un compte sans date de naissance la donne d'abord (AgeGated).
    PokouTab.kory => const AgeGated(
      module: AgeModule.kory,
      child: KoryScreen(),
    ),
    PokouTab.honam => const AgeGated(
      module: AgeModule.honam,
      child: HonamScreen(),
    ),
    PokouTab.more => const MoreScreen(),
    // Lot 1 (NAV-10) : les mêmes écrans que dans l'application complète,
    // portés en onglets — aucun écran n'est dupliqué (NAV-11).
    PokouTab.statuses => const StatusListScreen(),
    PokouTab.calls => const CallLogScreen(),
    PokouTab.settings => const MoreScreen(lot1: true),
  };

  @override
  Widget build(BuildContext context) {
    final modules = ref.watch(
      currentCountryConfigProvider.select((config) => config.modules),
    );
    final tabs = pokouShellTabsFor(modules);
    // L'onglet de départ : l'Accueil dans l'application complète, les
    // Discussions au lot 1, qui n'a pas d'Accueil.
    final requested = ref.watch(pokouCurrentTabProvider);
    final current = tabs.contains(requested) ? requested! : tabs.first;
    _visited.add(current);
    final index = tabs.indexOf(current);
    // La barre change avec la vue : celle de la messagerie dès qu'on ouvre
    // les Discussions, celle des modules ailleurs.
    final bar = pokouBarFor(modules, current);
    // Dans l'espace messagerie de l'application complète, le retour système
    // ramène à l'Accueil au lieu de quitter l'application.
    final backToHome = !isLot1(modules) && bar.contains(PokouTab.statuses);
    // Ouvrir le journal d'appels éteint la pastille des appels manqués ; le
    // quitter aussi, pour les appels arrivés pendant qu'il était affiché.
    ref.listen(pokouCurrentTabProvider, (previous, tab) {
      if (tab == PokouTab.calls || previous == PokouTab.calls) {
        ref.read(callsSeenAtProvider.notifier).markSeen();
      }
    });

    // ── Grands écrans (voir adaptive_discussions.dart) ─────────────────
    final layout = WindowLayout.of(context);
    final wide = layout.isTwoPane;
    final rail = layout.usesRail;
    _host.twoPane = wide;
    final selection = ref.watch(adaptiveDiscussionProvider);
    // La coquille affiche la discussion ouverte : toujours sur un grand
    // écran, et sur un téléphone seulement quand elle n'est pas dans une
    // route (on vient de plier).
    final placed = selection != null && (wide || !selection.inRoute);
    final showPane = wide && current == PokouTab.discussions;

    final shell = KeyedSubtree(
      key: _shellKey,
      child: Scaffold(
        backgroundColor: Colors.transparent,
        extendBody: true,
        body: SafeArea(
          bottom: false,
          child: IndexedStack(
            index: index,
            children: [
              for (final tab in tabs)
                if (_visited.contains(tab))
                  KeyedSubtree(key: ValueKey(tab), child: _tabBody(tab, rail))
                else
                  SizedBox.shrink(key: ValueKey(tab)),
            ],
          ),
        ),
        bottomNavigationBar: rail
            ? null
            : PokouBottomNav(
                currentIndex: bar.indexOf(current),
                tabs: bar,
                onTap: (i) => _open(bar[i]),
              ),
      ),
    );

    final Widget body;
    if (!wide && !placed) {
      // Le téléphone, tel qu'il a toujours été.
      body = shell;
    } else if (!wide) {
      // Plié pendant une discussion : elle seule, en plein écran ; les
      // onglets restent montés en dessous, à l'arrêt.
      body = Stack(
        fit: StackFit.expand,
        children: [
          Offstage(child: TickerMode(enabled: false, child: shell)),
          AdaptiveDiscussionView(selection: selection!),
        ],
      );
    } else {
      body = _wideBody(
        layout: layout,
        rail: rail,
        showPane: showPane,
        shell: shell,
        selection: placed ? selection : null,
        bar: bar,
        current: current,
      );
    }

    return PopScope(
      // Une discussion ouverte dans la coquille se referme d'abord.
      canPop: !backToHome && !placed,
      onPopInvokedWithResult: (didPop, _) {
        if (didPop) return;
        if (placed) {
          ref.read(adaptiveDiscussionProvider.notifier).state = null;
          return;
        }
        _open(PokouTab.home);
      },
      child: PokouBackground(child: body),
    );
  }

  /// Fold déplié, tablette : le rail (classe étendue), la coquille, et à
  /// droite la discussion — quand les Discussions sont affichées. Ailleurs,
  /// la discussion ouverte reste montée, cachée, pour la retrouver telle
  /// quelle (brouillon compris) en revenant aux Discussions.
  Widget _wideBody({
    required WindowLayout layout,
    required bool rail,
    required bool showPane,
    required Widget shell,
    required AdaptiveSelection? selection,
    required List<PokouTab> bar,
    required PokouTab current,
  }) {
    final direction = Directionality.of(context);
    final ltr = direction == TextDirection.ltr;
    final leading = rail ? AdaptiveLayout.railWidth : 0.0;
    final geometry = layout.twoPane(leading: leading, direction: direction);
    final pane = selection != null
        ? AdaptiveDiscussionView(selection: selection)
        : const AdaptiveEmptyPane();
    final row = Row(
      children: [
        if (rail)
          SizedBox(
            width: leading,
            child: SubWindow(
              touchesLeft: ltr,
              touchesRight: !ltr,
              child: PokouNavRail(
                currentIndex: bar.indexOf(current),
                tabs: bar,
                onTap: (i) => _open(bar[i]),
              ),
            ),
          ),
        if (showPane) ...[
          SizedBox(
            key: const Key('adaptive-list-pane'),
            width: geometry.listWidth,
            child: SubWindow(
              touchesLeft: ltr && !rail,
              touchesRight: !ltr && !rail,
              child: shell,
            ),
          ),
          // La charnière, quand il y en a une : rien n'y est posé. Sinon,
          // un filet d'un point.
          if (geometry.gap > 0)
            SizedBox(key: const Key('adaptive-hinge-gap'), width: geometry.gap)
          else
            Container(width: 1, color: AppColors.border),
          Expanded(
            key: const Key('adaptive-detail-pane'),
            child: SubWindow(touchesLeft: !ltr, touchesRight: ltr, child: pane),
          ),
        ] else
          Expanded(
            child: SubWindow(
              touchesLeft: !ltr || !rail,
              touchesRight: ltr || !rail,
              child: shell,
            ),
          ),
      ],
    );
    if (showPane || selection == null) return row;
    return Stack(
      fit: StackFit.expand,
      children: [
        row,
        Offstage(child: TickerMode(enabled: false, child: pane)),
      ],
    );
  }
}
