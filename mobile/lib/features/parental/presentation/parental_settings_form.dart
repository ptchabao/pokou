import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_radius.dart';
import '../../../l10n/app_localizations.dart';
import '../data/parental_models.dart';

/// Les réglages d'un mineur (maquette p.96, écran 4) : qui peut lui écrire,
/// la confidentialité, les services ouverts. Avant 13 ans, le compte est géré
/// par le parent : messages et appels seulement, avec les seuls contacts
/// approuvés — les réglages qui ne s'appliquent pas ne sont pas montrés.
class ParentalSettingsForm extends StatelessWidget {
  const ParentalSettingsForm({
    super.key,
    required this.value,
    required this.onChanged,
    required this.isChild,
  });

  final ParentalSettings value;
  final ValueChanged<ParentalSettings> onChanged;

  /// Moins de 13 ans.
  final bool isChild;

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (!isChild) ...[
          _Group(
            title: l.parWho,
            children: [
              _Choice(
                selected: !value.approvedOnly,
                title: l.parWhoContacts,
                subtitle: l.parWhoContactsSub,
                onTap: () =>
                    onChanged(value.copyWith(whoCanContact: 'CONTACTS')),
              ),
              _Choice(
                selected: value.approvedOnly,
                title: l.parWhoApproved,
                onTap: () =>
                    onChanged(value.copyWith(whoCanContact: 'APPROVED')),
              ),
            ],
          ),
          _Group(
            title: l.parPrivacy,
            children: [
              _Toggle(
                title: l.parGroups,
                subtitle: l.parGroupsSub,
                value: value.allowGroups,
                onChanged: (v) => onChanged(value.copyWith(allowGroups: v)),
              ),
              _Toggle(
                title: l.parProfile,
                subtitle: l.parProfileSub,
                value: value.showProfile,
                onChanged: (v) => onChanged(value.copyWith(showProfile: v)),
              ),
            ],
          ),
        ] else
          _Group(
            title: l.parPrivacy,
            children: [
              _Toggle(
                title: l.parProfile,
                subtitle: l.parProfileSub,
                value: value.showProfile,
                onChanged: (v) => onChanged(value.copyWith(showProfile: v)),
              ),
            ],
          ),
        _Group(
          title: l.parServices,
          children: [
            if (!isChild)
              _Toggle(
                title: l.parStatuses,
                value: value.allowStatuses,
                onChanged: (v) => onChanged(value.copyWith(allowStatuses: v)),
              ),
            _Toggle(
              title: l.parGriot,
              value: value.allowGriot,
              onChanged: (v) => onChanged(value.copyWith(allowGriot: v)),
            ),
            if (!isChild)
              _Toggle(
                title: l.parBaba,
                value: value.allowBaba,
                onChanged: (v) => onChanged(value.copyWith(allowBaba: v)),
              ),
          ],
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(4, 4, 4, 0),
          child: Text(
            isChild ? l.parChildRule : l.parClosedNote,
            style: TextStyle(fontSize: 12, color: AppColors.textSecondary),
          ),
        ),
      ],
    );
  }
}

class _Group extends StatelessWidget {
  const _Group({required this.title, required this.children});

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 12),
    // Une `Material` (et non un `Container` coloré) : les interrupteurs
    // dessinent leur fond sur la Material la plus proche.
    child: Material(
      color: AppColors.surface,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.lg),
        side: BorderSide(color: AppColors.border),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12, 12, 12, 6),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title.toUpperCase(),
              style: TextStyle(
                fontSize: 11,
                letterSpacing: 0.6,
                fontWeight: FontWeight.w800,
                color: AppColors.accentPrimaryDark,
              ),
            ),
            const SizedBox(height: 6),
            ...children,
          ],
        ),
      ),
    ),
  );
}

class _Choice extends StatelessWidget {
  const _Choice({
    required this.selected,
    required this.title,
    required this.onTap,
    this.subtitle,
  });

  final bool selected;
  final String title;
  final String? subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 8),
    child: Semantics(
      inMutuallyExclusiveGroup: true,
      selected: selected,
      child: InkWell(
        borderRadius: BorderRadius.circular(AppRadius.md),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppRadius.md),
            color: selected ? AppColors.brandTerracotta100 : null,
            border: Border.all(
              color: selected ? AppColors.accentPrimary : AppColors.border,
              width: selected ? 1.6 : 1,
            ),
          ),
          child: Row(
            children: [
              Icon(
                selected
                    ? Icons.radio_button_checked
                    : Icons.radio_button_unchecked,
                color: selected
                    ? AppColors.accentPrimary
                    : AppColors.textSecondary,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    if (subtitle != null)
                      Text(
                        subtitle!,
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
      ),
    ),
  );
}

class _Toggle extends StatelessWidget {
  const _Toggle({
    required this.title,
    required this.value,
    required this.onChanged,
    this.subtitle,
  });

  final String title;
  final String? subtitle;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) => SwitchListTile(
    contentPadding: EdgeInsets.zero,
    dense: true,
    value: value,
    onChanged: onChanged,
    title: Text(
      title,
      style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
    ),
    subtitle: subtitle == null
        ? null
        : Text(subtitle!, style: const TextStyle(fontSize: 12)),
  );
}
