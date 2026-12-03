import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pokou/core/payments/payment_return.dart';

/// Le navigateur s'ouvre (l'appli passe en arrière-plan), puis on revient.
void _leaveAndComeBack(WidgetTester tester) {
  for (final state in [
    AppLifecycleState.inactive,
    AppLifecycleState.hidden,
    AppLifecycleState.paused,
    AppLifecycleState.hidden,
    AppLifecycleState.inactive,
    AppLifecycleState.resumed,
  ]) {
    tester.binding.handleAppLifecycleStateChanged(state);
  }
}

void main() {
  testWidgets('au retour, l\'état est relu jusqu\'à la confirmation', (
    tester,
  ) async {
    final answers = ['pending', 'confirmed'];
    var reads = 0;
    String? result;
    final future = awaitPaymentReturn(() async {
      reads++;
      return answers.removeAt(0);
    }, interval: const Duration(milliseconds: 10)).then((s) => result = s);
    await tester.pump();
    // Rien n'est relu tant que l'appli n'est pas rouverte.
    expect(reads, 0);
    _leaveAndComeBack(tester);
    await tester.pump(const Duration(milliseconds: 50));
    await future;
    expect(result, 'confirmed');
    expect(reads, 2);
  });

  testWidgets('sans retour à temps : null, sans relecture', (tester) async {
    var reads = 0;
    String? result = 'x';
    final future = awaitPaymentReturn(() async {
      reads++;
      return 'confirmed';
    }, timeout: const Duration(milliseconds: 100)).then((s) => result = s);
    await tester.pump(const Duration(milliseconds: 200));
    await future;
    expect(result, isNull);
    expect(reads, 0);
  });
}
