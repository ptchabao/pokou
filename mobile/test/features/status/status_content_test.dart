import 'package:flutter_test/flutter_test.dart';
import 'package:pokou/core/crypto/media_cipher.dart';
import 'package:pokou/features/status/data/status_content.dart';
import 'package:pokou/features/status/presentation/status_photo_renderer.dart';

void main() {
  test('un GIF est reconnu à ses premiers octets, pas à son nom', () {
    expect(isGifBytes('GIF89a'.codeUnits), isTrue);
    expect(isGifBytes('GIF87a'.codeUnits), isTrue);
    expect(isGifBytes([0xFF, 0xD8, 0xFF, 0xE0, 0, 0]), isFalse);
    expect(isGifBytes('GIF'.codeUnits), isFalse);
  });

  test('chaque filtre sauf « aucun » a une matrice 4×5', () {
    for (final filter in StatusFilter.values) {
      if (filter == StatusFilter.none) {
        expect(filter.matrix, isNull);
      } else {
        expect(filter.matrix, hasLength(20));
      }
      expect(StatusFilter.fromWire(filter.wire), filter);
    }
    expect(StatusFilter.fromWire('inconnu'), StatusFilter.none);
  });

  test('le contenu v2 aller-retour, extrait audio borné à 30 s', () async {
    final audio = await MediaCipher.encrypt(
      [1, 2],
      mimeType: 'audio/mpeg',
      filename: 'a.mp3',
    );
    final content = StatusContent(
      text: 'légende',
      audio: StatusAudioClip(
        key: audio.key.withAssetId(3),
        duration: const Duration(minutes: 3),
      ),
      effects: const StatusEffects(filter: StatusFilter.mono, aspectRatio: 1.5),
    );
    final decoded = StatusContent.decode(content.encode());
    expect(decoded.text, 'légende');
    expect(decoded.audio?.duration, StatusAudioClip.maxDuration);
    expect(decoded.effects?.filter, StatusFilter.mono);
    expect(decoded.effects?.aspectRatio, 1.5);
    expect(
      () => StatusContent.decode('{"pokou":"autre"}'),
      throwsFormatException,
    );
  });
}
