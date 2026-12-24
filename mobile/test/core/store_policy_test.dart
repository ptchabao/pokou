import 'package:flutter_test/flutter_test.dart';
import 'package:pokou/core/country/country_config.dart';
import 'package:pokou/core/platform/store_policy.dart';
import 'package:pokou/features/modules/data/module_model.dart';

void main() {
  tearDown(() => StorePolicy.debugIsIOS = null);

  const togo = CountryConfig(
    country: 'TG',
    modules: {'discussions', 'kory', 'kory_plus', 'honam', 'assime', 'certified'},
  );

  test('sur iPhone : HONAM et Kory+ masqués, Pokou certifié ouvert (achat intégré)', () {
    StorePolicy.debugIsIOS = true;
    expect(togo.has('honam'), isFalse);
    expect(togo.has('kory_plus'), isFalse);
    expect(togo.has('certified'), isTrue);
    expect(StorePolicy.buysInApp, isTrue);
    expect(togo.has('kory'), isTrue);
    expect(togo.has('assime'), isTrue);
    expect(togo.allModules, contains('honam'));
    expect(StorePolicy.hidesPaidFeatures, isTrue);
  });

  test('sur Android : rien ne change', () {
    StorePolicy.debugIsIOS = false;
    expect(togo.modules, togo.allModules);
    expect(StorePolicy.hidesPaidFeatures, isFalse);
    expect(StorePolicy.buysInApp, isFalse);
  });

  test('sur iPhone : les modules payants sortent du catalogue', () {
    StorePolicy.debugIsIOS = true;
    Map<String, dynamic> m(String slug) => {'slug': slug, 'name': slug};
    final cat = ModuleCatalogue.fromJson({
      'mine': [m('spark'), m('verses')],
      'recommended': [m('vip_room')],
      'popular': [m('streak_lock'), m('verses')],
    });
    expect(cat.mine.map((e) => e.slug), ['verses']);
    expect(cat.recommended, isEmpty);
    expect(cat.popular.map((e) => e.slug), ['verses']);
  });
}
