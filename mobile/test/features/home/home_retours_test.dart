import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pokou/core/country/country_config.dart';
import 'package:pokou/core/theme/app_colors.dart';
import 'package:pokou/features/contacts/data/conversation_summary.dart';
import 'package:pokou/features/contacts/presentation/discussions_controller.dart';
import 'package:pokou/features/griot/data/griot_models.dart';
import 'package:pokou/features/griot/data/griot_providers.dart';
import 'package:pokou/features/home/data/home_banner.dart';
import 'package:pokou/features/home/presentation/home_carousel.dart';
import 'package:pokou/features/parental/application/age_gate.dart';
import 'package:pokou/features/home/presentation/home_screen.dart';
import 'package:pokou/features/honam/data/honam_models.dart';
import 'package:pokou/features/honam/presentation/honam_controller.dart';
import 'package:pokou/features/notifications/data/service_notification.dart';
import 'package:pokou/features/notifications/presentation/notifications_center_screen.dart';

import '../../helpers/localized_harness.dart';

final _now = DateTime.now().toUtc();

ConversationSummary _chat(int id, String name, String text, {int unread = 0}) =>
    ConversationSummary.fromJson({
      'kind': 'contact',
      'id': id,
      'contact_user_id': 100 + id,
      'name': name,
      'unread_count': unread,
      'last_message': {
        'id': 'm$id',
        'content': text,
        'created_at': _now.subtract(Duration(minutes: id)).toIso8601String(),
        'sender_id': 100 + id,
      },
    });

Future<ProviderContainer> _pump(
  WidgetTester tester, {
  String? video,
  List<Override> extra = const [],
}) async {
  final container = ProviderContainer(
    overrides: [
      currentCountryConfigProvider.overrideWithValue(
        CountryConfig(
          country: 'TG',
          modules: const {'assime'},
          discoverVideoUrl: video,
        ),
      ),
      discussionsProvider.overrideWith(
        (ref) => Stream.value([
          _chat(1, 'Ama', 'Je passe à 11 h', unread: 2),
          _chat(2, 'Kossi', 'D’accord pour 11 500'),
          _chat(3, 'Famille', 'Bonne fête'),
          _chat(4, 'Quatrième', 'Ne doit pas apparaître'),
        ]),
      ),
      serviceNotificationsProvider.overrideWith(
        (ref) async => const ServiceNotificationsPage(items: [], unread: 0),
      ),
      homeBannersProvider.overrideWith(
        (ref) => Stream.value(const <HomeBanner>[]),
      ),
      ...extra,
    ],
  );
  addTearDown(container.dispose);
  await tester.pumpWidget(
    UncontrolledProviderScope(
      container: container,
      child: localizedHarness(HomeScreen(onOpenTab: (_) {})),
    ),
  );
  await tester.pumpAndSettle();
  return container;
}

void main() {
  testWidgets('trois discussions, avec l’aperçu de leur dernier message', (
    tester,
  ) async {
    await _pump(tester);
    expect(find.text('Ama'), findsOneWidget);
    expect(find.text('Kossi'), findsOneWidget);
    expect(find.text('Famille'), findsOneWidget);
    expect(find.text('Quatrième'), findsNothing);
    expect(find.text('Je passe à 11 h'), findsOneWidget);
    // Sans vidéo réglée, pas d'entrée « Découvrir Pokou ».
    expect(find.text('Découvrir Pokou'), findsNothing);
  });

  testWidgets(
    'la pastille de non-lus disparaît une fois la discussion ouverte',
    (tester) async {
      final container = await _pump(tester);
      expect(find.text('2'), findsOneWidget);
      container.read(homeOpenedDiscussionsProvider.notifier).state = {
        'contact:101': DateTime.now().toUtc(),
      };
      await tester.pump();
      expect(find.text('2'), findsNothing);
    },
  );

  testWidgets(
    'Griot remplace « Découvrir Pokou » : carte ocre, dernier épisode',
    (tester) async {
      await _pump(
        tester,
        video: 'https://youtu.be/Xv4O_RhYu1k?si=mat71UGwS5tZ0lxS',
        extra: [
          griotLatestProvider.overrideWith(
            (ref) async => GriotEpisode.fromJson({
              'id': 1,
              'series_id': 1,
              'series_title': 'Grandes figures',
              'number': 1,
              'title': 'La reine Abla Pokou',
              'duration_seconds': 480,
            }),
          ),
        ],
      );
      await tester.pump();
      await tester.scrollUntilVisible(
        find.text('Griot · Les séries Pokou'),
        200,
      );
      expect(find.text('Griot · Les séries Pokou'), findsOneWidget);
      expect(find.text('La reine Abla Pokou'), findsOneWidget);
      expect(find.text('Découvrir Pokou'), findsNothing);
    },
  );

  testWidgets('sans épisode Griot publié, aucune carte Griot', (tester) async {
    await _pump(
      tester,
      extra: [griotLatestProvider.overrideWith((ref) async => null)],
    );
    await tester.pump();
    expect(find.byKey(const Key('griot-home-card')), findsNothing);
  });

  testWidgets('l’accueil d’un mineur : ses discussions et Griot, sans Assimé', (
    tester,
  ) async {
    await _pump(
      tester,
      extra: [
        ageGateProvider.overrideWithValue(const AgeGate(group: AgeGroup.teen)),
        griotLatestProvider.overrideWith(
          (ref) async => GriotEpisode.fromJson({
            'id': 1,
            'series_id': 1,
            'series_title': 'Contes',
            'number': 3,
            'title': 'Le lièvre et l’hyène',
          }),
        ),
      ],
    );
    await tester.pump();
    expect(find.text('Ama'), findsOneWidget);
    expect(find.byKey(const Key('griot-home-card')), findsOneWidget);
    // Pas de bannière sponsorisée ni de ligne Assimé pour un mineur.
    expect(find.byType(HomeCarousel), findsNothing);
    expect(find.textContaining('Assimé'), findsNothing);
  });

  testWidgets('la carte Honam de l’accueil est verte (#1E7A46)', (
    tester,
  ) async {
    final container = ProviderContainer(
      overrides: [
        currentCountryConfigProvider.overrideWithValue(
          const CountryConfig(country: 'TG', modules: {'honam'}),
        ),
        discussionsProvider.overrideWith(
          (ref) => Stream.value(const <ConversationSummary>[]),
        ),
        honamOrdersProvider.overrideWith(
          (ref) => Future.value(const <HonamOrder>[]),
        ),
        serviceNotificationsProvider.overrideWith(
          (ref) async => const ServiceNotificationsPage(items: [], unread: 0),
        ),
        homeBannersProvider.overrideWith(
          (ref) => Stream.value(const <HomeBanner>[]),
        ),
      ],
    );
    addTearDown(container.dispose);
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: localizedHarness(HomeScreen(onOpenTab: (_) {})),
      ),
    );
    await tester.pumpAndSettle();

    final cardFinder = find.ancestor(
      of: find.text('Envoyer une ordonnance'),
      matching: find.byType(DecoratedBox),
    );
    final boxes = tester.widgetList<DecoratedBox>(cardFinder);
    expect(
      boxes.any(
        (b) =>
            b.decoration is BoxDecoration &&
            (b.decoration as BoxDecoration).color == AppColors.feedbackSuccess,
      ),
      isTrue,
    );
  });
}
