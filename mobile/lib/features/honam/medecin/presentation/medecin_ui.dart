import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/api/api_exceptions.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../l10n/app_localizations.dart';
import '../data/medecin_models.dart';

/// Le jade de Honam Médecin (maquette du 16 déc., accordé au bleu-vert de
/// Tinda) et sa teinte claire des créneaux libres.
abstract final class MedecinColors {
  static const jade = Color(0xFF1B7F6E);
  static Color get jadeTint =>
      AppColors.isDark ? const Color(0xFF1E3A35) : const Color(0xFFE3F2EE);
  static Color get phoneTint =>
      AppColors.isDark ? const Color(0xFF3A3220) : const Color(0xFFFBF0D3);
  static Color get blockedTint =>
      AppColors.isDark ? const Color(0xFF2C2A28) : const Color(0xFFECE7E1);
}

String medecinSpecialty(L l, String code) => switch (code) {
  'GENERALIST' => l.medecinSpecGeneralist,
  'PEDIATRICIAN' => l.medecinSpecPediatrician,
  'GYNECOLOGIST' => l.medecinSpecGynecologist,
  'DENTIST' => l.medecinSpecDentist,
  'OPHTHALMOLOGIST' => l.medecinSpecOphthalmologist,
  'CARDIOLOGIST' => l.medecinSpecCardiologist,
  'DERMATOLOGIST' => l.medecinSpecDermatologist,
  'ENT' => l.medecinSpecEnt,
  _ => l.medecinSpecOther,
};

/// Les filtres de la recherche (maquette Rendez-vous 1).
const medecinFilterSpecialties = [
  'GENERALIST',
  'PEDIATRICIAN',
  'GYNECOLOGIST',
  'DENTIST',
];

String _locale(BuildContext context) =>
    Localizations.localeOf(context).toLanguageTag();

String _capitalized(String text) =>
    text.isEmpty ? text : text[0].toUpperCase() + text.substring(1);

/// « Mardi 15 décembre ».
String medecinDay(BuildContext context, DateTime local) {
  try {
    return _capitalized(
      DateFormat('EEEE d MMMM', _locale(context)).format(local),
    );
  } catch (_) {
    return DateFormat('d/M').format(local);
  }
}

/// « Mar. 15 déc. ».
String medecinShortDay(BuildContext context, DateTime local) {
  try {
    return _capitalized(
      DateFormat('EEE d MMM', _locale(context)).format(local),
    );
  } catch (_) {
    return DateFormat('d/M').format(local);
  }
}

/// « 9 h 30 » en français, « 09:30 » ailleurs.
String medecinTime(BuildContext context, DateTime local) {
  if (Localizations.localeOf(context).languageCode == 'fr') {
    return '${local.hour} h${local.minute == 0 ? '' : ' ${local.minute.toString().padLeft(2, '0')}'}';
  }
  return DateFormat.Hm(_locale(context)).format(local);
}

/// « Mardi 15 décembre · 9 h 30 ».
String medecinWhen(BuildContext context, DateTime local) =>
    '${medecinDay(context, local)} · ${medecinTime(context, local)}';

/// Le prix de la consultation dans la monnaie du cabinet.
String medecinPrice(int amount, String currency) {
  final digits = NumberFormat.decimalPattern('fr').format(amount);
  return switch (currency) {
    'XOF' || 'XAF' => '$digits FCFA',
    _ => '$digits $currency',
  };
}

/// « SA » pour « Dr Sélom Agbéko ».
String medecinInitials(String name) {
  final words = name
      .replaceFirst(RegExp(r'^Dr\.?\s+', caseSensitive: false), '')
      .split(RegExp(r'\s+'))
      .where((w) => w.isNotEmpty)
      .toList();
  if (words.isEmpty) return '?';
  final first = words.first.characters.first;
  final last = words.length > 1 ? words.last.characters.first : '';
  return (first + last).toUpperCase();
}

/// Le rond aux initiales, sur fond jade clair.
class MedecinAvatar extends StatelessWidget {
  const MedecinAvatar(this.name, {super.key, this.size = 44});

  final String name;
  final double size;

  @override
  Widget build(BuildContext context) => Container(
    width: size,
    height: size,
    alignment: Alignment.center,
    decoration: BoxDecoration(
      color: MedecinColors.jadeTint,
      shape: BoxShape.circle,
    ),
    child: Text(
      medecinInitials(name),
      style: TextStyle(
        fontWeight: FontWeight.w700,
        fontSize: size * 0.32,
        color: MedecinColors.jade,
      ),
    ),
  );
}

/// Une pastille de créneau (« Mar. 9 h 30 »).
class MedecinSlotChip extends StatelessWidget {
  const MedecinSlotChip({
    super.key,
    required this.label,
    required this.onTap,
    this.selected = false,
  });

  final String label;
  final VoidCallback onTap;
  final bool selected;

  @override
  Widget build(BuildContext context) => Material(
    color: selected ? MedecinColors.jade : MedecinColors.jadeTint,
    borderRadius: BorderRadius.circular(10),
    child: InkWell(
      borderRadius: BorderRadius.circular(10),
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        child: Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: 13.5,
            color: selected ? Colors.white : MedecinColors.jade,
          ),
        ),
      ),
    ),
  );
}

/// La ligne « spécialité · quartier, distance · prix » d'une fiche.
String medecinDoctorLine(L l, MedecinDoctor d) => [
  medecinSpecialty(l, d.specialty),
  ?(d.quarter ?? (d.city.isEmpty ? null : d.city)),
  if (d.distanceKm != null)
    l.medecinDistanceKm(d.distanceKm!.toStringAsFixed(1)),
  if (d.price != null) medecinPrice(d.price!, d.currency),
].join(' · ');

/// Le message d'un refus du serveur, ou un message général.
String medecinError(L l, Object error) {
  if (error is ApiException) {
    if (error.code == 'too_late') return l.medecinTooLate;
    if (error.statusCode == 409) return l.medecinSlotTaken;
  }
  return l.medecinActionFailed;
}

void medecinToast(BuildContext context, String text) =>
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));
