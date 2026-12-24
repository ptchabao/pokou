/// Les réponses de `/parental` : jamais un message, jamais une date de
/// naissance — seulement l'état de l'accompagnement.
library;

import '../../../core/time/server_time.dart';

/// Les réglages qu'un parent pose sur le compte d'un mineur.
class ParentalSettings {
  const ParentalSettings({
    this.whoCanContact = 'CONTACTS',
    this.allowGroups = true,
    this.showProfile = true,
    this.allowStatuses = true,
    this.allowGriot = true,
    this.allowBaba = true,
  });

  /// `CONTACTS` (ses contacts ; les autres attendent l'accord du parent) ou
  /// `APPROVED` (seulement les contacts approuvés un par un).
  final String whoCanContact;
  final bool allowGroups;
  final bool showProfile;
  final bool allowStatuses;
  final bool allowGriot;
  final bool allowBaba;

  bool get approvedOnly => whoCanContact == 'APPROVED';

  factory ParentalSettings.fromJson(Map<String, dynamic>? json) {
    if (json == null) return const ParentalSettings();
    return ParentalSettings(
      whoCanContact: json['who_can_contact'] as String? ?? 'CONTACTS',
      allowGroups: json['allow_groups'] as bool? ?? true,
      showProfile: json['show_profile'] as bool? ?? true,
      allowStatuses: json['allow_statuses'] as bool? ?? true,
      allowGriot: json['allow_griot'] as bool? ?? true,
      allowBaba: json['allow_baba'] as bool? ?? true,
    );
  }

  Map<String, dynamic> toJson() => {
    'who_can_contact': whoCanContact,
    'allow_groups': allowGroups,
    'show_profile': showProfile,
    'allow_statuses': allowStatuses,
    'allow_griot': allowGriot,
    'allow_baba': allowBaba,
  };

  ParentalSettings copyWith({
    String? whoCanContact,
    bool? allowGroups,
    bool? showProfile,
    bool? allowStatuses,
    bool? allowGriot,
    bool? allowBaba,
  }) => ParentalSettings(
    whoCanContact: whoCanContact ?? this.whoCanContact,
    allowGroups: allowGroups ?? this.allowGroups,
    showProfile: showProfile ?? this.showProfile,
    allowStatuses: allowStatuses ?? this.allowStatuses,
    allowGriot: allowGriot ?? this.allowGriot,
    allowBaba: allowBaba ?? this.allowBaba,
  );
}

/// La personne qui a voulu écrire au mineur (numéro à demi masqué).
class ParentalOther {
  const ParentalOther({required this.id, this.name, this.phoneMasked});

  final int id;
  final String? name;
  final String? phoneMasked;

  factory ParentalOther.fromJson(Map<String, dynamic> json) => ParentalOther(
    id: json['id'] as int,
    name: json['name'] as String?,
    phoneMasked: json['phone_masked'] as String?,
  );

  String get label => (name != null && name!.trim().isNotEmpty)
      ? name!
      : (phoneMasked ?? '');
}

class ParentalRequestItem {
  const ParentalRequestItem({
    required this.id,
    required this.status,
    required this.other,
    this.createdAt,
  });

  final int id;

  /// `WAITING` (l'enfant n'a pas encore demandé) ou `ASKED` (soumise au parent).
  final String status;
  final ParentalOther other;
  final DateTime? createdAt;

  bool get asked => status == 'ASKED';

  factory ParentalRequestItem.fromJson(Map<String, dynamic> json) =>
      ParentalRequestItem(
        id: json['id'] as int,
        status: json['status'] as String? ?? 'ASKED',
        other: ParentalOther.fromJson(json['other'] as Map<String, dynamic>),
        createdAt: tryParseServerTime(json['created_at']),
      );
}

/// L'état du contrôle parental du compte courant (côté enfant).
class ParentalStatus {
  const ParentalStatus({
    required this.ageGroup,
    required this.required,
    required this.status,
    this.code,
    this.codeExpiresAt,
    this.parentName,
    this.settings = const ParentalSettings(),
    this.requests = const [],
  });

  final String ageGroup;

  /// Un contrôle parental est obligatoire (13 à 17 ans, ou moins de 13 ans).
  final bool required;

  /// `none`, `pending` (un code est affiché) ou `active`.
  final String status;
  final String? code;
  final DateTime? codeExpiresAt;
  final String? parentName;
  final ParentalSettings settings;
  final List<ParentalRequestItem> requests;

  bool get active => status == 'active';
  bool get isChild => ageGroup == 'child';

  /// Un compte qui doit être accompagné et ne l'est pas encore.
  bool get needsParent => required && !active;

  factory ParentalStatus.fromJson(Map<String, dynamic> json) => ParentalStatus(
    ageGroup: json['age_group'] as String? ?? 'unknown',
    required: json['required'] as bool? ?? false,
    status: json['status'] as String? ?? 'none',
    code: json['code'] as String?,
    codeExpiresAt: tryParseServerTime(json['code_expires_at']),
    parentName: json['parent_name'] as String?,
    settings: ParentalSettings.fromJson(
      json['settings'] as Map<String, dynamic>?,
    ),
    requests: [
      for (final r in (json['requests'] as List?) ?? const [])
        ParentalRequestItem.fromJson(r as Map<String, dynamic>),
    ],
  );
}

class ParentalAlertItem {
  const ParentalAlertItem({
    required this.id,
    required this.kind,
    this.detail,
    this.createdAt,
  });

  final int id;

  /// `new_contact`, `new_group`, `name_changed` ou `photo_changed`.
  final String kind;
  final String? detail;
  final DateTime? createdAt;

  factory ParentalAlertItem.fromJson(Map<String, dynamic> json) =>
      ParentalAlertItem(
        id: json['id'] as int,
        kind: json['kind'] as String? ?? '',
        detail: json['detail'] as String?,
        createdAt: tryParseServerTime(json['created_at']),
      );
}

/// Un enfant accompagné, vu par son parent.
class ChildEntry {
  const ChildEntry({
    required this.linkId,
    required this.childId,
    required this.name,
    required this.age,
    required this.ageGroup,
    required this.settings,
    this.since,
    this.alerts = const [],
    this.requests = const [],
  });

  final int linkId;
  final int childId;
  final String? name;
  final int? age;
  final String ageGroup;
  final DateTime? since;
  final ParentalSettings settings;
  final List<ParentalAlertItem> alerts;
  final List<ParentalRequestItem> requests;

  bool get isChild => ageGroup == 'child';

  factory ChildEntry.fromJson(Map<String, dynamic> json) {
    final child = json['child'] as Map<String, dynamic>;
    return ChildEntry(
      linkId: json['link_id'] as int,
      childId: child['id'] as int,
      name: child['name'] as String?,
      age: child['age'] as int?,
      ageGroup: child['age_group'] as String? ?? 'teen',
      since: tryParseServerTime(json['since']),
      settings: ParentalSettings.fromJson(
        json['settings'] as Map<String, dynamic>?,
      ),
      alerts: [
        for (final a in (json['alerts'] as List?) ?? const [])
          ParentalAlertItem.fromJson(a as Map<String, dynamic>),
      ],
      requests: [
        for (final r in (json['requests'] as List?) ?? const [])
          ParentalRequestItem.fromJson(r as Map<String, dynamic>),
      ],
    );
  }
}

/// Ce que le parent voit du code scanné, avant de confirmer.
class PairingPreview {
  const PairingPreview({this.childName, this.age, required this.ageGroup});

  final String? childName;
  final int? age;
  final String ageGroup;

  factory PairingPreview.fromJson(Map<String, dynamic> json) => PairingPreview(
    childName: json['child_name'] as String?,
    age: json['age'] as int?,
    ageGroup: json['age_group'] as String? ?? 'teen',
  );
}
