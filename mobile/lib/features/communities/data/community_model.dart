import '../../../core/media/media_repository.dart' show MediaMeta;
import '../../../core/deeplink/invite_link_parser.dart' show pokouLinkBaseUrl;

MediaMeta? _media(Object? raw) =>
    raw == null ? null : MediaMeta.fromJson(raw as Map<String, dynamic>);

/// Un groupe vu depuis sa communauté — juste ce qu'il faut pour le lister et
/// l'ouvrir. Le détail complet reste `Group` (features/groups).
class CommunityGroup {
  const CommunityGroup({
    required this.id,
    required this.name,
    required this.memberCount,
    required this.isAnnouncement,
    this.avatar,
    this.joinApproval = false,
    this.isMember = false,
    this.myRole,
    this.isMuted = false,
    this.requestPending = false,
    this.creatorName,
    this.contactsInGroup = const [],
  });

  final int id;
  final String name;
  final int memberCount;

  /// Groupe d'annonces de la communauté : tout le monde y lit, seuls les
  /// administrateurs y écrivent.
  final bool isAnnouncement;

  final MediaMeta? avatar;

  /// « sur demande » : un administrateur DU GROUPE valide l'entrée.
  final bool joinApproval;

  /// Suis-je dedans ? Sépare « Tes groupes » des « Autres groupes » (COM-9)
  /// et des « Groupes que tu peux rejoindre » (COM-19).
  final bool isMember;
  final String? myRole;

  /// Annonces seulement : « Notifications des annonces » (COM-23).
  final bool isMuted;

  /// J'ai demandé à entrer, et personne n'a encore répondu.
  final bool requestPending;

  /// Aperçu (COM-21) seulement.
  final String? creatorName;
  final List<String> contactsInGroup;

  bool get canManage => myRole == 'OWNER' || myRole == 'ADMIN';

  factory CommunityGroup.fromJson(Map<String, dynamic> json) => CommunityGroup(
    id: json['id'] as int,
    name: json['name'] as String,
    memberCount: json['member_count'] as int? ?? 0,
    isAnnouncement: json['is_announcement'] as bool? ?? false,
    avatar: _media(json['avatar']),
    joinApproval: json['join_approval'] as bool? ?? false,
    isMember: json['is_member'] as bool? ?? false,
    myRole: json['my_role'] as String?,
    isMuted: json['is_muted'] as bool? ?? false,
    requestPending: json['request_pending'] as bool? ?? false,
    creatorName: json['creator_name'] as String?,
    contactsInGroup: [
      for (final raw in (json['contacts_in_group'] as List<dynamic>? ?? []))
        (raw as Map<String, dynamic>)['display_name'] as String,
    ],
  );
}

/// Communauté — un contenant qui regroupe plusieurs groupes autour d'un même
/// ensemble de personnes. Elle n'a pas de conversation propre : son groupe
/// d'annonces joue ce rôle (voir backend/app/api/v1/communities).
class Community {
  const Community({
    required this.id,
    required this.name,
    required this.memberCount,
    required this.groupCount,
    required this.groups,
    this.description,
    this.avatar,
    this.myRole,
    this.canManage = false,
    this.inviteCode,
    this.createdBy,
    this.creatorName,
    this.createdAt,
    this.adminCount = 0,
    this.announcementGroupId,
    this.isActive = true,
    this.joinApproval = true,
    this.membersProposeGroups = false,
    this.privateReplies = true,
    this.pendingCount = 0,
  });

  final int id;
  final String name;
  final String? description;
  final int memberCount;

  /// Tous les groupes, Annonces compris.
  final int groupCount;

  final List<CommunityGroup> groups;

  final MediaMeta? avatar;
  final String? myRole;

  /// Décidé par le serveur : le client ne déduit pas les droits d'un nom de
  /// rôle qu'il pourrait mal interpréter.
  final bool canManage;

  /// Renvoyé aux seuls administrateurs — `null` signifie « pas de lien » ou
  /// « pas le droit de le voir ».
  final String? inviteCode;

  final int? createdBy;
  final String? creatorName;
  final DateTime? createdAt;
  final int adminCount;
  final int? announcementGroupId;
  final bool isActive;
  final bool joinApproval;
  final bool membersProposeGroups;
  final bool privateReplies;

  /// Nouveaux membres + groupes proposés en attente (administrateurs).
  final int pendingCount;

  bool get isOwner => myRole == 'OWNER';

  /// Les groupes hors Annonces — « Annonces et 4 groupes ».
  int get topicGroupCount =>
      announcementGroupId == null ? groupCount : groupCount - 1;

  /// Le groupe d'annonces, s'il est connu.
  CommunityGroup? get announcements =>
      groups.where((group) => group.isAnnouncement).firstOrNull;

  List<CommunityGroup> get topicGroups =>
      groups.where((group) => !group.isAnnouncement).toList();

  factory Community.fromJson(Map<String, dynamic> json) {
    final groupsJson = json['groups'] as List<dynamic>?;
    return Community(
      id: json['id'] as int,
      name: json['name'] as String,
      description: json['description'] as String?,
      memberCount: json['member_count'] as int? ?? 0,
      groupCount: json['group_count'] as int? ?? (groupsJson?.length ?? 0),
      groups: groupsJson == null
          ? const []
          : groupsJson
                .map(
                  (raw) => CommunityGroup.fromJson(raw as Map<String, dynamic>),
                )
                .toList(),
      avatar: _media(json['avatar']),
      myRole: json['my_role'] as String?,
      canManage: json['can_manage'] as bool? ?? false,
      inviteCode: json['invite_code'] as String?,
      createdBy: json['created_by'] as int?,
      creatorName: json['creator_name'] as String?,
      createdAt: DateTime.tryParse(json['created_at'] as String? ?? ''),
      adminCount: json['admin_count'] as int? ?? 0,
      announcementGroupId: json['announcement_group_id'] as int?,
      isActive: json['is_active'] as bool? ?? true,
      joinApproval: json['join_approval'] as bool? ?? true,
      membersProposeGroups: json['members_propose_groups'] as bool? ?? false,
      privateReplies: json['private_replies'] as bool? ?? true,
      pendingCount: json['pending_count'] as int? ?? 0,
    );
  }
}

/// Ce qu'on voit avant d'accepter une invitation (COM-18) : nom,
/// description, créateur, groupes. Jamais les membres.
class CommunityInvitePreview {
  const CommunityInvitePreview({
    required this.id,
    required this.name,
    required this.memberCount,
    required this.groupCount,
    required this.alreadyMember,
    this.description,
    this.avatar,
    this.creatorName,
    this.groups = const [],
    this.requestStatus,
  });

  final int id;
  final String name;
  final String? description;
  final int memberCount;
  final int groupCount;
  final bool alreadyMember;
  final MediaMeta? avatar;
  final String? creatorName;
  final List<CommunityGroup> groups;

  /// PENDING, APPROVED, REJECTED — ou `null` sans demande.
  final String? requestStatus;

  factory CommunityInvitePreview.fromJson(Map<String, dynamic> json) =>
      CommunityInvitePreview(
        id: json['id'] as int,
        name: json['name'] as String,
        description: json['description'] as String?,
        memberCount: json['member_count'] as int? ?? 0,
        groupCount: json['group_count'] as int? ?? 0,
        alreadyMember: json['already_member'] as bool? ?? false,
        avatar: _media(json['avatar']),
        creatorName: json['creator_name'] as String?,
        groups: [
          for (final raw in (json['groups'] as List<dynamic>? ?? []))
            CommunityGroup.fromJson(raw as Map<String, dynamic>),
        ],
        requestStatus: json['request_status'] as String?,
      );
}

/// Un membre vu par un administrateur (COM-14) : numéro MASQUÉ, rôle, et
/// les groupes de la communauté où il est.
class CommunityMemberEntry {
  const CommunityMemberEntry({
    required this.userId,
    required this.displayName,
    required this.role,
    required this.joinedAt,
    this.phoneMasked,
    this.groups = const [],
  });

  final int userId;
  final String displayName;
  final String role;
  final DateTime joinedAt;
  final String? phoneMasked;
  final List<String> groups;

  bool get isAdmin => role == 'OWNER' || role == 'ADMIN';

  factory CommunityMemberEntry.fromJson(Map<String, dynamic> json) =>
      CommunityMemberEntry(
        userId: json['user_id'] as int,
        displayName: json['display_name'] as String? ?? '',
        role: json['role'] as String? ?? 'MEMBER',
        joinedAt:
            DateTime.tryParse(json['joined_at'] as String? ?? '') ??
            DateTime.now(),
        phoneMasked: json['phone_masked'] as String?,
        groups: [
          for (final g in (json['groups'] as List<dynamic>? ?? [])) g as String,
        ],
      );
}

/// Une demande en attente (COM-13) : une personne, ou un groupe proposé.
class CommunityRequest {
  const CommunityRequest({
    required this.id,
    required this.name,
    required this.createdAt,
    this.isGroup = false,
    this.memberCount = 0,
    this.proposedBy,
    this.avatar,
  });

  final String id;
  final String name;
  final DateTime createdAt;
  final bool isGroup;
  final int memberCount;
  final String? proposedBy;
  final MediaMeta? avatar;

  factory CommunityRequest.member(Map<String, dynamic> json) =>
      CommunityRequest(
        id: json['id'] as String,
        name: json['display_name'] as String? ?? '',
        createdAt:
            DateTime.tryParse(json['created_at'] as String? ?? '') ??
            DateTime.now(),
      );

  factory CommunityRequest.group(Map<String, dynamic> json) =>
      CommunityRequest(
        id: json['id'] as String,
        name: json['name'] as String? ?? '',
        isGroup: true,
        memberCount: json['member_count'] as int? ?? 0,
        proposedBy: json['proposed_by_name'] as String?,
        avatar: _media(json['avatar']),
        createdAt:
            DateTime.tryParse(json['created_at'] as String? ?? '') ??
            DateTime.now(),
      );
}

class CommunityRequests {
  const CommunityRequests({required this.members, required this.groups});

  final List<CommunityRequest> members;
  final List<CommunityRequest> groups;
}

/// Le lien d'une communauté : « pokou.app/c/F7k2Qa ».
String communityInviteLinkFor(String code) => '$pokouLinkBaseUrl/c/$code';

String communityInviteCodeFrom(String input) {
  final trimmed = input.trim();
  const marker = '/c/';
  final index = trimmed.indexOf(marker);
  if (index == -1) return trimmed;
  return trimmed.substring(index + marker.length).split(RegExp(r'[/?#]')).first;
}
