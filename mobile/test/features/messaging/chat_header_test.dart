import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pokou/core/identity/identity_providers.dart';
import 'package:pokou/core/theme/app_theme.dart';
import 'package:pokou/core/widgets/identity_avatar.dart';
import 'package:pokou/core/widgets/status_halo.dart';
import 'package:pokou/core/widgets/verified_badge.dart';
import 'package:pokou/features/messaging/presentation/chat_header.dart';
import 'package:pokou/l10n/app_localizations.dart';
import 'package:pokou/l10n/app_localizations_fr.dart';

// Maquette du 21 déc., p. 17 (Lot 1 · 2b) et p. 43 (Discussions · 1) :
// flèche, petite photo sans anneau, le nom en gras, UNE ligne dessous, puis
// appel, vidéo et ⋮. Vérifié à la largeur d'un Galaxy S21 Ultra (411 dp).

const _width = 411.0;
final _fr = LFr();

Widget _avatar({int userId = 7}) => IdentityAvatar(
  userId: userId,
  avatar: null,
  displayName: 'Ama S.',
  size: 36,
  showPresence: false,
  statusRingThickness: 2,
  statusRingGap: 1.5,
);

Widget _header({
  required String name,
  Widget? status,
  List<Widget> badges = const [],
  Widget? avatar,
}) => ChatHeaderBar(
  onBack: () {},
  backTooltip: 'Retour',
  title: ChatHeaderTitle(
    avatar: avatar ?? _avatar(),
    name: name,
    badges: badges,
    status: status,
  ),
  actions: [
    ChatHeaderIconButton(icon: Icons.call_outlined, onPressed: () {}),
    ChatHeaderIconButton(icon: Icons.videocam_outlined, onPressed: () {}),
    ChatHeaderIconButton(icon: Icons.more_vert, onPressed: () {}),
  ],
);

Future<void> _pump(
  WidgetTester tester,
  Widget header, {
  Set<int> unseen = const {},
}) async {
  tester.view.physicalSize = const Size(1080, 2400);
  tester.view.devicePixelRatio = 1080 / _width;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    ProviderScope(
      overrides: [unseenStatusUsersProvider.overrideWith((ref) => unseen)],
      child: MaterialApp(
        locale: const Locale('fr'),
        localizationsDelegates: L.localizationsDelegates,
        supportedLocales: L.supportedLocales,
        theme: AppTheme.light,
        home: Scaffold(body: Column(children: [header, const Spacer()])),
      ),
    ),
  );
  await tester.pump();
}

/// Les textes de l'en-tête, dans l'ordre : le nom, puis la ligne d'état.
List<String> _texts(WidgetTester tester) => tester
    .widgetList<Text>(
      find.descendant(
        of: find.byType(ChatHeaderTitle),
        matching: find.byType(Text),
      ),
    )
    .map((t) => t.data ?? '')
    .where((t) => t.isNotEmpty && t != 'AS')
    .toList();

void _expectActionsVisible(WidgetTester tester) {
  for (final icon in [
    Icons.arrow_back,
    Icons.call_outlined,
    Icons.videocam_outlined,
    Icons.more_vert,
  ]) {
    final rect = tester.getRect(find.byIcon(icon));
    expect(rect.left, greaterThanOrEqualTo(0), reason: '$icon');
    expect(rect.right, lessThanOrEqualTo(_width), reason: '$icon');
  }
}

/// La vraie police de l'app : la police carrée du moteur de test donne à
/// chaque lettre la largeur de sa hauteur, et rien de ce qu'on mesure en
/// largeur ne vaudrait pour un téléphone.
Future<void> _loadInter() async {
  final loader = FontLoader('Inter');
  for (final weight in ['Regular', 'Medium', 'SemiBold', 'Bold']) {
    loader.addFont(
      File(
        'assets/fonts/Inter-$weight.ttf',
      ).readAsBytes().then((b) => ByteData.view(b.buffer)),
    );
  }
  await loader.load();
}

void main() {
  setUpAll(_loadInter);

  testWidgets('en ligne : le nom, une seule ligne, aucun « Chiffré »', (
    tester,
  ) async {
    await _pump(
      tester,
      _header(
        name: 'Ama S.',
        status: directChatStatusLine(
          _fr,
          typing: false,
          presence: const Presence(isOnline: true),
          proofOn: false,
        ),
      ),
    );
    expect(tester.takeException(), isNull);
    expect(_texts(tester), ['Ama S.', 'en ligne']);
    expect(find.textContaining('Chiffré'), findsNothing);
    expect(find.textContaining(_fr.e2eeEncrypted), findsNothing);
    // Pas d'anneau sans statut non vu.
    expect(find.byType(StatusHalo), findsNothing);
    _expectActionsVisible(tester);
    // Le nom tient en entier.
    final name = tester.renderObject<RenderParagraph>(find.text('Ama S.'));
    expect(name.didExceedMaxLines, isFalse);
  });

  testWidgets('vu aujourd\'hui à 09:13', (tester) async {
    final now = DateTime(2026, 12, 25, 11);
    await _pump(
      tester,
      _header(
        name: 'Ama S.',
        status: directChatStatusLine(
          _fr,
          typing: false,
          presence: Presence(
            isOnline: false,
            lastSeenAt: DateTime(2026, 12, 25, 9, 13),
          ),
          proofOn: false,
          now: now,
        ),
      ),
    );
    expect(_texts(tester), ['Ama S.', "vu aujourd'hui à 09:13"]);
    final line = tester.renderObject<RenderParagraph>(
      find.text("vu aujourd'hui à 09:13"),
    );
    expect(line.didExceedMaxLines, isFalse, reason: 'la ligne tient entière');
  });

  testWidgets('« écrit… » prend la place de la présence', (tester) async {
    await _pump(
      tester,
      _header(
        name: 'Ama S.',
        status: directChatStatusLine(
          _fr,
          typing: true,
          presence: const Presence(isOnline: true),
          proofOn: true,
        ),
        badges: const [ChatHeaderProofBadge()],
      ),
    );
    expect(_texts(tester), ['Ama S.', 'écrit…']);
    // Le mode preuve reste signalé, à côté du nom, sans ligne de plus.
    expect(find.byIcon(Icons.gavel_outlined), findsOneWidget);
  });

  test('ordre de la ligne d\'état', () {
    String? text(ChatHeaderStatusLine? line) => line?.text;
    expect(
      text(
        directChatStatusLine(_fr, typing: false, presence: null, proofOn: true),
      ),
      _fr.proofDirectHeaderSubtitle,
    );
    expect(
      directChatStatusLine(_fr, typing: false, presence: null, proofOn: false),
      isNull,
      reason: 'rien plutôt qu\'une ligne vide',
    );
  });

  testWidgets('nom long, badge certifié et mode preuve : ça tient', (
    tester,
  ) async {
    const long = 'Adjoa Mensah-Kouassi, Boutique du Grand Marché';
    await _pump(
      tester,
      _header(
        name: long,
        badges: const [
          VerifiedBadge(size: 15, pro: true),
          ChatHeaderProofBadge(),
        ],
        status: directChatStatusLine(
          _fr,
          typing: false,
          presence: Presence(
            isOnline: false,
            lastSeenAt: DateTime(2026, 12, 25, 9, 13),
          ),
          proofOn: true,
          now: DateTime(2026, 12, 25, 11),
        ),
      ),
    );
    expect(tester.takeException(), isNull, reason: 'aucun débordement');
    _expectActionsVisible(tester);
    final name = tester.getRect(find.text(long));
    expect(
      name.width,
      greaterThan(110),
      reason: 'le nom garde une largeur lisible avant de s\'abréger',
    );
    expect(
      tester.renderObject<RenderParagraph>(find.text(long)).didExceedMaxLines,
      isTrue,
      reason: 'abrégé sur une ligne, pas sur deux',
    );
    expect(_texts(tester).length, 2);
  });

  testWidgets('statut non vu : un anneau fin, et seulement dans ce cas', (
    tester,
  ) async {
    await _pump(tester, _header(name: 'Ama S.'), unseen: {7});
    final halo = tester.widget<StatusHalo>(find.byType(StatusHalo));
    expect(halo.thickness, 2);
    expect(halo.size, 36, reason: 'la photo ne grandit pas');
  });

  testWidgets('groupe : « Famille Koffi », « 9 membres »', (tester) async {
    await _pump(
      tester,
      _header(
        name: 'Famille Koffi',
        avatar: const CircleAvatar(radius: 18, child: Icon(Icons.groups)),
        status: ChatHeaderStatusLine(text: _fr.groupInvitationMembers(9)),
      ),
    );
    expect(tester.takeException(), isNull);
    expect(_texts(tester), ['Famille Koffi', '9 membres']);
    _expectActionsVisible(tester);
  });
}
