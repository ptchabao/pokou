import 'dart:convert';
import 'dart:typed_data';

import '../../../core/crypto/e2ee_primitives.dart';

/// Réponse à un évènement. L'ordre est celui des boutons de la bulle.
enum EventRsvp {
  yes,
  maybe,
  no;

  static EventRsvp? fromName(Object? name) {
    for (final value in values) {
      if (value.name == name) return value;
    }
    return null;
  }
}

/// Un évènement partagé dans une discussion (à deux ou en groupe), CHIFFRÉ
/// de bout en bout.
///
/// ── Même chemin qu'une position ──────────────────────────────────────────
///
/// L'évènement est un message de type EVENT dont toute la charge utile —
/// titre, dates, lieu, description — voyage dans le chiffré : scellée avec
/// le contenu de repli en discussion à deux (sealed_rich_content.dart), dans
/// le corps `{content, payload}` en groupe. Le serveur n'en voit que le type.
///
/// ── Les réponses, comme les votes d'un sondage de groupe ────────────────
///
/// Une CLÉ propre à l'évènement voyage avec lui. Chaque « Je viens /
/// Peut-être / Non » est chiffré avec cette clé et déposé sur le serveur, une
/// ligne par personne (api events.py) : il sait qui a répondu, pas quoi. Une
/// clé dédiée plutôt que la session ou la clé d'expéditeur, pour la même
/// raison que group_poll.dart : une réponse se relit à chaque affichage, se
/// remplace, et doit rester lisible par son auteur.
class EventDefinition {
  const EventDefinition({
    required this.title,
    required this.startsAt,
    this.endsAt,
    this.place,
    this.online = false,
    this.description,
    required this.key,
  });

  /// Tire la clé au hasard — une par évènement, jamais réutilisée.
  factory EventDefinition.create({
    required String title,
    required DateTime startsAt,
    DateTime? endsAt,
    String? place,
    bool online = false,
    String? description,
  }) => EventDefinition(
    title: title.trim(),
    startsAt: startsAt,
    endsAt: endsAt,
    place: _clean(place),
    online: online,
    description: _clean(description),
    key: E2EEPrimitives.randomBytes(32),
  );

  static const format = 'pokou-event-v1';
  static const maxTitle = 120;
  static const maxPlace = 200;
  static const maxDescription = 500;

  final String title;
  final DateTime startsAt;
  final DateTime? endsAt;
  final String? place;
  final bool online;
  final String? description;
  final Uint8List key;

  static String? _clean(String? value) {
    final trimmed = value?.trim() ?? '';
    return trimmed.isEmpty ? null : trimmed;
  }

  /// Le texte de repli : liste des discussions, notifications, citations.
  String get caption => '📅 $title';

  /// Ce qui part dans le chiffré (`payload`). Les dates en UTC : deux
  /// téléphones dans deux fuseaux voient la même heure, chacun à la sienne.
  Map<String, dynamic> toPayload() => {
    'event': {
      'format': format,
      'title': title,
      'starts_at': startsAt.toUtc().toIso8601String(),
      'ends_at': endsAt?.toUtc().toIso8601String(),
      'place': place,
      'online': online,
      'description': description,
      'key': base64.encode(key),
    },
  };

  /// L'évènement décrit par le `payload` déchiffré d'un message, ou `null`
  /// s'il n'en porte pas (ou pas sous une forme lisible).
  static EventDefinition? fromPayload(Map<String, dynamic>? payload) {
    try {
      final event = payload?['event'];
      if (event is! Map || event['format'] != format) return null;
      final key = base64.decode(event['key'] as String);
      if (key.length != 32) return null;
      final title = (event['title'] as String).trim();
      if (title.isEmpty) return null;
      final ends = event['ends_at'];
      return EventDefinition(
        title: title,
        startsAt: DateTime.parse(event['starts_at'] as String).toLocal(),
        endsAt: ends is String ? DateTime.parse(ends).toLocal() : null,
        place: _clean(event['place'] as String?),
        online: event['online'] == true,
        description: _clean(event['description'] as String?),
        key: key,
      );
    } catch (_) {
      return null;
    }
  }

  /// Le fichier .ics de l'évènement (RFC 5545), pour « Ajouter à mon
  /// agenda » : n'importe quel agenda l'ouvre, sans paquet natif ni
  /// permission d'accès au calendrier.
  String toIcs({required String uid, DateTime? now}) {
    String stamp(DateTime value) {
      final utc = value.toUtc();
      String two(int n) => n.toString().padLeft(2, '0');
      return '${utc.year.toString().padLeft(4, '0')}${two(utc.month)}'
          '${two(utc.day)}T${two(utc.hour)}${two(utc.minute)}'
          '${two(utc.second)}Z';
    }

    String escape(String value) => value
        .replaceAll(r'\', r'\\')
        .replaceAll(';', r'\;')
        .replaceAll(',', r'\,')
        .replaceAll('\r\n', r'\n')
        .replaceAll('\n', r'\n');

    // Sans fin donnée : une heure, la durée que les agendas proposent.
    final end = endsAt ?? startsAt.add(const Duration(hours: 1));
    final location = online ? 'En ligne / Online' : place;
    return [
      'BEGIN:VCALENDAR',
      'VERSION:2.0',
      'PRODID:-//Pokou//Evenement//FR',
      'CALSCALE:GREGORIAN',
      'METHOD:PUBLISH',
      'BEGIN:VEVENT',
      'UID:$uid@pokou',
      'DTSTAMP:${stamp(now ?? DateTime.now())}',
      'DTSTART:${stamp(startsAt)}',
      'DTEND:${stamp(end)}',
      'SUMMARY:${escape(title)}',
      if (location != null) 'LOCATION:${escape(location)}',
      if (description != null) 'DESCRIPTION:${escape(description!)}',
      'END:VEVENT',
      'END:VCALENDAR',
      '',
    ].join('\r\n');
  }
}

/// Le décompte des réponses, à partir des réponses ouvertes —
/// `responses[personne] = sa réponse`.
class EventRsvpTally {
  const EventRsvpTally(this.responses);

  final Map<int, EventRsvp> responses;

  int count(EventRsvp rsvp) =>
      responses.values.where((value) => value == rsvp).length;

  EventRsvp? of(int? userId) => userId == null ? null : responses[userId];
}

/// Chiffrement des réponses avec la clé de l'évènement (AES-256-GCM).
///
/// Le message et la personne sont liés au chiffré (données authentifiées) :
/// le serveur ne peut pas présenter la réponse de l'un comme celle d'un
/// autre, ni la déplacer sur un autre évènement — elle échouerait à
/// l'ouverture.
class EventRsvpCipher {
  EventRsvpCipher._();

  /// Valeur du champ `encryption` attendue par le serveur.
  static const encryption = 'event-key-v1';

  static List<int> _aad(String messageId, int userId) =>
      utf8.encode('pokou-event-rsvp-v1:$messageId:$userId');

  static Future<String> seal({
    required Uint8List key,
    required String messageId,
    required int userId,
    required EventRsvp rsvp,
  }) async {
    final nonce = E2EEPrimitives.randomBytes(E2EEPrimitives.nonceLength);
    final box = await E2EEPrimitives.encrypt(
      utf8.encode(jsonEncode({'rsvp': rsvp.name})),
      key: key,
      nonce: nonce,
      aad: _aad(messageId, userId),
    );
    return base64.encode([...nonce, ...box.ciphertext, ...box.mac]);
  }

  /// La réponse, ou `null` si elle ne s'ouvre pas : une réponse illisible
  /// ou altérée ne compte pas, elle ne fait pas échouer toute la bulle.
  static Future<EventRsvp?> open({
    required Uint8List key,
    required String messageId,
    required int userId,
    required String ciphertext,
  }) async {
    try {
      final bytes = base64.decode(ciphertext);
      const nonceLength = E2EEPrimitives.nonceLength;
      const macLength = 16;
      if (bytes.length < nonceLength + macLength) return null;
      final clear = await E2EEPrimitives.decrypt(
        bytes.sublist(nonceLength, bytes.length - macLength),
        mac: bytes.sublist(bytes.length - macLength),
        key: key,
        nonce: bytes.sublist(0, nonceLength),
        aad: _aad(messageId, userId),
      );
      final decoded = jsonDecode(utf8.decode(clear));
      if (decoded is! Map) return null;
      return EventRsvp.fromName(decoded['rsvp']);
    } catch (_) {
      return null;
    }
  }
}
