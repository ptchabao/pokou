import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pokou/core/api/api_client.dart';
import 'package:pokou/features/marketplace/data/assime_thread_model.dart';
import 'package:pokou/features/marketplace/data/marketplace_repository.dart';
import 'package:pokou/features/marketplace/presentation/assime_threads.dart';
import 'package:pokou/features/marketplace/presentation/marketplace_controller.dart';

import '../../helpers/localized_harness.dart';

/// Le dépôt sans réseau : un fil Assimé, et la vente qui s'y conclut.
class _Repository extends MarketplaceRepository {
  _Repository({
    required this.seller,
    this.saleState = 'open',
    this.items = const [],
  }) : super(apiClient: ApiClient(baseUrl: 'https://inutilise'));

  final bool seller;
  String saleState;
  List<Map<String, dynamic>> items;
  int started = 0;
  final codes = <String>[];
  final sent = <String>[];

  @override
  Future<AssimeThreadPage> thread(int threadId) async => AssimeThreadPage(
    thread: AssimeThread.fromJson({
      'id': threadId,
      'role': seller ? 'seller' : 'buyer',
      'product': {
        'id': 1,
        'seller_id': 9,
        'name': 'Pagne wax 6 yards',
        'price': '12000',
        'currency': 'XOF',
      },
      'product_available': saleState != 'sold',
      'other_id': seller ? 2 : 9,
      'other_name': seller ? 'Afi K.' : 'Boutique Mensah',
      'seller_id': 9,
      'buyer_id': 2,
      'unread': 0,
      'last_message_at': DateTime.now().toUtc().toIso8601String(),
      'sale': {'state': saleState},
    }),
    messages: [for (final m in items) AssimeThreadMessage.fromJson(m)],
  );

  @override
  Future<void> sendThreadMessage(int threadId, String body) async =>
      sent.add(body);

  @override
  Future<Map<String, dynamic>> startHandover(
    int productId, {
    required int buyerId,
    int? finalPrice,
  }) async {
    started++;
    saleState = 'pending';
    return {};
  }

  @override
  Future<Map<String, dynamic>> confirmHandover(
    int productId,
    String code,
  ) async {
    codes.add(code);
    saleState = 'sold';
    return {};
  }
}

Map<String, dynamic> _message(
  String kind, {
  bool mine = false,
  Map<String, dynamic> extra = const {},
}) => {
  'id': kind.hashCode,
  'kind': kind,
  'body': kind == 'text' ? 'Toujours disponible ?' : '',
  'mine': mine,
  'created_at': DateTime.now().toUtc().toIso8601String(),
  ...extra,
};

Future<void> _pump(WidgetTester tester, _Repository repository) async {
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        marketplaceRepositoryProvider.overrideWithValue(repository),
        // Sans socket ni moteur de synchronisation dans le test.
        assimeThreadProvider.overrideWith((ref, id) => repository.thread(id)),
        assimeThreadsUnreadProvider.overrideWith((ref) async => 0),
      ],
      child: localizedHarness(
        Navigator(
          onGenerateRoute: (_) => MaterialPageRoute(
            builder: (_) => const AssimeThreadScreen(threadId: 7),
          ),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('nouveau fil : l’annonce en tête et « Avant d’acheter »', (
    tester,
  ) async {
    final repository = _Repository(seller: false);
    await _pump(tester, repository);
    // 21 déc. : l’article et son prix sous le nom du vendeur, plus de bandeau.
    expect(find.textContaining('Pagne wax 6 yards'), findsOneWidget);
    expect(find.text('Avant d’acheter'), findsOneWidget);
    expect(
      find.text('Ton numéro n’est pas montré au vendeur.'),
      findsOneWidget,
    );

    await tester.tap(find.text('Toujours disponible ?'));
    await tester.pump();
    await tester.tap(find.byTooltip('Envoyer'));
    await tester.pumpAndSettle();
    expect(repository.sent, ['Toujours disponible ?']);
  });

  testWidgets('le vendeur valide la remise puis clôt avec le code', (
    tester,
  ) async {
    final repository = _Repository(seller: true, items: [_message('text')]);
    await _pump(tester, repository);
    expect(find.text('Avant d’acheter'), findsNothing);

    await tester.tap(find.byKey(const ValueKey('assime-thread-delivered')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Confirmer'));
    await tester.pumpAndSettle();
    expect(repository.started, 1);
    expect(find.textContaining('Demande à Afi K. le code'), findsOneWidget);

    await tester.enterText(
      find.byKey(const ValueKey('assime-thread-code')),
      '482913',
    );
    await tester.pump();
    await tester.tap(find.text('Clôturer la vente'));
    await tester.pumpAndSettle();
    expect(repository.codes, ['482913']);
    expect(find.byKey(const ValueKey('assime-thread-code')), findsNothing);
  });

  testWidgets('l’acheteur voit son code, puis l’invitation à noter', (
    tester,
  ) async {
    final repository = _Repository(
      seller: false,
      items: [
        _message(
          'handover',
          extra: {
            'handover_status': 'PENDING',
            'code': '482913',
            'expires_at': DateTime.now()
                .toUtc()
                .add(const Duration(minutes: 15))
                .toIso8601String(),
          },
        ),
      ],
    );
    await _pump(tester, repository);
    expect(
      find.byKey(const ValueKey('assime-thread-buyer-code')),
      findsOneWidget,
    );
    // Maquette Assimé 27 : un chiffre par case.
    final digits = tester
        .widgetList<Text>(
          find.descendant(
            of: find.byKey(const ValueKey('assime-thread-buyer-code')),
            matching: find.byType(Text),
          ),
        )
        .map((t) => t.data)
        .join();
    expect(digits, '482913');

    repository.items = [
      _message('handover', extra: {'handover_status': 'DONE'}),
      _message('sold', extra: {'final_price': 11500, 'reviewed': false}),
    ];
    repository.saleState = 'sold';
    final container = ProviderScope.containerOf(
      tester.element(find.byType(AssimeThreadScreen)),
    );
    container.invalidate(assimeThreadProvider(7));
    await tester.pumpAndSettle();
    expect(
      find.byKey(const ValueKey('assime-thread-buyer-code')),
      findsNothing,
    );
    expect(find.textContaining('11500 FCFA'), findsOneWidget);
    expect(find.byKey(const ValueKey('assime-thread-rate')), findsOneWidget);
  });
}
