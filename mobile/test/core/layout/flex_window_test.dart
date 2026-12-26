// Le petit écran extérieur du Galaxy Z Flip (« Flex Window », environ
// 260 × 320 dp) : les écrans clés s'y affichent sans débordement.
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pokou/core/api/api_client.dart';
import 'package:pokou/core/identity/identity_providers.dart';
import 'package:pokou/core/providers.dart';
import 'package:pokou/core/storage/secure_token_storage.dart';
import 'package:pokou/core/theme/app_theme.dart';
import 'package:pokou/core/widgets/identity_avatar.dart';
import 'package:pokou/core/ws/ws_client.dart';
import 'package:pokou/features/calls/presentation/incoming_call_screen.dart';
import 'package:pokou/features/calls/presentation/ringtone_player.dart';
import 'package:pokou/features/contacts/data/contact_model.dart';
import 'package:pokou/features/contacts/presentation/contacts_controller.dart';
import 'package:pokou/features/messaging/data/direct_message_model.dart';
import 'package:pokou/features/messaging/presentation/bubble_widgets.dart';
import 'package:pokou/features/messaging/presentation/chat_header.dart';
import 'package:pokou/features/messaging/presentation/composer/composer_input.dart';
import 'package:pokou/features/messaging/presentation/composer/composer_state.dart';
import 'package:pokou/features/messaging/presentation/composer/mic_button.dart';
import 'package:pokou/l10n/app_localizations.dart';

import '../../features/inbox/foldable_harness.dart';

class _SilentRingtone implements RingtonePlayer {
  @override
  Future<void> playRingtone() async {}

  @override
  Future<void> playRingback() async {}

  @override
  Future<void> stop() async {}

  @override
  Future<void> dispose() async {}
}

Widget _app(Widget home, {List<Override> overrides = const []}) =>
    ProviderScope(
      overrides: overrides,
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        locale: const Locale('fr'),
        localizationsDelegates: L.localizationsDelegates,
        supportedLocales: L.supportedLocales,
        theme: AppTheme.light,
        home: home,
      ),
    );

void main() {
  for (final size in [FoldableSizes.flexWindow, const Size(260, 260)]) {
    final label = '${size.width.toInt()}×${size.height.toInt()}';

    testWidgets('$label : appel entrant, sans débordement', (tester) async {
      setWindow(tester, size);
      addTearDown(tester.view.reset);
      await tester.pumpWidget(
        _app(
          IncomingCallScreen(
            room: 'r',
            fromUserId: 42,
            callType: '1:1',
            isVideo: true,
            callerName: 'Adjoa Mensah-Kpodar',
            ringtonePlayer: _SilentRingtone(),
          ),
          overrides: [
            wsClientProvider.overrideWithValue(
              WsClient(
                baseWsUrl: 'wss://unused',
                tokenStorage: SecureTokenStorage(),
                apiClient: ApiClient(baseUrl: 'https://unused'),
              ),
            ),
            contactsProvider.overrideWith(
              (ref) => Stream.value(<PokouContact>[]),
            ),
          ],
        ),
      );
      await tester.pump(const Duration(milliseconds: 100));
      expect(tester.takeException(), isNull);
      // Décrocher et refuser restent atteignables.
      await tester.scrollUntilVisible(
        find.text('Accepter'),
        100,
        scrollable: find.byType(Scrollable).first,
      );
      expect(find.text('Accepter').hitTestable(), findsOneWidget);
      expect(find.text('Refuser').hitTestable(), findsOneWidget);
      // Quitter l'écran arrête le minuteur de 60 s.
      await tester.pumpWidget(const SizedBox());
    });

    testWidgets('$label : en-tête de discussion, sans débordement', (
      tester,
    ) async {
      setWindow(tester, size);
      addTearDown(tester.view.reset);
      await tester.pumpWidget(
        _app(
          Scaffold(
            body: Column(
              children: [
                ChatHeaderBar(
                  onBack: () {},
                  backTooltip: 'Retour',
                  title: const ChatHeaderTitle(
                    avatar: IdentityAvatar(
                      userId: 7,
                      avatar: null,
                      displayName: 'Ama S.',
                      size: 36,
                      showPresence: false,
                    ),
                    name: 'Ama Sossou-Kouassi',
                    status: Text('vu aujourd’hui à 09:13', maxLines: 1),
                  ),
                  actions: [
                    ChatHeaderIconButton(
                      icon: Icons.videocam_outlined,
                      onPressed: () {},
                    ),
                    ChatHeaderIconButton(
                      icon: Icons.call_outlined,
                      onPressed: () {},
                    ),
                    ChatHeaderIconButton(
                      icon: Icons.more_vert,
                      onPressed: () {},
                    ),
                  ],
                ),
                const Spacer(),
              ],
            ),
          ),
          overrides: [
            unseenStatusUsersProvider.overrideWith((ref) => const <int>{}),
          ],
        ),
      );
      await tester.pump();
      expect(tester.takeException(), isNull);
      expect(find.byIcon(Icons.more_vert).hitTestable(), findsOneWidget);
      // Le nom garde une vraie place (la photo s'efface sur cet écran).
      expect(
        tester.getSize(find.text('Ama Sossou-Kouassi')).width,
        greaterThan(70),
      );
    });

    testWidgets('$label : réponse citée et barre de saisie', (tester) async {
      setWindow(tester, size);
      addTearDown(tester.view.reset);
      final controller = TextEditingController();
      addTearDown(controller.dispose);
      final focus = FocusNode();
      addTearDown(focus.dispose);
      await tester.pumpWidget(
        _app(
          Scaffold(
            body: Column(
              children: [
                const Spacer(),
                const ReplyPreviewBanner(
                  preview: MessageReplyPreview(
                    id: 'q1',
                    senderId: 2,
                    messageType: 'TEXT',
                    content:
                        'On se retrouve dimanche après la messe, devant la '
                        'pharmacie du Golfe ?',
                  ),
                  senderLabel: 'Kossi Agbodjan',
                  isMine: false,
                ),
                Row(
                  children: [
                    Expanded(
                      child: ComposerInputPill(
                        controller: controller,
                        focusNode: focus,
                        hintText: 'Message',
                        emojiOpen: false,
                        enabled: true,
                        onAttach: () {},
                        onToggleEmoji: () {},
                        onCamera: () {},
                        onSubmitted: (_) {},
                        attachTooltip: 'Joindre',
                        emojiTooltip: 'Emoji',
                        cameraTooltip: 'Appareil photo',
                      ),
                    ),
                    ComposerActionButton(
                      state: const ComposerState(),
                      machine: const ComposerMachine(),
                      enabled: true,
                      onSendText: () {},
                      onSendRecording: () {},
                      onRecordStart: () {},
                      onStateChanged: (_) {},
                      onRelease: (_) {},
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      );
      await tester.pump();
      expect(tester.takeException(), isNull);
    });
  }
}
