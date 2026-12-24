import '../../../core/time/server_time.dart';

/// Le dossier à reprendre (COU-28 à COU-33 pour le coursier, OFF-17 à OFF-22
/// pour la pharmacie) : le support revoit chaque pièce à part, le candidat ne
/// reprend que les points signalés (HON-59, HON-60).
enum DossierAudience {
  courier('/honam/courier/dossier'),
  pharmacy('/honam/pharmacy/dossier');

  const DossierAudience(this.path);

  /// Le préfixe des routes du serveur.
  final String path;

  /// Le coursier se tutoie ; la pharmacie se vouvoie.
  bool get isCourier => this == courier;
}

/// Un point du dossier : une pièce refusée ou un document demandé, ou
/// renvoyé et en cours de revérification.
class DossierPoint {
  const DossierPoint({
    required this.code,
    required this.state,
    this.requested = false,
    this.reasonCode,
    this.message,
    this.requestReason,
    this.hasFile = false,
    this.hasBack = false,
    this.docType,
    this.validUntil,
    this.holderName,
  });

  /// SELFIE | ID | LICENSE (coursier) ; AUTHORIZATION | ORDER_REGISTRATION
  /// (pharmacie).
  final String code;

  /// REFUSED | REQUESTED | SUBMITTED (renvoyé, à revérifier).
  final String state;
  final bool requested;

  /// ILLEGIBLE | EXPIRED | NAME_MISMATCH | INCOMPLETE | OTHER
  final String? reasonCode;

  /// Le message du support sur cette pièce.
  final String? message;

  /// La raison du document demandé.
  final String? requestReason;

  /// Le candidat a déjà fourni le nouveau fichier (le point est « traité »).
  final bool hasFile;
  final bool hasBack;
  final String? docType;
  final DateTime? validUntil;
  final String? holderName;

  bool get refused => state == 'REFUSED';
  bool get isRequested => state == 'REQUESTED';

  /// Ce point attend encore une action du candidat.
  bool get isOpen => refused || isRequested;

  /// Le point est traité : il a son nouveau fichier (le verso aussi pour le
  /// permis).
  bool get treated => hasFile && (code != 'LICENSE' || hasBack);

  factory DossierPoint.fromJson(Map<String, dynamic> json) => DossierPoint(
    code: json['code'] as String,
    state: json['state'] as String? ?? 'REFUSED',
    requested: json['requested'] as bool? ?? false,
    reasonCode: json['reason_code'] as String?,
    message: json['message'] as String?,
    requestReason: json['request_reason'] as String?,
    hasFile: json['has_file'] as bool? ?? false,
    hasBack: json['has_back'] as bool? ?? false,
    docType: json['doc_type'] as String?,
    validUntil: DateTime.tryParse(json['valid_until'] as String? ?? ''),
    holderName: json['holder_name'] as String?,
  );
}

class HonamDossier {
  const HonamDossier({
    required this.open,
    required this.points,
    required this.items,
    this.validated = const [],
    this.reviewedAt,
    this.dueAt,
    this.message,
    this.reviewHours = 48,
    this.reviewDueAt,
    this.status,
    this.transport,
  });

  /// Des points attendent le candidat.
  final bool open;
  final int points;
  final List<DossierPoint> items;

  /// Les pièces déjà validées (« Déjà validé »).
  final List<String> validated;

  /// La date de la vérification du support, et l'échéance du dossier.
  final DateTime? reviewedAt;
  final DateTime? dueAt;
  final String? message;

  /// La revérification après un renvoi : « sous 48 h ».
  final int reviewHours;
  final DateTime? reviewDueAt;
  final String? status;
  final String? transport;

  /// Les points encore à traiter, dans l'ordre du dossier.
  List<DossierPoint> get openItems => [
    for (final item in items)
      if (item.isOpen) item,
  ];

  factory HonamDossier.fromJson(Map<String, dynamic> json) => HonamDossier(
    open: json['open'] as bool? ?? false,
    points: (json['points'] as num?)?.toInt() ?? 0,
    items: [
      for (final item in (json['items'] as List? ?? const []))
        DossierPoint.fromJson(item as Map<String, dynamic>),
    ],
    validated: [
      for (final code in (json['validated'] as List? ?? const []))
        code as String,
    ],
    reviewedAt: tryParseServerTime(json['reviewed_at']),
    dueAt: tryParseServerTime(json['due_at']),
    message: json['message'] as String?,
    reviewHours: (json['review_hours'] as num?)?.toInt() ?? 48,
    reviewDueAt: tryParseServerTime(json['review_due_at']),
    status: json['status'] as String?,
    transport: json['transport'] as String?,
  );
}
