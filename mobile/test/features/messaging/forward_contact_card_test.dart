import 'package:flutter_test/flutter_test.dart';
import 'package:pokou/features/messaging/presentation/forward_screen.dart';

void main() {
  test('une fiche contact ne part jamais dans un groupe', () {
    // Son numéro y serait vu de tous les membres.
    expect(
      const ForwardPayload(messageType: 'CONTACT', text: 'Awa').canGoToGroup,
      isFalse,
    );
  });

  test('le reste se transfère dans un groupe comme avant', () {
    for (final type in ['TEXT', 'IMAGE', 'LOCATION', 'DOCUMENT']) {
      expect(ForwardPayload(messageType: type).canGoToGroup, isTrue);
    }
  });
}
