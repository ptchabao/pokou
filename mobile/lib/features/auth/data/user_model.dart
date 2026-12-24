import '../../../core/media/media_repository.dart' show MediaMeta;
import '../../../core/time/server_time.dart';

class PokouUser {
  const PokouUser({
    required this.id,
    this.email,
    this.phone,
    this.fullName,
    this.about,
    required this.plan,
    this.avatarMediaId,
    this.avatar,
    this.products = const [],
    this.sharedMedia = const [],
    this.sharedLinks = const [],
    this.isVerified = false,
    this.badge,
    this.isCertificationPending = false,
    this.isCertifiedSeller = false,
    this.certifiedSellerUntil,
    this.ageGroup = 'unknown',
    this.needsBirthDate = false,
    this.canCorrectBirthDate = false,
  });

  final int id;
  final String? email;
  final String? phone;
  final String? fullName;
  final String? about;
  final String plan;
  final int? avatarMediaId;
  final MediaMeta? avatar;
  final List<Map<String, dynamic>> products;
  final List<Map<String, dynamic>> sharedMedia;
  final List<String> sharedLinks;
  final bool isVerified;

  /// La forme du badge : "PRO" (hexagone) ou "CERTIFIED" (rosette).
  final String? badge;
  final bool isCertificationPending;

  /// Vendeur vérifié du Marché — distinct de [isVerified], le ✓ d'identité.
  /// C'est ce statut que pose l'approbation du dossier ouvert depuis
  /// « Vérifier mon compte ».
  final bool isCertifiedSeller;
  final DateTime? certifiedSellerUntil;

  /// La tranche d'âge calculée par le serveur : `unknown` (compte ancien sans
  /// date de naissance), `adult`, `teen` (13 à 17 ans) ou `child` (moins de
  /// 13 ans). La date de naissance, elle, n'est jamais envoyée à l'appli.
  final String ageGroup;

  /// Vrai tant que la date de naissance manque : elle est demandée avant
  /// d'ouvrir un module réservé aux 18 ans.
  final bool needsBirthDate;

  /// Une seule correction de la date est permise ; ensuite, le support.
  final bool canCorrectBirthDate;

  factory PokouUser.fromJson(Map<String, dynamic> json) {
    final avatarJson = json['avatar'] as Map<String, dynamic>?;
    return PokouUser(
      id: json['id'] as int,
      email: json['email'] as String?,
      phone: json['phone'] as String?,
      fullName: json['full_name'] as String?,
      about: json['about'] as String?,
      plan: json['plan'] as String? ?? 'free',
      avatarMediaId: json['avatar_media_id'] as int?,
      avatar: avatarJson != null ? MediaMeta.fromJson(avatarJson) : null,
      products: ((json['products'] as List?) ?? const [])
          .cast<Map<String, dynamic>>(),
      sharedMedia: ((json['shared_media'] as List?) ?? const [])
          .cast<Map<String, dynamic>>(),
      sharedLinks: ((json['shared_links'] as List?) ?? const []).cast<String>(),
      isVerified: json['is_verified'] as bool? ?? false,
      badge: json['badge'] as String?,
      isCertificationPending:
          json['is_certification_pending'] as bool? ?? false,
      isCertifiedSeller: json['is_certified_seller'] as bool? ?? false,
      certifiedSellerUntil: tryParseServerTime(
        json['certified_seller_until'] as String? ?? '',
      ),
      ageGroup: json['age_group'] as String? ?? 'unknown',
      needsBirthDate: json['needs_birth_date'] as bool? ?? false,
      canCorrectBirthDate: json['can_correct_birth_date'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'email': email,
    'phone': phone,
    'full_name': fullName,
    'about': about,
    'plan': plan,
    'avatar_media_id': avatarMediaId,
    'is_verified': isVerified,
    'badge': badge,
    'is_certification_pending': isCertificationPending,
    'is_certified_seller': isCertifiedSeller,
    'certified_seller_until': certifiedSellerUntil?.toUtc().toIso8601String(),
    'age_group': ageGroup,
    'needs_birth_date': needsBirthDate,
    'can_correct_birth_date': canCorrectBirthDate,
  };

  PokouUser copyWith({
    int? id,
    String? email,
    String? phone,
    String? fullName,
    String? about,
    String? plan,
    int? avatarMediaId,
    MediaMeta? avatar,
    List<Map<String, dynamic>>? products,
    List<Map<String, dynamic>>? sharedMedia,
    List<String>? sharedLinks,
    bool? isVerified,
    String? badge,
    bool? isCertificationPending,
    bool? isCertifiedSeller,
    DateTime? certifiedSellerUntil,
    String? ageGroup,
    bool? needsBirthDate,
    bool? canCorrectBirthDate,
  }) {
    return PokouUser(
      id: id ?? this.id,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      fullName: fullName ?? this.fullName,
      about: about ?? this.about,
      plan: plan ?? this.plan,
      avatarMediaId: avatarMediaId ?? this.avatarMediaId,
      avatar: avatar ?? this.avatar,
      products: products ?? this.products,
      sharedMedia: sharedMedia ?? this.sharedMedia,
      sharedLinks: sharedLinks ?? this.sharedLinks,
      isVerified: isVerified ?? this.isVerified,
      badge: badge ?? this.badge,
      isCertificationPending:
          isCertificationPending ?? this.isCertificationPending,
      isCertifiedSeller: isCertifiedSeller ?? this.isCertifiedSeller,
      certifiedSellerUntil: certifiedSellerUntil ?? this.certifiedSellerUntil,
      ageGroup: ageGroup ?? this.ageGroup,
      needsBirthDate: needsBirthDate ?? this.needsBirthDate,
      canCorrectBirthDate: canCorrectBirthDate ?? this.canCorrectBirthDate,
    );
  }

  bool get isProBadge => badge == 'PRO';

  String get displayName => fullName ?? phone ?? email ?? 'Utilisateur';
}
