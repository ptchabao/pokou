import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/country/country_config.dart';
import '../../../core/theme/app_colors.dart';
import '../../../l10n/app_localizations.dart';
import '../../djembe/data/djembe_repository.dart';
import '../../djembe/presentation/djembe_organizer_screens.dart';
import '../../djembe/presentation/djembe_public_screens.dart';
import '../../grocery/data/grocery_repository.dart';
import '../../grocery/presentation/grocery_client_screens.dart';
import '../../grocery/presentation/grocery_partner_screens.dart';
import '../../modules/shared/module_ui.dart';

/// Djembé · 0. Plus : les tuiles des services du lot 3 (DJE-0), sous Pokou
/// certifié, et les espaces pros ouverts par un commercial.
///
/// Rien ne s'affiche tant que le service est fermé (module d'équipe ET
/// module du pays, voir backend/app/core/countries.py) : ni tuile, ni
/// « bientôt » (règle des stores). Masqué aux mineurs par l'appelant.
///
/// Point de jonction : la maquette range aussi Tinda et Win Pokou dans
/// cette rangée ; leurs chantiers y ajoutent leur tuile ([PlusServiceTile]).
class PlusServices extends ConsumerWidget {
  const PlusServices({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = L.of(context);
    final config = ref.watch(currentCountryConfigProvider);
    final djembe = config.has('djembe');
    final grocery = config.has('grocery');
    if (!djembe && !grocery) return const SizedBox.shrink();
    final organizer = djembe
        ? ref.watch(djembeOrganizerProvider).valueOrNull
        : null;
    final store = grocery
        ? ref.watch(groceryStoreMeProvider).valueOrNull
        : null;
    void push(Widget screen) =>
        Navigator.of(context).push(MaterialPageRoute(builder: (_) => screen));
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
      child: Column(
        children: [
          Row(
            children: [
              if (djembe)
                Expanded(
                  child: PlusServiceTile(
                    key: const Key('plus-tile-djembe'),
                    icon: Icons.confirmation_number_outlined,
                    label: l.djembeTitle,
                    onTap: () => push(const DjembeShowsScreen()),
                  ),
                ),
              if (djembe && grocery) const SizedBox(width: 8),
              if (grocery)
                Expanded(
                  child: PlusServiceTile(
                    key: const Key('plus-tile-grocery'),
                    icon: Icons.shopping_basket_outlined,
                    label: l.groceryTitle,
                    onTap: () => push(const GroceryStoresScreen()),
                  ),
                ),
            ],
          ),
          if (organizer != null) ...[
            const SizedBox(height: 10),
            _ProEntry(
              icon: Icons.theater_comedy_outlined,
              title: '${l.djembeOrganizerEntry} · ${organizer.name}',
              subtitle: l.djembeOrganizerEntryHint,
              onTap: () => push(const DjembeOrganizerScreen()),
            ),
          ],
          if (store != null) ...[
            const SizedBox(height: 10),
            _ProEntry(
              icon: Icons.storefront_outlined,
              title: '${l.groceryStoreEntry} · ${store['name'] ?? ''}',
              subtitle: l.groceryStoreEntryHint,
              onTap: () => push(const GroceryStoreScreen()),
            ),
          ],
        ],
      ),
    );
  }
}

/// Une tuile de service de Plus (maquette Djembé 0).
class PlusServiceTile extends StatelessWidget {
  const PlusServiceTile({
    super.key,
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ModuleCard(
      onTap: onTap,
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 6),
      child: Column(
        children: [
          Icon(icon, color: AppColors.accentPrimary),
          const SizedBox(height: 4),
          Text(
            label,
            style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}

class _ProEntry extends StatelessWidget {
  const _ProEntry({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ModuleCard(
      onTap: onTap,
      child: Row(
        children: [
          ModuleBadge(icon: icon, color: AppColors.accentPrimary),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                Text(
                  subtitle,
                  style: TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
          const Icon(Icons.chevron_right, color: AppColors.accentPrimary),
        ],
      ),
    );
  }
}
