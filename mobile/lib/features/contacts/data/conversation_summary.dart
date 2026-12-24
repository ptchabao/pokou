import '../../../core/media/media_repository.dart' show MediaMeta;
import '../../../l10n/app_localizations.dart';
import '../../../core/time/server_time.dart';
import '../../honam/data/courier_invite_message.dart';

/// Aperçu du dernier message d'une conversation — juste de quoi remplir une
/// ligne de la liste (voir GET /conversations, api/app/routes/conversations.py
/// ::_last_message_payload), pas le message complet.
class ConversationPreview {
  ConversationPreview({
    required this.messageId,
    required this.messageType,
    required this.content,
    required this.createdAt,
    required this.senderId,
    required this.senderName,
    required this.isMine,
    this.encrypted = false,
  });

  final String messageId;
  final String messageType;
  final String? content;
  final DateTime createdAt;
  final int senderId;
  final String? senderName;
  final bool isMine;

  /// Le dernier message est chiffré, donc `content` est vide — le serveur ne
  /// pouvait pas le lire. Le clair se retrouve dans le cache local, où il a
  /// déjà été déchiffré (voir localContent).
  final bool encrypted;

  /// Texte déchiffré retrouvé dans le cache local, posé après coup.
  ///
  /// Hors du constructeur à dessein : il ne vient pas du réseau, et le
  /// mélanger à `content` ferait perdre la trace de qui a produit quoi.
  String? localContent;

  factory ConversationPreview.fromJson(Map<String, dynamic> json) =>
      ConversationPreview(
        messageId: json['id'] as String,
        messageType: json['message_type'] as String? ?? 'TEXT',
        content: json['content'] as String?,
        createdAt: parseServerTime(json['created_at'] as String),
        senderId: json['sender_id'] as int,
        senderName: json['sender_name'] as String?,
        isMine: json['is_mine'] as bool? ?? false,
        encrypted: json['encrypted'] as bool? ?? false,
      );

  /// Libellé affichable dans la liste — un média sans légende doit dire CE
  /// QUE C'EST (WhatsApp affiche « 📷 Photo », jamais une ligne vide).
  String displayTextOf(L l) {
    final text = _rawTextOf(l);
    // Une invitation coursier Honam se résume à sa carte, pas au marqueur
    // et au lien qu'elle transporte.
    return courierInvitePreviewOf(l, text) ?? text;
  }

  String _rawTextOf(L l) {
    // Un sondage se reconnaît à son pictogramme, puis à sa question — en
    // clair (discussion à deux) ou déchiffrée dans le cache (groupe). Sans
    // question lisible, « Sondage ».
    if (messageType == 'POLL') {
      final question = [content, if (encrypted) localContent]
          .whereType<String>()
          .map((text) => text.trim())
          .where((text) => text.isNotEmpty)
          .firstOrNull;
      return question == null ? l.mediaPoll : l.groupPollPreview(question);
    }
    if (content != null && content!.trim().isNotEmpty) return content!;

    // Message chiffré : le serveur n'a rien pu envoyer, mais l'appareil a
    // déjà déchiffré ce message et le garde en clair dans son cache. Sans
    // ce rattrapage, la liste d'accueil afficherait une ligne blanche pour
    // chaque conversation chiffrée — visuellement, la fonctionnalité aurait
    // l'air cassée alors qu'elle marche.
    if (encrypted) {
      final local = localContent;
      if (local != null && local.trim().isNotEmpty) return local;
      // Pas encore en cache (message reçu pendant que l'app était fermée) :
      // on dit CE QUE C'EST plutôt que de laisser vide.
      if (messageType == 'TEXT')
        return content?.trim().isNotEmpty == true ? content! : l.mediaMessage;
    }

    return switch (messageType) {
      'IMAGE' => l.mediaPhoto,
      'VIDEO' => l.mediaVideo,
      'AUDIO' => l.mediaVoiceNote,
      'DOCUMENT' => l.mediaDocument,
      'LOCATION' => l.mediaLocation,
      'CONTACT' => l.mediaSharedContact,
      'POLL' => l.mediaPoll,
      'EVENT' => l.mediaEvent,
      // Un appel terminé est désormais un message du fil : sans cette
      // ligne, la dernière activité d'une conversation où l'on vient de se
      // parler s'afficherait VIDE dans la liste d'accueil.
      'CALL' => l.mediaCall,
      'STICKER' => l.mediaSticker,
      _ => '',
    };
  }
}

/// Une ligne de l'écran d'accueil — un contact (1:1) ou un groupe, mélangés
/// dans une seule liste déjà triée par le serveur (épinglées d'abord, puis
/// activité). Voir GET /conversations pour la forme exacte.
class ConversationSummary {
  const ConversationSummary({
    required this.kind,
    required this.id,
    required this.name,
    this.communityName,
    this.communityId,
    this.communityAvatar,
    this.isAnnouncement = false,
    required this.avatar,
    required this.isPinned,
    required this.isMuted,
    required this.isArchived,
    this.isFavorite = false,
    this.proofMode = false,
    this.priorityTag,
    required this.isUnknownContact,
    required this.contactUserId,
    required this.lastMessage,
    required this.unreadCount,
    this.groupCount = 0,
    this.isVerified = false,
    this.badge,
    this.isBot = false,
  });

  final String kind; // contact | group | community
  /// Id du Contact/GroupMember réglable (pin/archive/mute), ou null pour un
  /// inconnu qui m'a écrit sans avoir de ligne Contact de mon côté — voir
  /// `is_unknown_contact`.
  final int? id;
  final String name;
  final String? communityName;

  /// Groupe d'une communauté (maquette COM-1) : sa communauté, son avatar
  /// CARRÉ, et s'il s'agit de son groupe Annonces.
  final int? communityId;
  final MediaMeta? communityAvatar;
  final bool isAnnouncement;
  final MediaMeta? avatar;
  final bool isPinned;
  final bool isMuted;
  final bool isArchived;

  /// Dans le filtre « Favoris » — un choix de MA liste, que les autres ne
  /// voient pas.
  final bool isFavorite;

  /// Le mode preuve est actif dans cette discussion : la ligne de la liste
  /// porte la puce « Mode preuve ».
  final bool proofMode;

  /// L'étiquette que j'ai posée sur ce contact (BUSINESS, CLIENT…), ou
  /// `null`. Conversations à deux seulement.
  final String? priorityTag;

  /// Personne qui m'a écrit sans figurer dans mon carnet — façon WhatsApp,
  /// elle apparaît quand même. Le client ne doit pas proposer les actions
  /// habituelles (épingler/archiver/muter) tant que cette ligne n'existe pas.
  final bool isUnknownContact;

  /// Compte certifié — une propriété du COMPTE, servie par l'API sous un nom
  /// neutre (voir api/app/utils/identity.py). Toujours `false` pour un
  /// groupe ou une communauté : ce ne sont pas des personnes.
  final bool isVerified;

  /// La FORME du badge : "PRO" (hexagone) ou "CERTIFIED" (rosette).
  final String? badge;

  bool get isProBadge => badge == 'PRO';

  /// Le bot d'une entreprise (Pokou Business) — ni « inconnu » à ajouter,
  /// ni conversation chiffrée.
  final bool isBot;
  final int? contactUserId; // uniquement kind == "contact"
  final ConversationPreview? lastMessage;
  final int unreadCount;

  /// Nombre de groupes, pour `kind == 'community'` uniquement.
  ///
  /// Les groupes d'une communauté ne figurent PAS séparément dans la liste :
  /// les afficher aux deux endroits montrerait la même conversation deux
  /// fois, et on n'ouvrirait jamais une communauté dont on voit déjà tous
  /// les groupes au-dessus. Ce compte est ce qui remplace leur absence.
  final int groupCount;

  bool get isCommunity => kind == 'community';

  /// Le titre de la ligne. Annonces porte le nom de SA COMMUNAUTÉ (COM-1 :
  /// « Parents des Flamboyants », puis « Annonces · … ») ; un autre groupe
  /// de communauté garde le sien, la communauté s'écrit en dessous.
  String get displayName =>
      isAnnouncement && communityName != null ? communityName! : name;

  factory ConversationSummary.fromJson(Map<String, dynamic> json) {
    final avatarJson = json['avatar'] as Map<String, dynamic>?;
    final lastMessageJson = json['last_message'] as Map<String, dynamic>?;
    return ConversationSummary(
      kind: json['kind'] as String? ?? 'contact',
      id: json['id'] as int?,
      // Nom de repli : le serveur en fournit toujours un, cette branche ne
      // sert qu'à ne pas planter sur une charge utile abîmée.
      name: json['name'] as String? ?? '',
      communityName: json['community_name'] as String?,
      communityId: json['community_id'] as int?,
      communityAvatar: json['community_avatar'] != null
          ? MediaMeta.fromJson(json['community_avatar'] as Map<String, dynamic>)
          : null,
      isAnnouncement: json['is_announcement'] as bool? ?? false,
      avatar: avatarJson != null ? MediaMeta.fromJson(avatarJson) : null,
      isPinned: json['is_pinned'] as bool? ?? false,
      isMuted: json['is_muted'] as bool? ?? false,
      isArchived: json['is_archived'] as bool? ?? false,
      isFavorite: json['is_favorite'] as bool? ?? false,
      proofMode: json['proof_mode'] as bool? ?? false,
      priorityTag: json['priority_tag'] as String?,
      isUnknownContact: json['is_unknown_contact'] as bool? ?? false,
      isVerified: json['is_verified'] as bool? ?? false,
      badge: json['badge'] as String?,
      isBot: json['is_bot'] as bool? ?? false,
      contactUserId: json['contact_user_id'] as int?,
      lastMessage: lastMessageJson != null
          ? ConversationPreview.fromJson(lastMessageJson)
          : null,
      unreadCount: json['unread_count'] as int? ?? 0,
      groupCount: json['group_count'] as int? ?? 0,
    );
  }
}
