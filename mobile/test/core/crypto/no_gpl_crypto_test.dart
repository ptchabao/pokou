import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// Pokou est fermée et publiée sur les magasins : aucune bibliothèque de
/// chiffrement sous GPL ou AGPL ne doit y revenir. Les clés d'expéditeur
/// des groupes sont `gsk2` (lib/core/crypto/gsk2.dart), et le format 1.42
/// est relu en salle blanche (legacy_sender_key.dart) — voir
/// docs/e2ee-group-messages.md.
const _forbidden = ['libsignal_protocol_dart', 'libsignal_dart'];

/// Le texte sans ses commentaires YAML (`# …`), pour que la mention
/// « PAS de libsignal » du pubspec ne compte pas.
String _withoutComments(String yaml) => yaml
    .split('\n')
    .map((line) {
      final hash = line.indexOf('#');
      return hash < 0 ? line : line.substring(0, hash);
    })
    .join('\n');

void main() {
  test('pubspec.yaml ne déclare aucune bibliothèque Signal sous GPL', () {
    final pubspec = _withoutComments(File('pubspec.yaml').readAsStringSync());
    for (final name in _forbidden) {
      expect(
        RegExp('^\\s*$name\\s*:', multiLine: true).hasMatch(pubspec),
        isFalse,
        reason: '$name est sous GPL-3.0/AGPL-3.0',
      );
    }
  });

  test('pubspec.lock ne la tire pas non plus par une autre dépendance', () {
    final lock = File('pubspec.lock').readAsStringSync();
    for (final name in _forbidden) {
      expect(
        lock.contains(RegExp('^  $name:', multiLine: true)),
        isFalse,
        reason: name,
      );
    }
  });

  test('aucun fichier de lib/ ni de test/ ne l’importe', () {
    final offenders = <String>[];
    for (final dir in ['lib', 'test']) {
      for (final entity in Directory(dir).listSync(recursive: true)) {
        if (entity is! File || !entity.path.endsWith('.dart')) continue;
        final source = entity.readAsStringSync();
        for (final name in _forbidden) {
          if (source.contains("'package:$name/") ||
              source.contains('"package:$name/')) {
            offenders.add(entity.path);
          }
        }
      }
    }
    expect(offenders, isEmpty);
  });
}
