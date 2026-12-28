import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/scheduler.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import '../../../features/auth/presentation/auth_controller.dart';
import '../../router/app_router.dart';
import '../../security/app_lock.dart';
import 'share_target_platform.dart';
import 'shared_content.dart';

/// Peut-on montrer l'écran « Envoyer à… » maintenant ?
///
/// Seulement quand la personne est DANS l'application :
/// - connectée (sinon le partage attend la connexion) ;
/// - inscription finie : le routeur est sur `/inbox` — pas sur l'écran de
///   bienvenue, le profil (`/onboarding`), ni l'appairage parental d'un
///   mineur (`/parental`), qui passent d'abord ;
/// - code de l'application saisi (le verrou est lu, et levé).
///
/// Pure, pour être testée telle quelle : c'est elle qui garantit qu'un
/// partage ne contourne jamais le verrou ni l'inscription.
bool shareGateOpen({
  required AuthStatus auth,
  required AppLockState lock,
  required String location,
}) =>
    auth == AuthStatus.authenticated &&
    lock.loaded &&
    !lock.locked &&
    location == '/inbox';

/// Ce que l'écran doit dire après l'analyse : fichiers trop lourds,
/// au-delà de trente, texte raccourci.
class ShareWarnings {
  const ShareWarnings({
    this.tooLarge = const [],
    this.droppedOverCount = 0,
    this.textTruncated = false,
  });

  final List<String> tooLarge;
  final int droppedOverCount;
  final bool textTruncated;

  bool get isEmpty =>
      tooLarge.isEmpty && droppedOverCount == 0 && !textTruncated;
}

/// Un partage reçu, en attente d'être présenté.
class PendingShare {
  const PendingShare({required this.content, this.warnings = const ShareWarnings()});

  final SharedContent content;
  final ShareWarnings warnings;
}

/// L'état : le partage en attente (au plus un — le plus récent l'emporte,
/// comme un lien d'invitation), et la discussion qu'un raccourci du lanceur
/// demande d'ouvrir.
class IncomingShareState {
  const IncomingShareState({this.pending, this.openConversationKey});

  final PendingShare? pending;
  final String? openConversationKey;
}

/// Montre le partage : l'écran « Envoyer à… », ou directement l'aperçu pour
/// un partage fait vers un raccourci de discussion. Injecté : les tests
/// vérifient QUAND on présente sans rien construire.
typedef SharePresenter = Future<void> Function(PendingShare share);

/// Ouvre une discussion depuis un raccourci du lanceur.
typedef ConversationOpener = Future<void> Function(String key);

/// Où ranger les fichiers partagés pour qu'ils survivent à un redémarrage :
/// un message en file d'attente (hors ligne) ne garde que le CHEMIN de son
/// fichier, et le cache d'Android peut être vidé à tout moment.
class SharedFileStore {
  SharedFileStore({Future<Directory> Function()? root})
    : _root = root ?? _defaultRoot;

  final Future<Directory> Function() _root;

  static Future<Directory> _defaultRoot() async =>
      Directory(p.join((await getApplicationSupportDirectory()).path, 'partages'));

  /// Au-delà, un fichier partagé est oublié : son message est parti depuis
  /// longtemps (ou a échoué, et « Réessayer » le dira).
  static const keepFor = Duration(days: 7);

  /// Ramène [file] sous le dossier de Pokou s'il n'y est pas (iOS : il
  /// arrive dans le conteneur partagé avec l'extension). Sur Android,
  /// `ShareTargetActivity` l'y a déjà copié.
  Future<SharedFile> adopt(SharedFile file) async {
    final root = await _root();
    if (p.isWithin(root.path, file.path)) return file;
    final folder = Directory(
      p.join(root.path, DateTime.now().microsecondsSinceEpoch.toString()),
    );
    await folder.create(recursive: true);
    final target = p.join(folder.path, file.name);
    await File(file.path).copy(target);
    try {
      await File(file.path).delete();
    } catch (_) {}
    return file.copyWith(path: target);
  }

  /// Supprime les partages de plus de [keepFor].
  Future<void> purgeOld({DateTime? now}) async {
    final root = await _root();
    if (!await root.exists()) return;
    final limit = (now ?? DateTime.now()).subtract(keepFor);
    await for (final entry in root.list()) {
      try {
        final stat = await entry.stat();
        if (stat.modified.isBefore(limit)) {
          await entry.delete(recursive: true);
        }
      } catch (_) {}
    }
  }
}

/// Reçoit les partages des autres applications et les garde jusqu'à ce que
/// Pokou puisse les montrer — appli fermée (démarrage à froid), en
/// arrière-plan ou au premier plan.
///
/// ── Le contenu attend le verrou, jamais l'inverse ────────────────────
///
/// Un partage peut arriver avant la connexion, pendant l'inscription, ou
/// derrière le code de l'application. Il est GARDÉ ici (`pending`) et
/// présenté seulement quand [shareGateOpen] le permet : la connexion, le
/// profil, l'appairage parental et le code passent d'abord, puis l'écran
/// « Envoyer à… » reprend.
class IncomingShareController extends StateNotifier<IncomingShareState> {
  IncomingShareController({
    required ShareTargetPlatform platform,
    required bool Function() gateOpen,
    required SharePresenter present,
    required ConversationOpener openConversation,
    SharedFileStore? files,
    FileSizeOf? sizeOf,
    Future<void> Function()? settle,
  }) : _platform = platform,
       _gateOpen = gateOpen,
       _present = present,
       _openConversation = openConversation,
       _files = files,
       _sizeOf = sizeOf ?? _fileSize,
       _settle = settle ?? _endOfFrame,
       super(const IncomingShareState());

  final ShareTargetPlatform _platform;
  final bool Function() _gateOpen;
  final SharePresenter _present;
  final ConversationOpener _openConversation;
  final SharedFileStore? _files;
  final FileSizeOf _sizeOf;

  /// Laisse l'écran se poser avant de pousser l'écran de partage : poussé
  /// pendant que le routeur remplace ses pages (le passage de l'accueil à
  /// `/inbox`), il serait emporté avec l'ancienne page.
  final Future<void> Function() _settle;
  StreamSubscription<List<RawSharedItem>>? _subscription;
  StreamSubscription<String>? _launchSubscription;
  bool _presenting = false;

  static Future<void> _endOfFrame() async {
    await SchedulerBinding.instance.endOfFrame;
  }

  static int? _fileSize(String path) {
    try {
      final file = File(path);
      return file.existsSync() ? file.lengthSync() : null;
    } catch (_) {
      return null;
    }
  }

  /// Branche la plateforme : le partage de démarrage, puis le flux.
  Future<void> start() async {
    unawaited(_files?.purgeOld());
    _subscription = _platform.itemStream.listen(
      (items) => unawaited(receive(items)),
    );
    _launchSubscription = _platform.launchConversations.listen(
      requestOpenConversation,
    );
    final launchKey = await _platform.takeLaunchConversationKey();
    if (launchKey != null) requestOpenConversation(launchKey);
    final initial = await _platform.initialItems();
    if (initial.isNotEmpty) {
      await receive(initial);
      await _platform.reset();
    }
  }

  /// Un partage vient d'arriver.
  Future<void> receive(List<RawSharedItem> items) async {
    if (items.isEmpty) return;
    final extras = await _platform.takeShareExtras();
    final parsed = parseSharedItems(
      [
        ...items,
        // Le texte joint à un fichier (titre d'une page, légende) : le
        // greffon le laisse tomber, le natif l'a gardé.
        if (extras.text != null) RawSharedItem(path: extras.text!, type: 'text'),
      ],
      sizeOf: _sizeOf,
      includeUrlItems: _platform.urlItemsAreShares,
    );
    final directKey = extras.targetKey;
    final content = parsed.content;
    final tooLarge = [...extras.tooLarge, ...parsed.tooLarge];
    if (content == null && tooLarge.isEmpty) return;
    final warnings = ShareWarnings(
      tooLarge: tooLarge,
      droppedOverCount: parsed.droppedOverCount + extras.dropped,
      textTruncated: parsed.textTruncated,
    );
    if (content == null) {
      // Rien d'envoyable, mais il faut DIRE pourquoi : tout était trop
      // lourd. L'écran ne s'ouvre pas ; l'avertissement si.
      state = IncomingShareState(
        pending: PendingShare(
          content: const SharedContent(),
          warnings: warnings,
        ),
        openConversationKey: state.openConversationKey,
      );
    } else {
      final adopted = <SharedFile>[];
      for (final file in content.files) {
        try {
          adopted.add(await _files?.adopt(file) ?? file);
        } catch (error) {
          debugPrint('[Pokou/partage] fichier non repris : $error');
        }
      }
      state = IncomingShareState(
        pending: PendingShare(
          content: content.withFiles(adopted).withDirectTarget(directKey),
          warnings: warnings,
        ),
        openConversationKey: state.openConversationKey,
      );
    }
    await maybePresent();
  }

  /// Un raccourci du lanceur demande d'ouvrir une discussion.
  void requestOpenConversation(String key) {
    state = IncomingShareState(pending: state.pending, openConversationKey: key);
    unawaited(maybePresent());
  }

  /// À rappeler quand la connexion, le verrou ou l'écran changent.
  Future<void> maybePresent() async {
    if (_presenting || !mounted || !_gateOpen()) return;
    final open = state.openConversationKey;
    final pending = state.pending;
    if (open == null && pending == null) return;
    _presenting = true;
    var presented = false;
    try {
      await _settle();
      if (!mounted || !_gateOpen()) return;
      // Relus APRÈS l'attente : un partage plus récent a pu remplacer
      // celui qu'on s'apprêtait à montrer.
      final openNow = state.openConversationKey;
      final pendingNow = state.pending;
      state = const IncomingShareState();
      presented = true;
      if (openNow != null) await _openConversation(openNow);
      if (pendingNow != null) await _present(pendingNow);
    } catch (error) {
      debugPrint('[Pokou/partage] présentation impossible : $error');
    } finally {
      _presenting = false;
    }
    // Un autre partage a pu arriver pendant que le premier était ouvert.
    if (presented && mounted && state.pending != null) await maybePresent();
  }

  @override
  void dispose() {
    _subscription?.cancel();
    _launchSubscription?.cancel();
    super.dispose();
  }
}

/// La plateforme de partage — remplaçable dans les tests.
final shareTargetPlatformProvider = Provider<ShareTargetPlatform>(
  (ref) => defaultShareTargetPlatform(),
);

/// Présente un partage. Réglé par l'écran (voir share_flow.dart) pour ne
/// pas tirer les écrans dans ce fichier.
final sharePresenterProvider = Provider<SharePresenter>((ref) => (_) async {});
final shareConversationOpenerProvider = Provider<ConversationOpener>(
  (ref) => (_) async {},
);

/// Vit toute la durée de l'application (surveillé depuis main.dart).
final incomingShareControllerProvider =
    StateNotifierProvider<IncomingShareController, IncomingShareState>((ref) {
      final router = ref.watch(appRouterProvider);
      String location() {
        try {
          return router.routerDelegate.currentConfiguration.uri.path;
        } catch (_) {
          return '';
        }
      }

      final controller = IncomingShareController(
        platform: ref.watch(shareTargetPlatformProvider),
        files: SharedFileStore(),
        gateOpen: () =>
            rootNavigatorKey.currentState != null &&
            shareGateOpen(
              auth: ref.read(authControllerProvider).status,
              lock: ref.read(appLockProvider),
              location: location(),
            ),
        present: (share) => ref.read(sharePresenterProvider)(share),
        openConversation: (key) =>
            ref.read(shareConversationOpenerProvider)(key),
      );
      // Le partage attend : la connexion, le verrou, puis l'arrivée sur la
      // liste des discussions (fin de l'inscription) le relancent.
      ref.listen(authControllerProvider, (_, _) {
        unawaited(controller.maybePresent());
      });
      ref.listen(appLockProvider, (_, _) {
        unawaited(controller.maybePresent());
      });
      void onRoute() => unawaited(controller.maybePresent());
      router.routerDelegate.addListener(onRoute);
      ref.onDispose(() => router.routerDelegate.removeListener(onRoute));
      unawaited(controller.start());
      return controller;
    });
