import 'package:flutter_test/flutter_test.dart';
import 'package:pokou/features/calls/presentation/call_reaction_picker.dart';
import 'package:pokou/features/calls/presentation/call_session.dart';
import 'package:pokou/features/pokoumoji/domain/pokoumoji.dart';

PokoumojiEntry _entry(
  String id, {
  String status = 'approved',
  PokoumojiType type = PokoumojiType.inlineEmoji,
  String variantOf = '',
}) => PokoumojiEntry(
  id: id,
  category: 'visages',
  labelFr: id,
  keywords: const [],
  fallback: '😀',
  asset: 'assets/visages/$id.webp',
  status: status,
  type: type,
  variantOf: variantOf,
);

void main() {
  final catalogue = PokoumojiCatalogue([
    _entry('sourire'),
    _entry('brouillon', status: 'a_produire'),
    _entry('bulle', type: PokoumojiType.sticker),
    _entry('sourire_fonce', variantOf: 'sourire'),
  ]);

  test('un émoji de la liste passe, un texte arbitraire non', () {
    final ok = parseCallReaction(
      {'type': 'call_reaction', 'emoji': '👍'},
      senderId: 3,
      catalogue: null,
    );
    expect(ok?.emoji, '👍');
    expect(ok?.senderId, 3);
    expect(
      parseCallReaction(
        {'type': 'call_reaction', 'emoji': 'ACHETEZ ICI'},
        senderId: 3,
        catalogue: catalogue,
      ),
      isNull,
    );
  });

  test('un Pokoumoji visible passe, avec son repli', () {
    final reaction = parseCallReaction(
      {'type': 'call_reaction', 'pokoumoji': 'sourire', 'emoji': 'x'},
      senderId: 4,
      catalogue: catalogue,
    );
    expect(reaction?.pokoumojiId, 'sourire');
    expect(reaction?.emoji, '😀');
  });

  test('inconnu, non publié, sticker ou sans catalogue : refusé', () {
    for (final id in ['inconnu', 'brouillon', 'bulle', 'Pas Un Id']) {
      expect(
        parseCallReaction(
          {'type': 'call_reaction', 'pokoumoji': id, 'emoji': '👍'},
          senderId: 4,
          catalogue: catalogue,
        ),
        isNull,
        reason: id,
      );
    }
    expect(
      parseCallReaction(
        {'type': 'call_reaction', 'pokoumoji': 'sourire', 'emoji': '👍'},
        senderId: 4,
        catalogue: null,
      ),
      isNull,
    );
  });

  test('le sélecteur ne propose que les émojis en ligne de base', () {
    expect(callReactionPokoumoji(catalogue).map((e) => e.id), ['sourire']);
    expect(callReactionPokoumoji(null), isEmpty);
  });
}
