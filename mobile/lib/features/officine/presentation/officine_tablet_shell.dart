import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../core/country/country_config.dart';
import '../../../core/layout/window_class.dart';
import '../../../core/theme/app_colors.dart';
import '../../../l10n/app_localizations.dart';
import '../../modules/shared/module_ui.dart';
import '../data/officine_models.dart';
import 'officine_account_tab.dart';
import 'officine_controller.dart';
import 'officine_courier_screens.dart';
import 'officine_history_tab.dart';
import 'officine_order_screen.dart';
import 'officine_orders_tab.dart';
import 'officine_shell.dart';
import 'officine_subscription_tab.dart';
import 'officine_ui.dart';

/// Vrai si l'espace pharmacie prend sa mise en page tablette : l'équipe a
/// ouvert l'interrupteur `pharmacie_tablette` (cahier 18, « proposition à
/// valider » : fermé par défaut) ET la fenêtre est assez large pour deux
/// colonnes (classe moyenne ou étendue, les mêmes points de rupture que les
/// Discussions : 600 dp et 840 dp, `core/layout/window_class.dart`).
bool officineUsesTabletLayout(BuildContext context, WidgetRef ref) =>
    ref.watch(currentCountryConfigProvider).has('pharmacie_tablette') &&
    WindowLayout.of(context).isTwoPane;

/// Tablette · 1. Honam Pharmacie : commandes et devis (maquette section 40,
/// TAB-1, NFR-15). Le même compte, les mêmes données, les mêmes écrans et
/// les mêmes textes que sur téléphone — vouvoiement compris — rangés sur
/// un grand écran : le menu à gauche, les commandes au milieu, la commande
/// choisie (devis, paiement, coursier…) à droite.
class OfficineTabletShell extends ConsumerStatefulWidget {
  const OfficineTabletShell({super.key, required this.me});

  final OfficineMe me;

  @override
  ConsumerState<OfficineTabletShell> createState() =>
      _OfficineTabletShellState();
}

class _OfficineTabletShellState extends ConsumerState<OfficineTabletShell> {
  int _menu = 0;
  int _segment = 0;
  int? _selected;
  bool _busy = false;

  void _select(int id) {
    HapticFeedback.selectionClick();
    setState(() {
      _menu = 0;
      _selected = id;
    });
  }

  /// « Demander un coursier » de l'en-tête : pour la commande choisie,
  /// quand elle est payée et prête à partir.
  Future<void> _askCourier(OfficineOrder order) async {
    final l = L.of(context);
    final messenger = ScaffoldMessenger.of(context);
    setState(() => _busy = true);
    try {
      await ref.read(officineRepositoryProvider).act(order.id, 'ready');
      HapticFeedback.lightImpact();
      refreshOfficine(ref, order.id);
    } catch (e) {
      messenger.showSnackBar(SnackBar(content: Text(officineError(l, e))));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final layout = WindowLayout.of(context);
    final wide = layout.usesRail;
    final me = widget.me;
    final menu = [
      (Icons.inbox_outlined, l.offiTabOrders),
      (Icons.delivery_dining_outlined, l.pharmaTabletCouriers),
      (Icons.history, l.offiTabHistory),
      (Icons.credit_card_outlined, l.offiTabSubscription),
      (Icons.person_outline, l.offiTabAccount),
    ];
    final queue =
        ref.watch(officineQueueProvider).valueOrNull ?? const <OfficineOrder>[];
    final toDo = queue.where((o) => o.needsAction).length;

    final sidebar = Container(
      key: const Key('pharma-tablet-sidebar'),
      width: wide ? 248 : AdaptiveLayout.railWidth + 8,
      color: AppColors.surface,
      child: SafeArea(
        right: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 12, 12, 16),
              child: Row(
                children: [
                  IconButton(
                    tooltip: l.offiLeave,
                    icon: const Icon(Icons.arrow_back),
                    onPressed: () => Navigator.of(context).maybePop(),
                  ),
                  if (wide)
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            l.pharmaTabletBrand,
                            style: const TextStyle(
                              fontWeight: FontWeight.w700,
                              fontSize: 15,
                            ),
                          ),
                          Text(
                            me.pharmacy.name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 12,
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            ),
            for (var i = 0; i < menu.length; i++)
              _MenuItem(
                icon: menu[i].$1,
                label: menu[i].$2,
                selected: _menu == i,
                compact: !wide,
                badge: i == 0 && toDo > 0 ? toDo : null,
                onTap: () => setState(() => _menu = i),
              ),
            const Spacer(),
            if (wide)
              Container(
                margin: const EdgeInsets.all(12),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppColors.surfaceElevated,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top: 4),
                      child: Icon(
                        Icons.circle,
                        size: 10,
                        color: me.visible
                            ? AppColors.feedbackSuccess
                            : AppColors.feedbackDanger,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            me.visible
                                ? l.pharmaTabletOpenTitle
                                : l.pharmaTabletHiddenTitle,
                            style: const TextStyle(fontWeight: FontWeight.w700),
                          ),
                          Text(
                            me.visible
                                ? l.pharmaTabletOpenBody
                                : l.offiRenewToShow,
                            style: TextStyle(
                              fontSize: 12,
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );

    final Widget content = switch (_menu) {
      0 => _ordersPane(context, layout),
      1 => const _PaneNavigator(
        key: ValueKey('couriers'),
        child: OfficineCouriersScreen(),
      ),
      2 => _PaneNavigator(
        key: const ValueKey('history'),
        child: Scaffold(
          backgroundColor: AppColors.background,
          body: SafeArea(child: OfficineHistoryTab(me: me)),
        ),
      ),
      3 => _PaneNavigator(
        key: const ValueKey('subscription'),
        child: Scaffold(
          backgroundColor: AppColors.background,
          body: SafeArea(child: OfficineSubscriptionTab(me: me)),
        ),
      ),
      _ => _PaneNavigator(
        key: const ValueKey('account'),
        child: Scaffold(
          backgroundColor: AppColors.background,
          body: SafeArea(child: OfficineAccountTab(me: me)),
        ),
      ),
    };

    return OfficinePaneScope(
      onSelectOrder: _select,
      child: Scaffold(
        key: const Key('pharma-tablet-shell'),
        backgroundColor: AppColors.background,
        body: Row(
          children: [
            sidebar,
            VerticalDivider(width: 1, color: AppColors.border),
            Expanded(child: SubWindow(touchesLeft: false, child: content)),
          ],
        ),
      ),
    );
  }

  Widget _ordersPane(BuildContext context, WindowLayout layout) {
    final l = L.of(context);
    final queue = ref.watch(officineQueueProvider);
    final delivered = ref.watch(officineOrdersByStatusProvider('DELIVERED'));
    final all = queue.valueOrNull ?? const <OfficineOrder>[];
    final lists = [
      all.where((o) => o.needsAction).toList(),
      all.where((o) => !o.needsAction).toList(),
      [...?delivered.valueOrNull]..sort((a, b) => b.id.compareTo(a.id)),
    ];
    final shown = lists[_segment];
    final selected = [
      ...all,
      ...lists[2],
    ].where((o) => o.id == _selected).firstOrNull;
    final canAskCourier =
        selected != null &&
        selected.status == 'PAID' &&
        (selected.missingAmount == null || selected.missingChoice == 'KEEP');
    final now = DateTime.now();
    final locale = Localizations.localeOf(context).toString();
    return SafeArea(
      left: false,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 8),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l.offiTabOrders,
                        style: TextStyle(
                          fontFamily: 'Outfit',
                          fontSize: 24,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      Text(
                        '${DateFormat.MMMMEEEEd(locale).format(now)} · ${DateFormat.Hm(locale).format(now)}',
                        style: TextStyle(
                          fontSize: 12,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
                OfficineOutlineButton(
                  key: const Key('pharma-tablet-ask-courier'),
                  label: l.offiAskCourier,
                  icon: Icons.delivery_dining_outlined,
                  expanded: false,
                  onPressed: canAskCourier && !_busy
                      ? () => _askCourier(selected)
                      : null,
                ),
              ],
            ),
          ),
          Expanded(
            child: LayoutBuilder(
              builder: (context, constraints) {
                final geometry = WindowLayout(
                  size: Size(constraints.maxWidth, constraints.maxHeight),
                ).twoPane();
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      key: const Key('pharma-tablet-list'),
                      width: geometry.listWidth,
                      child: RefreshIndicator(
                        onRefresh: () async {
                          ref.invalidate(officineQueueProvider);
                          ref.invalidate(
                            officineOrdersByStatusProvider('DELIVERED'),
                          );
                        },
                        child: ListView(
                          padding: const EdgeInsets.fromLTRB(16, 4, 8, 24),
                          children: [
                            OfficineSegments(
                              labels: [
                                l.offiSegToDo(lists[0].length),
                                l.offiSegOngoing(lists[1].length),
                                l.offiSegDelivered(lists[2].length),
                              ],
                              index: _segment,
                              onChanged: (i) => setState(() => _segment = i),
                            ),
                            const SizedBox(height: 12),
                            if (shown.isEmpty &&
                                (queue.isLoading || delivered.isLoading))
                              const Padding(
                                padding: EdgeInsets.all(32),
                                child: Center(
                                  child: CircularProgressIndicator(),
                                ),
                              )
                            else if (shown.isEmpty)
                              ModuleEmptyState(
                                icon: Icons.hourglass_empty,
                                title: [
                                  l.offiEmptyToDo,
                                  l.offiEmptyOngoing,
                                  l.offiEmptyDelivered,
                                ][_segment],
                                message: l.offiEmptyBody,
                              )
                            else
                              for (final order in shown)
                                Padding(
                                  padding: const EdgeInsets.only(bottom: 12),
                                  child: DecoratedBox(
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(18),
                                      border: Border.all(
                                        color: order.id == _selected
                                            ? AppColors.accentPrimary
                                            : Colors.transparent,
                                        width: 1.5,
                                      ),
                                    ),
                                    child: OfficineOrderCard(order: order),
                                  ),
                                ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(width: geometry.gap),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(4, 0, 16, 16),
                        child: ClipRRect(
                          key: const Key('pharma-tablet-detail'),
                          borderRadius: BorderRadius.circular(18),
                          child: SubWindow(
                            touchesLeft: false,
                            child: _selected == null
                                ? _EmptyDetail()
                                : _PaneNavigator(
                                    key: ValueKey('order-$_selected'),
                                    onClosed: () =>
                                        setState(() => _selected = null),
                                    child: OfficineOrderScreen(
                                      orderId: _selected!,
                                    ),
                                  ),
                          ),
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _MenuItem extends StatelessWidget {
  const _MenuItem({
    required this.icon,
    required this.label,
    required this.selected,
    required this.compact,
    required this.onTap,
    this.badge,
  });

  final IconData icon;
  final String label;
  final bool selected;
  final bool compact;
  final int? badge;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = selected ? AppColors.accentPrimary : AppColors.textPrimary;
    final tile = Container(
      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
      padding: EdgeInsets.symmetric(horizontal: compact ? 0 : 12, vertical: 12),
      decoration: BoxDecoration(
        color: selected ? AppColors.terracottaTint : null,
        borderRadius: BorderRadius.circular(12),
      ),
      child: compact
          ? Badge(
              isLabelVisible: badge != null,
              label: Text('${badge ?? ''}'),
              child: Icon(icon, color: color),
            )
          : Row(
              children: [
                Icon(icon, color: color, size: 20),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    label,
                    style: TextStyle(
                      color: color,
                      fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                    ),
                  ),
                ),
                if (badge != null)
                  CircleAvatar(
                    radius: 11,
                    backgroundColor: AppColors.accentPrimary,
                    child: Text(
                      '$badge',
                      style: const TextStyle(color: Colors.white, fontSize: 11),
                    ),
                  ),
              ],
            ),
    );
    return Semantics(
      button: true,
      selected: selected,
      label: label,
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: compact ? Tooltip(message: label, child: tile) : tile,
      ),
    );
  }
}

class _EmptyDetail extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    return ColoredBox(
      color: AppColors.surface,
      child: ModuleEmptyState(
        icon: Icons.receipt_long_outlined,
        title: l.pharmaTabletSelect,
        message: l.pharmaTabletSelectBody,
      ),
    );
  }
}

/// Une colonne qui a SON navigateur : ce qu'on ouvre depuis la commande
/// (remboursement, discussion, coursiers…) reste dans la colonne. Sous la
/// commande, un écran vide : un écran qui se ferme (« retour », commande
/// close) ramène à « Choisissez une commande ».
class _PaneNavigator extends StatefulWidget {
  const _PaneNavigator({super.key, required this.child, this.onClosed});

  final Widget child;
  final VoidCallback? onClosed;

  @override
  State<_PaneNavigator> createState() => _PaneNavigatorState();
}

class _PaneNavigatorState extends State<_PaneNavigator> {
  late final _observer = _ClosedObserver(() => widget.onClosed?.call());

  @override
  Widget build(BuildContext context) {
    return Navigator(
      observers: [_observer],
      onGenerateInitialRoutes: (navigator, _) => [
        if (widget.onClosed != null)
          PageRouteBuilder<void>(pageBuilder: (_, _, _) => _EmptyDetail()),
        MaterialPageRoute<void>(builder: (_) => widget.child),
      ],
    );
  }
}

class _ClosedObserver extends NavigatorObserver {
  _ClosedObserver(this.onClosed);

  final VoidCallback onClosed;

  @override
  void didPop(Route<dynamic> route, Route<dynamic>? previousRoute) {
    if (previousRoute != null && previousRoute.isFirst) {
      WidgetsBinding.instance.addPostFrameCallback((_) => onClosed());
    }
  }
}
