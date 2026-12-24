import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pokou/features/griot/data/griot_models.dart';
import 'package:pokou/features/griot/data/griot_providers.dart';
import 'package:pokou/features/griot/presentation/griot_home_card.dart';

import '../../helpers/localized_harness.dart';

GriotEpisode _episode() => GriotEpisode.fromJson({
  'id': 7,
  'series_id': 2,
  'series_title': 'Grandes figures',
  'number': 1,
  'title': 'La reine Abla Pokou',
  'youtube_url': 'https://www.youtube.com/watch?v=abcdefgh',
  'duration_seconds': 480,
});

Widget _card(Future<GriotEpisode?> Function() latest) => ProviderScope(
  overrides: [griotLatestProvider.overrideWith((ref) => latest())],
  child: localizedHarness(const SingleChildScrollView(child: GriotHomeCard())),
);

void main() {
  testWidgets('sans épisode publié, la carte Griot n’apparaît pas', (
    tester,
  ) async {
    await tester.pumpWidget(_card(() async => null));
    await tester.pump();
    expect(find.byKey(const Key('griot-home-card')), findsNothing);
    expect(find.textContaining('Griot'), findsNothing);
  });

  testWidgets('avec un épisode, la carte montre le dernier épisode', (
    tester,
  ) async {
    await tester.pumpWidget(_card(() async => _episode()));
    await tester.pump();
    expect(find.byKey(const Key('griot-home-card')), findsOneWidget);
    expect(find.text('Griot · Les séries Pokou'), findsOneWidget);
    expect(find.text('La reine Abla Pokou'), findsOneWidget);
    expect(find.text('Nouvel épisode · Grandes figures'), findsOneWidget);
    expect(find.text('8 min'), findsOneWidget);
  });

  test('l’épisode lit sa durée en minutes et garde le lien YouTube', () {
    final ep = _episode();
    expect(ep.minutes, 8);
    expect(ep.video, isNull);
    expect(ep.youtubeUrl, contains('youtube.com'));
  });
}
