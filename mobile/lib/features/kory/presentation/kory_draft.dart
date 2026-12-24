import 'package:phone_numbers_parser/phone_numbers_parser.dart';

import '../../groups/data/group_model.dart';

/// Une collecte en cours de création, d'une étape à l'autre (KOR-6, 11,
/// 17 à 19, 23, 24, 8). Rien n'est envoyé au serveur avant la dernière
/// étape : revenir en arrière ne laisse pas de collecte à moitié créée.
class KoryDraft {
  KoryDraft({required this.kind});

  String kind; // CAGNOTTE | COTISATION | TONTINE
  String title = '';
  String? description;
  String? beneficiary;

  /// Objectif (cagnotte), montant par membre (cotisation), mise (tontine).
  int? amount;
  String period = 'MONTHLY';

  /// Clôture (cagnotte), première échéance (cotisation), premier tour
  /// (tontine).
  DateTime? dueAt;

  /// Dernière échéance d'une cotisation ; `null` : sans fin.
  DateTime? endsAt;
  bool amountsVisible = true;
  Group? group;

  /// Les membres concernés (cotisation) ou l'ordre des tours (tontine).
  List<int> memberIds = const [];
  int? deputyId;

  /// Cotisation : ceux qu'on ajoute HORS du groupe (ou sans groupe), dès
  /// l'étape « Membres » (KOR-18 → KOR-11). Ils entrent à la création.
  List<KoryOutsider> outsiders = [];

  /// Cagnotte et cotisation : comptes de réception pour l'Europe.
  List<KoryAccountDraft> accounts = [];

  /// Tontine : DRAW (tirage au sort au démarrage) ou FIXED.
  String drawMode = 'DRAW';

  String nameOf(int userId) =>
      group?.members
          .where((m) => m.userId == userId)
          .firstOrNull
          ?.displayName ??
      '—';
}

/// Un compte de réception pour l'Europe, ajouté pendant la création
/// (maquette Kory 6) : Wero ou IBAN, du collecteur ou d'un relais.
class KoryAccountDraft {
  const KoryAccountDraft({
    required this.method,
    required this.identifier,
    this.relayUserId,
    this.relayName,
  });

  final String method; // WERO | IBAN
  final String identifier;
  final int? relayUserId;
  final String? relayName;

  bool get isIban => method == 'IBAN';
}

/// Quelqu'un ajouté par son compte Pokou ([userId]) ou par son numéro
/// ([phone]), qui recevra un SMS d'invitation (KORY-15).
class KoryOutsider {
  const KoryOutsider.user(this.userId, this.name) : phone = null;
  const KoryOutsider.phone(this.phone, this.name) : userId = null;

  final int? userId;
  final String? phone;
  final String name;

  bool get onPokou => userId != null;

  @override
  bool operator ==(Object other) =>
      other is KoryOutsider && other.userId == userId && other.phone == phone;

  @override
  int get hashCode => Object.hash(userId, phone);
}

/// « +228 » : l'indicatif du pays de l'utilisateur, d'après son propre
/// numéro (« +33 » en France, « +225 » en Côte d'Ivoire). Jamais un pays
/// en dur : le champ s'ouvre sur l'indicatif de celui qui ajoute.
String koryDialPrefix(String? ownPhone) {
  try {
    final parsed = PhoneNumber.parse((ownPhone ?? '').replaceAll(' ', ''));
    return '+${parsed.countryCode} ';
  } catch (_) {
    return '+';
  }
}

/// « +228 91 •• •• 07 » : assez pour reconnaître, pas pour recopier
/// (KORY-15) — l'indicatif est celui du numéro lui-même.
String koryMaskPhone(String phone) {
  final compact = phone.replaceAll(RegExp(r'[^0-9+]'), '');
  try {
    final parsed = PhoneNumber.parse(compact);
    final national = parsed.nsn;
    if (national.length >= 6) {
      return '+${parsed.countryCode} ${national.substring(0, 2)} •• •• '
          '${national.substring(national.length - 2)}';
    }
  } catch (_) {}
  if (compact.length < 8) return phone;
  final tail = compact.substring(compact.length - 8);
  return '${compact.substring(0, compact.length - 8)} '
      '${tail.substring(0, 2)} •• •• ${tail.substring(6)}';
}

/// La `steps`-ième échéance après [start] — le même calcul que le serveur
/// (services/kory/cotisation.py) : un mois sans 31 garde son dernier jour.
DateTime koryAddPeriod(DateTime start, String period, int steps) {
  switch (period) {
    case 'WEEKLY':
      return start.add(Duration(days: 7 * steps));
    case 'BIWEEKLY':
      return start.add(Duration(days: 14 * steps));
  }
  final months = steps * (period == 'QUARTERLY' ? 3 : 1);
  final index = start.month - 1 + months;
  final year = start.year + index ~/ 12;
  final month = index % 12 + 1;
  final lastDay = DateTime(year, month + 1, 0).day;
  return DateTime(
    year,
    month,
    start.day > lastDay ? lastDay : start.day,
    start.hour,
    start.minute,
  );
}
