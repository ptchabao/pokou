import '../../../core/time/server_time.dart';
import 'channel_model.dart';

/// Évolution des abonnés sur une période (arrivées, départs, solde).
class ChannelFollowerChange {
  const ChannelFollowerChange({
    required this.gained,
    required this.lost,
    required this.net,
  });

  final int gained;
  final int lost;
  final int net;

  factory ChannelFollowerChange.fromJson(Map<String, dynamic>? json) =>
      ChannelFollowerChange(
        gained: json?['gained'] as int? ?? 0,
        lost: json?['lost'] as int? ?? 0,
        net: json?['net'] as int? ?? 0,
      );
}

/// Une publication dans le tableau de bord : un extrait et ses compteurs.
class ChannelPostStats {
  const ChannelPostStats({
    required this.id,
    required this.excerpt,
    required this.hasMedia,
    required this.createdAt,
    required this.viewCount,
    required this.reactionCount,
  });

  final String id;
  final String? excerpt;
  final bool hasMedia;
  final DateTime createdAt;
  final int viewCount;
  final int reactionCount;

  factory ChannelPostStats.fromJson(Map<String, dynamic> json) =>
      ChannelPostStats(
        id: json['id'] as String,
        excerpt: json['excerpt'] as String?,
        hasMedia: json['has_media'] as bool? ?? false,
        createdAt: parseServerTime(json['created_at'] as String),
        viewCount: json['view_count'] as int? ?? 0,
        reactionCount: json['reaction_count'] as int? ?? 0,
      );
}

/// Le tableau de bord d'une chaîne (api channels.py::channel_stats).
class ChannelStats {
  const ChannelStats({
    required this.followerCount,
    required this.followers7d,
    required this.followers30d,
    required this.postCount,
    required this.totalViews,
    required this.averageViews,
    required this.totalReactions,
    required this.reactionsByEmoji,
    required this.topPosts,
    required this.recentPosts,
  });

  final int followerCount;
  final ChannelFollowerChange followers7d;
  final ChannelFollowerChange followers30d;
  final int postCount;
  final int totalViews;
  final double averageViews;
  final int totalReactions;
  final List<({String emoji, int count})> reactionsByEmoji;
  final List<ChannelPostStats> topPosts;
  final List<ChannelPostStats> recentPosts;

  static List<ChannelPostStats> _posts(Object? raw) => [
    for (final item in (raw as List?) ?? const [])
      ChannelPostStats.fromJson(item as Map<String, dynamic>),
  ];

  factory ChannelStats.fromJson(Map<String, dynamic> json) => ChannelStats(
    followerCount: json['follower_count'] as int? ?? 0,
    followers7d: ChannelFollowerChange.fromJson(
      json['followers_7d'] as Map<String, dynamic>?,
    ),
    followers30d: ChannelFollowerChange.fromJson(
      json['followers_30d'] as Map<String, dynamic>?,
    ),
    postCount: json['post_count'] as int? ?? 0,
    totalViews: json['total_views'] as int? ?? 0,
    averageViews: (json['average_views'] as num?)?.toDouble() ?? 0,
    totalReactions: json['total_reactions'] as int? ?? 0,
    reactionsByEmoji: [
      for (final item in (json['reactions_by_emoji'] as List?) ?? const [])
        (
          emoji: (item as Map<String, dynamic>)['emoji'] as String,
          count: item['count'] as int? ?? 0,
        ),
    ],
    topPosts: _posts(json['top_posts']),
    recentPosts: _posts(json['recent_posts']),
  );
}

/// Un abonné vu par un admin : un nom (jamais un numéro) et son rôle.
class ChannelFollower {
  const ChannelFollower({
    required this.userId,
    required this.name,
    required this.isAdmin,
  });

  final int userId;
  final String name;
  final bool isAdmin;

  factory ChannelFollower.fromJson(Map<String, dynamic> json) =>
      ChannelFollower(
        userId: json['user_id'] as int,
        name: json['name'] as String? ?? '',
        isAdmin: json['is_admin'] as bool? ?? false,
      );
}

/// Une chaîne qui m'invite à l'administrer.
class ChannelAdminInvitation {
  const ChannelAdminInvitation({required this.id, required this.channel});

  final int id;
  final PokouChannel channel;

  factory ChannelAdminInvitation.fromJson(Map<String, dynamic> json) =>
      ChannelAdminInvitation(
        id: json['id'] as int,
        channel: PokouChannel.fromJson(json['channel'] as Map<String, dynamic>),
      );
}
