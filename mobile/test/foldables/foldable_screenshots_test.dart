// Captures de Pokou sur téléphones pliants et tablettes, rendues par
// Flutter avec les vraies polices (Inter, Outfit, icônes Material).
//
// Ne tourne que sur demande — ce n'est pas un test de non-régression :
//
//   POKOU_SCREENSHOTS=1 flutter test test/foldables/foldable_screenshots_test.dart
//
// Les PNG sont écrits dans build-foldables/screenshots/ (ignoré par git).
// La coquille et la liste des discussions sont les vraies (`InboxScreen`,
// `ContactsScreen`) ; la discussion ouverte est celle du mode démo de la
// démonstration (`_ShotConversation`, vrais en-tête et barre de saisie), le
// vrai écran de discussion demandant un compte, une base et un serveur.
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pokou/core/api/api_client.dart';
import 'package:pokou/core/providers.dart';
import 'package:pokou/core/storage/secure_token_storage.dart';
import 'package:pokou/core/theme/app_colors.dart';
import 'package:pokou/core/theme/app_theme.dart';
import 'package:pokou/core/ws/ws_client.dart';
import 'package:pokou/core/widgets/contact_avatar.dart';
import 'package:pokou/features/contacts/data/conversation_summary.dart';
import 'package:pokou/features/messaging/presentation/chat_header.dart';
import 'package:pokou/features/messaging/presentation/composer/composer_input.dart';
import 'package:pokou/features/messaging/presentation/composer/composer_state.dart';
import 'package:pokou/features/messaging/presentation/composer/mic_button.dart';
import 'package:pokou/desktop/demo/desktop_demo_store.dart';
import 'package:pokou/features/calls/presentation/incoming_call_screen.dart';
import 'package:pokou/features/calls/presentation/ringtone_player.dart';
import 'package:pokou/features/contacts/data/contact_model.dart';
import 'package:pokou/features/contacts/presentation/contacts_controller.dart';
import 'package:pokou/features/contacts/presentation/discussions_controller.dart';
import 'package:pokou/features/griot/data/griot_models.dart';
import 'package:pokou/features/griot/presentation/griot_player_screen.dart';
import 'package:pokou/features/inbox/presentation/adaptive_discussions.dart';
import 'package:pokou/l10n/app_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../features/inbox/foldable_harness.dart';

final _enabled = Platform.environment['POKOU_SCREENSHOTS'] != null;
const _outDir = 'build-foldables/screenshots';

Future<void> _loadFonts() async {
  Future<void> family(String name, List<String> assets) async {
    final loader = FontLoader(name);
    for (final asset in assets) {
      loader.addFont(rootBundle.load(asset));
    }
    await loader.load();
  }

  await family('Inter', [
    'assets/fonts/Inter-Regular.ttf',
    'assets/fonts/Inter-Medium.ttf',
    'assets/fonts/Inter-SemiBold.ttf',
    'assets/fonts/Inter-Bold.ttf',
  ]);
  await family('Outfit', [
    'assets/fonts/Outfit-SemiBold.ttf',
    'assets/fonts/Outfit-Bold.ttf',
  ]);
  final flutterRoot = Platform.environment['FLUTTER_ROOT'] ?? '';
  final icons = File(
    '$flutterRoot/bin/cache/artifacts/material_fonts/MaterialIcons-Regular.otf',
  );
  if (icons.existsSync()) {
    final loader = FontLoader('MaterialIcons')
      ..addFont(Future.value(ByteData.sublistView(icons.readAsBytesSync())));
    await loader.load();
  }
}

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

/// Une discussion pour les captures : le vrai en-tête (`ChatHeaderBar`) et
/// la vraie barre de saisie (`ComposerInputPill`), quelques bulles calées,
/// comme dans `ConversationScreen`, sur `MediaQuery.sizeOf(context)`.
class _ShotConversation extends StatefulWidget {
  const _ShotConversation({required this.chat});

  final ConversationSummary chat;

  @override
  State<_ShotConversation> createState() => _ShotConversationState();
}

class _ShotConversationState extends State<_ShotConversation> {
  final _text = TextEditingController(text: 'Je passe vers 11 h, ça te va ?');
  final _focus = FocusNode();

  @override
  void dispose() {
    _text.dispose();
    _focus.dispose();
    super.dispose();
  }

  Widget _bubble(String text, String time, {required bool mine}) {
    final maxWidth = MediaQuery.sizeOf(context).width * 0.8;
    return Align(
      alignment: mine ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        constraints: BoxConstraints(maxWidth: maxWidth),
        margin: const EdgeInsets.symmetric(vertical: 3),
        padding: const EdgeInsets.fromLTRB(12, 8, 12, 6),
        decoration: BoxDecoration(
          color: mine ? AppColors.chatBubbleSent : AppColors.chatBubbleReceived,
          border: Border.all(
            color: mine
                ? AppColors.chatBubbleSentBorder
                : AppColors.chatBubbleReceivedBorder,
          ),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              text,
              style: TextStyle(fontSize: 15, color: AppColors.textPrimary),
            ),
            const SizedBox(height: 2),
            Text(
              time,
              style: TextStyle(fontSize: 11, color: AppColors.chatTimestamp),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.chatBackground,
      body: Column(
        children: [
          ChatHeaderBar(
            onBack: () => Navigator.of(context).maybePop(),
            backTooltip: 'Retour',
            title: ChatHeaderTitle(
              avatar: ContactAvatar(
                avatar: null,
                displayName: widget.chat.name,
                size: 36,
              ),
              name: widget.chat.name,
              status: Text(
                'en ligne',
                maxLines: 1,
                style: TextStyle(fontSize: 12.5, color: AppColors.textMuted),
              ),
            ),
            actions: [
              ChatHeaderIconButton(
                icon: Icons.videocam_outlined,
                onPressed: () {},
              ),
              ChatHeaderIconButton(icon: Icons.call_outlined, onPressed: () {}),
              ChatHeaderIconButton(icon: Icons.more_vert, onPressed: () {}),
            ],
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              children: [
                _bubble(
                  'Bonjour ! Tu es toujours partante pour la réunion de '
                      'samedi chez Tante Akissi ?',
                  '07:31',
                  mine: false,
                ),
                _bubble(
                  'Oui, bien sûr. J’apporte les boissons.',
                  '07:33',
                  mine: true,
                ),
                _bubble(
                  'Super. Kossi demande si on peut commencer à 10 h au lieu '
                      'de 11 h, pour finir avant la pluie.',
                  '07:40',
                  mine: false,
                ),
                _bubble('D’accord pour 10 h 👍', '07:41', mine: true),
                _bubble(
                  'Parfait, je préviens tout le monde.',
                  '07:45',
                  mine: false,
                ),
              ],
            ),
          ),
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(8, 4, 8, 8),
              child: Row(
                children: [
                  Expanded(
                    child: ComposerInputPill(
                      controller: _text,
                      focusNode: _focus,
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
                    state: const ComposerMachine().onTextChanged(
                      const ComposerState(),
                      _text.text,
                    ),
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
            ),
          ),
        ],
      ),
    );
  }
}

final _boundary = GlobalKey();

Future<void> _shoot(
  WidgetTester tester,
  String name, {
  required Size size,
  required Widget app,
  List<ui.DisplayFeature> features = const [],
  Brightness brightness = Brightness.light,
  Future<void> Function(WidgetTester tester)? before,
}) async {
  setWindow(tester, size, features: features);
  AppColors.applyBrightness(brightness);
  await tester.pumpWidget(const SizedBox());
  await tester.pumpWidget(RepaintBoundary(key: _boundary, child: app));
  await settle(tester, 8);
  if (before != null) await before(tester);
  await settle(tester, 4);
  // Avertissements de débogage préexistants (voir adaptive_discussions_test).
  tester.takeException();
  await tester.runAsync(() async {
    final render =
        _boundary.currentContext!.findRenderObject()! as RenderRepaintBoundary;
    final image = await render.toImage(pixelRatio: 2);
    final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
    final file = File('$_outDir/$name.png')..createSync(recursive: true);
    file.writeAsBytesSync(bytes!.buffer.asUint8List());
  });
  await tester.pumpWidget(const SizedBox());
  AppColors.applyBrightness(Brightness.light);
}

/// La coquille réelle, avec les discussions du mode démo et leur fil.
Widget _inbox({Brightness brightness = Brightness.light}) => inboxApp(
  theme: brightness == Brightness.dark ? AppTheme.dark : AppTheme.light,
  extra: [
    discussionsProvider.overrideWith(
      (ref) => Stream.value(ref.read(desktopDemoStoreProvider).chats),
    ),
    discussionScreenBuilderProvider.overrideWithValue(
      (chat, me) => _ShotConversation(chat: chat),
    ),
  ],
);

Future<void> _openAwa(WidgetTester tester) async {
  await tester.tap(find.text('Awa Traoré').first);
  await tester.pump();
  await settle(tester, 8);
}

void main() {
  setUpAll(() async {
    if (_enabled) await _loadFonts();
  });

  testWidgets('captures pliants', skip: !_enabled, (tester) async {
    SharedPreferences.setMockInitialValues({});
    addTearDown(tester.view.reset);

    await _shoot(
      tester,
      '01-telephone-360x800-liste',
      size: FoldableSizes.phone,
      app: _inbox(),
    );
    await _shoot(
      tester,
      '02-telephone-360x800-discussion',
      size: FoldableSizes.phone,
      app: _inbox(),
      before: _openAwa,
    );
    await _shoot(
      tester,
      '03-fold-plie-344x882-liste',
      size: FoldableSizes.foldClosed,
      app: _inbox(),
    );
    await _shoot(
      tester,
      '04-fold-deplie-paysage-840x690-rail',
      size: FoldableSizes.foldOpenLandscape,
      app: _inbox(),
      before: _openAwa,
    );
    await _shoot(
      tester,
      '05-fold-deplie-paysage-840x690-vide',
      size: FoldableSizes.foldOpenLandscape,
      app: _inbox(),
    );
    const portrait = FoldableSizes.foldOpenPortrait;
    await _shoot(
      tester,
      '06-fold-deplie-portrait-690x840-pli',
      size: portrait,
      features: [verticalFold(portrait)],
      app: _inbox(),
      before: _openAwa,
    );
    await _shoot(
      tester,
      '07-charniere-690x840-24dp',
      size: portrait,
      features: [verticalFold(portrait, width: 24)],
      app: _inbox(),
      before: _openAwa,
    );
    await _shoot(
      tester,
      '08-ipad-1024x1366-discussion',
      size: FoldableSizes.ipad,
      app: _inbox(),
      before: _openAwa,
    );
    await _shoot(
      tester,
      '09-ipad-1024x1366-reglages-centres',
      size: FoldableSizes.ipad,
      app: _inbox(),
      before: (tester) async {
        await tester.tap(find.text('Réglages'));
        await settle(tester);
      },
    );
    await _shoot(
      tester,
      '10-fold-deplie-paysage-sombre',
      size: FoldableSizes.foldOpenLandscape,
      brightness: Brightness.dark,
      app: _inbox(brightness: Brightness.dark),
      before: _openAwa,
    );
    // Plié pendant la discussion : elle seule, en plein écran.
    await _shoot(
      tester,
      '11-replie-344x882-discussion-plein-ecran',
      size: FoldableSizes.foldOpenLandscape,
      app: _inbox(),
      before: (tester) async {
        await _openAwa(tester);
        setWindow(tester, FoldableSizes.foldClosed);
        await settle(tester);
      },
    );
    await _shoot(
      tester,
      '12-flex-window-260x320-liste',
      size: FoldableSizes.flexWindow,
      app: _inbox(),
    );
    await _shoot(
      tester,
      '13-flex-window-260x320-appel-entrant',
      size: FoldableSizes.flexWindow,
      app: ProviderScope(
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
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          locale: const Locale('fr'),
          localizationsDelegates: L.localizationsDelegates,
          supportedLocales: L.supportedLocales,
          theme: AppTheme.light,
          home: IncomingCallScreen(
            room: 'r',
            fromUserId: 42,
            callType: '1:1',
            isVideo: true,
            callerName: 'Awa Traoré',
            ringtonePlayer: _SilentRingtone(),
          ),
        ),
      ),
    );
    const flat = FoldableSizes.foldOpenLandscape;
    await _shoot(
      tester,
      '14-mode-table-840x690-griot',
      size: flat,
      features: [tabletopFold(flat)],
      app: ProviderScope(
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          locale: const Locale('fr'),
          localizationsDelegates: L.localizationsDelegates,
          supportedLocales: L.supportedLocales,
          theme: AppTheme.light,
          home: GriotPlayerScreen(
            episode: GriotEpisode.fromJson({
              'id': 1,
              'series_id': 1,
              'series_title': 'Grandes figures',
              'number': 1,
              'title': 'La reine Abla Pokou',
              'youtube_url': 'https://youtu.be/Xv4O_RhYu1k',
            }),
          ),
        ),
      ),
    );
  });
}
