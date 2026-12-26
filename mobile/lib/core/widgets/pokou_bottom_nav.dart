import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../features/calls/presentation/missed_calls_badge.dart';
import '../../features/contacts/presentation/discussions_controller.dart';
import '../../l10n/app_localizations.dart';
import '../theme/app_colors.dart';
import 'pokou_icon.dart';

class PokouNavDestination {
  const PokouNavDestination({required this.icon, required this.label});

  /// L'icône Pokou du module : en trait au repos, en plein quand l'onglet
  /// est actif (barre d'onglets, style 1 du paquet d'icônes).
  final PokouModuleIcon icon;
  final String label;
}

/// Les onglets possibles, pilotés par les modules ouverts dans le pays
/// (maquette p.1) : au lancement, seule la messagerie est ouverte et la barre
/// montre Discussions, Statuts, Appels, Réglages (Lot 1). Kory et Honam
/// rejoignent la barre quand la console les ouvre dans le pays.
///
/// Un ENUM et non un index : la liste des onglets dépend du pays (NAV-01),
/// et un index partagé entre la barre et la coquille ouvrait le mauvais
/// écran dès qu'un onglet apparaissait ou disparaissait.
enum PokouTab {
  home,
  discussions,
  statuses,
  calls,
  kory,
  honam,
  more,
  settings,
}

/// Les modules de service. Tant qu'aucun n'est ouvert dans le pays,
/// l'application se présente en lot 1.
const pokouServiceModules = {'kory', 'kory_plus', 'honam', 'assime'};

/// Vrai quand seule la messagerie est ouverte. Pokou certifié et le mode
/// preuve ne comptent pas : ils sont ouverts dès le lancement.
bool isLot1(Set<String> modules) => !modules.any(pokouServiceModules.contains);

/// Les onglets à montrer, selon les modules ouverts dans le pays.
List<PokouTab> pokouTabsFor(Set<String> modules) => isLot1(modules)
    ? const [
        PokouTab.discussions,
        PokouTab.statuses,
        PokouTab.calls,
        PokouTab.settings,
      ]
    : [
        PokouTab.home,
        PokouTab.discussions,
        if (modules.contains('kory')) PokouTab.kory,
        if (modules.contains('honam')) PokouTab.honam,
        PokouTab.more,
      ];

/// L'espace messagerie : les quatre onglets de la maquette p.52.
const pokouMessagingTabs = [
  PokouTab.discussions,
  PokouTab.statuses,
  PokouTab.calls,
  PokouTab.settings,
];

/// La barre à montrer quand [current] est affiché.
///
/// Dans l'application complète, la barre change avec la vue : sur l'Accueil,
/// Kory, Honam et Plus, c'est la barre des modules ; dès qu'on ouvre les
/// Discussions, elle laisse place à celle de la messagerie (Discussions,
/// Statuts, Appels, Réglages). Le retour ramène à l'Accueil.
List<PokouTab> pokouBarFor(Set<String> modules, PokouTab current) =>
    !isLot1(modules) && pokouMessagingTabs.contains(current)
    ? pokouMessagingTabs
    : pokouTabsFor(modules);

/// Tous les écrans que la coquille peut montrer dans ce pays : les onglets
/// des modules, plus ceux de la messagerie.
List<PokouTab> pokouShellTabsFor(Set<String> modules) => [
  ...pokouTabsFor(modules),
  for (final tab in pokouMessagingTabs)
    if (!pokouTabsFor(modules).contains(tab)) tab,
];

/// Les destinations, construites AVEC un contexte.
///
/// Une fonction et non une liste `const` : un libellé traduit ne peut pas
/// être constant, il dépend de la langue courante.
List<PokouNavDestination> pokouNavDestinationsOf(
  BuildContext context, [
  List<PokouTab> tabs = PokouTab.values,
]) {
  final l = L.of(context);
  return [
    for (final tab in tabs)
      switch (tab) {
        PokouTab.home => PokouNavDestination(
          icon: PokouModuleIcon.accueil,
          label: l.navHome,
        ),
        PokouTab.discussions => PokouNavDestination(
          icon: PokouModuleIcon.discussions,
          label: l.navChats,
        ),
        PokouTab.kory => PokouNavDestination(
          icon: PokouModuleIcon.kory,
          label: l.navKory,
        ),
        PokouTab.honam => PokouNavDestination(
          icon: PokouModuleIcon.honam,
          label: l.navHonam,
        ),
        PokouTab.more => PokouNavDestination(
          icon: PokouModuleIcon.plus,
          label: l.navMore,
        ),
        PokouTab.statuses => PokouNavDestination(
          icon: PokouModuleIcon.statuts,
          label: l.navStatus,
        ),
        PokouTab.calls => PokouNavDestination(
          icon: PokouModuleIcon.appels,
          label: l.navCalls,
        ),
        PokouTab.settings => PokouNavDestination(
          icon: PokouModuleIcon.reglages,
          label: l.moreSectionSettings,
        ),
      },
  ];
}

/// Navigation basse simple, pleine largeur et sans conteneur arrondi.
class PokouBottomNav extends ConsumerWidget {
  const PokouBottomNav({
    super.key,
    required this.currentIndex,
    required this.onTap,
    this.tabs = PokouTab.values,
  });

  final int currentIndex;
  final ValueChanged<int> onTap;
  final List<PokouTab> tabs;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final badgeOf = _watchBadges(ref, tabs, currentIndex);
    // Le fond couvre AUSSI la zone de l'indicateur d'accueil (iPhone) et de
    // la navigation par gestes (Android) : la zone sûre est à l'intérieur du
    // fond, pas autour. Sinon le contenu qui défile réapparaissait dans une
    // bande sous la barre.
    return DecoratedBox(
      // Un trait d'un point au lieu d'une ombre — voir `elevation: 0`.
      decoration: BoxDecoration(
        color: AppColors.navBackground,
        border: Border(top: BorderSide(color: AppColors.border)),
      ),
      child: SafeArea(
        top: false,
        child: BottomNavigationBar(
          currentIndex: currentIndex,
          onTap: onTap,
          type: BottomNavigationBarType.fixed,
          backgroundColor: AppColors.navBackground,
          selectedItemColor: AppColors.accentPrimaryDark,
          unselectedItemColor: AppColors.navIconInactive,
          selectedFontSize: 11.5,
          unselectedFontSize: 11.5,
          selectedLabelStyle: const TextStyle(fontWeight: FontWeight.w700),
          // AUCUNE élévation : le système de design supprime les ombres
          // diffuses pour tenir la fréquence d'images sur les appareils
          // d'entrée de gamme. La barre se détache par un trait d'un point,
          // posé par le `Container` ci-dessus.
          elevation: 0,
          items: [
            for (final (i, destination) in pokouNavDestinationsOf(
              context,
              tabs,
            ).indexed)
              BottomNavigationBarItem(
                icon: _Glyph(
                  icon: destination.icon,
                  active: false,
                  badge: badgeOf(tabs[i]),
                ),
                activeIcon: _Glyph(
                  icon: destination.icon,
                  active: true,
                  badge: badgeOf(tabs[i]),
                ),
                label: destination.label,
              ),
          ],
        ),
      ),
    );
  }
}

/// Les pastilles des onglets, partagées par la barre du bas et le rail.
int Function(PokouTab) _watchBadges(
  WidgetRef ref,
  List<PokouTab> tabs,
  int currentIndex,
) {
  // Pastille des non-lus sur Discussions (maquette p.14 et p.52).
  final unread = ref.watch(
    discussionsProvider.select(
      (async) => (async.valueOrNull ?? const [])
          .where((d) => !d.isArchived)
          .fold<int>(0, (sum, d) => sum + d.unreadCount),
    ),
  );
  // Pastille des appels manqués sur Appels (Lot 1, maquette p.52). Le
  // journal n'est lu que si l'onglet existe : l'application complète n'a
  // pas d'onglet Appels.
  // Rien à signaler sur l'onglet qu'on regarde déjà.
  final missed =
      tabs.contains(PokouTab.calls) &&
          tabs.elementAtOrNull(currentIndex) != PokouTab.calls
      ? ref.watch(unseenMissedCallsProvider)
      : 0;
  return (tab) => switch (tab) {
    PokouTab.discussions => unread,
    PokouTab.calls => missed,
    _ => 0,
  };
}

/// Le rail de navigation des grands écrans (classe étendue : Fold déplié en
/// paysage, iPad), à la place de la barre du bas : les mêmes onglets, les
/// mêmes glyphes, les mêmes pastilles, posés en colonne contre le bord.
class PokouNavRail extends ConsumerWidget {
  const PokouNavRail({
    super.key,
    required this.currentIndex,
    required this.onTap,
    required this.tabs,
  });

  final int currentIndex;
  final ValueChanged<int> onTap;
  final List<PokouTab> tabs;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final badgeOf = _watchBadges(ref, tabs, currentIndex);
    final label = (Theme.of(context).textTheme.labelMedium ?? const TextStyle())
        .copyWith(fontSize: 11.5);
    return DecoratedBox(
      key: const Key('pokou-nav-rail'),
      // Comme la barre du bas : un trait d'un point, pas d'ombre.
      decoration: BoxDecoration(
        color: AppColors.navBackground,
        border: BorderDirectional(end: BorderSide(color: AppColors.border)),
      ),
      child: SafeArea(
        child: NavigationRail(
          selectedIndex: currentIndex < 0 ? null : currentIndex,
          onDestinationSelected: onTap,
          backgroundColor: AppColors.navBackground,
          labelType: NavigationRailLabelType.all,
          groupAlignment: -0.9,
          minWidth: 80,
          // L'onglet actif se lit, comme en bas, à l'icône pleine et au
          // libellé terre cuite en gras — sans pastille de fond.
          useIndicator: false,
          selectedIconTheme: IconThemeData(color: AppColors.accentPrimaryDark),
          unselectedIconTheme: IconThemeData(color: AppColors.navIconInactive),
          // La police du thème (Inter), comme les libellés de la barre.
          selectedLabelTextStyle: label.copyWith(
            color: AppColors.accentPrimaryDark,
            fontWeight: FontWeight.w700,
          ),
          unselectedLabelTextStyle: label.copyWith(
            color: AppColors.navIconInactive,
          ),
          destinations: [
            for (final (i, destination) in pokouNavDestinationsOf(
              context,
              tabs,
            ).indexed)
              NavigationRailDestination(
                icon: _Glyph(
                  icon: destination.icon,
                  active: false,
                  badge: badgeOf(tabs[i]),
                ),
                selectedIcon: _Glyph(
                  icon: destination.icon,
                  active: true,
                  badge: badgeOf(tabs[i]),
                ),
                // Une seule ligne : « Discussions » se resserre plutôt que
                // de se couper en deux.
                label: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(destination.label, maxLines: 1),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// Un glyphe d'onglet, comme dans la maquette (p.14 et p.52) : l'icône
/// seule, en trait au repos et pleine quand l'onglet est actif, sans trait
/// ni pastille de fond. L'onglet actif se lit à l'icône pleine et au libellé
/// terre cuite en gras ; la pastille ne sert qu'aux non-lus.
class _Glyph extends StatelessWidget {
  const _Glyph({required this.icon, required this.active, this.badge = 0});

  final PokouModuleIcon icon;
  final bool active;
  final int badge;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 4, bottom: 3),
      child: Badge(
        isLabelVisible: badge > 0,
        backgroundColor: AppColors.accentPrimary,
        label: Text(badge > 99 ? '99+' : '$badge'),
        child: PokouIcon(icon, filled: active),
      ),
    );
  }
}
