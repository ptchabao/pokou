import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/devices/linking/desktop_linking_service.dart';
import '../../core/devices/linking/linking_providers.dart';
import '../../core/platform/desktop_platform.dart';
import '../../core/sync/live_refresh.dart';
import '../../core/sync/outbox_service.dart';
import '../../core/sync/pokou_sync_engine.dart';
import '../../core/theme/app_colors.dart';
import '../../features/contacts/data/conversation_summary.dart';
import '../../features/contacts/presentation/discussions_controller.dart';
import '../../l10n/app_localizations.dart';
import '../data/desktop_sources.dart';
import '../demo/desktop_demo_store.dart';
import '../desktop_session.dart';
import 'desktop_chat_list.dart';
import 'desktop_conversation_pane.dart';
import 'desktop_new_chat_dialog.dart';
import 'desktop_shell_state.dart';
import 'desktop_sidebar.dart';

class DesktopSearchIntent extends Intent {
  const DesktopSearchIntent();
}

class DesktopNewChatIntent extends Intent {
  const DesktopNewChatIntent();
}

class DesktopEscapeIntent extends Intent {
  const DesktopEscapeIntent();
}

/// La coquille ordinateur, en trois colonnes : barre latérale, liste,
/// discussion.
///
/// Les deux premières colonnes se redimensionnent à la souris (poignées
/// entre les colonnes), dans des bornes qui laissent toujours à la
/// discussion au moins [DesktopLayout.conversationMin]. Sous
/// [DesktopLayout.sidebarAutoCompactBelow], la barre latérale se réduit
/// d'elle-même aux icônes.
///
/// Raccourcis : ⌘/Ctrl+F (recherche), ⌘/Ctrl+N (nouvelle discussion),
/// Échap (ferme ce qui est ouvert, du plus proche au plus lointain) ;
/// Entrée / Maj+Entrée dans la barre de saisie (voir `EnterToSend`).
class DesktopShell extends ConsumerStatefulWidget {
  const DesktopShell({super.key});

  @override
  ConsumerState<DesktopShell> createState() => _DesktopShellState();
}

class _DesktopShellState extends ConsumerState<DesktopShell> {
  final _search = TextEditingController();
  final _searchFocus = FocusNode(debugLabel: 'desktop-search');
  final _shellFocus = FocusNode(debugLabel: 'desktop-shell');

  double _sidebarWidth = DesktopLayout.sidebarDefault;
  double _listWidth = DesktopLayout.listDefault;

  /// La discussion ouverte, gardée telle qu'on l'a choisie : une nouvelle
  /// discussion n'est pas encore dans la liste du serveur.
  ConversationSummary? _openedChat;

  @override
  void dispose() {
    _search.dispose();
    _searchFocus.dispose();
    _shellFocus.dispose();
    super.dispose();
  }

  // ── Navigation ────────────────────────────────────────────────────────

  void _selectSection(DesktopSection section) {
    ref.read(desktopSectionProvider.notifier).state = section;
    ref.read(desktopDetailProvider.notifier).state = null;
    if (section != DesktopSection.chats) {
      ref.read(desktopSelectedChatProvider.notifier).state = null;
    }
  }

  void _openChat(ConversationSummary chat) {
    final key = desktopChatKey(chat);
    _openedChat = chat;
    ref.read(desktopSectionProvider.notifier).state = DesktopSection.chats;
    ref.read(desktopDetailProvider.notifier).state = null;
    ref.read(desktopSelectedChatProvider.notifier).state = key;
    if (ref.read(desktopDemoModeProvider)) {
      ref.read(desktopDemoStoreProvider.notifier).markOpened(key);
    }
  }

  void _askBaba(String question) {
    ref.read(desktopBabaQuestionProvider.notifier).state = question;
    _search.clear();
    _selectSection(DesktopSection.baba);
  }

  void _openCommunity(DesktopCommunityEntry community) {
    final panes = ref.read(desktopPanesProvider);
    ref.read(desktopSectionProvider.notifier).state =
        DesktopSection.communities;
    ref.read(desktopSelectedChatProvider.notifier).state = null;
    ref.read(desktopDetailProvider.notifier).state = DesktopDetail(
      id: 'community-${community.id}',
      builder: (context) => panes.community(context, community),
    );
  }

  // ── Raccourcis ────────────────────────────────────────────────────────

  void _focusSearch() {
    void focus() {
      _searchFocus.requestFocus();
      _search.selection = TextSelection(
        baseOffset: 0,
        extentOffset: _search.text.length,
      );
    }

    if (ref.read(desktopSectionProvider) == DesktopSection.chats) {
      focus();
      return;
    }
    // La liste n'est pas affichée : on y revient, et le champ n'existe
    // qu'à l'image suivante.
    _selectSection(DesktopSection.chats);
    WidgetsBinding.instance.addPostFrameCallback((_) => focus());
  }

  Future<void> _newChat() async {
    final contact = await showDesktopNewChatDialog(context);
    if (contact == null || !mounted) return;
    _openChat(ref.read(desktopChatActionsProvider).openWith(contact));
  }

  void _escape() {
    if (_searchFocus.hasFocus || _search.text.isNotEmpty) {
      _search.clear();
      _searchFocus.unfocus();
      _shellFocus.requestFocus();
      return;
    }
    if (ref.read(desktopEscapeStackProvider).handle()) return;
    if (ref.read(desktopSelectedChatProvider) != null) {
      ref.read(desktopSelectedChatProvider.notifier).state = null;
      _openedChat = null;
      _shellFocus.requestFocus();
      return;
    }
    if (ref.read(desktopDetailProvider) != null) {
      ref.read(desktopDetailProvider.notifier).state = null;
    }
  }

  Map<ShortcutActivator, Intent> get _shortcuts {
    final meta = usesMetaForShortcuts;
    return {
      SingleActivator(LogicalKeyboardKey.keyF, meta: meta, control: !meta):
          const DesktopSearchIntent(),
      SingleActivator(LogicalKeyboardKey.keyN, meta: meta, control: !meta):
          const DesktopNewChatIntent(),
      const SingleActivator(LogicalKeyboardKey.escape):
          const DesktopEscapeIntent(),
    };
  }

  // ── Construction ──────────────────────────────────────────────────────

  Widget _resizeHandle(ValueChanged<double> onDrag) {
    return MouseRegion(
      cursor: SystemMouseCursors.resizeColumn,
      child: GestureDetector(
        behavior: HitTestBehavior.translucent,
        onHorizontalDragUpdate: (details) => onDrag(details.delta.dx),
        child: SizedBox(
          width: 6,
          child: Center(child: Container(width: 1, color: AppColors.border)),
        ),
      ),
    );
  }

  Widget _column2(DesktopSection section, String? selectedKey) {
    if (section == DesktopSection.chats) {
      return DesktopChatList(
        searchController: _search,
        searchFocusNode: _searchFocus,
        selectedKey: selectedKey,
        onOpen: _openChat,
        onAskBaba: _askBaba,
        onNewChat: _newChat,
        onOpenStarred: () => _selectSection(DesktopSection.starred),
      );
    }
    return KeyedSubtree(
      key: ValueKey('desktop-section-${section.name}'),
      child: ref.watch(desktopPanesProvider).section(context, section),
    );
  }

  Widget _column3(DesktopSection section, String? selectedKey) {
    final panes = ref.watch(desktopPanesProvider);
    if (section == DesktopSection.baba) {
      return panes.baba(context, ref.watch(desktopBabaQuestionProvider));
    }
    if (section == DesktopSection.chats && selectedKey != null) {
      final chats =
          ref.watch(desktopDiscussionsProvider).valueOrNull ?? const [];
      final chat =
          chats.where((c) => desktopChatKey(c) == selectedKey).firstOrNull ??
          _openedChat;
      if (chat != null) {
        return KeyedSubtree(
          key: ValueKey('desktop-conversation-$selectedKey'),
          child: panes.conversation(context, chat),
        );
      }
    }
    final detail = ref.watch(desktopDetailProvider);
    if (detail != null) {
      return KeyedSubtree(
        key: ValueKey('desktop-detail-${detail.id}'),
        child: Builder(builder: detail.builder),
      );
    }
    return DesktopEmptyPane(
      message: section == DesktopSection.chats
          ? null
          : L.of(context).deskSelectItem,
    );
  }

  @override
  Widget build(BuildContext context) {
    final demo = ref.watch(desktopDemoModeProvider);
    // Déconnecté depuis le téléphone, par inactivité, session révoquée :
    // retour à l'écran du QR, qui dit pourquoi (contrat §13).
    ref.listen(desktopLinkStateProvider, (previous, next) {
      if (next.valueOrNull is LinkUnlinked) {
        ref.read(desktopSessionProvider.notifier).onUnlinked();
      }
    });
    // « Associé », et non « pas en démo » : pendant le fondu de sortie vers
    // l'écran du QR, la coquille se reconstruit une dernière fois hors démo,
    // et aurait démarré les services du compte sans compte.
    final linked =
        ref.watch(desktopSessionProvider) == DesktopSessionMode.linked;
    if (linked) {
      // Associé : la liste et le journal se tiennent à jour en direct,
      // comme sur le téléphone (voir main.dart). Rien de tout cela en démo.
      ref.watch(discussionsRealtimeProvider);
      ref.watch(liveRefreshProvider);
      ref.watch(outboxServiceProvider);
      ref.watch(pokouSyncEngineProvider);
    }
    final section = ref.watch(desktopSectionProvider);
    final selectedKey = ref.watch(desktopSelectedChatProvider);
    final userCollapsed = ref.watch(desktopSidebarCollapsedProvider);

    return Shortcuts(
      shortcuts: _shortcuts,
      child: Actions(
        actions: {
          DesktopSearchIntent: CallbackAction<DesktopSearchIntent>(
            onInvoke: (_) {
              _focusSearch();
              return null;
            },
          ),
          DesktopNewChatIntent: CallbackAction<DesktopNewChatIntent>(
            onInvoke: (_) {
              _newChat();
              return null;
            },
          ),
          DesktopEscapeIntent: CallbackAction<DesktopEscapeIntent>(
            onInvoke: (_) {
              _escape();
              return null;
            },
          ),
        },
        child: Focus(
          focusNode: _shellFocus,
          autofocus: true,
          child: Scaffold(
            backgroundColor: AppColors.background,
            body: Column(
              children: [
                if (demo) const _DemoBanner(),
                Expanded(
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      final total = constraints.maxWidth;
                      final compact =
                          userCollapsed ||
                          total < DesktopLayout.sidebarAutoCompactBelow;
                      final sidebar = compact
                          ? DesktopLayout.sidebarCompact
                          : _sidebarWidth;
                      // La liste cède avant la discussion.
                      final listMax =
                          (total - sidebar - DesktopLayout.conversationMin - 12)
                              .clamp(
                                DesktopLayout.listMin,
                                DesktopLayout.listMax,
                              );
                      final list = _listWidth.clamp(
                        DesktopLayout.listMin,
                        listMax,
                      );
                      return Row(
                        children: [
                          SizedBox(
                            key: const Key('desktop-column-sidebar'),
                            width: sidebar,
                            child: DesktopSidebar(
                              compact: compact,
                              onSelect: _selectSection,
                              onOpenCommunity: _openCommunity,
                              onToggleCompact: () =>
                                  ref
                                          .read(
                                            desktopSidebarCollapsedProvider
                                                .notifier,
                                          )
                                          .state =
                                      !userCollapsed,
                            ),
                          ),
                          if (compact)
                            Container(width: 1, color: AppColors.border)
                          else
                            _resizeHandle(
                              (dx) => setState(
                                () =>
                                    _sidebarWidth = (_sidebarWidth + dx).clamp(
                                      DesktopLayout.sidebarMin,
                                      DesktopLayout.sidebarMax,
                                    ),
                              ),
                            ),
                          SizedBox(
                            key: const Key('desktop-column-list'),
                            width: list,
                            child: _column2(section, selectedKey),
                          ),
                          _resizeHandle(
                            (dx) => setState(
                              () => _listWidth = (list + dx).clamp(
                                DesktopLayout.listMin,
                                listMax,
                              ),
                            ),
                          ),
                          Expanded(
                            key: const Key('desktop-column-conversation'),
                            child: _column3(section, selectedKey),
                          ),
                        ],
                      );
                    },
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

/// Le bandeau du mode démo — en haut, sur toute la largeur, impossible à
/// confondre avec un vrai compte.
class _DemoBanner extends StatelessWidget {
  const _DemoBanner();

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    return Container(
      key: const Key('desktop-demo-banner'),
      height: 28,
      color: AppColors.brandOr,
      alignment: Alignment.center,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
            decoration: BoxDecoration(
              color: AppColors.brandEbene,
              borderRadius: BorderRadius.circular(4),
            ),
            child: Text(
              l.deskDemoBadge,
              style: const TextStyle(
                color: AppColors.brandOr,
                fontSize: 10.5,
                fontWeight: FontWeight.w800,
                letterSpacing: 0.6,
              ),
            ),
          ),
          const SizedBox(width: 10),
          Text(
            l.deskDemoBanner,
            style: const TextStyle(
              color: AppColors.brandEbene,
              fontSize: 12.5,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
