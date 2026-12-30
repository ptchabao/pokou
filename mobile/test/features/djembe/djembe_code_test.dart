import 'package:flutter_test/flutter_test.dart';
import 'package:pokou/features/djembe/application/djembe_code.dart';
import 'package:pokou/features/djembe/application/djembe_offline_gate.dart';
import 'package:pokou/features/djembe/data/djembe_models.dart';

/// DJB-03 et DJB-05 : le code tournant d'un billet Djembé, calculé sur le
/// téléphone exactement comme le serveur, et le contrôle des entrées sans
/// réseau.
void main() {
  final secret = 'ab' * 32;

  test('le même code que le serveur (vecteur partagé avec pytest)', () {
    expect(DjembeCode.otp(secret, 42, 1000), 'd25bb8be68b9');
    final at = DateTime.utc(1970, 1, 1, 8, 20);
    expect(DjembeCode.windowAt(at), 1000);
    expect(DjembeCode.codeAt(secret, 42, at), 'DJB1:42:1000:d25bb8be68b9');
    // L'heure locale du téléphone ne change rien.
    expect(DjembeCode.windowAt(at.toLocal()), 1000);
  });

  test('le code change toutes les 30 secondes ; une capture ne passe plus', () {
    final now = DateTime.utc(2026, 12, 19, 20, 0, 5);
    final code = DjembeCode.codeAt(secret, 7, now);
    expect(DjembeCode.matches(secret, code, now), isTrue);
    // Une fenêtre de tolérance (horloges pas tout à fait d'accord).
    expect(
      DjembeCode.matches(secret, code, now.add(const Duration(seconds: 30))),
      isTrue,
    );
    expect(
      DjembeCode.matches(secret, code, now.add(const Duration(seconds: 90))),
      isFalse,
    );
    expect(
      DjembeCode.codeAt(secret, 7, now.add(const Duration(seconds: 30))),
      isNot(code),
    );
    // Un autre secret (billet donné entre-temps) : refusé.
    expect(DjembeCode.matches('cd' * 32, code, now), isFalse);
    expect(DjembeCode.parse('pas un code'), isNull);
    expect(DjembeCode.secondsLeft(now), 25);
  });

  DjembeOfflineGate gate() => DjembeOfflineGate(
    showId: 3,
    tickets: [
      DjembeGateTicket(
        ticketId: 1,
        secret: secret,
        status: 'VALID',
        category: 'Standard',
        holderName: 'Afi K.',
        count: 2,
      ),
      DjembeGateTicket(ticketId: 2, secret: 'cd' * 32, status: 'CANCELLED'),
    ],
  );

  test('hors ligne : billet valide, puis refusé avec l\'heure et la porte', () {
    final g = gate();
    final now = DateTime.utc(2026, 12, 19, 20, 31);
    final first = g.check(
      DjembeCode.codeAt(secret, 1, now),
      now: now,
      gate: 'Porte 1',
    );
    expect(first.result, 'VALID');
    expect(first.holderName, 'Afi K.');
    expect(g.entered, 1);
    expect(g.pending.single['ticket_id'], 1);

    final later = now.add(const Duration(minutes: 3));
    final again = g.check(
      DjembeCode.codeAt(secret, 1, later),
      now: later,
      gate: 'Porte 2',
    );
    expect(again.result, 'ALREADY_USED');
    expect(again.usedGate, 'Porte 1');
    expect(again.usedAt, now);
    expect(g.pending, hasLength(1));

    // Capture d'écran d'il y a 2 minutes, billet annulé, code inconnu.
    final stale = DjembeCode.codeAt(
      secret,
      1,
      now.subtract(const Duration(minutes: 2)),
    );
    expect(gate().check(stale, now: now).result, 'INVALID');
    final cancelled = DjembeCode.codeAt('cd' * 32, 2, now);
    expect(g.check(cancelled, now: now).result, 'CANCELLED');
    expect(g.check('DJB1:99:1:000000000000', now: now).result, 'INVALID');
  });

  test(
    'la liste hors ligne se garde et se relit (entrées en attente comprises)',
    () {
      final g = gate();
      final now = DateTime.utc(2026, 12, 19, 20, 31);
      g.check(DjembeCode.codeAt(secret, 1, now), now: now, gate: 'Porte 1');
      final restored = DjembeOfflineGate.fromJson(g.toJson());
      expect(restored.entered, 1);
      expect(restored.pending, hasLength(1));
      final next = now.add(const Duration(minutes: 1));
      expect(
        restored.check(DjembeCode.codeAt(secret, 1, next), now: next).result,
        'ALREADY_USED',
      );
    },
  );

  test('un billet se relit du serveur et du cache', () {
    final ticket = DjembeTicket.fromJson({
      'id': 5,
      'seq': 1,
      'count': 2,
      'status': 'VALID',
      'category': 'Standard',
      'holder_name': 'Afi K.',
      'secret': secret,
      'refund_order_id': 9,
      'show': {
        'id': 1,
        'title': 'Nuit Afrobeat',
        'city': 'Lomé',
        'venue': 'Esplanade de Bè',
        'starts_at': '2026-12-19T20:00:00',
        'status': 'POSTPONED',
      },
    });
    expect(ticket.refundOrderId, 9);
    final cached = DjembeTicket.fromJson(ticket.toJson());
    expect(cached.secret, secret);
    expect(cached.show.title, 'Nuit Afrobeat');
    expect(cached.show.status, 'POSTPONED');
  });
}
