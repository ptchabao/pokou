import 'dart:ui' show DisplayFeature, DisplayFeatureState, DisplayFeatureType;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pokou/core/country/country_config.dart';
import 'package:pokou/features/auth/data/user_model.dart';
import 'package:pokou/features/auth/presentation/auth_controller.dart';
import 'package:pokou/features/contacts/data/conversation_summary.dart';
import 'package:pokou/features/contacts/presentation/discussions_controller.dart';
import 'package:pokou/features/inbox/presentation/adaptive_discussions.dart';
import 'package:pokou/features/inbox/presentation/inbox_screen.dart';
import 'package:pokou/l10n/app_localizations.dart';

/// Les tailles visées.
abstract final class FoldableSizes {
  static const phone = Size(360, 800);
  static const foldClosed = Size(344, 882);
  static const foldOpenLandscape = Size(840, 690);
  static const foldOpenPortrait = Size(690, 840);
  static const ipad = Size(1024, 1366);
  static const flexWindow = Size(260, 320);
}

/// Un pli vertical à plat, au milieu (Fold déplié tenu comme un livre).
DisplayFeature verticalFold(Size size, {double width = 0}) => DisplayFeature(
  bounds: Rect.fromLTWH(size.width / 2 - width / 2, 0, width, size.height),
  type: width > 0 ? DisplayFeatureType.hinge : DisplayFeatureType.fold,
  state: DisplayFeatureState.postureFlat,
);

/// Un pli horizontal à moitié ouvert : le mode « table ».
DisplayFeature tabletopFold(Size size) => DisplayFeature(
  bounds: Rect.fromLTWH(0, size.height / 2, size.width, 0),
  type: DisplayFeatureType.fold,
  state: DisplayFeatureState.postureHalfOpened,
);

void setWindow(
  WidgetTester tester,
  Size size, {
  List<DisplayFeature> features = const [],
  double dpr = 2,
}) {
  tester.view.devicePixelRatio = dpr;
  tester.view.physicalSize = size * dpr;
  tester.view.displayFeatures = features;
}

class SignedIn extends StateNotifier<AuthState> implements AuthController {
  SignedIn()
    : super(
        AuthState.authenticated(
          const PokouUser(
            id: 7,
            fullName: 'Afi Mensah',
            phone: '+22890112247',
            plan: 'FREE',
          ),
        ),
      );

  @override
  dynamic noSuchMethod(Invocation invocation) => null;
}

ConversationSummary chat(int i, String name, String last) =>
    ConversationSummary.fromJson({
      'kind': 'contact',
      'id': i,
      'name': name,
      'contact_user_id': 100 + i,
      'unread_count': 0,
      'last_message': {
        'id': 'm$i',
        'content': last,
        'created_at': DateTime.now()
            .subtract(Duration(minutes: 7 * i))
            .toIso8601String(),
        'sender_id': 100 + i,
        'message_type': 'TEXT',
      },
    });

final sampleChats = [
  chat(1, 'Ama', 'Je passe à 11 h'),
  chat(2, 'Kossi', 'D’accord pour 11 500'),
  chat(3, 'Afi Dossou', 'Merci beaucoup'),
];

/// Une discussion factice : un fil, une flèche retour (comme l'en-tête de
/// `ConversationScreen`) et une barre de saisie SANS contrôleur fourni — son
/// texte vit dans l'état du widget, il ne survit que si l'écran n'est pas
/// reconstruit.
class FakeDiscussion extends StatelessWidget {
  const FakeDiscussion({super.key, required this.name});

  final String name;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Row(
              children: [
                IconButton(
                  key: const Key('fake-back'),
                  icon: const Icon(Icons.arrow_back),
                  onPressed: () => Navigator.of(context).maybePop(),
                ),
                Expanded(child: Text('fil:$name')),
              ],
            ),
            const Spacer(),
            const TextField(key: Key('fake-draft')),
          ],
        ),
      ),
    );
  }
}

/// La coquille réelle (`InboxScreen`), au lot 1 (Discussions, Statuts,
/// Appels, Réglages), avec une liste de discussions et une discussion
/// factice.
Widget inboxApp({
  List<Override> extra = const [],
  Widget Function(ConversationSummary chat)? discussion,
  Locale locale = const Locale('fr'),
  ThemeData? theme,
}) {
  return ProviderScope(
    overrides: [
      currentCountryConfigProvider.overrideWithValue(
        const CountryConfig(country: 'TG', modules: {}),
      ),
      authControllerProvider.overrideWith((ref) => SignedIn()),
      discussionsProvider.overrideWith((ref) => Stream.value(sampleChats)),
      discussionScreenBuilderProvider.overrideWithValue(
        (chat, me) =>
            discussion?.call(chat) ??
            FakeDiscussion(key: ValueKey(chat.name), name: chat.name),
      ),
      ...extra,
    ],
    child: MaterialApp(
      debugShowCheckedModeBanner: false,
      locale: locale,
      theme: theme,
      localizationsDelegates: L.localizationsDelegates,
      supportedLocales: L.supportedLocales,
      home: const InboxScreen(),
    ),
  );
}

Future<void> settle(WidgetTester tester, [int frames = 6]) async {
  for (var i = 0; i < frames; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}
