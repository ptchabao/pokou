import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pokou/core/api/api_client.dart';
import 'package:pokou/core/providers.dart';
import 'package:pokou/core/push/push_service.dart';
import 'package:pokou/core/storage/pokou_message_store.dart';
import 'package:pokou/core/storage/secure_token_storage.dart';
import 'package:pokou/core/ws/ws_client.dart';
import 'package:pokou/features/auth/data/auth_repository.dart';
import 'package:pokou/features/auth/data/user_model.dart';
import 'package:pokou/features/auth/presentation/auth_controller.dart';
import 'package:pokou/features/auth/presentation/onboarding_screen.dart';

import '../../helpers/localized_harness.dart';

class _FakeAuthRepo extends AuthRepository {
  _FakeAuthRepo()
    : super(
        apiClient: ApiClient(baseUrl: 'https://inutilise'),
        tokenStorage: SecureTokenStorage(),
      );

  @override
  Future<bool> hasSession() async => true;

  @override
  Future<PokouUser?> cachedProfile() async => const PokouUser(
    id: 1,
    phone: '+22890000000',
    fullName: '',
    plan: 'free',
  );

  @override
  Future<PokouUser> getMyProfile() async => const PokouUser(
    id: 1,
    phone: '+22890000000',
    fullName: '',
    plan: 'free',
  );

  @override
  Future<String?> serverInstanceId() async => 'test';
}

class _FakeWs extends WsClient {
  _FakeWs()
    : super(
        baseWsUrl: 'wss://inutilise',
        tokenStorage: SecureTokenStorage(),
        apiClient: ApiClient(baseUrl: 'https://inutilise'),
      );

  @override
  Future<void> connect() async {}

  @override
  void disconnect() {}
}

class _FakePush extends PushService {
  _FakePush(super.ref);

  @override
  void setSession({required bool authenticated, int? userId}) {}

  @override
  Future<void> registerCurrentToken() async {}

  @override
  void drainPendingAcceptedCall() {}
}

class _FakeStore extends PokouMessageStore {
  @override
  Future<void> clear() async {}

  @override
  Future<bool> claimFor(String owner) async => false;
}

void main() {
  testWidgets(
    'la page post-auth propose l’ajout de photo de profil sans « ? »',
    (tester) async {
      final container = ProviderContainer(
        overrides: [
          authRepositoryProvider.overrideWithValue(_FakeAuthRepo()),
          wsClientProvider.overrideWithValue(_FakeWs()),
          pushServiceProvider.overrideWith((ref) => _FakePush(ref)),
          pokouMessageStoreProvider.overrideWithValue(_FakeStore()),
        ],
      );
      addTearDown(container.dispose);

      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: localizedHarness(const OnboardingScreen()),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 100));

      expect(find.byIcon(Icons.person_outline), findsOneWidget);
      expect(find.byIcon(Icons.photo_camera_outlined), findsOneWidget);
      expect(find.text('?'), findsNothing);

      await tester.tap(find.byIcon(Icons.photo_camera_outlined));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));

      expect(find.byIcon(Icons.photo_library), findsOneWidget);
      expect(find.byIcon(Icons.camera_alt), findsOneWidget);
    },
  );
}
