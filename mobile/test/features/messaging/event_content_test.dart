import 'package:flutter_test/flutter_test.dart';
import 'package:pokou/features/messaging/data/event_content.dart';
import 'package:pokou/features/messaging/data/sealed_rich_content.dart';
import 'package:pokou/features/messaging/presentation/event_reminder.dart';

void main() {
  final event = EventDefinition.create(
    title: '  Anniversaire d’Awa ',
    startsAt: DateTime.utc(2026, 12, 12, 18, 30),
    endsAt: DateTime.utc(2026, 12, 12, 22),
    place: 'Maquis Le Baobab, Lomé',
    description: 'Apporte ta bonne humeur ; et un cadeau',
  );

  test('l’évènement voyage scellé et se relit à l’identique', () {
    final sealed = SealedRichContent.seal(
      content: SealedRichContent.captionOf('EVENT', event.toPayload()),
      payload: event.toPayload(),
    );
    final opened = SealedRichContent.open(sealed)!;
    expect(opened.content, '📅 Anniversaire d’Awa');
    final back = EventDefinition.fromPayload(opened.payload)!;
    expect(back.title, 'Anniversaire d’Awa');
    expect(back.startsAt.toUtc(), DateTime.utc(2026, 12, 12, 18, 30));
    expect(back.endsAt!.toUtc(), DateTime.utc(2026, 12, 12, 22));
    expect(back.place, 'Maquis Le Baobab, Lomé');
    expect(back.key, event.key);
    expect(SealedRichContent.types, contains('EVENT'));
  });

  test('un payload incomplet n’est pas un évènement', () {
    expect(EventDefinition.fromPayload(null), isNull);
    expect(
      EventDefinition.fromPayload({
        'event': {'title': 'x'},
      }),
      isNull,
    );
  });

  test(
    'une réponse chiffrée ne s’ouvre que pour son message et son auteur',
    () async {
      final sealed = await EventRsvpCipher.seal(
        key: event.key,
        messageId: 'm1',
        userId: 7,
        rsvp: EventRsvp.maybe,
      );
      expect(
        await EventRsvpCipher.open(
          key: event.key,
          messageId: 'm1',
          userId: 7,
          ciphertext: sealed,
        ),
        EventRsvp.maybe,
      );
      // Le serveur ne peut pas la présenter comme celle d'un autre.
      expect(
        await EventRsvpCipher.open(
          key: event.key,
          messageId: 'm1',
          userId: 8,
          ciphertext: sealed,
        ),
        isNull,
      );
      expect(
        await EventRsvpCipher.open(
          key: event.key,
          messageId: 'm2',
          userId: 7,
          ciphertext: sealed,
        ),
        isNull,
      );
    },
  );

  test('le décompte compte une réponse par personne', () {
    const tally = EventRsvpTally({
      1: EventRsvp.yes,
      2: EventRsvp.yes,
      3: EventRsvp.no,
    });
    expect(tally.count(EventRsvp.yes), 2);
    expect(tally.count(EventRsvp.maybe), 0);
    expect(tally.of(3), EventRsvp.no);
  });

  test('le fichier .ics est valide et échappe le texte', () {
    final ics = event.toIcs(uid: 'm1', now: DateTime.utc(2026, 12, 1));
    expect(ics, contains('BEGIN:VEVENT'));
    expect(ics, contains('DTSTART:20261212T183000Z'));
    expect(ics, contains('DTEND:20261212T220000Z'));
    expect(ics, contains(r'LOCATION:Maquis Le Baobab\, Lomé'));
    expect(
      ics,
      contains(r'DESCRIPTION:Apporte ta bonne humeur \; et un cadeau'),
    );
    expect(ics, contains('\r\n'));
  });

  test('le rappel tombe une heure avant, jamais dans le passé', () {
    final now = DateTime(2026, 12, 1, 10);
    expect(
      EventReminder.fireAt(DateTime(2026, 12, 1, 15), now: now),
      DateTime(2026, 12, 1, 14),
    );
    expect(
      EventReminder.fireAt(
        DateTime(2026, 12, 1, 10, 30),
        now: now,
      )!.isAfter(now),
      isTrue,
    );
    expect(EventReminder.fireAt(DateTime(2026, 12, 1, 9), now: now), isNull);
    expect(
      EventReminder.notificationIdFor('abc'),
      EventReminder.notificationIdFor('abc'),
    );
  });
}
