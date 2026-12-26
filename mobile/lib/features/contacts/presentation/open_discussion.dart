import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/layout/wide_page_frame.dart';
import '../../../core/widgets/pokou_bottom_nav.dart';
import '../../../core/widgets/pokou_tab_page.dart';
import '../../../l10n/app_localizations.dart';
import '../../auth/presentation/auth_controller.dart';
import '../../communities/presentation/community_detail_screen.dart';
import '../../groups/presentation/group_conversation_screen.dart';
import '../../inbox/presentation/adaptive_discussions.dart';
import '../../messaging/presentation/conversation_screen.dart';
import '../data/conversation_summary.dart';

/// L'écran d'une discussion — à deux, de groupe, ou une communauté — ou
/// `null` quand elle ne peut pas s'ouvrir (une ligne de contact sans
/// `contact_user_id`).
///
/// UN seul aiguillage, partagé par le téléphone (route poussée), la colonne
/// de droite des grands écrans et la troisième colonne de l'ordinateur.
Widget? buildDiscussionScreen(ConversationSummary discussion, int myUserId) {
  // Une communauté s'OUVRE sur ses groupes : elle n'a pas de fil à elle.
  // COM-1 : la ligne Annonces mène à l'ACCUEIL de sa communauté, d'où l'on
  // voit ses annonces et tous ses groupes.
  if (discussion.isCommunity ||
      (discussion.isAnnouncement && discussion.communityId != null)) {
    final id = discussion.isCommunity
        ? discussion.id!
        : discussion.communityId!;
    return CommunityDetailScreen(
      key: ValueKey('community-$id'),
      communityId: id,
      myUserId: myUserId,
    );
  }
  if (discussion.kind == 'group' && discussion.id != null) {
    return GroupConversationScreen(
      key: ValueKey('group-${discussion.id}'),
      myUserId: myUserId,
      groupId: discussion.id!,
      groupName: discussion.name,
    );
  }
  final contactUserId = discussion.contactUserId;
  if (contactUserId == null) return null;
  // Fonctionne aussi pour un inconnu : GET /messages/{id} n'exige que
  // d'être authentifié.
  return ConversationScreen(
    key: ValueKey('contact-$contactUserId'),
    myUserId: myUserId,
    contactUserId: contactUserId,
    contactName: discussion.name,
  );
}

/// Ouvre une discussion — à deux, de groupe, ou une communauté.
///
/// UN seul chemin, partagé par la liste des Discussions et les bulles de
/// l'Accueil : toucher une discussion où qu'elle soit mène DIRECTEMENT à
/// elle, sans détour par la liste.
///
/// Sur un téléphone, la discussion est poussée en plein écran, comme
/// toujours. Sur un grand écran (Fold déplié, tablette), elle s'ouvre dans
/// la colonne de droite de la coquille, sans route (voir
/// `adaptive_discussions.dart`) ; et une discussion ouverte plié rejoint
/// cette colonne quand on déplie.
Future<void> openDiscussion(
  BuildContext context,
  WidgetRef ref,
  ConversationSummary discussion,
) async {
  var myUserId = ref.read(authControllerProvider).user?.id;
  if (myUserId == null) {
    final messenger = ScaffoldMessenger.of(context);
    final failed = L.of(context).chatsProfileMissing;
    myUserId =
        (await ref.read(authControllerProvider.notifier).ensureProfile())?.id;
    if (myUserId == null) {
      messenger.showSnackBar(SnackBar(content: Text(failed)));
      return;
    }
    if (!context.mounted) return;
  }
  final me = myUserId;
  final builder = ref.read(discussionScreenBuilderProvider);
  final screen = builder(discussion, me);
  if (screen == null) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(L.of(context).chatsProfileMissing)));
    return;
  }
  final host = ref.read(adaptiveDiscussionsHostProvider);
  // Pas de coquille montée (un test, un écran isolé) : la route, simplement.
  if (!host.isMounted) {
    await Navigator.of(context).push(MaterialPageRoute(builder: (_) => screen));
    return;
  }
  final container = ProviderScope.containerOf(context, listen: false);
  final selection = AdaptiveSelection(
    discussion: discussion,
    myUserId: me,
    inRoute: !host.twoPane,
  );
  container.read(adaptiveDiscussionProvider.notifier).state = selection;
  if (host.twoPane) {
    // Grand écran : la colonne de droite. Depuis un écran poussé par-dessus
    // la coquille (recherche, notifications), on y revient.
    container.read(pokouCurrentTabProvider.notifier).state =
        PokouTab.discussions;
    Navigator.of(context).popUntil(
      (route) => route.settings.name == pokouShellRouteName || route.isFirst,
    );
    return;
  }
  await Navigator.of(context).push(
    MaterialPageRoute(
      settings: const RouteSettings(name: adaptiveDiscussionRouteName),
      builder: (_) => RoutedDiscussion(selection: selection),
    ),
  );
  // Refermée par le retour : plus rien d'ouvert. Passée dans la colonne de
  // droite (on a déplié), elle n'est plus « dans la route » : on la garde.
  final current = container.read(adaptiveDiscussionProvider);
  if (current != null && current.key == selection.key && current.inRoute) {
    container.read(adaptiveDiscussionProvider.notifier).state = null;
  }
}
