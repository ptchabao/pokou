import '../../../core/api/api_client.dart';
import 'event_content.dart';

/// Où vit un évènement : discussion à deux, ou groupe [groupId].
class EventScope {
  const EventScope.direct() : groupId = null;
  const EventScope.group(int this.groupId);

  final int? groupId;

  bool get isGroup => groupId != null;

  String _base(String messageId) =>
      isGroup ? '/groups/$groupId/messages/$messageId' : '/messages/$messageId';

  /// Un événement `event:rsvp` concerne-t-il cette bulle ?
  bool matches(Map<String, dynamic> event, String messageId) =>
      event['type'] == 'event:rsvp' &&
      event['message_id'] == messageId &&
      (isGroup
          ? event['scope'] == 'group' && event['group_id'] == groupId
          : event['scope'] == 'direct');
}

/// Les réponses chiffrées à un évènement (api events.py). Le serveur ne
/// lit rien : ce téléphone ouvre et compte.
class EventRsvpRepository {
  EventRsvpRepository(this._api);

  final ApiClient _api;

  Future<Map<int, EventRsvp>> load({
    required EventScope scope,
    required String messageId,
    required EventDefinition event,
  }) async {
    final response =
        await _api.get('${scope._base(messageId)}/event-rsvps')
            as Map<String, dynamic>;
    final responses = <int, EventRsvp>{};
    for (final raw in (response['items'] as List? ?? const [])) {
      final item = raw as Map<String, dynamic>;
      final opened = await open(messageId: messageId, event: event, rsvp: item);
      if (opened != null) responses[item['user_id'] as int] = opened;
    }
    return responses;
  }

  /// Ouvre une réponse telle que le serveur la décrit (`user_id`,
  /// `encryption`, `ciphertext`) — liste ou événement `event:rsvp`.
  Future<EventRsvp?> open({
    required String messageId,
    required EventDefinition event,
    required Map<String, dynamic> rsvp,
  }) async {
    final ciphertext = rsvp['ciphertext'];
    final userId = rsvp['user_id'];
    if (rsvp['encryption'] != EventRsvpCipher.encryption ||
        ciphertext is! String ||
        userId is! int) {
      return null;
    }
    return EventRsvpCipher.open(
      key: event.key,
      messageId: messageId,
      userId: userId,
      ciphertext: ciphertext,
    );
  }

  /// Dépose (ou remplace) MA réponse ; `null` la retire.
  Future<void> set({
    required EventScope scope,
    required String messageId,
    required EventDefinition event,
    required int myUserId,
    required EventRsvp? rsvp,
  }) async {
    final path = '${scope._base(messageId)}/event-rsvp';
    if (rsvp == null) {
      await _api.delete(path);
      return;
    }
    final ciphertext = await EventRsvpCipher.seal(
      key: event.key,
      messageId: messageId,
      userId: myUserId,
      rsvp: rsvp,
    );
    await _api.put(
      path,
      body: {
        'encryption': EventRsvpCipher.encryption,
        'ciphertext': ciphertext,
      },
    );
  }
}
