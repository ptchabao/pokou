import 'dart:math' as math;

import 'package:flutter/material.dart';
import '../../home/presentation/global_search_screen.dart';

import '../../../l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../parental/application/age_gate.dart';
import '../../parental/presentation/minor_widgets.dart';
import '../../../core/api/api_exceptions.dart';
import '../../../core/providers.dart';
import '../../../core/widgets/pokou_app_bar.dart';
import '../../../core/widgets/skeleton.dart';
import '../../home/presentation/pokou_page_header.dart';
import '../../../core/theme/app_colors.dart';
import '../../settings/presentation/backup_screens.dart';
import '../../status/presentation/status_strip.dart';
import '../../../core/theme/app_radius.dart';
import '../../../core/widgets/baba_avatar.dart';
import '../../../core/widgets/identity_avatar.dart';
import '../../groups/presentation/group_invitation_card.dart';
import '../../../core/widgets/verified_badge.dart';
import '../../auth/presentation/auth_controller.dart';
import '../../chat/data/minou_repository.dart';
import '../../chat/presentation/chat_controller.dart'
    show kNoMonitor, minouStatusProvider;
import '../../chat/presentation/daily_digest_service.dart';
import '../../communities/presentation/communities_filter_view.dart';
import '../../communities/presentation/community_detail_screen.dart';
import '../../communities/presentation/community_widgets.dart';
import '../../presence/presentation/typing_controller.dart';
import '../../groups/presentation/group_conversation_screen.dart';
import '../../messaging/presentation/conversation_screen.dart';
import '../../messaging/presentation/delete_discussion.dart';
import 'add_contact_screen.dart';
import 'contacts_controller.dart';
import '../../../core/country/country_config.dart';
import '../../../core/widgets/pokou_bottom_nav.dart' show PokouTab, isLot1;
import '../../../core/widgets/pokou_icon.dart';
import '../../../core/widgets/pokou_tab_page.dart';
import '../../status/presentation/post_status_screen.dart';
import 'discovery_strip.dart';
import 'new_chat_screen.dart';
import '../../status/presentation/status_controller.dart';
import 'discussions_controller.dart';
import '../data/conversation_summary.dart';
import '../../../core/sharing/invite_sharing.dart';
import '../../../core/widgets/pokou_context_menu.dart';
import '../../../core/widgets/pokou_sheet.dart';

const _kPriorityTags = ['BUSINESS', 'FOURNISSEUR', 'CLIENT', 'BOSS', 'AMI'];

/// Le libellé d'une étiquette dans la langue de l'app (le serveur garde le
/// code en majuscules).
String priorityTagLabel(L l, String tag) => switch (tag) {
  'BUSINESS' => l.tagBusiness,
  'FOURNISSEUR' => l.tagSupplier,
  'CLIENT' => l.tagClient,
  'BOSS' => l.tagBoss,
  'AMI' => l.tagFriend,
  _ => tag,
};

class ContactsScreen extends ConsumerStatefulWidget {
  const ContactsScreen({super.key});

  @override
  ConsumerState<ContactsScreen> createState() => _ContactsScreenState();
}

class _ContactsScreenState extends ConsumerState<ContactsScreen> {
  final _searchController = TextEditingController();
  final _searchFocus = FocusNode();

  /// Application complète (maquette p.14) : la recherche tient dans la loupe
  /// de l'en-tête et ne prend une ligne que lorsqu'on l'ouvre. Au Lot 1
  /// (maquette p.52), le champ reste affiché.
  bool _searchOpen = false;
  String _query = '';

  /// Le filtre de la liste. Local à l'écran, et non dans un provider : il ne
  /// doit pas survivre à la fermeture de l'onglet. Revenir aux discussions
  /// doit TOUT montrer — un filtre oublié fait croire à une conversation
  /// disparue, et c'est la panne la plus difficile à décrire au support.
  ChatFilter _filter = ChatFilter.all;

  @override
  void initState() {
    super.initState();
    _searchController.addListener(() {
      setState(() => _query = _searchController.text.trim().toLowerCase());
    });
    // La synchronisation du répertoire n'est plus déclenchée ici : elle vit
    // au niveau de l'application (contactSyncProvider), pour qu'une arrivée
    // soit enregistrée même quand cet onglet n'est pas affiché.
    // Récap de fin de journée dans le chat Mahizu — best-effort, voir
    // daily_digest_service.dart (au plus une fois par jour).
    ref.read(dailyDigestServiceProvider).maybeShowDigest();
  }

  @override
  void dispose() {
    _searchController.dispose();
    _searchFocus.dispose();
    super.dispose();
  }

  /// Appui long sur un contact — Mode Bouclier : marque ce contact comme
  /// prioritaire (BUSINESS/FOURNISSEUR/CLIENT/BOSS) ou "AMI", pour la
  /// matrice de décision côté API (voir shield_service.py).
  Future<void> _pickPriorityTag({
    required int contactId,
    required String displayName,
    String? currentTag,
  }) async {
    final chosen = await showPokouSheet<String>(
      scrollable: true,
      context: context,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(borderRadius: AppRadius.bottomSheet),
      builder: (sheetContext) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  L.of(context).chatsTagNamed(displayName),
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
              ),
            ),
            for (final tag in _kPriorityTags)
              ListTile(
                title: Text(priorityTagLabel(L.of(context), tag)),
                trailing: currentTag == tag
                    ? Icon(Icons.check, color: AppColors.accentPrimaryDark)
                    : null,
                onTap: () => Navigator.pop(sheetContext, tag),
              ),
          ],
        ),
      ),
    );
    if (chosen == null) return;

    try {
      await ref
          .read(contactsRepositoryProvider)
          .setPriorityTag(contactId, chosen);
      ref.invalidate(contactsProvider);
      ref.invalidate(discussionsProvider);
      ref.invalidate(archivedDiscussionsProvider);
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(L.of(context).contactsTagFailed)),
        );
      }
    }
  }

  /// Menu long-press d'une ligne de discussion — épingler/archiver/muter
  /// pour un contact ou un groupe déjà connus, étiqueter (Mode Bouclier) et
  /// bloquer réservés aux contacts. Un inconnu qui m'a écrit (`id == null`)
  /// n'a pas de ligne Contact/GroupMember à régler : menu réduit à
  /// « Ajouter aux contacts » et « Bloquer », qui créent cette ligne au
  /// passage côté serveur.
  Future<void> _openDiscussionMenu(ConversationSummary discussion) async {
    if (discussion.isUnknownContact) {
      await _openUnknownContactMenu(discussion);
      return;
    }

    final id = discussion.id;
    if (id == null) return;
    final l = L.of(context);
    final action = await showPokouSheet<String>(
      scrollable: true,
      context: context,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(borderRadius: AppRadius.bottomSheet),
      builder: (sheetContext) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Discussions · 11 — en-tête : le nom, et le type de fil.
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 6),
              child: Row(
                children: [
                  // L'avatar en tête (maquette DIS-11).
                  _AvatarWithKind(discussion: discussion),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          discussion.name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 16,
                          ),
                        ),
                        Text(
                          discussion.kind == 'contact'
                              ? l.chatsMenuDirectChat
                              : l.chatsMenuGroupChat,
                          style: TextStyle(
                            fontSize: 12,
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            _ChatMenuRow(
              icon: discussion.isPinned
                  ? Icons.push_pin
                  : Icons.push_pin_outlined,
              title: discussion.isPinned ? l.chatsUnpin : l.chatsPin,
              subtitle: discussion.isPinned ? null : l.chatsPinHint,
              onTap: () => Navigator.pop(sheetContext, 'pin'),
            ),
            _ChatMenuRow(
              icon: discussion.isFavorite ? Icons.star : Icons.star_border,
              title: discussion.isFavorite
                  ? l.chatsRemoveFavorite
                  : l.chatsAddFavorite,
              subtitle: discussion.isFavorite ? null : l.chatsFavoriteHint,
              onTap: () => Navigator.pop(sheetContext, 'favorite'),
            ),
            _ChatMenuRow(
              icon: discussion.isArchived
                  ? Icons.unarchive_outlined
                  : Icons.archive_outlined,
              title: discussion.isArchived ? l.chatsUnarchive : l.chatsArchive,
              subtitle: discussion.isArchived ? null : l.chatsArchiveHint,
              onTap: () => Navigator.pop(sheetContext, 'archive'),
            ),
            ListTile(
              leading: Icon(
                discussion.isMuted
                    ? Icons.notifications_off
                    : Icons.notifications_off_outlined,
              ),
              title: Text(discussion.isMuted ? l.chatsUnmute : l.chatsMute),
              onTap: () => Navigator.pop(sheetContext, 'mute'),
            ),
            if (discussion.kind == 'contact') ...[
              const Divider(height: 1),
              ListTile(
                leading: const Icon(Icons.label_outline),
                title: Text(l.contactsTag),
                onTap: () => Navigator.pop(sheetContext, 'tag'),
              ),
              ListTile(
                leading: const Icon(
                  Icons.block,
                  color: AppColors.semanticError,
                ),
                title: Text(
                  l.chatsBlock,
                  style: const TextStyle(color: AppColors.semanticError),
                ),
                onTap: () => Navigator.pop(sheetContext, 'block'),
              ),
              // Pour moi seulement : l'autre garde la discussion.
              ListTile(
                leading: const Icon(
                  Icons.delete_outline,
                  color: AppColors.semanticError,
                ),
                title: Text(
                  l.chatXDeleteDiscussion,
                  style: const TextStyle(color: AppColors.semanticError),
                ),
                onTap: () => Navigator.pop(sheetContext, 'delete'),
              ),
            ],
            const SizedBox(height: 4),
            TextButton(
              onPressed: () => Navigator.pop(sheetContext),
              child: Text(l.actionCancel),
            ),
            const SizedBox(height: 4),
          ],
        ),
      ),
    );
    if (action == null || !mounted) return;

    switch (action) {
      case 'pin':
        await _applyConversationAction(
          () => ref
              .read(conversationsRepositoryProvider)
              .setPinned(
                kind: discussion.kind,
                id: id,
                pinned: !discussion.isPinned,
              ),
          // La limite de 3 épingles (voir conversations.py) répond 409 —
          // seul cas où ce menu doit rendre l'erreur EXPLICITE plutôt que
          // la formule générique : sinon rien ne dit pourquoi ça ne marche pas.
          conflictMessage: L.of(context).chatsPinLimit,
          whenQueued: () => _showQueued(
            discussion.kind,
            id,
            fields: {'is_pinned': !discussion.isPinned},
          ),
        );
      case 'favorite':
        await _applyConversationAction(
          () => ref
              .read(conversationsRepositoryProvider)
              .setFavorite(
                kind: discussion.kind,
                id: id,
                favorite: !discussion.isFavorite,
              ),
          whenQueued: () => _showQueued(
            discussion.kind,
            id,
            fields: {'is_favorite': !discussion.isFavorite},
          ),
        );
      case 'archive':
        await _applyConversationAction(
          () => ref
              .read(conversationsRepositoryProvider)
              .setArchived(
                kind: discussion.kind,
                id: id,
                archived: !discussion.isArchived,
              ),
          // Désarchiver hors ligne n'a rien à montrer ici : la liste des
          // archives n'est pas gardée sur l'appareil.
          whenQueued: discussion.isArchived
              ? null
              : () => _showQueued(discussion.kind, id, remove: true),
        );
      case 'mute':
        if (discussion.isMuted) {
          await _applyConversationAction(
            () => ref
                .read(conversationsRepositoryProvider)
                .mute(kind: discussion.kind, id: id, durationSeconds: null),
            whenQueued: () =>
                _showQueued(discussion.kind, id, fields: {'is_muted': false}),
          );
        } else {
          await _pickMuteDuration(discussion.kind, id);
        }
      case 'tag':
        await _pickPriorityTag(
          contactId: id,
          displayName: discussion.name,
          currentTag: discussion.priorityTag,
        );
      case 'block':
        await _confirmBlock(discussion);
      case 'delete':
        await _deleteDiscussion(discussion);
    }
  }

  Future<void> _deleteDiscussion(ConversationSummary discussion) async {
    final me = ref.read(authControllerProvider).user?.id;
    final other = discussion.contactUserId;
    if (me == null || other == null) return;
    await confirmAndDeleteDirectDiscussion(
      context,
      ref,
      myUserId: me,
      contactUserId: other,
      name: discussion.name,
    );
  }

  /// Durées de WhatsApp : 8h, 1 semaine, toujours (~100 ans, voir
  /// MUTE_FOREVER_SECONDS côté API — pas de colonne booléenne séparée,
  /// `muted_until` étant déjà une date).
  Future<void> _pickMuteDuration(String kind, int id) async {
    final seconds = await showPokouSheet<int>(
      scrollable: true,
      context: context,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(borderRadius: AppRadius.bottomSheet),
      builder: (sheetContext) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              title: Text(L.of(context).chatsMute8h),
              onTap: () => Navigator.pop(sheetContext, 28800),
            ),
            ListTile(
              title: Text(L.of(context).chatsMute1w),
              onTap: () => Navigator.pop(sheetContext, 604800),
            ),
            ListTile(
              title: Text(L.of(context).chatsMuteAlways),
              onTap: () => Navigator.pop(sheetContext, 3155760000),
            ),
          ],
        ),
      ),
    );
    if (seconds == null) return;
    await _applyConversationAction(
      () => ref
          .read(conversationsRepositoryProvider)
          .mute(kind: kind, id: id, durationSeconds: seconds),
      whenQueued: () => _showQueued(kind, id, fields: {'is_muted': true}),
    );
  }

  Future<void> _confirmBlock(ConversationSummary discussion) async {
    final contactUserId = discussion.contactUserId;
    if (contactUserId == null) return;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(L.of(context).chatsBlockTitle(discussion.name)),
        content: Text(L.of(context).chatsBlockBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: Text(L.of(context).actionCancel),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: Text(L.of(context).chatsBlock),
          ),
        ],
      ),
    );
    if (confirmed != true) return;
    await _applyConversationAction(() async {
      await ref
          .read(conversationsRepositoryProvider)
          .setBlocked(contactUserId: contactUserId, blocked: true);
      return false;
    });
  }

  /// Inconnu qui m'a écrit : pas de ligne Contact tant qu'on n'a pas choisi
  /// de l'ajouter, donc pas d'épingle/archive/sourdine à proposer — juste de
  /// quoi le faire entrer dans le carnet, ou couper court.
  Future<void> _openUnknownContactMenu(ConversationSummary discussion) async {
    final contactUserId = discussion.contactUserId;
    final action = await showPokouSheet<String>(
      scrollable: true,
      context: context,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(borderRadius: AppRadius.bottomSheet),
      builder: (sheetContext) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Un bot n'a pas de numéro : rien à mettre dans un carnet.
            if (!discussion.isBot && contactUserId != null)
              ListTile(
                leading: const Icon(Icons.person_add_alt_outlined),
                title: Text(L.of(context).chatsAddContact),
                onTap: () => Navigator.pop(sheetContext, 'add'),
              ),
            if (contactUserId != null)
              ListTile(
                leading: const Icon(
                  Icons.block,
                  color: AppColors.semanticError,
                ),
                title: Text(
                  L.of(context).chatsBlock,
                  style: const TextStyle(color: AppColors.semanticError),
                ),
                onTap: () => Navigator.pop(sheetContext, 'block'),
              ),
            ListTile(
              leading: const Icon(
                Icons.delete_outline,
                color: AppColors.semanticError,
              ),
              title: Text(
                L.of(context).chatXDeleteDiscussion,
                style: const TextStyle(color: AppColors.semanticError),
              ),
              onTap: () => Navigator.pop(sheetContext, 'delete'),
            ),
          ],
        ),
      ),
    );
    if (action == null || !mounted) return;
    if (action == 'delete') {
      await _deleteDiscussion(discussion);
      return;
    }
    if (action == 'add' && contactUserId != null) {
      // La page relit elle-même contacts et discussions après l'ajout.
      await openAddContactForUser(
        context,
        ref,
        userId: contactUserId,
        name: discussion.name,
      );
      return;
    }
    if (action == 'block' && contactUserId != null) {
      await _applyConversationAction(() async {
        await ref
            .read(conversationsRepositoryProvider)
            .setBlocked(contactUserId: contactUserId, blocked: true);
        return false;
      });
    }
  }

  /// Un réglage hors ligne attend la reconnexion (voir
  /// core/sync/queued_mutation.dart) : on le reporte sur la liste gardée pour
  /// que le geste se voie tout de suite.
  Future<void> _showQueued(
    String kind,
    int id, {
    Map<String, dynamic> fields = const {},
    bool remove = false,
  }) => applyQueuedDiscussionSetting(
    ref.read(pokouMessageStoreProvider),
    kind: kind,
    id: id,
    fields: fields,
    remove: remove,
  );

  /// [action] renvoie `true` quand le geste attend le réseau ; [whenQueued]
  /// l'affiche alors sans attendre le serveur.
  Future<void> _applyConversationAction(
    Future<bool> Function() action, {
    String? conflictMessage,
    Future<void> Function()? whenQueued,
  }) async {
    try {
      final queued = await action();
      if (queued) await whenQueued?.call();
      // ── LES DEUX listes, pas seulement la principale ─────────────────
      //
      // Seule `discussionsProvider` était invalidée. Archiver faisait donc
      // bien disparaître la conversation de la liste courante, mais la
      // ligne « Archivées (N) » gardait son ancien compte et l'ancien
      // contenu : il fallait quitter l'onglet et y revenir pour que
      // l'`autoDispose` relâche le provider et le relise. Le geste
      // semblait n'avoir qu'à moitié pris.
      //
      // Les deux listes sont invalidées pour TOUTES les actions du menu, et
      // pas seulement pour « archiver » : épingler, mettre en sourdine ou
      // bloquer une conversation DÉJÀ archivée change aussi ce que cette
      // seconde liste affiche. Le coût est d'une requête sur un geste rare,
      // et de toute façon la liste des archives est courte.
      ref.invalidate(discussionsProvider);
      ref.invalidate(archivedDiscussionsProvider);
    } on ApiException catch (exc) {
      if (!mounted) return;
      final message = exc.statusCode == 409 && conflictMessage != null
          ? conflictMessage
          : exc.message;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(message)));
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(L.of(context).chatsActionFailed)),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final discussionsAsync = ref.watch(discussionsProvider);
    final myUserId = ref.watch(authControllerProvider).user?.id;
    // Lot 1 (maquette p.52) : appareil photo dans l'en-tête, et pas de bande
    // des statuts — ils ont leur propre onglet.
    final lot1 = isLot1(
      ref.watch(currentCountryConfigProvider.select((c) => c.modules)),
    );

    return Scaffold(
      backgroundColor: Colors.transparent,
      // Comme WhatsApp : la bulle « + » ouvre « Nouvelle discussion »
      // (écrire à un numéro non enregistré passe toujours par cet écran),
      // et Baba flotte juste au-dessus.
      // La barre du bas de la coquille passe par-dessus le contenu
      // (extendBody) : elle agrandit la marge du bas reçue ici sans toucher
      // à celle du système, que le Scaffold compte déjà. L'écart des deux
      // est la hauteur de la barre, que les boutons doivent enjamber.
      floatingActionButton: _ChatsFabs(
        lift: math.max(
          0.0,
          MediaQuery.paddingOf(context).bottom -
              MediaQuery.viewPaddingOf(context).bottom,
        ),
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          await forceContactSync(ref);
          ref.invalidate(contactsProvider);
          ref.invalidate(discussionsProvider);
          // Les archives aussi : quand la vue affiche les archivées, c'est
          // précisément celles-là qu'on demande à relire en tirant.
          ref.invalidate(archivedDiscussionsProvider);
          ref.invalidate(statusFeedProvider);
          ref.invalidate(discoveryProductsProvider);
          await ref.read(discussionsProvider.future);
        },
        child: Column(
          children: [
            // Le même en-tête que l'Accueil, Kory et Honam : le titre en
            // gras, et dessous l'état de la connexion — l'information la
            // plus utile à afficher en permanence sur ce marché. Sans barre
            // ni trait : l'écran commence par son titre.
            // Maquettes p.14 et p.52 : l'icône et le logotype Pokou en tête,
            // comme WhatsApp, puis l'appareil photo (Lot 1) ou la loupe et
            // la maison de l'Accueil. La connexion ne s'affiche plus que
            // quand elle manque. Modules et listes de diffusion sont passés
            // dans « Plus » / « Réglages ».
            PokouPageHeader(
              title: L.of(context).navChats,
              titleWidget: Image.asset(
                'assets/brand/pokou_logotype_couleur.png',
                height: 30,
                alignment: Alignment.centerLeft,
                fit: BoxFit.contain,
              ),
              subtitle: (ref.watch(wsOnlineProvider).valueOrNull ?? true)
                  ? null
                  : L.of(context).appBarOffline,
              emphasized: true,
              showBell: false,
              showAvatar: false,
              actions: [
                if (lot1)
                  IconButton(
                    visualDensity: VisualDensity.compact,
                    onPressed: () => Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => const PostStatusScreen(),
                      ),
                    ),
                    icon: const Icon(Icons.photo_camera_outlined),
                    tooltip: L.of(context).navStatus,
                  )
                else
                  IconButton(
                    visualDensity: VisualDensity.compact,
                    // Discussions · 11 : la loupe ouvre la recherche globale
                    // (DIS-22) : discussions, messages, photos et liens.
                    onPressed: () => Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => const GlobalSearchScreen(),
                      ),
                    ),
                    icon: const Icon(Icons.search),
                    tooltip: L.of(context).chatsSearchHint,
                  ),
                // Application complète : la barre du bas est ici celle de la
                // messagerie ; la maison ramène à l'Accueil et à ses modules.
                if (!lot1)
                  IconButton(
                    visualDensity: VisualDensity.compact,
                    tooltip: L.of(context).navHome,
                    icon: const PokouIcon(PokouModuleIcon.accueil),
                    onPressed: () =>
                        ref.read(pokouCurrentTabProvider.notifier).state =
                            PokouTab.home,
                  ),
              ],
            ),
            if (!lot1)
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 2, 20, 0),
                child: Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: Text(
                    L.of(context).navChats,
                    style: TextStyle(
                      fontFamily: 'Outfit',
                      fontSize: 22,
                      height: 1.2,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                    ),
                  ),
                ),
              ),
            // La recherche : une ligne basse (40 pt). Au Lot 1 elle reste
            // affichée (maquette p.52) ; dans l'application complète elle
            // ne s'ouvre que par la loupe de l'en-tête (maquette p.14).
            if (lot1 || _searchOpen)
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 2),
                child: Container(
                  height: 40,
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.circular(999),
                    border: Border.all(color: AppColors.border),
                  ),
                  alignment: Alignment.center,
                  child: TextField(
                    contextMenuBuilder: pokouContextMenuBuilder,
                    controller: _searchController,
                    focusNode: _searchFocus,
                    textAlignVertical: TextAlignVertical.center,
                    style: const TextStyle(fontSize: 15),
                    decoration: InputDecoration(
                      hintText: L.of(context).chatsSearchHint,
                      filled: false,
                      border: InputBorder.none,
                      enabledBorder: InputBorder.none,
                      focusedBorder: InputBorder.none,
                      prefixIcon: Icon(
                        Icons.search,
                        color: AppColors.textMuted,
                        size: 18,
                      ),
                      prefixIconConstraints: const BoxConstraints(
                        minWidth: 40,
                        minHeight: 40,
                      ),
                      contentPadding: const EdgeInsets.only(right: 12),
                      isDense: true,
                    ),
                  ),
                ),
              ),
            // APP-2 : la bande des statuts (« Mon statut », puis les statuts
            // non vus), comme le cahier et la maquette Terre de Confiance.
            if (!lot1 && !ref.watch(ageGateProvider).isChild)
              const StatusStrip(),
            _ChatFilterRow(
              current: _filter,
              onChanged: (f) => setState(() => _filter = f),
            ),
            Expanded(
              child: ListView(
                padding: EdgeInsets.fromLTRB(
                  16,
                  4,
                  16,
                  MediaQuery.paddingOf(context).bottom + 96,
                ),
                children: [
                  // CNX-3 : la restauration en cours, sans bloquer l'écran.
                  const RestoreProgressCard(),
                  // Un mineur : son compte géré par un parent, les demandes
                  // de personnes inconnues en attente (maquette p.97).
                  const MinorDiscussionsBanner(),
                  const SizedBox(height: 4),
                  // Plus de sections « Communautés » et « Groupes » au-dessus
                  // de la liste : les deux sont désormais des LIGNES de cette
                  // liste, triées avec le reste par activité. Les garder en
                  // haut faisait figurer les mêmes conversations deux fois,
                  // et poussait la liste — l'écran principal — sous la ligne
                  // de flottaison.
                  //
                  // Ce qu'elles portaient d'irremplaçable a suivi : créer un
                  // groupe ou une communauté, et rejoindre par lien, vivent
                  // maintenant en tête de « Nouvelle discussion ».
                  discussionsAsync.when(
                    // Pendant l'attente du serveur, on montre la liste
                    // telle qu'on l'a laissée. C'est ce qui rend
                    // l'ouverture souple : les conversations sont sur
                    // l'appareil depuis le lancement précédent, les lire
                    // prend quelques millisecondes, et rien ne justifie de
                    // faire regarder un rond qui tourne pendant tout un
                    // aller-retour réseau — plusieurs secondes sur un
                    // mauvais réseau. Le rond ne reste que pour la toute
                    // première ouverture, quand il n'y a effectivement
                    // rien à montrer.
                    // « Communautés » a ses propres données : elle ne dépend
                    // ni de l'attente ni de l'échec de la liste des
                    // discussions (sinon la création de communauté restait
                    // invisible tant que celle-ci chargeait).
                    loading: () => _filter == ChatFilter.communities
                        ? CommunitiesFilterView(myUserId: myUserId)
                        : ref
                              .watch(cachedDiscussionsProvider)
                              .maybeWhen(
                                data: (cached) => cached.isEmpty
                                    ? const _DiscussionsSpinner()
                                    : _discussionList(cached, myUserId),
                                orElse: () => const _DiscussionsSpinner(),
                              ),
                    error: (error, _) => _filter == ChatFilter.communities
                        ? CommunitiesFilterView(myUserId: myUserId)
                        : Padding(
                            padding: const EdgeInsets.symmetric(vertical: 40),
                            child: Center(
                              child: Text(
                                error is ApiException
                                    ? error.message
                                    : L.of(context).chatsConnectFailed,
                                style: TextStyle(
                                  color: AppColors.textSecondary,
                                ),
                              ),
                            ),
                          ),
                    data: (allDiscussions) => _filter == ChatFilter.communities
                        ? CommunitiesFilterView(myUserId: myUserId)
                        : allDiscussions.isEmpty
                        ? _ChatsEmptyState(myUserId: myUserId)
                        : _discussionList(allDiscussions, myUserId),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// La liste elle-même, tirée de la même fonction que les données soient
  /// fraîches ou issues du cache : deux rendus séparés finiraient par
  /// diverger, et l'écran d'attente cesserait de ressembler à l'écran final
  /// — ce qui produirait exactement le saut qu'on cherche à supprimer.
  Widget _discussionList(
    List<ConversationSummary> allDiscussions,
    int? myUserId,
  ) {
    // Filtre par nom : le seul champ qu'on a systématiquement pour un
    // inconnu qui a écrit (pas de `phone` exposé côté liste pour lui,
    // contrairement à un PokouContact).
    // ARCHIVER doit se voir.
    //
    // La liste principale ne contient AUCUNE archivée : `GET /conversations`
    // filtre par `archived`, qui vaut `false` par défaut. Les filtrer ici
    // ne servait donc à rien — elles n'y sont jamais. Elles viennent d'un
    // provider dédié, et se rangent derrière une ligne repliée qui les
    // compte, comme dans toutes les messageries.
    final archivees =
        ref.watch(archivedDiscussionsProvider).valueOrNull ?? const [];
    final filtrees = _filter.apply(allDiscussions);
    final discussions = _query.isEmpty
        ? filtrees
        : filtrees.where((d) => d.name.toLowerCase().contains(_query)).toList();
    if (discussions.isEmpty) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 40),
        child: Center(
          child: Text(
            L.of(context).chatsNoResult,
            style: TextStyle(color: AppColors.textSecondary),
          ),
        ),
      );
    }
    return Column(
      children: [
        // La ligne des archivées, en tête et repliée. Absente quand il n'y
        // a rien à ranger — une ligne qui annonce zéro élément occupe de la
        // place pour dire qu'il ne se passe rien.
        // Les invitations de groupe en tête : elles n'ont que 72 heures, et
        // rangées derrière un onglet elles seraient vues le quatrième jour —
        // c'est-à-dire jamais. La section s'efface d'elle-même quand il n'y
        // a plus rien à décider.
        const GroupInvitationsSection(),
        if (archivees.isNotEmpty)
          _ArchivedRow(
            count: archivees.length,
            // Discussions · 12 — un écran dédié, pas un dépli sur place :
            // la note et l'encadré d'aide ont besoin de leur propre place.
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => const ArchivedDiscussionsScreen(),
              ),
            ),
          ),
        // Terre de Confiance : les fils dans UNE carte blanche, séparés par
        // un filet. À plat : un filet autour, pas d'ombre dessous.
        Container(
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: AppRadius.card,
            border: Border.all(color: AppColors.border),
          ),
          child: Column(
            children: [
              for (final discussion in discussions)
                _DiscussionTile(
                  discussion: discussion,
                  myUserId: myUserId,
                  onLongPress: () => _openDiscussionMenu(discussion),
                ),
            ],
          ),
        ),
        // Le pied de liste rappelle le chiffrement.
        //
        // Il ne parle QUE des conversations à deux, parce que ce sont les
        // seules qui le sont. La maquette ajoute « Serveurs décentralisés
        // Ouest-Africains » : je ne l'ai pas repris — l'infrastructure n'est
        // pas décentralisée, et l'écrire serait une affirmation fausse sur
        // le point où le produit se juge.
        const SizedBox(height: 22),
        _EncryptionFooter(),
        const SizedBox(height: 8),
      ],
    );
  }
}

/// Le rappel de chiffrement, en bas de la liste.
class _EncryptionFooter extends StatelessWidget {
  const _EncryptionFooter();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 28),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.enhanced_encryption_outlined,
            size: 14,
            color: AppColors.accentPrimaryDark,
          ),
          const SizedBox(width: 6),
          Flexible(
            child: Text(
              L.of(context).chatsEncryptionFooter,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 11.5,
                height: 1.35,
                color: AppColors.textMuted,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// L'avatar d'une conversation, avec la pastille qui dit SON TYPE.
///
/// ── Ce que la pastille montre, et ce qu'elle ne montre pas ───────────
///
/// La maquette pose un CADENAS sur les conversations à deux, pour dire
/// qu'elles sont chiffrées. Je ne l'ai pas repris : la liste ne sait pas si
/// une conversation l'est. Le chiffrement dépend du trousseau du
/// correspondant, que seul l'écran de conversation vérifie — et
/// `ConversationSummary` ne porte pas l'information.
///
/// Dessiner un cadenas sans le savoir serait affirmer la promesse centrale
/// du produit sur la foi d'un type de ligne. C'est exactement ce que le
/// reste du code refuse de faire : `encryption_banner.dart` n'affiche rien
/// tant que le contrôle n'a pas abouti.
///
/// Restent le GROUPE et la COMMUNAUTÉ, qui se lisent dans `kind` et qui
/// sont vrais.
class _AvatarWithKind extends StatelessWidget {
  const _AvatarWithKind({required this.discussion});

  final ConversationSummary discussion;

  @override
  Widget build(BuildContext context) {
    if (discussion.isAnnouncement && discussion.communityName != null) {
      // COM-1 : l'avatar CARRÉ de la communauté, et un porte-voix dans le
      // coin — c'est ainsi qu'on reconnaît Annonces dans la liste.
      return SizedBox(
        width: 48,
        height: 48,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            CommunityAvatar(
              name: discussion.communityName!,
              avatar: discussion.communityAvatar,
              size: 48,
            ),
            Positioned(
              right: -3,
              bottom: -3,
              child: Container(
                width: 19,
                height: 19,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: AppColors.terracottaTint,
                  borderRadius: BorderRadius.circular(6),
                  border: Border.all(color: AppColors.surface),
                ),
                child: Icon(
                  Icons.campaign_outlined,
                  size: 12,
                  color: AppColors.accentPrimaryDark,
                ),
              ),
            ),
          ],
        ),
      );
    }
    final (icone, couleur) = switch (discussion.kind) {
      'group' => (Icons.groups, AppColors.chatAiLinkColor),
      'community' => (Icons.diversity_3, AppColors.chatAiLinkColor),
      _ => (null, AppColors.textMuted),
    };

    // `IdentityAvatar` et non `ContactAvatar` : c'est lui qui porte
    // l'anneau « statut non vu » et le point de présence, à partir des
    // mêmes sources que partout ailleurs (voir core/identity/).
    //
    // `userId` reste nul pour un groupe ou une communauté : ce ne sont pas
    // des personnes, elles n'ont ni statut ni présence.
    final avatar = IdentityAvatar(
      userId: discussion.kind == 'contact' ? discussion.contactUserId : null,
      avatar: discussion.avatar,
      displayName: discussion.displayName,
      size: 48,
    );
    if (icone == null) return avatar;

    // Même gabarit que l'avatar seul : la pastille déborde sur le coin au
    // lieu d'élargir la colonne — sinon le nom d'un groupe commençait
    // quatre points plus à droite que celui d'un contact.
    return SizedBox(
      width: 48,
      height: 48,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          avatar,
          Positioned(
            right: -3,
            bottom: -3,
            child: Container(
              width: 19,
              height: 19,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: AppColors.surface,
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.border),
              ),
              child: Icon(icone, size: 11, color: couleur),
            ),
          ),
        ],
      ),
    );
  }
}

/// L'attente de la toute première ouverture, quand l'appareil n'a encore
/// rien à montrer : la forme de la liste — une carte, des lignes avec leur
/// photo ronde — plutôt qu'un rond qui tourne au milieu d'un écran vide.
class _DiscussionsSpinner extends StatelessWidget {
  const _DiscussionsSpinner();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: AppRadius.card,
        border: Border.all(color: AppColors.border),
      ),
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: const SkeletonList(count: 6),
    );
  }
}

/// Une ligne de l'écran d'accueil — contact ou groupe, avec aperçu du
/// dernier message, façon WhatsApp. Widget à part (et non inline dans le
/// ListView) : la logique de tap diffère selon `kind`/`isUnknownContact`,
/// et l'isoler évite un `itemBuilder` illisible.
/// Ce qu'on montre quand la liste est vide — et ce n'est pas une phrase.
///
/// Un nouvel arrivant ne doit jamais se retrouver devant un écran qui ne
/// propose rien. Mais « vide » recouvre deux situations très différentes,
/// et les traiter pareil rate la moitié des gens :
///
/// - **son réseau est déjà là**, il n'a simplement jamais écrit. Lui dire
///   « invitez vos amis » est absurde : ils y sont. Ce qu'il faut, c'est
///   raccourcir le chemin jusqu'au premier message — voir un nom, toucher,
///   écrire ;
/// - **personne de son carnet n'est sur Pokou**. Lui montrer une liste
///   vide de contacts ne l'avance pas ; il lui faut inviter, ou trouver
///   autre chose à lire en attendant qu'on lui réponde.
///
/// Le seuil à franchir est court et il est toujours le même : voir
/// quelqu'un → ouvrir → envoyer. Tout ce qui s'intercale coûte un
/// utilisateur.
class _ChatsEmptyState extends ConsumerWidget {
  const _ChatsEmptyState({required this.myUserId});

  final int? myUserId;

  /// Combien de contacts proposer avant de renvoyer vers la liste complète.
  ///
  /// Assez pour reconnaître quelqu'un, pas assez pour avoir à choisir : une
  /// liste de trente noms redevient un annuaire, c'est-à-dire le problème
  /// qu'on essaie d'éviter.
  static const _shortlist = 5;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = L.of(context);
    final contacts = ref.watch(contactsProvider);

    return contacts.when(
      loading: () => const _DiscussionsSpinner(),
      // Le carnet n'a pas pu être lu : on retombe sur l'invitation, qui
      // reste vraie dans tous les cas.
      error: (_, _) => _NoNetworkYet(),
      data: (all) {
        final reachable = all
            .where((contact) => contact.contactUserId != null)
            .take(_shortlist)
            .toList();
        if (reachable.isEmpty) return _NoNetworkYet();

        return Padding(
          padding: const EdgeInsets.fromLTRB(4, 24, 4, 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l.chatsStartTitle,
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      l.chatsStartBody,
                      style: TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              for (final contact in reachable)
                ListTile(
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 2,
                  ),
                  leading: IdentityAvatar(
                    userId: contact.contactUserId,
                    avatar: contact.avatar,
                    displayName: contact.displayName,
                    size: 44,
                  ),
                  title: VerifiedName(
                    name: contact.displayName,
                    isVerified: contact.isVerified,
                    isPro: contact.isProBadge,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  // Un tap, une conversation. Pas de feuille intermédiaire,
                  // pas de confirmation : c'est le seuil qu'on veut le plus
                  // court possible.
                  onTap: myUserId == null
                      ? null
                      : () => Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => ConversationScreen(
                              myUserId: myUserId!,
                              contactUserId: contact.contactUserId!,
                              contactName: contact.displayName,
                            ),
                          ),
                        ),
                ),
              const SizedBox(height: 8),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: TextButton(
                  onPressed: () => Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => const NewChatScreen()),
                  ),
                  child: Text(l.chatsSeeAllContacts),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

/// États vides · 1. Discussions, premier lancement (maquette p.111) : Baba
/// est la seule discussion (épinglée au-dessus), et l'écran explique en une
/// phrase ce qui va arriver ici, avec une action principale — retrouver ses
/// proches — et une seconde, inviter par SMS.
class _NoNetworkYet extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = L.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 40, 24, 24),
      child: Column(
        children: [
          Container(
            width: 72,
            height: 72,
            decoration: BoxDecoration(
              color: AppColors.terracottaTint,
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.chat_bubble_outline,
              size: 30,
              color: AppColors.accentPrimaryDark,
            ),
          ),
          const SizedBox(height: 20),
          Text(
            l.emptyChatsTitle,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 6),
          Text(
            l.emptyChatsBody,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: AppColors.textSecondary,
              fontSize: 13,
              height: 1.4,
            ),
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            child: FilledButton(
              // Redemande l'accès au carnet s'il a été refusé à
              // l'inscription, puis relit le répertoire.
              onPressed: () async {
                if (await ref
                    .read(deviceContactsServiceProvider)
                    .hasPermission()) {
                  await forceContactSync(ref);
                }
              },
              child: Text(l.emptyChatsFind),
            ),
          ),
          const SizedBox(height: 8),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              onPressed: () async {
                final body = InviteSharing.message(l);
                final sms = Uri.parse('sms:?body=${Uri.encodeComponent(body)}');
                // Pas d'application SMS (tablette) : la feuille de partage.
                var opened = false;
                try {
                  opened = await launchUrl(sms);
                } catch (_) {}
                if (!opened && context.mounted) {
                  await InviteSharing.share(context);
                }
              },
              child: Text(l.emptyChatsInviteSms),
            ),
          ),
        ],
      ),
    );
  }
}

class _DiscussionTile extends ConsumerWidget {
  const _DiscussionTile({
    required this.discussion,
    required this.myUserId,
    required this.onLongPress,
  });

  final ConversationSummary discussion;
  final int? myUserId;
  final VoidCallback onLongPress;

  /// Ouvre la conversation touchée.
  ///
  /// Le `return` muet sur `myUserId == null` était le symptôme signalé :
  /// toucher une ligne ne produisait RIEN — ni écran, ni requête, ni
  /// message. On retente donc de charger le profil, et si ça ne suffit pas,
  /// on le dit. Un geste sans réponse laisse croire que l'application est
  /// figée.
  Future<void> _open(BuildContext context, WidgetRef ref) async {
    var userId = myUserId;
    if (userId == null) {
      final messenger = ScaffoldMessenger.of(context);
      final failed = L.of(context).chatsProfileMissing;
      userId =
          (await ref.read(authControllerProvider.notifier).ensureProfile())?.id;
      if (userId == null) {
        messenger.showSnackBar(SnackBar(content: Text(failed)));
        return;
      }
      if (!context.mounted) return;
    }
    _openWith(context, userId);
  }

  void _openWith(BuildContext context, int myUserId) {
    // Une communauté s'OUVRE sur ses groupes : elle n'a pas de fil à elle.
    // C'est ce qui justifie que ses groupes n'apparaissent pas séparément
    // dans la liste — ils sont ici, et nulle part ailleurs.
    // COM-1 : la ligne Annonces ouvre l'accueil de sa communauté.
    if (discussion.isCommunity ||
        (discussion.isAnnouncement && discussion.communityId != null)) {
      Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) => CommunityDetailScreen(
            communityId: discussion.isCommunity
                ? discussion.id!
                : discussion.communityId!,
            myUserId: myUserId,
          ),
        ),
      );
      return;
    }
    if (discussion.kind == 'group') {
      Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) => GroupConversationScreen(
            myUserId: myUserId,
            groupId: discussion.id!,
            groupName: discussion.name,
          ),
        ),
      );
      return;
    }
    final contactUserId = discussion.contactUserId;
    if (contactUserId == null) {
      // Deuxième `return` muet du même genre : une ligne de contact sans
      // `contact_user_id` ne peut pas s'ouvrir, et ne disait rien non plus.
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(L.of(context).chatsProfileMissing)),
      );
      return;
    }
    // Fonctionne aussi pour un inconnu (`id == null`) : GET /messages/{id}
    // n'exige que d'être authentifié, pas d'avoir cette personne en contact
    // (voir api/app/routes/messages.py::get_conversation).
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => ConversationScreen(
          myUserId: myUserId,
          contactUserId: contactUserId,
          contactName: discussion.name,
        ),
      ),
    );
  }

  /// Motifs numériques uniquement — le reste de l'app ne charge pas les
  /// données de locale (`initializeDateFormatting`), un motif à mois nommé
  /// lèverait une exception à l'exécution (voir devices_screen.dart pour la
  /// même contrainte).
  String _timeLabel(BuildContext context, DateTime utc) {
    final local = utc.toLocal();
    final now = DateTime.now();
    final jour = DateTime(local.year, local.month, local.day);
    final aujourdhui = DateTime(now.year, now.month, now.day);
    final ecart = aujourdhui.difference(jour).inDays;

    // AUJOURD'HUI : l'heure. HIER : le mot. CETTE SEMAINE : le jour.
    // AU-DELÀ : la date.
    //
    // La liste n'affichait que deux formes — l'heure, ou `12/9/2026`. Or
    // « 24/9 » ne dit rien : il faut compter pour savoir si c'était hier.
    // Le mot et le jour de la semaine se lisent sans calcul, et c'est
    // exactement la fenêtre où l'on cherche une conversation récente.
    if (ecart == 0) return DateFormat.Hm().format(local);
    if (ecart == 1) return L.of(context).dayYesterday;
    if (ecart < 7) {
      final locale = Localizations.localeOf(context).toString();
      // `E` rend le jour abrégé DANS LA LANGUE COURANTE. Un motif écrit à
      // la main aurait figé le français.
      return DateFormat.E(locale).format(local);
    }
    return DateFormat('d/M/y').format(local);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final typing = ref.watch(typingProvider);
    final last = discussion.lastMessage;
    final groupWord = discussion.groupCount > 1 ? 'groupes' : 'groupe';
    // « écrit… » remplace l'aperçu tant que quelqu'un tape : c'est
    // l'information la plus récente de cette ligne, et la seule qui périme.
    final typingName = discussion.kind == 'contact'
        ? (discussion.contactUserId == null
              ? null
              : typing.nameFor('contact', discussion.contactUserId!))
        : typing.nameFor(discussion.kind, discussion.id ?? -1);
    final preview = typingName != null
        // En groupe on nomme qui écrit, en 1:1 c'est inutile : on sait déjà
        // de qui il s'agit, c'est le titre de la ligne.
        ? (discussion.kind == 'contact'
              ? L.of(context).contactsTyping
              : L.of(context).contactsTypingNamed(typingName))
        : last == null
        ? (discussion.isCommunity
              // Une communauté sans message dit ce qu'elle CONTIENT : c'est
              // la seule information utile tant que personne n'y a écrit.
              ? '${discussion.groupCount} $groupWord'
              : discussion.kind == 'group'
              ? 'Aucun message pour l\'instant'
              : '')
        : (discussion.kind == 'group' || discussion.isCommunity) && !last.isMine
        // En groupe, l'auteur précède le message (comme WhatsApp) — en
        // 1:1 ce serait redondant, on sait déjà qui parle.
        ? L
              .of(context)
              .contactsPreviewSender(
                last.senderName ?? L.of(context).convSomeone,
                last.displayTextOf(L.of(context)),
              )
        : last.isMine
        ? L.of(context).contactsPreviewMine(last.displayTextOf(L.of(context)))
        : last.displayTextOf(L.of(context));

    // Maquette Stitch « Discussions » : chaque fil est une carte blanche
    // (rounded-xl, p-3.5, ombre d'un point) posée sur le fond crème.
    // Liste continue, sans espace entre deux discussions : un filet d'un
    // point les sépare.
    return DecoratedBox(
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: AppColors.border.withValues(alpha: 0.6)),
        ),
      ),
      child: Material(
        color: AppColors.surface,
        child: InkWell(
          onTap: () => _open(context, ref),
          onLongPress: onLongPress,
          child: Container(
            padding: const EdgeInsets.all(14),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _AvatarWithKind(discussion: discussion),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            // `VerifiedName` et non `Text` : le badge se pose
                            // ici, avec le nom, pour qu'un nom trop long perde
                            // ses dernières lettres et JAMAIS son badge — sinon
                            // la certification disparaîtrait précisément pour
                            // les noms longs, sans que rien ne l'explique.
                            child: VerifiedName(
                              name: discussion.displayName,
                              isVerified: discussion.isVerified,
                              isPro: discussion.isProBadge,
                              isBot: discussion.isBot,
                              maxLines: 1,
                              // Outfit 15,5/700.
                              //
                              // Le système dit 18, et c'était trop : à cette
                              // taille, les noms écrasaient les aperçus et la
                              // liste devenait un empilement de titres. La
                              // maquette a des noms courts dans une colonne
                              // large ; une vraie liste a « Coopérative des
                              // Maraîchers de Tsévié » et l'heure sur la même
                              // ligne.
                              //
                              // La hiérarchie avec l'aperçu se joue de toute
                              // façon sur la POLICE autant que sur la taille :
                              // Outfit pour le nom, Inter pour ce qui suit.
                              // Jeton « title » des maquettes : Inter 17/600.
                              style: TextStyle(
                                fontSize: 17,
                                height: 24 / 17,
                                fontWeight: FontWeight.w600,
                                color: AppColors.textPrimary,
                              ),
                            ),
                          ),
                          // L'étiquette posée par « Étiqueter » : elle se voit
                          // dans la liste — sans elle, le geste semblait
                          // n'avoir rien fait.
                          if (discussion.priorityTag != null) ...[
                            const SizedBox(width: 6),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 7,
                                vertical: 2,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.accentPrimary.withValues(
                                  alpha: 0.12,
                                ),
                                borderRadius: BorderRadius.circular(999),
                              ),
                              child: Text(
                                priorityTagLabel(
                                  L.of(context),
                                  discussion.priorityTag!,
                                ),
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.accentPrimaryDark,
                                ),
                              ),
                            ),
                          ],
                          if (discussion.isPinned) ...[
                            const SizedBox(width: 6),
                            const Icon(
                              Icons.push_pin,
                              size: 15,
                              color: AppColors.accentPrimary,
                            ),
                          ],
                          if (last != null) ...[
                            const SizedBox(width: 6),
                            Text(
                              _timeLabel(context, last.createdAt),
                              style: TextStyle(
                                fontSize: 12,
                                letterSpacing: 0.2,
                                // Vert quand il reste des non-lus : l'heure
                                // devient alors un signal d'état, pas une simple
                                // métadonnée — c'est le même vert que la pastille
                                // juste en dessous.
                                color: discussion.unreadCount > 0
                                    ? AppColors.accentPrimary
                                    : AppColors.textSecondary,
                                fontWeight: discussion.unreadCount > 0
                                    ? FontWeight.w600
                                    : FontWeight.normal,
                              ),
                            ),
                          ],
                        ],
                      ),
                      // COM-1 : un groupe de communauté porte le nom de sa
                      // communauté sous le sien, en vert, avec la maison.
                      if (discussion.communityName != null &&
                          !discussion.isAnnouncement)
                        Row(
                          children: [
                            const Icon(
                              Icons.holiday_village_outlined,
                              size: 13,
                              color: AppColors.feedbackSuccess,
                            ),
                            const SizedBox(width: 4),
                            Flexible(
                              child: Text(
                                discussion.communityName!,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.feedbackSuccess,
                                ),
                              ),
                            ),
                          ],
                        ),
                      const SizedBox(height: 2),
                      Row(
                        children: [
                          if (discussion.isAnnouncement) ...[
                            Text(
                              '${L.of(context).comAnnouncements} · ',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w700,
                                color: AppColors.textPrimary,
                              ),
                            ),
                          ],
                          if (discussion.isMuted) ...[
                            Icon(
                              Icons.notifications_off,
                              size: 14,
                              color: AppColors.textMuted,
                            ),
                            const SizedBox(width: 4),
                          ],
                          Expanded(
                            child: Text(
                              // Un bot n'est pas « pas dans vos contacts » : on
                              // ne l'ajoute pas à un carnet, il n'a pas de numéro.
                              discussion.isUnknownContact && !discussion.isBot
                                  ? L.of(context).contactsNotInContacts(preview)
                                  : preview,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                // Vert pendant la frappe : c'est un état vivant,
                                // pas un aperçu de plus. Le même vert que la
                                // pastille de non-lus, pour la même raison — il
                                // signale que quelque chose bouge maintenant.
                                // body-sm : 14/20 ; encre pleine quand il reste
                                // des non-lus, taupe sinon (maquette).
                                color: typingName != null
                                    ? AppColors.accentPrimary
                                    : discussion.unreadCount > 0
                                    ? AppColors.textPrimary
                                    : AppColors.textSecondary,
                                fontSize: 14,
                                height: 20 / 14,
                                fontWeight:
                                    typingName != null ||
                                        discussion.unreadCount > 0
                                    ? FontWeight.w500
                                    : FontWeight.normal,
                              ),
                            ),
                          ),
                          // Maquette DIS-11 : la puce « Mode preuve » avant la
                          // pastille de non-lus.
                          if (discussion.proofMode) ...[
                            const SizedBox(width: 6),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 7,
                                vertical: 2,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.feedbackInfo.withValues(
                                  alpha: 0.12,
                                ),
                                borderRadius: BorderRadius.circular(999),
                              ),
                              child: Text(
                                L.of(context).proofChip,
                                style: const TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.feedbackInfo,
                                ),
                              ),
                            ),
                          ],
                          if (discussion.unreadCount > 0)
                            _UnreadBadge(count: discussion.unreadCount),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _UnreadBadge extends StatelessWidget {
  const _UnreadBadge({required this.count});

  final int count;

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(minWidth: 20, minHeight: 20),
      margin: const EdgeInsets.only(left: 6),
      alignment: Alignment.center,
      padding: const EdgeInsets.symmetric(horizontal: 5),
      decoration: const BoxDecoration(
        // Pastille de non-lus : vert d'action. Elle ne décore pas, elle
        // réclame — c'est le même vert que le bouton d'envoi, et c'est
        // voulu.
        color: AppColors.accentPrimary,
        shape: BoxShape.circle,
      ),
      child: Text(
        '$count',
        textAlign: TextAlign.center,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 11,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

/// Les deux boutons flottants des Discussions, comme WhatsApp : Baba en
/// petit au-dessus, la bulle « + » de « Nouvelle discussion » dessous.
class _ChatsFabs extends StatelessWidget {
  const _ChatsFabs({required this.lift});

  /// La hauteur de la barre du bas, à enjamber.
  final double lift;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: lift),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          const _BabaFab(),
          const SizedBox(height: 14),
          FloatingActionButton(
            heroTag: 'chats-new',
            tooltip: L.of(context).newChatTitle,
            backgroundColor: AppColors.accentPrimary,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            onPressed: () => Navigator.of(
              context,
            ).push(MaterialPageRoute(builder: (_) => const NewChatScreen())),
            child: const Icon(Icons.add_comment, size: 26),
          ),
        ],
      ),
    );
  }
}

/// Baba, en petit bouton flottant au-dessus de « Nouvelle discussion » :
/// donne accès au(x) moniteur(s) (Smart Contacts) liés au numéro de
/// l'utilisateur, sans onglet « IA » à part. S'il y a plusieurs moniteurs
/// connectés, un petit tiroir permet de choisir lequel ouvrir.
class _BabaFab extends ConsumerWidget {
  const _BabaFab();

  Future<void> _open(BuildContext context, WidgetRef ref) async {
    MinouStatus status;
    try {
      // /minou/status et non la liste des moniteurs POSSÉDÉS : on peut être
      // destinataire des alertes d'un moniteur sans en posséder aucun (le
      // cas de l'employé dont le numéro est déclaré). Interroger la
      // propriété seule l'aurait renvoyé vers la messagerie de Baba alors
      // qu'il a des alertes à lire.
      status = await ref.read(minouStatusProvider.future);
    } catch (_) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(L.of(context).chatsConnectFailed)),
        );
      }
      return;
    }
    if (!context.mounted) return;

    final monitors = status.monitors;
    if (status.mode == MinouMode.messaging || monitors.isEmpty) {
      // Numéro rattaché à aucun moniteur : c'est la vraie messagerie de Baba
      // qui s'ouvre (kNoMonitor = sentinelle locale « aucun moniteur », voir
      // ChatController).
      context.push('/chat/$kNoMonitor', extra: L.of(context).navBaba);
      return;
    }

    if (monitors.length == 1) {
      context.push('/chat/${monitors.first.id}', extra: monitors.first.name);
      return;
    }

    final chosen = await showPokouSheet<MinouMonitor>(
      scrollable: true,
      context: context,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(borderRadius: AppRadius.bottomSheet),
      builder: (sheetContext) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  L.of(context).profileChooseMonitor,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
              ),
            ),
            for (final monitor in monitors)
              ListTile(
                leading: const BabaAvatar(size: 32, interactive: false),
                title: Text(monitor.name),
                subtitle: Text(
                  monitor.intention,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                onTap: () => Navigator.pop(sheetContext, monitor),
              ),
          ],
        ),
      ),
    );
    if (chosen != null && context.mounted) {
      context.push('/chat/${chosen.id}', extra: chosen.name);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Le médaillon de BABA, cadre doré compris : plus de rond ni de
    // ClipOval autour (le guide interdit de recadrer). Au toucher il ouvre
    // les yeux, puis la discussion s'ouvre (onOpen) — 350 ms qui montrent
    // qu'on réveille quelqu'un. 46 dp : au-dessus de la zone tactile de
    // 44 dp exigée.
    return BabaAvatar(size: 46, onOpen: () => _open(context, ref));
  }
}

/// Les trois filtres de la liste des discussions.
///
/// Chacun s'appuie sur une donnée qui EXISTE déjà — `unreadCount`, `kind` —
/// et aucun n'a demandé de champ nouveau. La maquette en propose un
/// quatrième, « Commandes Marché », qui supposerait de relier une
/// conversation à une commande : il n'y a rien côté serveur pour ça, et un
/// filtre qui ne rend jamais rien est pire que pas de filtre.
enum ChatFilter {
  all,
  unread,
  favorites,
  groups,

  /// COM-2 : pas d'onglet de plus, un filtre. Il ne filtre pas la liste —
  /// il la remplace par les cartes des communautés (CommunitiesFilterView).
  communities;

  List<ConversationSummary> apply(List<ConversationSummary> items) =>
      switch (this) {
        ChatFilter.all => items,
        ChatFilter.unread => items.where((d) => d.unreadCount > 0).toList(),
        // De vrais favoris (Discussions · 11), et non plus les épinglées :
        // deux gestes distincts, qui ne tenaient jusqu'ici qu'à une seule
        // colonne (`is_pinned`).
        ChatFilter.favorites => items.where((d) => d.isFavorite).toList(),
        // Les communautés comptent comme des groupes : pour qui filtre, la
        // distinction entre « groupe » et « communauté » n'existe pas — il
        // cherche ce qui n'est pas une conversation à deux.
        ChatFilter.groups => items.where((d) => d.kind != 'contact').toList(),
        ChatFilter.communities =>
          items.where((d) => d.communityId != null).toList(),
      };

  String labelOf(L l) => switch (this) {
    ChatFilter.all => l.chatsFilterAll,
    ChatFilter.unread => l.chatsFilterUnread,
    ChatFilter.favorites => l.assimeFavorites,
    ChatFilter.groups => l.chatsFilterGroups,
    ChatFilter.communities => l.comFilter,
  };
}

class _ChatFilterRow extends ConsumerWidget {
  const _ChatFilterRow({required this.current, required this.onChanged});

  final ChatFilter current;
  final ValueChanged<ChatFilter> onChanged;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = L.of(context);
    // Le compte des non-lues s'affiche DANS la puce, comme la maquette le
    // montre. Il vient de la liste réelle, pas d'un compteur à part : deux
    // sources donneraient deux chiffres différents un jour ou l'autre.
    final all = ref.watch(discussionsProvider).valueOrNull ?? const [];
    final nonLues = all.where((d) => d.unreadCount > 0).length;

    return SizedBox(
      height: 44,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 6),
        children: [
          for (final f in ChatFilter.values) ...[
            _FilterChip(
              label: f == ChatFilter.all && all.isNotEmpty
                  ? '${f.labelOf(l)} (${all.length})'
                  : f.labelOf(l),
              count: f == ChatFilter.unread ? nonLues : 0,
              selected: f == current,
              onTap: () => onChanged(f),
            ),
            const SizedBox(width: 8),
          ],
        ],
      ),
    );
  }
}

/// Une ligne de la feuille d'actions d'une discussion (Discussions · 11) :
/// icône, libellé, et sous-titre facultatif qui dit ce que le geste fait
/// VRAIMENT — « Trois discussions épinglées au maximum », « Elle quitte la
/// liste sans être supprimée ».
class _ChatMenuRow extends StatelessWidget {
  const _ChatMenuRow({
    required this.icon,
    required this.title,
    required this.onTap,
    this.subtitle,
  });

  final IconData icon;
  final String title;
  final String? subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
      subtitle: subtitle == null
          ? null
          : Text(
              subtitle!,
              style: TextStyle(fontSize: 12, color: AppColors.textSecondary),
            ),
      onTap: onTap,
    );
  }
}

class _FilterChip extends StatelessWidget {
  const _FilterChip({
    required this.label,
    required this.selected,
    required this.onTap,
    this.count = 0,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  /// Compteur en pastille dans le filtre (« Non lues ③ »).
  final int count;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: selected,
      child: InkWell(
        borderRadius: BorderRadius.circular(999),
        onTap: onTap,
        // Maquette : h-8, pastille ; active terracotta-100 / -700, inactive
        // beige-100 / taupe-600.
        child: Container(
          height: 36,
          alignment: Alignment.center,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            // Maquette Figma : le filtre actif est plein, terre cuite.
            color: selected
                ? AppColors.accentPrimary
                : AppColors.surfaceElevated,
            borderRadius: BorderRadius.circular(999),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: selected ? Colors.white : AppColors.textSecondary,
                ),
              ),
              if (count > 0) ...[
                const SizedBox(width: 6),
                Container(
                  constraints: const BoxConstraints(minWidth: 20),
                  height: 20,
                  padding: const EdgeInsets.symmetric(horizontal: 5),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: selected ? Colors.white : AppColors.accentPrimary,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    '$count',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: selected ? AppColors.accentPrimary : Colors.white,
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

/// La ligne « Discussions archivées », en tête de liste.
///
/// Une CARTE et non une ligne de liste : elle n'est pas une conversation,
/// et lui donner la même apparence la ferait toucher par erreur. Le compte
/// est à droite, dans une pastille — c'est la seule information utile avant
/// de l'ouvrir.
class _ArchivedRow extends StatelessWidget {
  const _ArchivedRow({required this.count, required this.onTap});

  final int count;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      child: InkWell(
        borderRadius: AppRadius.chip,
        onTap: onTap,
        child: Container(
          margin: const EdgeInsets.only(bottom: 8),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: AppRadius.chip,
            border: Border.all(color: AppColors.border),
          ),
          child: Row(
            children: [
              Icon(
                Icons.archive_outlined,
                size: 21,
                color: AppColors.accentPrimaryDark,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  L.of(context).chatsArchivedSection,
                  style: TextStyle(
                    fontFamily: 'Outfit',
                    fontSize: 15.5,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 2),
                decoration: BoxDecoration(
                  color: AppColors.surfaceElevated,
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  '$count',
                  style: TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textSecondary,
                    // Chiffres alignés : deux lignes voisines ne doivent pas
                    // décaler leur pastille selon le chiffre affiché.
                    fontFeatures: const [FontFeature.tabularFigures()],
                  ),
                ),
              ),
              const SizedBox(width: 6),
              Icon(Icons.chevron_right, size: 18, color: AppColors.textMuted),
            ],
          ),
        ),
      ),
    );
  }
}

/// Discussions · 12 — « Archivées · N discussions », avec la note qui
/// explique ce qu'archiver change (et surtout ce que ça ne change pas), et
/// un encadré qui annonce les deux gestes de l'appui long.
class ArchivedDiscussionsScreen extends ConsumerWidget {
  const ArchivedDiscussionsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = L.of(context);
    final myUserId = ref.watch(authControllerProvider).user?.id;
    final archivedAsync = ref.watch(archivedDiscussionsProvider);
    final count = archivedAsync.valueOrNull?.length;
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.surface,
        surfaceTintColor: Colors.transparent,
        titleSpacing: 0,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l.archivedScreenTitle,
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            ),
            if (count != null)
              Text(
                l.archivedScreenCount(count),
                style: TextStyle(fontSize: 12, color: AppColors.textSecondary),
              ),
          ],
        ),
      ),
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: () => ref.refresh(archivedDiscussionsProvider.future),
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              _InfoCard(text: l.archivedScreenNote),
              const SizedBox(height: 14),
              archivedAsync.when(
                loading: () => const Padding(
                  padding: EdgeInsets.symmetric(vertical: 40),
                  child: Center(child: CircularProgressIndicator()),
                ),
                error: (error, _) => Padding(
                  padding: const EdgeInsets.symmetric(vertical: 40),
                  child: Center(
                    child: Text(
                      error is ApiException
                          ? error.message
                          : l.chatsConnectFailed,
                      style: TextStyle(color: AppColors.textSecondary),
                    ),
                  ),
                ),
                data: (items) => items.isEmpty
                    ? Padding(
                        padding: const EdgeInsets.symmetric(vertical: 24),
                        child: Text(
                          l.archivedScreenEmpty,
                          textAlign: TextAlign.center,
                          style: TextStyle(color: AppColors.textSecondary),
                        ),
                      )
                    : Container(
                        clipBehavior: Clip.antiAlias,
                        decoration: BoxDecoration(
                          color: AppColors.surface,
                          borderRadius: AppRadius.card,
                          border: Border.all(color: AppColors.border),
                        ),
                        child: Column(
                          children: [
                            for (final discussion in items)
                              _DiscussionTile(
                                discussion: discussion,
                                myUserId: myUserId,
                                onLongPress: () =>
                                    _openArchivedMenu(context, ref, discussion),
                              ),
                          ],
                        ),
                      ),
              ),
              const SizedBox(height: 14),
              _HelpCard(
                title: l.archivedScreenHelpTitle,
                rows: [
                  (Icons.unarchive_outlined, l.archivedScreenUnarchive),
                  (Icons.star_border, l.archivedScreenAddFavorite),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Les deux gestes que l'encadré annonce, vraiment appliqués à l'appui
  /// long — l'encadré n'est pas qu'un mode d'emploi statique.
  Future<void> _openArchivedMenu(
    BuildContext context,
    WidgetRef ref,
    ConversationSummary discussion,
  ) async {
    final id = discussion.id;
    if (id == null) return;
    final l = L.of(context);
    final action = await showPokouSheet<String>(
      scrollable: true,
      context: context,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(borderRadius: AppRadius.bottomSheet),
      builder: (sheetContext) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.unarchive_outlined),
              title: Text(l.archivedScreenUnarchive),
              onTap: () => Navigator.pop(sheetContext, 'unarchive'),
            ),
            ListTile(
              leading: Icon(
                discussion.isFavorite ? Icons.star : Icons.star_border,
              ),
              title: Text(
                discussion.isFavorite
                    ? l.chatsRemoveFavorite
                    : l.archivedScreenAddFavorite,
              ),
              onTap: () => Navigator.pop(sheetContext, 'favorite'),
            ),
          ],
        ),
      ),
    );
    if (action == null) return;
    final repository = ref.read(conversationsRepositoryProvider);
    try {
      if (action == 'unarchive') {
        await repository.setArchived(
          kind: discussion.kind,
          id: id,
          archived: false,
        );
      } else {
        await repository.setFavorite(
          kind: discussion.kind,
          id: id,
          favorite: !discussion.isFavorite,
        );
      }
      ref.invalidate(archivedDiscussionsProvider);
      ref.invalidate(discussionsProvider);
    } catch (_) {
      if (context.mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(l.chatsActionFailed)));
      }
    }
  }
}

class _InfoCard extends StatelessWidget {
  const _InfoCard({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(12),
    decoration: BoxDecoration(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: AppColors.border),
    ),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(Icons.info_outline, size: 16, color: AppColors.accentPrimaryDark),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            text,
            style: TextStyle(
              fontSize: 12,
              height: 1.4,
              color: AppColors.textSecondary,
            ),
          ),
        ),
      ],
    ),
  );
}

class _HelpCard extends StatelessWidget {
  const _HelpCard({required this.title, required this.rows});

  final String title;
  final List<(IconData, String)> rows;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(14),
    decoration: BoxDecoration(
      color: AppColors.surfaceElevated,
      borderRadius: BorderRadius.circular(12),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
        ),
        const SizedBox(height: 8),
        for (final (icon, label) in rows)
          Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Row(
              children: [
                Icon(icon, size: 16, color: AppColors.accentPrimaryDark),
                const SizedBox(width: 8),
                Text(label, style: const TextStyle(fontSize: 13)),
              ],
            ),
          ),
      ],
    ),
  );
}
