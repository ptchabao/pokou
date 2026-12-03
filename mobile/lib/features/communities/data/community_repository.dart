import '../../../core/api/api_client.dart';
import 'community_model.dart';

/// Le lien a déposé une DEMANDE : la communauté approuve ses nouveaux
/// membres, un administrateur doit valider (COM-13).
class CommunityJoinPending implements Exception {
  const CommunityJoinPending(this.communityName);
  final String communityName;
}

/// Le groupe est « sur demande » : ses administrateurs valideront.
class CommunityGroupJoinPending implements Exception {
  const CommunityGroupJoinPending(this.groupName);
  final String groupName;
}

class CommunityRepository {
  CommunityRepository({required ApiClient apiClient}) : _api = apiClient;

  final ApiClient _api;

  /// Voir contacts_repository.dart::listRaw.
  Future<List<dynamic>> listMineRaw() async {
    final response = await _api.get('/communities');
    return response['items'] as List;
  }

  Future<List<Community>> listMine() async => (await listMineRaw())
      .cast<Map<String, dynamic>>()
      .map(Community.fromJson)
      .toList();

  Future<Community> get(int communityId) async {
    final response = await _api.get('/communities/$communityId');
    return Community.fromJson(response as Map<String, dynamic>);
  }

  Future<Community> create({
    required String name,
    String? description,
    int? avatarMediaId,
    List<int> groupIds = const [],
  }) async {
    final response = await _api.post(
      '/communities',
      body: {
        'name': name,
        'description': ?description,
        'avatar_media_id': ?avatarMediaId,
        'group_ids': groupIds,
      },
    );
    return Community.fromJson(response as Map<String, dynamic>);
  }

  Future<Community> update({
    required int communityId,
    String? name,
    String? description,
    int? avatarMediaId,
    bool clearAvatar = false,
    bool? joinApproval,
    bool? membersProposeGroups,
    bool? privateReplies,
  }) async {
    final response = await _api.patch(
      '/communities/$communityId',
      body: {
        'name': ?name,
        'description': ?description,
        'avatar_media_id': ?avatarMediaId,
        if (clearAvatar) 'clear_avatar': true,
        'join_approval': ?joinApproval,
        'members_propose_groups': ?membersProposeGroups,
        'private_replies': ?privateReplies,
      },
    );
    return Community.fromJson(response as Map<String, dynamic>);
  }

  Future<void> deactivate(int communityId) =>
      _api.post('/communities/$communityId/deactivate', body: const {});

  /// Rattache un groupe existant, ou en crée un dans la communauté.
  Future<CommunityGroup> addGroup({
    required int communityId,
    int? groupId,
    String? name,
  }) async {
    final response = await _api.post(
      '/communities/$communityId/groups',
      body: {'group_id': ?groupId, 'name': ?name},
    );
    return CommunityGroup.fromJson(response as Map<String, dynamic>);
  }

  Future<void> removeGroup({required int communityId, required int groupId}) =>
      _api.delete('/communities/$communityId/groups/$groupId');

  /// L'aperçu d'un groupe avant de le rejoindre (COM-21).
  Future<CommunityGroup> previewGroup({
    required int communityId,
    required int groupId,
  }) async {
    final response = await _api.get(
      '/communities/$communityId/groups/$groupId',
    );
    return CommunityGroup.fromJson(response as Map<String, dynamic>);
  }

  /// Lève [CommunityGroupJoinPending] pour un groupe « sur demande ».
  Future<void> joinGroup({
    required int communityId,
    required int groupId,
  }) async {
    final response =
        await _api.post(
              '/communities/$communityId/groups/$groupId/join',
              body: const {},
            )
            as Map<String, dynamic>;
    if (response['pending_approval'] == true) {
      throw CommunityGroupJoinPending(response['name'] as String? ?? '');
    }
  }

  /// Propose un de mes groupes ; vrai s'il est rattaché tout de suite (je
  /// suis administrateur de la communauté), faux s'il attend un admin.
  Future<bool> proposeGroup({
    required int communityId,
    required int groupId,
  }) async {
    final response = await _api.post(
      '/communities/$communityId/proposals',
      body: {'group_id': groupId},
    );
    return response['status'] == 'APPROVED';
  }

  Future<CommunityRequests> requests(int communityId) async {
    final response =
        await _api.get('/communities/$communityId/requests')
            as Map<String, dynamic>;
    return CommunityRequests(
      members: [
        for (final raw in response['members'] as List<dynamic>)
          CommunityRequest.member(raw as Map<String, dynamic>),
      ],
      groups: [
        for (final raw in response['groups'] as List<dynamic>)
          CommunityRequest.group(raw as Map<String, dynamic>),
      ],
    );
  }

  Future<void> decide({
    required int communityId,
    required CommunityRequest request,
    required bool approve,
  }) => _api.post(
    request.isGroup
        ? '/communities/$communityId/proposals/${request.id}'
        : '/communities/$communityId/requests/${request.id}',
    body: {'approve': approve},
  );

  Future<List<CommunityMemberEntry>> members(int communityId) async {
    final response = await _api.get('/communities/$communityId/members');
    return [
      for (final raw in response['items'] as List<dynamic>)
        CommunityMemberEntry.fromJson(raw as Map<String, dynamic>),
    ];
  }

  Future<void> setMemberRole({
    required int communityId,
    required int userId,
    required String role,
  }) => _api.put(
    '/communities/$communityId/members/$userId/role',
    body: {'role': role},
  );

  /// Sert aussi à quitter (en passant son propre userId) — même endpoint,
  /// seule l'autorisation diffère.
  Future<void> removeMember({required int communityId, required int userId}) =>
      _api.delete('/communities/$communityId/members/$userId');

  /// Crée ou réinitialise le lien.
  Future<String> createInviteLink(int communityId) async {
    final response = await _api.post(
      '/communities/$communityId/invite-link',
      body: const {},
    );
    return response['invite_code'] as String;
  }

  Future<void> revokeInviteLink(int communityId) =>
      _api.delete('/communities/$communityId/invite-link');

  Future<CommunityInvitePreview> previewInvite(String code) async {
    final response = await _api.get('/communities/invite/$code');
    return CommunityInvitePreview.fromJson(response as Map<String, dynamic>);
  }

  /// Lève [CommunityJoinPending] quand un administrateur doit valider.
  Future<Community> joinByInvite(String code) async {
    final response =
        await _api.post('/communities/invite/$code/join', body: const {})
            as Map<String, dynamic>;
    if (response['pending_approval'] == true) {
      throw CommunityJoinPending(response['name'] as String? ?? '');
    }
    return Community.fromJson(response);
  }

  /// « Notifications des annonces » (COM-23) : la sourdine du groupe
  /// Annonces, la même que partout ailleurs.
  Future<void> setAnnouncementsMuted({
    required int announcementGroupId,
    required bool muted,
  }) => _api.put(
    '/conversations/mute',
    body: {
      'kind': 'group',
      'id': announcementGroupId,
      // « Toujours » : 100 ans, la durée que le serveur reconnaît.
      'duration_seconds': muted ? 3155760000 : null,
    },
  );

  /// « Signaler la communauté » : le signalement porte sur son groupe
  /// d'annonces, la seule conversation qui parle en son nom.
  Future<void> report({
    required int announcementGroupId,
    required String reason,
  }) => _api.post(
    '/conversations/report',
    body: {'group_id': announcementGroupId, 'reason': reason},
  );
}
