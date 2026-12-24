import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pokou/core/purchases/store_purchase.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const channel = MethodChannel('pokou/storekit');
  final calls = <MethodCall>[];

  void answer(Object? Function(MethodCall) handler) {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, (call) async {
          calls.add(call);
          return handler(call);
        });
  }

  tearDown(() {
    calls.clear();
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, null);
  });

  test('les produits arrivent avec le prix formaté par Apple', () async {
    answer(
      (_) => [
        {'id': 'com.pokou.certified.monthly', 'displayPrice': '1,19 €'},
      ],
    );
    final products = await StorePurchaseService().products([
      'com.pokou.certified.monthly',
    ]);
    expect(products.single.displayPrice, '1,19 €');
    expect(calls.single.arguments['ids'], ['com.pokou.certified.monthly']);
  });

  test(
    'un achat réussi rend la transaction signée, à faire vérifier',
    () async {
      answer((_) => {'status': 'purchased', 'signed': 'jws.abc'});
      final result = await StorePurchaseService().purchase('p');
      expect(result.status, StorePurchaseStatus.purchased);
      expect(result.signedTransaction, 'jws.abc');
    },
  );

  test('en attente et annulé ne donnent aucune transaction', () async {
    answer((_) => {'status': 'pending'});
    expect(
      (await StorePurchaseService().purchase('p')).status,
      StorePurchaseStatus.pending,
    );
    answer((_) => {'status': 'cancelled'});
    final cancelled = await StorePurchaseService().purchase('p');
    expect(cancelled.status, StorePurchaseStatus.cancelled);
    expect(cancelled.signedTransaction, isNull);
  });

  test('la restauration rend les transactions signées', () async {
    answer((_) => ['a', 'b']);
    expect(await StorePurchaseService().restore(), ['a', 'b']);
  });
}
