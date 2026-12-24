import 'package:flutter_test/flutter_test.dart';
import 'package:pokou/features/groups/data/group_model.dart';
import 'package:pokou/features/status/data/status_model.dart';

Map<String, dynamic> _feed({bool verified = false, String? badge}) => {
  'user_id': 7,
  'display_name': 'Boutique Mensah',
  'is_verified': verified,
  'badge': badge,
  'statuses': <Map<String, dynamic>>[],
};

void main() {
  group('Booster un statut : réservé à Pokou certifié Pro', () {
    test('un compte Pro certifié peut booster', () {
      final item = StatusFeedItem.fromJson(_feed(verified: true, badge: 'PRO'));
      expect(item.isPro, isTrue);
    });

    test('un compte certifié simple (rosette) ne le peut pas', () {
      final item = StatusFeedItem.fromJson(
        _feed(verified: true, badge: 'CERTIFIED'),
      );
      expect(item.isPro, isFalse);
    });

    test('un compte sans badge ne le peut pas', () {
      expect(StatusFeedItem.fromJson(_feed()).isPro, isFalse);
    });
  });

  group('Groupe de communauté', () {
    Map<String, dynamic> group(Map<String, dynamic> extra) => {
      'id': 3,
      'name': 'Annonces',
      'created_by': 1,
      'member_count': 186,
      ...extra,
    };

    test('lit le nom de la communauté et le réglage des réponses privées', () {
      final g = Group.fromJson(
        group({
          'community_id': 9,
          'community_name': 'Parents des Flamboyants',
          'community_private_replies': false,
          'is_announcement': true,
        }),
      );
      expect(g.communityName, 'Parents des Flamboyants');
      expect(g.communityPrivateReplies, isFalse);
      expect(g.isAnnouncement, isTrue);
    });

    test('un groupe sans communauté garde le réglage par défaut', () {
      final g = Group.fromJson(group({}));
      expect(g.communityName, isNull);
      expect(g.communityPrivateReplies, isTrue);
    });
  });
}
