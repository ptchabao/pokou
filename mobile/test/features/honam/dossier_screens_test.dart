import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pokou/core/api/api_client.dart';
import 'package:pokou/core/media/media_repository.dart';
import 'package:pokou/core/providers.dart';
import 'package:pokou/core/theme/app_theme.dart';
import 'package:pokou/features/honam/data/dossier_models.dart';
import 'package:pokou/features/honam/data/honam_repository.dart';
import 'package:pokou/features/honam/presentation/dossier_screens.dart';
import 'package:pokou/features/honam/presentation/honam_controller.dart';
import 'package:pokou/l10n/app_localizations.dart';

/// Le dossier à reprendre (COU-28 à COU-33, OFF-17 à OFF-22) : la carte de
/// « Plus », la liste des points, un point à reprendre, la relecture — dont
/// AC-HON-20 : « Renvoyer » reste inactif tant qu'un point n'a pas son
/// nouveau document ou que la case de certification n'est pas cochée — et la
/// confirmation.

Map<String, dynamic> _point(
  String code,
  String state, {
  String? reason,
  String? message,
  String? requestReason,
  bool hasFile = false,
  bool hasBack = false,
  String? docType,
  String? validUntil,
}) => {
  'code': code,
  'state': state,
  'requested': state == 'REQUESTED',
  'reason_code': reason,
  'message': message,
  'request_reason': requestReason,
  'has_file': hasFile,
  'has_back': hasBack,
  'doc_type': docType,
  'valid_until': validUntil,
};

Map<String, dynamic> _courierDossier({
  bool idDone = false,
  bool licenseDone = false,
  bool withLicense = true,
}) => {
  'open': true,
  'points': withLicense ? 2 : 1,
  'reviewed_at': '2026-11-01T09:00:00',
  'due_at': '2026-12-01T09:00:00',
  'message': 'Bonjour Kodjo, tout le reste est bon.',
  'review_hours': 48,
  'validated': ['SELFIE'],
  'items': [
    _point(
      'ID',
      'REFUSED',
      reason: 'EXPIRED',
      message: 'Ta CNI a expiré le 3 mars 2026.',
      hasFile: idDone,
      docType: idDone ? 'PASSPORT' : null,
    ),
    if (withLicense)
      _point(
        'LICENSE',
        'REQUESTED',
        requestReason: 'Tu livres à moto : le support doit voir ton permis.',
        hasFile: licenseDone,
        hasBack: licenseDone,
        validUntil: licenseDone ? '2031-08-14' : null,
      ),
  ],
};

class _FakeMedia extends MediaRepository {
  _FakeMedia() : super(apiClient: ApiClient(baseUrl: 'https://unused'));

  var _next = 100;

  @override
  Future<MediaUploadResult> upload({
    required List<int> bytes,
    required String filename,
    required String mimeType,
    required String messageType,
    void Function(double fraction)? onProgress,
    bool memoriser = true,
  }) async => MediaUploadResult(
    id: _next++,
    mimeType: mimeType,
    sizeBytes: bytes.length,
  );
}

class _FakeRepository extends HonamRepository {
  _FakeRepository(this.dossierJson)
    : super(apiClient: ApiClient(baseUrl: 'https://unused'));

  Map<String, dynamic> dossierJson;
  final attached = <String>[];
  String? transport;
  bool? resubmitted;

  @override
  Future<HonamDossier> dossier(DossierAudience audience) async =>
      HonamDossier.fromJson(dossierJson);

  @override
  Future<HonamDossier> dossierAttach(
    DossierAudience audience,
    String code, {
    int? mediaId,
    int? backMediaId,
    String? docType,
    DateTime? validUntil,
    String? holderName,
  }) async {
    attached.add(code);
    final items = [...(dossierJson['items'] as List)];
    for (var i = 0; i < items.length; i++) {
      final item = Map<String, dynamic>.from(items[i] as Map);
      if (item['code'] != code) continue;
      item['has_file'] = true;
      if (code == 'LICENSE') item['has_back'] = true;
      if (holderName != null) item['holder_name'] = holderName;
      items[i] = item;
    }
    dossierJson = {...dossierJson, 'items': items};
    return HonamDossier.fromJson(dossierJson);
  }

  @override
  Future<HonamDossier> dossierTransport(String transport) async {
    this.transport = transport;
    final items = [
      for (final item in (dossierJson['items'] as List))
        if ((item as Map)['code'] != 'LICENSE') item,
    ];
    dossierJson = {...dossierJson, 'points': items.length, 'items': items};
    return HonamDossier.fromJson(dossierJson);
  }

  @override
  Future<HonamDossier> dossierResubmit(
    DossierAudience audience, {
    required bool certified,
  }) async {
    resubmitted = certified;
    return HonamDossier.fromJson({
      ...dossierJson,
      'open': false,
      'review_due_at': '2026-11-05T11:20:00',
    });
  }
}

class _FakePicker implements DossierFilePicker {
  int captures = 0;

  @override
  Future<PickedDossierFile?> capture({bool selfie = false}) async {
    captures++;
    return PickedDossierFile(
      bytes: Uint8List.fromList([1, 2, 3]),
      name: 'piece.jpg',
      mimeType: 'image/jpeg',
    );
  }

  @override
  Future<PickedDossierFile?> pickPdf() async => PickedDossierFile(
    bytes: Uint8List.fromList([1, 2, 3]),
    name: 'autorisation-ouverture.pdf',
    mimeType: 'application/pdf',
  );
}

Widget _app(
  _FakeRepository repository,
  Widget home, {
  _FakePicker? picker,
  Locale locale = const Locale('fr'),
}) => ProviderScope(
  overrides: [
    honamRepositoryProvider.overrideWithValue(repository),
    mediaRepositoryProvider.overrideWithValue(_FakeMedia()),
    dossierFilePickerProvider.overrideWithValue(picker ?? _FakePicker()),
  ],
  child: MaterialApp(
    theme: AppTheme.light,
    localizationsDelegates: L.localizationsDelegates,
    supportedLocales: L.supportedLocales,
    locale: locale,
    home: home,
  ),
);

const _courier = DossierSubject(
  audience: DossierAudience.courier,
  walletLabel: 'Flooz 96',
);

const _pharmacy = DossierSubject(
  audience: DossierAudience.pharmacy,
  name: 'Pharmacie Démo',
  address: 'Tokoin, rue 254, Lomé',
  walletLabel: 'Flooz 96',
  planLabel: 'ÉPÉ HONAM',
);

/// Un écran haut : la liste n'est pas coupée par la fenêtre de test.
void _tall(WidgetTester tester) {
  tester.view.physicalSize = const Size(800, 2600);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
}

void main() {
  testWidgets('la carte orange de Plus annonce les points à reprendre', (
    tester,
  ) async {
    _tall(tester);
    var tapped = false;
    await tester.pumpWidget(
      _app(
        _FakeRepository(_courierDossier()),
        Scaffold(
          body: Builder(
            builder: (context) => DossierResumeCard(
              title: L.of(context).dossierCardCourier,
              points: 2,
              icon: Icons.delivery_dining,
              onTap: () => tapped = true,
            ),
          ),
        ),
      ),
    );
    expect(find.text('Ta candidature Win Pokou'), findsOneWidget);
    expect(find.text('Dossier à reprendre · 2 points'), findsOneWidget);
    await tester.tap(find.text('Ta candidature Win Pokou'));
    expect(tapped, isTrue);
  });

  testWidgets('COU-29 : chaque point avec son état, le message, le validé', (
    tester,
  ) async {
    _tall(tester);
    await tester.pumpWidget(
      _app(
        _FakeRepository(_courierDossier()),
        const DossierOverviewScreen(_courier),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Ton dossier à reprendre'), findsOneWidget);
    expect(
      find.textContaining('Reprends ces 2 points avant le'),
      findsOneWidget,
    );
    expect(find.text('Pièce d’identité'), findsOneWidget);
    expect(find.text('Refusée'), findsOneWidget);
    expect(find.text('Ta CNI a expiré le 3 mars 2026.'), findsOneWidget);
    expect(find.text('Permis de conduire'), findsOneWidget);
    expect(find.text('Demandé'), findsOneWidget);
    expect(find.text('Remplacer'), findsOneWidget);
    expect(find.text('Ajouter'), findsOneWidget);
    expect(find.text('Bonjour Kodjo, tout le reste est bon.'), findsOneWidget);
    // Ce qui est déjà validé n'est pas redemandé : il est listé comme tel.
    expect(find.text('Selfie'), findsOneWidget);
    expect(find.text('Zones et créneaux'), findsOneWidget);
    expect(find.text('Compte Mobile Money Flooz 96'), findsOneWidget);
    expect(find.text('Commencer'), findsOneWidget);
  });

  testWidgets('OFF-18 : la pharmacie est vouvoyée', (tester) async {
    _tall(tester);
    final repository = _FakeRepository({
      'open': true,
      'points': 2,
      'reviewed_at': '2026-11-04T09:00:00',
      'due_at': '2026-12-04T09:00:00',
      'validated': <String>[],
      'items': [
        _point('AUTHORIZATION', 'REFUSED', reason: 'ILLEGIBLE'),
        _point(
          'ORDER_REGISTRATION',
          'REQUESTED',
          requestReason: 'Le support doit vérifier l’inscription à l’Ordre.',
        ),
      ],
    });
    await tester.pumpWidget(
      _app(repository, const DossierOverviewScreen(_pharmacy)),
    );
    await tester.pumpAndSettle();
    expect(find.text('Votre dossier à reprendre'), findsOneWidget);
    expect(find.textContaining('Reprenez ces 2 points'), findsOneWidget);
    expect(find.text('Autorisation d’ouverture'), findsOneWidget);
    expect(find.text('Refusé'), findsOneWidget);
    expect(find.text('Inscription à l’Ordre'), findsOneWidget);
    expect(
      find.text('Document illisible : envoyez une photo nette ou le PDF.'),
      findsOneWidget,
    );
    expect(find.text('Pharmacie Démo · Tokoin, rue 254, Lomé'), findsOneWidget);
    expect(find.text('Formule ÉPÉ HONAM'), findsOneWidget);
  });

  testWidgets('COU-30 : Continuer reste inactif sans nouvelle pièce', (
    tester,
  ) async {
    _tall(tester);
    final repository = _FakeRepository(_courierDossier());
    final picker = _FakePicker();
    await tester.pumpWidget(
      _app(
        repository,
        const DossierPointScreen(
          subject: _courier,
          codes: ['ID', 'LICENSE'],
          index: 0,
        ),
        picker: picker,
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Remplacer ta pièce'), findsOneWidget);
    expect(find.text('Dossier à reprendre · 1 sur 2'), findsOneWidget);
    expect(find.text('Pièce refusée : expirée'), findsOneWidget);
    expect(
      tester
          .widget<FilledButton>(
            find.descendant(
              of: find.byKey(const Key('dossier-continue')),
              matching: find.byType(FilledButton),
            ),
          )
          .onPressed,
      isNull,
    );
    await tester.tap(find.byKey(const Key('dossier-type-PASSPORT')));
    await tester.tap(find.byKey(const Key('dossier-capture-front')));
    await tester.pumpAndSettle();
    expect(picker.captures, 1);
    await tester.tap(find.byKey(const Key('dossier-continue')));
    await tester.pumpAndSettle();
    // La pièce part au serveur, puis le point suivant s'ouvre (2 sur 2).
    expect(repository.attached, ['ID']);
    expect(find.text('Ton permis de conduire'), findsOneWidget);
    expect(find.text('Dossier à reprendre · 2 sur 2'), findsOneWidget);
  });

  testWidgets(
    'COU-31 : « Pas de permis ? » change le transport et retire la demande',
    (tester) async {
      _tall(tester);
      final repository = _FakeRepository(_courierDossier(idDone: true));
      await tester.pumpWidget(
        _app(
          repository,
          const DossierPointScreen(
            subject: _courier,
            codes: ['ID', 'LICENSE'],
            index: 1,
          ),
        ),
      );
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.byKey(const Key('dossier-no-license')));
      await tester.tap(find.text('Pas de permis ? Livrer à vélo ou à pied'));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('dossier-transport-bike')));
      await tester.pumpAndSettle();
      expect(repository.transport, 'VELO');
      // La relecture ne liste plus que la pièce d'identité.
      expect(find.text('Vérifier et renvoyer'), findsOneWidget);
      expect(find.text('Permis de conduire'), findsNothing);
      expect(find.text('À revérifier · 1'), findsOneWidget);
    },
  );

  FilledButton resend(WidgetTester tester) => tester.widget<FilledButton>(
    find.descendant(
      of: find.byKey(const Key('dossier-resend')),
      matching: find.byType(FilledButton),
    ),
  );

  testWidgets(
    'AC-HON-20 : un point sans nouveau document garde « Renvoyer » inactif',
    (tester) async {
      _tall(tester);
      final repository = _FakeRepository(_courierDossier(licenseDone: true));
      await tester.pumpWidget(
        _app(repository, const DossierReviewScreen(_courier)),
      );
      await tester.pumpAndSettle();
      expect(find.text('À revérifier · 2'), findsOneWidget);
      expect(find.text('À fournir'), findsOneWidget); // la pièce d'identité
      expect(find.text('Nouveau'), findsOneWidget); // le permis
      await tester.tap(find.byKey(const Key('dossier-certify')));
      await tester.pump();
      // Case cochée, mais la pièce d'identité n'a pas son nouveau fichier.
      expect(resend(tester).onPressed, isNull);
    },
  );

  testWidgets(
    'AC-HON-20 : tout traité mais la case décochée, « Renvoyer » reste inactif',
    (tester) async {
      _tall(tester);
      final repository = _FakeRepository(
        _courierDossier(idDone: true, licenseDone: true),
      );
      await tester.pumpWidget(
        _app(repository, const DossierReviewScreen(_courier)),
      );
      await tester.pumpAndSettle();
      expect(find.text('Nouveau'), findsNWidgets(2));
      expect(find.text('Modifier'), findsNWidgets(2));
      expect(find.text('Catégorie A · valable jusqu’en 2031'), findsOneWidget);
      expect(find.text('Déjà validé, inchangé'.toUpperCase()), findsNothing);
      expect(resend(tester).onPressed, isNull);

      await tester.tap(find.byKey(const Key('dossier-certify')));
      await tester.pump();
      expect(resend(tester).onPressed, isNotNull);

      // Décocher le désactive de nouveau.
      await tester.tap(find.byKey(const Key('dossier-certify')));
      await tester.pump();
      expect(resend(tester).onPressed, isNull);
    },
  );

  testWidgets('COU-32 puis COU-33 : renvoyer, frise et échéance', (
    tester,
  ) async {
    _tall(tester);
    final repository = _FakeRepository(
      _courierDossier(idDone: true, licenseDone: true),
    );
    await tester.pumpWidget(
      _app(repository, const DossierReviewScreen(_courier)),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('dossier-certify')));
    await tester.pump();
    await tester.tap(find.byKey(const Key('dossier-resend')));
    await tester.pumpAndSettle();
    expect(repository.resubmitted, isTrue);
    expect(find.text('Dossier renvoyé'), findsWidgets);
    expect(
      find.textContaining(
        'Le support revérifie seulement les 2 documents que tu as changés, sous 48 h.',
      ),
      findsOneWidget,
    );
    expect(find.text('Candidature envoyée'), findsOneWidget);
    expect(find.text('Dossier à reprendre'), findsOneWidget);
    expect(find.text('Nouvelle vérification'), findsOneWidget);
    expect(find.textContaining('Au plus tard le'), findsOneWidget);
    expect(find.text('Mode coursier activé'), findsOneWidget);
    expect(find.text('Terminé'), findsOneWidget);
  });

  testWidgets(
    'OFF-20 puis OFF-21 : le pharmacien titulaire et le PDF, vouvoiement',
    (tester) async {
      _tall(tester);
      final repository = _FakeRepository({
        'open': true,
        'points': 2,
        'validated': <String>[],
        'items': [
          _point(
            'AUTHORIZATION',
            'REFUSED',
            reason: 'ILLEGIBLE',
            hasFile: true,
          ),
          _point(
            'ORDER_REGISTRATION',
            'REQUESTED',
            requestReason:
                'Honam référence uniquement les pharmacies tenues par un pharmacien inscrit.',
          ),
        ],
      });
      await tester.pumpWidget(
        _app(
          repository,
          const DossierPointScreen(
            subject: _pharmacy,
            codes: ['AUTHORIZATION', 'ORDER_REGISTRATION'],
            index: 1,
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('Pourquoi ce document ?'), findsOneWidget);
      expect(find.text('Pharmacien titulaire'), findsOneWidget);
      // Il faut le nom du titulaire ET le fichier.
      await tester.tap(find.byKey(const Key('dossier-pdf')));
      await tester.pumpAndSettle();
      expect(find.text('autorisation-ouverture.pdf'), findsOneWidget);
      expect(
        tester
            .widget<FilledButton>(
              find.descendant(
                of: find.byKey(const Key('dossier-continue')),
                matching: find.byType(FilledButton),
              ),
            )
            .onPressed,
        isNull,
      );
      await tester.enterText(
        find.byKey(const Key('dossier-holder')),
        'Dr Akouvi Mensah',
      );
      await tester.pump();
      await tester.tap(find.byKey(const Key('dossier-continue')));
      await tester.pumpAndSettle();
      expect(repository.attached, ['ORDER_REGISTRATION']);
      expect(find.text('Vérifier et renvoyer'), findsOneWidget);
      expect(
        find.text(
          'Vérifiez vos changements avant de renvoyer le dossier au support.',
        ),
        findsOneWidget,
      );
      expect(
        find.text('Je certifie que ces documents sont authentiques et à jour'),
        findsOneWidget,
      );
      expect(find.text('Renvoyer le dossier'), findsOneWidget);
    },
  );

  testWidgets('les textes du dossier existent dans les six langues', (
    tester,
  ) async {
    _tall(tester);
    for (final code in ['fr', 'en', 'es', 'it', 'ru', 'ar']) {
      await tester.pumpWidget(
        _app(
          _FakeRepository(_courierDossier()),
          const DossierOverviewScreen(_courier),
          locale: Locale(code),
        ),
      );
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull, reason: code);
      expect(
        find.byKey(const Key('dossier-start')),
        findsOneWidget,
        reason: code,
      );
    }
  });
}
