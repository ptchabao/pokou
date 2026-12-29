import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pokou/features/griot/data/griot_models.dart';
import 'package:pokou/features/griot/data/griot_providers.dart';
import 'package:pokou/features/griot/data/griot_query.dart';
import 'package:pokou/features/griot/presentation/griot_screen.dart';
import 'package:pokou/features/griot/presentation/griot_series_screen.dart';

import '../../helpers/localized_harness.dart';

Map<String, dynamic> _ep(
  int id,
  int number,
  String title, {
  String language = 'Français',
  int duration = 180,
  int views = 0,
  String published = '2026-12-20T10:00:00',
  Map<String, dynamic>? progress,
  bool inList = false,
  List<String> keywords = const [],
}) => {
  'id': id,
  'series_id': 1,
  'series_title': 'Comptines africaines',
  'number': number,
  'title': title,
  'youtube_url': 'https://youtu.be/abcdefghij$id',
  'duration_seconds': duration,
  'published_at': published,
  'category': 'Comptines',
  'language': language,
  'keywords': keywords,
  'views_count': views,
  'progress': progress,
  'in_my_list': inList,
};

GriotCatalog _catalog({bool v2 = true}) => GriotCatalog.fromJson({
  'v2': v2,
  'series': [
    {
      'id': 1,
      'title': 'Comptines africaines',
      'episodes_count': 4,
      'category': 'Comptines',
    },
  ],
  'episodes': [
    _ep(4, 4, 'Tutu gbovi (éwé)', language: 'Éwé', duration: 120, views: 3,
        published: '2026-12-24T10:00:00'),
    _ep(3, 3, 'Pilon pam pam', views: 9, published: '2026-12-23T10:00:00',
        progress: {'position_seconds': 80, 'completed': false}),
    _ep(2, 2, 'Olélé', language: 'Mina', views: 1, duration: 700,
        published: '2026-12-22T10:00:00',
        progress: {'position_seconds': 0, 'completed': true}, inList: true),
    _ep(1, 1, 'Chéché kulé', duration: 120, keywords: ['enfants', 'chanson'],
        published: '2026-12-21T10:00:00',
        progress: {'position_seconds': 0, 'completed': true}),
  ],
  'continue': {'episode_id': 3, 'position_seconds': 80},
  'my_list': [2],
});

Widget _harness(Widget child, GriotCatalog catalog) => ProviderScope(
  overrides: [griotCatalogProvider.overrideWith((ref) async => catalog)],
  child: localizedHarness(child),
);

void main() {
  group('modèle et requêtes', () {
    test('progression, « Vu », Ma liste et reprise dans la série', () {
      final c = _catalog();
      final pilon = c.episode(3)!;
      expect(pilon.inProgress, isTrue);
      expect(pilon.remainingSeconds, 100);
      expect(c.episode(2)!.watched, isTrue);
      expect(c.episode(2)!.inMyList, isTrue);
      expect(c.myList, [2]);
      expect(c.continueEpisodeId, 3);
      expect([for (final e in c.seriesEpisodes(1)) e.number], [1, 2, 3, 4]);
      expect(c.resumeInSeries(1)!.id, 3);
      expect(c.nextInSeries(pilon)!.id, 4);
      expect(c.nextInSeries(c.episode(4)!), isNull);
      expect(c.categories.single, (label: 'Comptines', count: 4));
      expect(c.languages, ['Français', 'Mina', 'Éwé']);
    });

    test('recherche sans accents sur titre, série, langue et mots-clés', () {
      final eps = _catalog().episodes;
      expect(griotApply(eps, const GriotQuery(text: 'ewe')).map((e) => e.id), [4]);
      expect(griotApply(eps, const GriotQuery(text: 'chanson')).map((e) => e.id), [1]);
      expect(griotApply(eps, const GriotQuery(text: 'comptine')).length, 4);
      expect(griotApply(eps, const GriotQuery(text: 'olele')).map((e) => e.id), [2]);
      expect(griotMatchingSeries(_catalog(), 'comptine').single.id, 1);
    });

    test('tris et filtres de Griot 5', () {
      final eps = _catalog().episodes;
      ids(GriotQuery q) => griotApply(eps, q).map((e) => e.id).toList();
      expect(ids(const GriotQuery()), [1, 2, 3, 4]);
      expect(ids(const GriotQuery(sort: GriotSort.recent)), [4, 3, 2, 1]);
      expect(ids(const GriotQuery(sort: GriotSort.popular)), [3, 4, 2, 1]);
      expect(ids(const GriotQuery(sort: GriotSort.shortest)), [1, 4, 3, 2]);
      expect(ids(const GriotQuery(language: 'Mina')), [2]);
      expect(ids(const GriotQuery(duration: GriotDuration.short)), [1, 4]);
      expect(ids(const GriotQuery(duration: GriotDuration.medium)), [3]);
      expect(ids(const GriotQuery(duration: GriotDuration.long)), [2]);
    });

    test('un ancien serveur (sans v2) reste en Griot 1', () {
      final c = GriotCatalog.fromJson({'series': [], 'episodes': []});
      expect(c.v2, isFalse);
      expect(c.continueEpisodeId, isNull);
    });
  });

  testWidgets('interrupteur éteint : Griot 1, une liste filtrée par catégorie', (
    tester,
  ) async {
    await tester.pumpWidget(_harness(const GriotScreen(), _catalog(v2: false)));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('griot-v2-home')), findsNothing);
    expect(find.byKey(const Key('griot-search-field')), findsNothing);
    expect(find.byKey(const Key('griot-open-my-list')), findsNothing);
    expect(find.text('Nos histoires, nos codes, racontés en vidéo'), findsOneWidget);
  });

  testWidgets('Griot 2 : recherche, reprise, catégories et rangées', (
    tester,
  ) async {
    await tester.pumpWidget(_harness(const GriotScreen(), _catalog()));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('griot-v2-home')), findsOneWidget);
    expect(find.text('Titre, série, langue…'), findsOneWidget);
    expect(find.byKey(const Key('griot-resume-card')), findsOneWidget);
    expect(find.text('REPRENDRE'), findsOneWidget);
    expect(find.text('Encore 1 min 40 · Comptines africaines'), findsOneWidget);
    expect(find.byKey(const Key('griot-open-my-list')), findsOneWidget);
  });

  testWidgets('Griot 3 : la recherche filtre en direct', (tester) async {
    await tester.pumpWidget(_harness(const GriotScreen(), _catalog()));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('griot-search-field')));
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const Key('griot-search-input')), 'ewe');
    await tester.pumpAndSettle();
    expect(find.text('Tutu gbovi (éwé)'), findsOneWidget);
    expect(find.text('Olélé'), findsNothing);
    expect(find.text('Aucune série et 1 épisode'), findsOneWidget);
  });

  testWidgets('Griot 4 et 5 : la série, « Vu », reprise et tri', (
    tester,
  ) async {
    await tester.pumpWidget(
      _harness(const GriotSeriesScreen(seriesId: 1), _catalog()),
    );
    await tester.pumpAndSettle();
    expect(find.text('Comptines africaines'), findsOneWidget);
    expect(find.text('4 épisodes'), findsOneWidget);
    expect(find.byKey(const Key('griot-seen-badge')), findsNWidgets(2));
    expect(find.text('Comptines africaines · épisode 3 · en cours'), findsOneWidget);
    expect(find.text('Reprendre l\'épisode 3'), findsOneWidget);

    await tester.tap(find.byKey(const Key('griot-sort-button')));
    await tester.pumpAndSettle();
    expect(find.text('Trier et filtrer'), findsOneWidget);
    await tester.tap(find.text('Mina'));
    await tester.pumpAndSettle();
    expect(find.text('Voir 1 épisode'), findsOneWidget);
    await tester.tap(find.byKey(const Key('griot-sheet-apply')));
    await tester.pumpAndSettle();
    expect(find.text('Olélé'), findsOneWidget);
    expect(find.text('Pilon pam pam'), findsNothing);
  });
}
