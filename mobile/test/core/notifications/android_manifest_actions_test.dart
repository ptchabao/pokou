import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// Sans ce receveur, le greffon n'a aucun moyen de remettre à Dart le texte
/// tapé dans « Répondre » : Android garde le sablier et rien ne part.
void main() {
  test('le receveur des boutons de notification est déclaré', () {
    final manifest = File(
      'android/app/src/main/AndroidManifest.xml',
    ).readAsStringSync();
    expect(
      manifest,
      contains(
        'com.dexterous.flutterlocalnotifications.ActionBroadcastReceiver',
      ),
    );
  });
}
