import 'package:flutter_test/flutter_test.dart';
import 'package:pokou/core/security/app_lock.dart';
import 'package:pokou/core/sharing/incoming/incoming_share_controller.dart';
import 'package:pokou/core/sharing/incoming/share_target_platform.dart';
import 'package:pokou/core/sharing/incoming/shared_content.dart';
import 'package:pokou/features/auth/presentation/auth_controller.dart';

import 'fake_share_platform.dart';

/// Le partage reçu attend la connexion, l'inscription et le verrou — puis
/// reprend l'écran « Envoyer à… ». Jamais l'inverse.
void main() {
  const unlocked = AppLockState(enabled: true, locked: false, loaded: true);

  group('shareGateOpen', () {
    test('ouvert seulement connecté, déverrouillé, sur la liste', () {
      expect(
        shareGateOpen(
          auth: AuthStatus.authenticated,
          lock: unlocked,
          location: '/inbox',
        ),
        isTrue,
      );
    });

    test('non connecté, ou connexion pas encore lue : fermé', () {
      for (final auth in [AuthStatus.unknown, AuthStatus.unauthenticated]) {
        expect(
          shareGateOpen(auth: auth, lock: unlocked, location: '/inbox'),
          isFalse,
        );
      }
    });

    test('inscription pas finie (profil, appairage parental) : fermé', () {
      for (final location in ['/', '/welcome', '/otp', '/onboarding', '/parental']) {
        expect(
          shareGateOpen(
            auth: AuthStatus.authenticated,
            lock: unlocked,
            location: location,
          ),
          isFalse,
          reason: location,
        );
      }
    });

    test('code de l\'application à saisir, ou pas encore lu : fermé', () {
      expect(
        shareGateOpen(
          auth: AuthStatus.authenticated,
          lock: const AppLockState(enabled: true, locked: true, loaded: true),
          location: '/inbox',
        ),
        isFalse,
      );
      expect(
        shareGateOpen(
          auth: AuthStatus.authenticated,
          lock: const AppLockState(),
          location: '/inbox',
        ),
        isFalse,
      );
    });
  });

  group('IncomingShareController', () {
    late FakeSharePlatform platform;
    late bool gate;
    late List<PendingShare> presented;
    late List<String> opened;
    late Map<String, int> files;

    IncomingShareController make() => IncomingShareController(
      platform: platform,
      gateOpen: () => gate,
      present: (share) async => presented.add(share),
      openConversation: (key) async => opened.add(key),
      sizeOf: (path) => files[path],
      settle: () async {},
    );

    setUp(() {
      platform = FakeSharePlatform();
      gate = false;
      presented = [];
      opened = [];
      files = {};
    });

    test('démarrage à froid : le partage de lancement est présenté puis oublié', () async {
      gate = true;
      platform.initial = [const RawSharedItem(path: 'Bonjour', type: 'text')];
      final controller = make();
      await controller.start();
      expect(presented.single.content.text, 'Bonjour');
      expect(platform.resets, 1);
      expect(controller.state.pending, isNull);
      controller.dispose();
    });

    test('verrouillé ou non connecté : le partage ATTEND, puis reprend', () async {
      final controller = make();
      await controller.start();
      platform.items.add([const RawSharedItem(path: 'Un lien', type: 'text')]);
      await pumpEventQueue();
      expect(presented, isEmpty);
      expect(controller.state.pending!.content.text, 'Un lien');

      // Plusieurs changements (connexion, inscription…) sans ouverture.
      await controller.maybePresent();
      expect(presented, isEmpty);

      // Code saisi, liste des discussions atteinte.
      gate = true;
      await controller.maybePresent();
      expect(presented.single.content.text, 'Un lien');
      expect(controller.state.pending, isNull);

      // Une seule présentation, même rappelée.
      await controller.maybePresent();
      expect(presented, hasLength(1));
      controller.dispose();
    });

    test('le plus récent des partages en attente l\'emporte', () async {
      final controller = make();
      await controller.start();
      platform.items.add([const RawSharedItem(path: 'premier', type: 'text')]);
      platform.items.add([const RawSharedItem(path: 'second', type: 'text')]);
      await pumpEventQueue();
      gate = true;
      await controller.maybePresent();
      expect(presented.single.content.text, 'second');
      controller.dispose();
    });

    test('raccourci de partage, texte joint et fichiers écartés par le natif', () async {
      gate = true;
      files = {'/f/photo.jpg': 100};
      platform.extras = const ShareExtras(
        targetKey: 'c42',
        text: 'Le titre',
        tooLarge: ['film.mp4'],
        dropped: 2,
      );
      final controller = make();
      await controller.start();
      platform.items.add([const RawSharedItem(path: '/f/photo.jpg', type: 'image')]);
      await pumpEventQueue();
      final share = presented.single;
      expect(share.content.directTargetKey, 'c42');
      expect(share.content.text, 'Le titre');
      expect(share.content.files.single.name, 'photo.jpg');
      expect(share.warnings.tooLarge, ['film.mp4']);
      expect(share.warnings.droppedOverCount, 2);
      controller.dispose();
    });

    test('tout était trop lourd : on présente quand même, pour le dire', () async {
      gate = true;
      platform.extras = const ShareExtras(tooLarge: ['film.mp4']);
      final controller = make();
      await controller.start();
      platform.items.add([const RawSharedItem(path: '', type: 'text')]);
      await pumpEventQueue();
      expect(presented.single.content.isEmpty, isTrue);
      expect(presented.single.warnings.tooLarge, ['film.mp4']);
      controller.dispose();
    });

    test('un App Link (Android) n\'ouvre pas l\'écran de partage', () async {
      gate = true;
      final controller = make();
      await controller.start();
      platform.items.add([
        const RawSharedItem(path: 'https://deep.pokou.app/invite/x', type: 'url'),
      ]);
      await pumpEventQueue();
      expect(presented, isEmpty);
      expect(controller.state.pending, isNull);
      controller.dispose();
    });

    test('raccourci du lanceur : la discussion s\'ouvre une fois la porte ouverte', () async {
      platform.launchKey = 'g7';
      final controller = make();
      await controller.start();
      expect(opened, isEmpty);
      gate = true;
      await controller.maybePresent();
      expect(opened, ['g7']);

      platform.launches.add('c3');
      await pumpEventQueue();
      expect(opened, ['g7', 'c3']);
      controller.dispose();
    });

    test('un second partage arrivé pendant le premier est présenté ensuite', () async {
      gate = true;
      late IncomingShareController controller;
      var first = true;
      controller = IncomingShareController(
        platform: platform,
        gateOpen: () => gate,
        present: (share) async {
          presented.add(share);
          if (first) {
            first = false;
            await controller.receive([
              const RawSharedItem(path: 'pendant', type: 'text'),
            ]);
          }
        },
        openConversation: (_) async {},
        sizeOf: (_) => null,
        settle: () async {},
      );
      await controller.start();
      await controller.receive([const RawSharedItem(path: 'avant', type: 'text')]);
      await pumpEventQueue();
      expect(presented.map((s) => s.content.text), ['avant', 'pendant']);
      controller.dispose();
    });
  });

  test('les limites de l\'envoi normal sont celles du serveur', () {
    expect(ShareLimits.maxFileBytes, lessThan(25 * 1024 * 1024));
    expect(ShareLimits.maxFiles, 30);
  });
}
