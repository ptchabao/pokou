import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pokou/core/sharing/incoming/incoming_share_controller.dart';
import 'package:pokou/core/sharing/incoming/shared_content.dart';
import 'package:pokou/features/contacts/data/contact_model.dart';
import 'package:pokou/features/contacts/data/conversation_summary.dart';
import 'package:pokou/features/contacts/presentation/contacts_controller.dart';
import 'package:pokou/features/contacts/presentation/discussions_controller.dart';
import 'package:pokou/features/groups/data/group_model.dart';
import 'package:pokou/features/groups/presentation/group_controller.dart';
import 'package:pokou/features/messaging/presentation/forward_screen.dart'
    show ForwardTarget;
import 'package:pokou/features/messaging/presentation/share_target_screen.dart';
import 'package:pokou/features/parental/application/age_gate.dart';
import 'package:pokou/features/parental/data/parental_models.dart';
import 'package:pokou/l10n/app_localizations.dart';

ConversationSummary _contact(int userId, String name) => ConversationSummary(
  kind: 'contact',
  id: userId,
  name: name,
  avatar: null,
  isPinned: false,
  isMuted: false,
  isArchived: false,
  isUnknownContact: false,
  contactUserId: userId,
  lastMessage: null,
  unreadCount: 0,
);

ConversationSummary _group(int id, String name) => ConversationSummary(
  kind: 'group',
  id: id,
  name: name,
  avatar: null,
  isPinned: false,
  isMuted: false,
  isArchived: false,
  isUnknownContact: false,
  contactUserId: null,
  lastMessage: null,
  unreadCount: 0,
);

const _image = SharedFile(
  path: '/nulle/part/photo.jpg',
  name: 'photo.jpg',
  mimeType: 'image/jpeg',
  kind: SharedFileKind.image,
  sizeBytes: 1000,
);

const _contactCard = SharedFile(
  path: '/nulle/part/Awa.vcf',
  name: 'Awa.vcf',
  mimeType: 'text/vcard',
  kind: SharedFileKind.contact,
  sizeBytes: 100,
);

Widget _screen(
  SharedContent content, {
  ParentalStatus? parental,
  List<ConversationSummary>? discussions,
}) => ProviderScope(
  overrides: [
    discussionsProvider.overrideWith(
      (ref) => Stream.value(
        discussions ??
            [
              for (var i = 1; i <= 6; i++) _contact(i, 'Contact $i'),
              _group(70, 'Quartier'),
            ],
      ),
    ),
    contactsProvider.overrideWith(
      (ref) => Stream.value(const <PokouContact>[]),
    ),
    myGroupsProvider.overrideWith((ref) => Stream.value(const <Group>[])),
    parentalStatusProvider.overrideWith((ref) async => parental),
  ],
  child: MaterialApp(
    locale: const Locale('fr'),
    localizationsDelegates: L.localizationsDelegates,
    supportedLocales: L.supportedLocales,
    home: ShareTargetScreen(
      share: PendingShare(content: content),
      myUserId: 1,
    ),
  ),
);

/// « Envoyer à… » : sélection multiple plafonnée, « Mon statut » quand le
/// contenu s'y prête, groupes grisés quand la règle l'impose.
void main() {
  group('toggleShareTarget', () {
    test('ajoute, retire, et refuse au-delà de 5', () {
      final chosen = <String, ForwardTarget>{};
      for (var i = 1; i <= 5; i++) {
        expect(toggleShareTarget(chosen, ForwardTarget.contact(i, 'C$i')), isTrue);
      }
      expect(toggleShareTarget(chosen, const ForwardTarget.contact(6, 'C6')), isFalse);
      expect(chosen, hasLength(5));
      // Retirer reste toujours possible, et libère une place.
      expect(toggleShareTarget(chosen, const ForwardTarget.contact(1, 'C1')), isTrue);
      expect(chosen, hasLength(4));
      expect(toggleShareTarget(chosen, const ForwardTarget.contact(6, 'C6')), isTrue);
    });
  });

  testWidgets('photo : « Mon statut » en tête, les noms choisis sur la barre', (
    tester,
  ) async {
    // Un écran haut : toutes les lignes visibles, sans défilement.
    tester.view.physicalSize = const Size(900, 2400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(_screen(const SharedContent(files: [_image])));
    await tester.pumpAndSettle();

    expect(find.text('Envoyer à…'), findsOneWidget);
    expect(find.text('Mon statut'), findsOneWidget);
    expect(find.text('Choisis jusqu\'à 5 discussions'), findsOneWidget);

    for (final key in ['share-target-c1', 'share-target-g70']) {
      final tile = find.byKey(ValueKey(key));
      await tester.ensureVisible(tile);
      await tester.tap(tile);
      await tester.pump();
    }
    expect(
      tester.widget<Text>(find.byKey(const ValueKey('share-chosen-names'))).data,
      'Contact 1, Quartier',
    );
  });

  testWidgets('au-delà de 5 discussions, le sixième choix est refusé et dit', (
    tester,
  ) async {
    await tester.pumpWidget(
      _screen(const SharedContent(text: 'https://exemple.ci')),
    );
    await tester.pumpAndSettle();
    for (var i = 1; i <= 6; i++) {
      final tile = find.byKey(ValueKey('share-target-c$i'));
      await tester.ensureVisible(tile);
      await tester.tap(tile);
      await tester.pump();
    }
    expect(find.text('5 discussions au maximum.'), findsOneWidget);
    final names = tester
        .widget<Text>(find.byKey(const ValueKey('share-chosen-names')))
        .data!;
    expect(names.split(', '), hasLength(5));
    expect(names, isNot(contains('Contact 6')));
  });

  testWidgets('plusieurs fichiers : pas de « Mon statut »', (tester) async {
    await tester.pumpWidget(
      _screen(const SharedContent(files: [_image, _image])),
    );
    await tester.pumpAndSettle();
    expect(find.text('Mon statut'), findsNothing);
  });

  testWidgets('fiche contact : les groupes sont grisés, avec la raison', (
    tester,
  ) async {
    await tester.pumpWidget(_screen(const SharedContent(files: [_contactCard])));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('share-target-g70')), findsNothing);
    expect(
      find.textContaining('Une fiche contact ne part pas dans un groupe'),
      findsOneWidget,
    );
  });

  testWidgets('compte mineur : statut et groupes fermés par le parent', (
    tester,
  ) async {
    await tester.pumpWidget(
      _screen(
        const SharedContent(files: [_image]),
        parental: const ParentalStatus(
          ageGroup: 'child',
          required: true,
          status: 'active',
          settings: ParentalSettings(allowGroups: false, allowStatuses: false),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Mon statut'), findsNothing);
    expect(find.byKey(const ValueKey('share-target-g70')), findsNothing);
    expect(
      find.text('Les groupes sont désactivés par ton parent.'),
      findsOneWidget,
    );
    // Les personnes restent possibles : le serveur décide pour chacune
    // (contacts approuvés par le parent).
    expect(find.byKey(const ValueKey('share-target-c1')), findsOneWidget);
  });
}
