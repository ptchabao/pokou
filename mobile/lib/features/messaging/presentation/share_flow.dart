import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/providers.dart';
import '../../../core/router/app_router.dart';
import '../../../core/settings/app_settings.dart';
import '../../../core/sharing/incoming/incoming_share_controller.dart';
import '../../../core/sharing/incoming/share_sender.dart';
import '../../../core/sharing/incoming/share_target_platform.dart';
import '../../../core/sharing/incoming/shared_content.dart';
import '../../../core/sync/media_sender.dart';
import '../../../core/sync/media_upload_progress.dart';
import '../../../l10n/app_localizations.dart';
import '../../auth/presentation/auth_controller.dart';
import '../../contacts/data/conversation_summary.dart';
import '../../contacts/presentation/contacts_controller.dart';
import '../../contacts/presentation/discussions_controller.dart';
import '../../groups/presentation/group_controller.dart';
import '../../groups/presentation/group_conversation_screen.dart';
import '../../status/presentation/post_status_screen.dart';
import 'conversation_screen.dart';
import 'forward_screen.dart' show ForwardTarget;
import 'media_composer_screen.dart';
import 'messaging_controller.dart';
import 'share_compose_screens.dart';
import 'share_sheets.dart' show confirmShareContact;
import 'share_target_screen.dart';

/// Lire un provider, que l'on tienne un `Ref` (le contrôleur global) ou un
/// `WidgetRef` (un écran) : les deux ont cette forme.
typedef ShareReader = T Function<T>(ProviderListenable<T> provider);

/// Retrouve la discussion d'une clé `c<id>` / `g<id>` (raccourci de
/// partage, raccourci du lanceur) dans ce que l'appareil connaît déjà.
Future<ForwardTarget?> resolveShareTarget(ShareReader read, String key) async {
  if (key.length < 2) return null;
  final id = int.tryParse(key.substring(1));
  if (id == null) return null;
  final isGroup = key.startsWith('g');
  if (!isGroup && !key.startsWith('c')) return null;

  List<ConversationSummary> discussions = const [];
  try {
    discussions = await read(
      discussionsProvider.future,
    ).timeout(const Duration(seconds: 3));
  } catch (_) {}
  for (final d in discussions) {
    if (isGroup && d.kind == 'group' && d.id == id) {
      return ForwardTarget.group(id, d.displayName, avatar: d.avatar);
    }
    if (!isGroup && d.kind == 'contact' && d.contactUserId == id) {
      return ForwardTarget.contact(id, d.name, avatar: d.avatar);
    }
  }
  try {
    if (isGroup) {
      final groups = await read(
        myGroupsProvider.future,
      ).timeout(const Duration(seconds: 3));
      for (final g in groups) {
        if (g.id == id) return ForwardTarget.group(id, g.name, avatar: g.avatar);
      }
    } else {
      final contacts = await read(
        contactsProvider.future,
      ).timeout(const Duration(seconds: 3));
      for (final c in contacts) {
        if (c.contactUserId == id) {
          return ForwardTarget.contact(id, c.displayName, avatar: c.avatar);
        }
      }
    }
  } catch (_) {}
  return null;
}

/// Montre un partage reçu — branché sur `sharePresenterProvider` dans
/// main.dart. Le contrôleur ne l'appelle qu'une fois la connexion, le
/// verrou et l'inscription passés.
Future<void> presentIncomingShare(Ref ref, PendingShare share) async {
  final navigator = rootNavigatorKey.currentState;
  if (navigator == null) return;
  final context = navigator.context;
  final l = L.of(context);
  if (share.content.isEmpty) {
    // Rien d'envoyable (tout dépassait 25 Mo) : on le dit, sans ouvrir
    // d'écran vide.
    ScaffoldMessenger.maybeOf(context)?.showSnackBar(
      SnackBar(
        content: Text(
          shareWarningsText(l, share.warnings) ?? l.shareInNothingToSend,
        ),
      ),
    );
    return;
  }
  final myUserId = ref.read(authControllerProvider).user?.id;
  if (myUserId == null) return;

  ForwardTarget? direct;
  final key = share.content.directTargetKey;
  if (key != null) {
    direct = await resolveShareTarget(ref.read, key);
    // Une fiche contact ne va pas dans un groupe : l'écran de choix
    // s'ouvre alors normalement, le groupe grisé avec la raison.
    if (direct != null && direct.isGroup && !share.content.canGoToGroup) {
      direct = null;
    }
  }
  await navigator.push(
    MaterialPageRoute<void>(
      builder: (_) => ShareTargetScreen(
        share: share,
        myUserId: myUserId,
        initialTarget: direct,
      ),
    ),
  );
}

/// Ouvre une discussion depuis un raccourci du lanceur (Android).
Future<void> openSharedConversation(Ref ref, String key) async {
  final navigator = rootNavigatorKey.currentState;
  final myUserId = ref.read(authControllerProvider).user?.id;
  if (navigator == null || myUserId == null) return;
  final target = await resolveShareTarget(ref.read, key);
  if (target == null) return;
  await navigator.push(conversationRouteFor(target, myUserId));
}

/// L'écran de la discussion [target].
Route<void> conversationRouteFor(ForwardTarget target, int myUserId) =>
    MaterialPageRoute<void>(
      builder: (_) => target.isGroup
          ? GroupConversationScreen(
              myUserId: myUserId,
              groupId: target.id,
              groupName: target.name,
            )
          : ConversationScreen(
              myUserId: myUserId,
              contactUserId: target.id,
              contactName: target.name,
            ),
    );

/// Aperçu, légende, puis envoi — appelé par « Envoyer à… » avec la
/// sélection. Revenir en arrière depuis un aperçu ramène au choix des
/// discussions sans rien envoyer.
///
/// Après l'envoi : une seule discussion → elle s'ouvre (à la place de
/// l'écran de choix) ; plusieurs → retour à la liste avec « Envoyé ».
Future<void> composeAndSendShare(
  BuildContext context,
  WidgetRef ref, {
  required SharedContent content,
  required ShareSelection selection,
  required int myUserId,
}) async {
  final l = L.of(context);
  final navigator = Navigator.of(context);
  final messenger = ScaffoldMessenger.of(context);
  final targets = selection.targets;

  ShareSendSummary? summary;
  if (targets.isNotEmpty) {
    final recipients = targets.map((t) => t.name).join(', ');
    final outgoing = await prepareShareOutgoing(
      context,
      ref,
      content: content,
      recipients: recipients,
    );
    if (outgoing == null) return;
    final pipeline = PokouShareSendPipeline(
      myUserId: myUserId,
      store: ref.read(pokouMessageStoreProvider),
      messaging: ref.read(messagingRepositoryProvider),
      groups: ref.read(groupRepositoryProvider),
      mediaSender: ref.read(mediaSenderProvider),
      progress: ref.read(mediaUploadProgressProvider.notifier),
      onConversationChanged: () => ref.invalidate(discussionsProvider),
    );
    summary = await ShareDispatcher(pipeline).dispatch(targets, outgoing);
    ref.invalidate(discussionsProvider);
    final platform = ref.read(shareTargetPlatformProvider);
    for (final target in targets) {
      final status = summary.byTarget[target.key];
      if (status == ShareSendStatus.sent || status == ShareSendStatus.queued) {
        unawaited(
          platform.reportSent(
            ShareShortcut(
              key: target.key,
              name: target.name,
              isGroup: target.isGroup,
            ),
          ),
        );
      }
    }
  }

  if (selection.toStatus) {
    if (!context.mounted) return;
    final file = content.files.isEmpty ? null : content.files.single;
    final published = await navigator.push<bool>(
      MaterialPageRoute(
        builder: (_) => PostStatusScreen(
          initialText: file == null ? content.text : null,
          initialMediaPath: file?.path,
          initialMediaIsVideo: file?.kind == SharedFileKind.video,
        ),
      ),
    );
    // Statut seul, et abandonné : retour au choix, rien n'est parti.
    if (summary == null && published != true) return;
  }
  if (!context.mounted) return;

  if (summary != null && summary.encryptionBlocked) {
    messenger.showSnackBar(
      SnackBar(
        content: Text(l.shareInEncryptionBlocked),
        duration: const Duration(seconds: 6),
      ),
    );
  }
  if (summary != null &&
      targets.length == 1 &&
      summary.delivered == 1 &&
      !selection.toStatus) {
    unawaited(navigator.pushReplacement(conversationRouteFor(targets.single, myUserId)));
    return;
  }
  navigator.pop();
  if (summary == null) return;
  messenger.showSnackBar(
    SnackBar(
      content: Text(
        summary.failed == 0
            ? l.shareInSentCount(summary.delivered)
            : l.shareInPartial(summary.failed),
      ),
    ),
  );
}

/// Les aperçus, selon ce qui a été partagé ; `null` si l'on revient en
/// arrière depuis l'un d'eux.
///
/// - des fiches contact : lues, puis la confirmation de la conversation
///   (« Partager ce contact ? ») — le numéro est celui d'un tiers ;
/// - un texte ou un lien seul : modifiable, avec l'aperçu du lien ;
/// - des photos seules : l'aperçu de la conversation (Discussions · 24) —
///   recadrage, texte, HD, vue unique ;
/// - le reste : la liste des fichiers et une légende.
Future<ShareOutgoing?> prepareShareOutgoing(
  BuildContext context,
  WidgetRef ref, {
  required SharedContent content,
  required String recipients,
}) async {
  final l = L.of(context);
  final navigator = Navigator.of(context);
  final contactFiles = [
    for (final f in content.files)
      if (f.kind == SharedFileKind.contact) f,
  ];
  final otherFiles = [
    for (final f in content.files)
      if (f.kind != SharedFileKind.contact) f,
  ];

  final cards = <({String displayName, String phone})>[];
  for (final file in contactFiles) {
    try {
      cards.addAll(parseVCards(await File(file.path).readAsString()));
    } catch (_) {}
  }
  if (contactFiles.isNotEmpty) {
    if (cards.isEmpty) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l.shareInNoContactInCard)),
        );
      }
      return null;
    }
    if (!context.mounted || !await confirmShareContact(context)) return null;
  }

  if (otherFiles.isEmpty) {
    String? text;
    if (content.hasText) {
      if (!context.mounted) return null;
      text = await navigator.push<String>(
        MaterialPageRoute(
          builder: (_) => ShareTextComposeScreen(
            initialText: content.text!,
            recipients: recipients,
          ),
        ),
      );
      if (text == null) return null;
    }
    return ShareOutgoing(text: text, contacts: cards);
  }

  if (otherFiles.every((f) => f.kind == SharedFileKind.image) &&
      !content.hasText) {
    if (!context.mounted) return null;
    final prepared = await openMediaComposer(
      context,
      files: [for (final f in otherFiles) File(f.path)],
      recipientName: recipients,
      quality: ref.read(appSettingsProvider).imageUploadQuality,
    );
    if (prepared == null) return null;
    return ShareOutgoing(
      contacts: cards,
      files: [
        for (final item in prepared)
          PreparedShareFile(
            path: item.file.path,
            filename: item.name,
            mimeType: item.mime,
            messageType: 'IMAGE',
            caption: item.caption,
            viewOnce: item.viewOnce,
          ),
      ],
    );
  }

  if (!context.mounted) return null;
  final caption = await navigator.push<String>(
    MaterialPageRoute(
      builder: (_) => ShareFilesPreviewScreen(
        files: otherFiles,
        recipients: recipients,
        initialCaption: content.text,
      ),
    ),
  );
  if (caption == null) return null;
  return ShareOutgoing(
    contacts: cards,
    files: [
      for (var i = 0; i < otherFiles.length; i++)
        PreparedShareFile(
          path: otherFiles[i].path,
          filename: otherFiles[i].name,
          mimeType: otherFiles[i].mimeType,
          messageType: otherFiles[i].messageType,
          caption: i == 0 && caption.isNotEmpty ? caption : null,
        ),
    ],
  );
}
