import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pokou/features/auth/data/user_model.dart';
import 'package:pokou/features/auth/presentation/auth_controller.dart';
import 'package:pokou/features/contacts/data/contact_model.dart';
import 'package:pokou/features/contacts/data/contacts_repository.dart';
import 'package:pokou/features/contacts/data/device_contacts_service.dart';
import 'package:pokou/features/contacts/presentation/add_contact_screen.dart';
import 'package:pokou/features/contacts/presentation/contacts_controller.dart';
import 'package:pokou/features/messaging/presentation/unknown_sender_card.dart';
import 'package:pokou/l10n/app_localizations.dart';

class _SignedIn extends StateNotifier<AuthState> implements AuthController {
  _SignedIn()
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

class _Repo implements ContactsRepository {
  final added = <({String phone, String displayName})>[];
  int syncCalls = 0;

  @override
  Future<PokouContact> add({
    required String phone,
    required String displayName,
  }) async {
    added.add((phone: phone, displayName: displayName));
    return PokouContact(
      id: 1,
      phone: phone,
      displayName: displayName,
      contactUserId: 42,
      isRegistered: true,
    );
  }

  @override
  Future<List<PokouContact>> syncDevice(
    List<DeviceContactEntry> entries,
  ) async {
    syncCalls++;
    return const [];
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Device extends DeviceContactsService {
  _Device({this.writeGranted = true});

  final bool writeGranted;
  int writeRequests = 0;
  final saved = <({String first, String last, String phone})>[];

  @override
  Future<bool> hasPermission() async => true;

  @override
  Future<bool> requestWritePermission() async {
    writeRequests++;
    return writeGranted;
  }

  @override
  Future<bool> saveToDevice({
    required String firstName,
    required String lastName,
    required String phone,
  }) async {
    saved.add((first: firstName, last: lastName, phone: phone));
    return true;
  }

  @override
  Future<List<DeviceContactEntry>> readAll({
    required String myPhoneE164,
  }) async => [
    for (final s in saved)
      DeviceContactEntry(phone: s.phone, name: '${s.first} ${s.last}'.trim()),
  ];
}

/// Le gestionnaire d'« Ajouter » de la discussion, tel quel : l'encadré,
/// la page poussée, et le nom choisi qui remplace celui de l'en-tête.
class _ConversationHost extends StatefulWidget {
  const _ConversationHost({this.knownPhone});

  final String? knownPhone;

  @override
  State<_ConversationHost> createState() => _ConversationHostState();
}

class _ConversationHostState extends State<_ConversationHost> {
  String? _savedName;

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(_savedName ?? 'Kossi Agbeko')),
    body: UnknownSenderCard(
      contactUserId: 42,
      knownPhone: widget.knownPhone,
      onBlock: () {},
      onReport: () {},
      onAdd: (phone) async {
        final saved = await openAddContact(
          context,
          suggestedName: 'Kossi Agbeko',
          phone: phone,
          userId: 42,
        );
        if (saved != null && mounted) {
          setState(() => _savedName = saved.displayName);
        }
      },
    ),
  );
}

Widget _app({
  required Widget home,
  required _Repo repo,
  required _Device device,
  String? peerPhone,
}) => ProviderScope(
  overrides: [
    authControllerProvider.overrideWith((ref) => _SignedIn()),
    contactsRepositoryProvider.overrideWithValue(repo),
    deviceContactsServiceProvider.overrideWithValue(device),
    peerPhoneProvider.overrideWith((ref, userId) async => peerPhone),
  ],
  child: MaterialApp(
    locale: const Locale('fr'),
    localizationsDelegates: L.localizationsDelegates,
    supportedLocales: L.supportedLocales,
    home: home,
  ),
);

TextField _field(WidgetTester tester, String key) =>
    tester.widget<TextField>(find.byKey(Key(key)));

void main() {
  late _Repo repo;
  late _Device device;

  setUp(() {
    repo = _Repo();
    device = _Device();
  });

  testWidgets('« Ajouter » pousse une page, pas une fenêtre de dialogue', (
    tester,
  ) async {
    await tester.pumpWidget(
      _app(
        home: const _ConversationHost(knownPhone: '+22890123456'),
        repo: repo,
        device: device,
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const Key('unknown-sender-add')));
    await tester.pumpAndSettle();

    expect(find.byType(AddContactScreen), findsOneWidget);
    expect(find.byType(Dialog), findsNothing);
    expect(find.byType(AlertDialog), findsNothing);
    expect(
      ModalRoute.of(tester.element(find.byType(AddContactScreen))),
      isA<PageRoute<dynamic>>(),
    );
  });

  testWidgets('les champs sont pré-remplis et le numéro ne se modifie pas', (
    tester,
  ) async {
    await tester.pumpWidget(
      _app(
        home: const _ConversationHost(knownPhone: '+22890123456'),
        repo: repo,
        device: device,
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('unknown-sender-add')));
    await tester.pumpAndSettle();

    expect(_field(tester, 'add-contact-first-name').controller!.text, 'Kossi');
    expect(_field(tester, 'add-contact-last-name').controller!.text, 'Agbeko');
    final phone = _field(tester, 'add-contact-phone');
    expect(phone.controller!.text, '+22890123456');
    expect(phone.readOnly, isTrue);

    await tester.enterText(find.byKey(const Key('add-contact-phone')), '0000');
    await tester.pump();
    expect(
      _field(tester, 'add-contact-phone').controller!.text,
      '+22890123456',
    );

    final saveToPhone = tester.widget<CheckboxListTile>(
      find.byKey(const Key('add-contact-save-to-phone')),
    );
    expect(saveToPhone.value, isTrue);
  });

  testWidgets(
    'Enregistrer : carnet du téléphone, carnet Pokou, synchronisation, '
    'retour à la discussion sous le nom choisi',
    (tester) async {
      await tester.pumpWidget(
        _app(
          home: const _ConversationHost(knownPhone: '+22890123456'),
          repo: repo,
          device: device,
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('unknown-sender-add')));
      await tester.pumpAndSettle();

      await tester.enterText(
        find.byKey(const Key('add-contact-last-name')),
        'Agbeko Mensah',
      );
      await tester.tap(find.byKey(const Key('add-contact-save')));
      await tester.pumpAndSettle();

      expect(repo.added.single.phone, '+22890123456');
      expect(repo.added.single.displayName, 'Kossi Agbeko Mensah');
      expect(device.writeRequests, 1);
      expect(device.saved.single.first, 'Kossi');
      expect(device.saved.single.last, 'Agbeko Mensah');
      expect(device.saved.single.phone, '+22890123456');
      expect(repo.syncCalls, greaterThanOrEqualTo(1));

      expect(find.byType(AddContactScreen), findsNothing);
      expect(find.text('Kossi Agbeko Mensah'), findsOneWidget);
      expect(find.text('Contact enregistré'), findsOneWidget);
    },
  );

  testWidgets('permission refusée : enregistré côté Pokou, message clair', (
    tester,
  ) async {
    device = _Device(writeGranted: false);
    await tester.pumpWidget(
      _app(
        home: const _ConversationHost(knownPhone: '+22890123456'),
        repo: repo,
        device: device,
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('unknown-sender-add')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('add-contact-save')));
    await tester.pumpAndSettle();

    expect(repo.added, hasLength(1));
    expect(device.saved, isEmpty);
    expect(find.byType(AddContactScreen), findsNothing);
    expect(
      find.textContaining("Pokou n'a pas accès à tes contacts"),
      findsOneWidget,
    );
    expect(find.text('Réglages'), findsOneWidget);
  });

  testWidgets('case décochée : rien n\'est écrit dans le téléphone', (
    tester,
  ) async {
    await tester.pumpWidget(
      _app(
        home: const AddContactScreen(
          suggestedName: 'Kossi',
          phone: '+22890123456',
          userId: 42,
        ),
        repo: repo,
        device: device,
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('add-contact-save-to-phone')));
    await tester.pump();
    await tester.tap(find.byKey(const Key('add-contact-save')));
    await tester.pumpAndSettle();

    expect(repo.added.single.displayName, 'Kossi');
    expect(device.writeRequests, 0);
    expect(device.saved, isEmpty);
  });

  testWidgets('numéro masqué : pas de bouton « Ajouter », une explication', (
    tester,
  ) async {
    await tester.pumpWidget(
      _app(home: const _ConversationHost(), repo: repo, device: device),
    );
    await tester.pumpAndSettle();

    expect(find.byKey(const Key('unknown-sender-add')), findsNothing);
    expect(find.text('Bloquer'), findsOneWidget);
    expect(find.text('Signaler'), findsOneWidget);
    expect(
      find.textContaining('Cette personne a masqué son numéro'),
      findsOneWidget,
    );
  });

  testWidgets('numéro donné par le serveur : « Ajouter » revient', (
    tester,
  ) async {
    await tester.pumpWidget(
      _app(
        home: const _ConversationHost(),
        repo: repo,
        device: device,
        peerPhone: '+22891234567',
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('unknown-sender-add')));
    await tester.pumpAndSettle();

    expect(
      _field(tester, 'add-contact-phone').controller!.text,
      '+22891234567',
    );
  });

  testWidgets('depuis la liste, numéro masqué : un message, pas de page', (
    tester,
  ) async {
    await tester.pumpWidget(
      _app(
        home: Consumer(
          builder: (context, ref, _) => Scaffold(
            body: TextButton(
              onPressed: () => openAddContactForUser(
                context,
                ref,
                userId: 42,
                name: 'Kossi',
              ),
              child: const Text('ajouter'),
            ),
          ),
        ),
        repo: repo,
        device: device,
      ),
    );
    await tester.tap(find.text('ajouter'));
    await tester.pumpAndSettle();

    expect(find.byType(AddContactScreen), findsNothing);
    expect(
      find.textContaining('Cette personne a masqué son numéro'),
      findsOneWidget,
    );
  });

  testWidgets('page vide : indicatif du pays de l\'utilisateur, modifiable', (
    tester,
  ) async {
    await tester.pumpWidget(
      _app(home: const AddContactScreen(), repo: repo, device: device),
    );
    await tester.pumpAndSettle();

    final phone = _field(tester, 'add-contact-phone');
    expect(phone.controller!.text, '+228 ');
    expect(phone.readOnly, isFalse);

    await tester.enterText(
      find.byKey(const Key('add-contact-first-name')),
      'Ama',
    );
    await tester.enterText(
      find.byKey(const Key('add-contact-phone')),
      '+228 90 55 44 33',
    );
    await tester.tap(find.byKey(const Key('add-contact-save')));
    await tester.pumpAndSettle();

    expect(repo.added.single.phone, '+22890554433');
    expect(device.saved.single.phone, '+22890554433');
  });

  testWidgets('sans nom, rien n\'est enregistré', (tester) async {
    await tester.pumpWidget(
      _app(
        home: const AddContactScreen(phone: '+22890123456'),
        repo: repo,
        device: device,
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('add-contact-save')));
    await tester.pumpAndSettle();

    expect(repo.added, isEmpty);
    expect(find.text('Indique au moins un prénom ou un nom.'), findsOneWidget);
  });

  test('le nom proposé se coupe en prénom + nom, un numéro ne compte pas', () {
    expect(splitSuggestedName('Kossi Agbeko Mensah'), (
      first: 'Kossi',
      last: 'Agbeko Mensah',
    ));
    expect(splitSuggestedName('  Ama  '), (first: 'Ama', last: ''));
    expect(splitSuggestedName('+228 90 12 34 56'), (first: '', last: ''));
    expect(splitSuggestedName(null), (first: '', last: ''));
  });

  test('même ligne, quelle que soit l\'écriture du répertoire', () {
    expect(sameDeviceLine('90 12 34 56', '+22890123456'), isTrue);
    expect(sameDeviceLine('228 90 12 34 56', '+22890123456'), isTrue);
    expect(sameDeviceLine('+228 91 12 34 56', '+22890123456'), isFalse);
    expect(sameDeviceLine('1234', '+22890121234'), isFalse);
    expect(sameDeviceLine('', '+22890123456'), isFalse);
  });
}
