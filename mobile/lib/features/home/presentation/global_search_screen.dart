import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../core/country/country_config.dart';
import '../../../core/providers.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/identity_avatar.dart';
import '../../../l10n/app_localizations.dart';
import '../../auth/presentation/auth_controller.dart';
import '../../channels/data/channel_model.dart';
import '../../channels/presentation/channel_screen.dart';
import '../../contacts/data/contact_model.dart';
import '../../contacts/data/conversation_summary.dart';
import '../../contacts/presentation/contacts_controller.dart'
    show contactsProvider;
import '../../contacts/presentation/discussions_controller.dart';
import '../../contacts/presentation/open_discussion.dart';
import '../../groups/data/group_model.dart';
import '../../groups/presentation/group_conversation_screen.dart';
import '../../honam/data/honam_models.dart';
import '../../honam/presentation/honam_controller.dart'
    show honamRepositoryProvider;
import '../../honam/presentation/honam_send_screen.dart';
import '../../kory/data/kory_model.dart';
import '../../kory/presentation/kory_controller.dart' show koryPotsProvider;
import '../../kory/presentation/kory_pot_screen.dart';
import '../../marketplace/data/product_model.dart';
import '../../marketplace/presentation/product_detail_screen.dart';
import '../../messaging/presentation/contact_card_bubble.dart'
    show extractFirstUrl;
import '../../messaging/presentation/conversation_screen.dart';
import '../../../core/widgets/pokou_icon.dart';
import '../../../core/widgets/pokou_context_menu.dart';

/// Les puces de la recherche (Discussions · 22), puis celles des services :
/// leurs résultats n'apparaissaient que sous « Tout », mêlés aux messages.
enum SearchScope {
  all,
  chats,
  messages,
  photos,
  links,
  ads,
  pots,
  pharmacies,
  channels,
}

/// Un message trouvé — à deux ou en groupe, ramené à ce qu'une ligne montre.
class _Hit {
  const _Hit({
    required this.conversation,
    required this.text,
    required this.at,
    required this.messageType,
    this.contactUserId,
    this.groupId,
  });

  final String conversation;
  final String text;
  final DateTime at;
  final String messageType;
  final int? contactUserId;
  final int? groupId;
}

/// Discussions · 22 — Rechercher : discussions, messages, photos et liens.
///
/// Les MESSAGES se cherchent sur l'appareil (voir
/// PokouMessageStore.searchLocal) : chiffrés de bout en bout, ils ne sont
/// lisibles qu'ici. Les chaînes et le marché, publics, se cherchent sur le
/// serveur — et seulement là où ces modules sont ouverts.
class GlobalSearchScreen extends ConsumerStatefulWidget {
  const GlobalSearchScreen({super.key, this.initialQuery = ''});

  final String initialQuery;

  @override
  ConsumerState<GlobalSearchScreen> createState() => _GlobalSearchScreenState();
}

class _GlobalSearchScreenState extends ConsumerState<GlobalSearchScreen> {
  /// Recherches récentes de la session : un écran de recherche ne doit
  /// jamais s'ouvrir vide.
  static final List<String> _recent = [];

  late final TextEditingController _controller;
  Timer? _debounce;
  SearchScope _scope = SearchScope.all;
  String _query = '';
  List<_Hit> _hits = const [];
  List<Map<String, dynamic>> _channels = const [];
  List<Map<String, dynamic>> _products = const [];
  List<KoryPot> _pots = const [];
  List<Pharmacy> _pharmacies = const [];
  bool _searching = false;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialQuery);
    if (widget.initialQuery.trim().isNotEmpty) {
      WidgetsBinding.instance.addPostFrameCallback(
        (_) => _search(widget.initialQuery.trim()),
      );
    }
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _controller.dispose();
    super.dispose();
  }

  void _onChanged(String value) {
    _debounce?.cancel();
    _debounce = Timer(
      const Duration(milliseconds: 300),
      () => _search(value.trim()),
    );
  }

  Future<void> _search(String query) async {
    if (query.isEmpty) {
      setState(() {
        _query = '';
        _hits = const [];
        _channels = const [];
        _products = const [];
        _pots = const [];
        _pharmacies = const [];
      });
      return;
    }
    _recent
      ..remove(query)
      ..insert(0, query);
    if (_recent.length > 8) _recent.removeLast();
    setState(() {
      _query = query;
      _searching = true;
    });

    final names = _conversationNames();
    final found = await ref.read(pokouMessageStoreProvider).searchLocal(query);
    final myId = ref.read(authControllerProvider).user?.id;
    final hits = <_Hit>[
      for (final m in found.direct)
        _Hit(
          conversation:
              names['c${m.senderId == myId ? m.recipientId : m.senderId}'] ??
              '',
          text: m.content ?? '',
          at: m.createdAt,
          messageType: m.messageType,
          contactUserId: m.senderId == myId ? m.recipientId : m.senderId,
        ),
      for (final GroupMessage m in found.group)
        _Hit(
          conversation: names['g${m.groupId}'] ?? '',
          text: m.content ?? '',
          at: m.createdAt,
          messageType: m.messageType,
          groupId: m.groupId,
        ),
    ]..sort((a, b) => b.at.compareTo(a.at));

    // Le reste, PARTOUT où le module est ouvert : chaînes et annonces
    // (serveur), cagnottes Kory et pharmacies Honam. Chaque source est
    // indépendante : avant, un seul échec (une chaîne indisponible)
    // emportait aussi les annonces, et la loupe ne trouvait plus que les
    // contacts.
    final config = ref.read(currentCountryConfigProvider);
    final api = ref.read(apiClientProvider);
    final encoded = Uri.encodeQueryComponent(query);
    final needle = query.toLowerCase();
    bool matches(String? value) =>
        value != null && value.toLowerCase().contains(needle);
    Future<T> safe<T>(Future<T> Function() load, T fallback) async {
      try {
        return await load();
      } catch (_) {
        return fallback;
      }
    }

    final results = await Future.wait<Object>([
      safe(
        () async => _items(await api.get('/channels/search?q=$encoded')),
        const <Map<String, dynamic>>[],
      ),
      config.has('assime')
          ? safe(
              () async => _items(await api.get('/marketplace?q=$encoded')),
              const <Map<String, dynamic>>[],
            )
          : Future.value(const <Map<String, dynamic>>[]),
      config.has('kory')
          ? safe(
              () async => [
                for (final pot in await ref.read(koryPotsProvider.future))
                  if (matches(pot.title) || matches(pot.groupName)) pot,
              ],
              const <KoryPot>[],
            )
          : Future.value(const <KoryPot>[]),
      config.has('honam')
          ? safe(
              () async => [
                for (final pharmacy
                    in await ref.read(honamRepositoryProvider).pharmacies())
                  if (matches(pharmacy.name) || matches(pharmacy.address))
                    pharmacy,
              ],
              const <Pharmacy>[],
            )
          : Future.value(const <Pharmacy>[]),
    ]);
    if (!mounted || _controller.text.trim() != query) return;
    setState(() {
      _hits = hits;
      _channels = results[0] as List<Map<String, dynamic>>;
      _products = results[1] as List<Map<String, dynamic>>;
      _pots = results[2] as List<KoryPot>;
      _pharmacies = results[3] as List<Pharmacy>;
      _searching = false;
    });
  }

  /// `c<id de l'autre>` / `g<id du groupe>` → nom affiché dans la liste.
  Map<String, String> _conversationNames() {
    final discussions =
        ref.read(discussionsProvider).valueOrNull ??
        const <ConversationSummary>[];
    return {
      for (final d in discussions)
        if (d.kind == 'contact' && d.contactUserId != null)
          'c${d.contactUserId}': d.name
        else if (d.kind == 'group' && d.id != null)
          'g${d.id}': d.name,
    };
  }

  List<Map<String, dynamic>> _items(dynamic response) {
    final map = response as Map<String, dynamic>;
    return (map['items'] as List? ?? const []).cast<Map<String, dynamic>>();
  }

  Future<void> _openContact(PokouContact contact) async {
    final myId = ref.read(authControllerProvider).user?.id;
    if (myId == null || contact.contactUserId == null) return;
    await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => ConversationScreen(
          myUserId: myId,
          contactUserId: contact.contactUserId!,
          contactName: contact.displayName,
        ),
      ),
    );
  }

  Future<void> _openHit(_Hit hit) async {
    final myId = ref.read(authControllerProvider).user?.id;
    if (myId == null) return;
    await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => hit.groupId != null
            ? GroupConversationScreen(
                myUserId: myId,
                groupId: hit.groupId!,
                groupName: hit.conversation,
              )
            : ConversationScreen(
                myUserId: myId,
                contactUserId: hit.contactUserId!,
                contactName: hit.conversation,
              ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final needle = _query.toLowerCase();
    final matching = needle.isEmpty
        ? const <ConversationSummary>[]
        : (ref.watch(discussionsProvider).valueOrNull ?? const [])
              .where((d) => d.name.toLowerCase().contains(needle))
              .toList();
    // Discussions à deux, puis groupes et communautés, chacun sa section.
    final chats = matching.where((d) => d.kind == 'contact').toList();
    final groups = matching.where((d) => d.kind != 'contact').toList();
    // Le carnet : les personnes sur Pokou sans discussion encore ouverte.
    final withChat = {for (final d in chats) d.contactUserId};
    final contacts = needle.isEmpty
        ? const <PokouContact>[]
        : (ref.watch(contactsProvider).valueOrNull ?? const <PokouContact>[])
              .where(
                (c) =>
                    c.isRegistered &&
                    c.contactUserId != null &&
                    !withChat.contains(c.contactUserId) &&
                    (c.displayName.toLowerCase().contains(needle) ||
                        c.phone.contains(needle)),
              )
              .take(20)
              .toList();
    final textHits = _hits.where((h) => h.messageType == 'TEXT').toList();
    final photoHits = _hits.where((h) => h.messageType == 'IMAGE').toList();
    final linkHits = _hits
        .where((h) => extractFirstUrl(h.text) != null)
        .toList();
    bool show(SearchScope scope) =>
        _scope == SearchScope.all || _scope == scope;

    Widget discussionTile(ConversationSummary d) => ListTile(
      leading: IdentityAvatar(
        userId: d.kind == 'contact' ? d.contactUserId : null,
        avatar: d.avatar,
        displayName: d.name,
        size: 40,
        showPresence: false,
        showStatusRing: false,
      ),
      title: Text(d.name, style: const TextStyle(fontWeight: FontWeight.w600)),
      subtitle: d.lastMessage == null
          ? null
          : Text(
              l.searchLastMessage(d.lastMessage!.displayTextOf(l)),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
      onTap: () => openDiscussion(context, ref, d),
    );

    // Une puce de service n'apparaît que là où le service est ouvert (et
    // pas masqué sur iPhone : HONAM, voir StorePolicy via `modules`).
    final config = ref.watch(currentCountryConfigProvider);
    final scopes = [
      (SearchScope.all, l.searchScopeAll),
      (SearchScope.chats, l.searchScopeChats),
      (SearchScope.messages, l.searchScopeMessages),
      (SearchScope.photos, l.searchScopePhotos),
      (SearchScope.links, l.searchScopeLinks),
      if (config.has('assime')) (SearchScope.ads, l.searchScopeAds),
      if (config.has('kory')) (SearchScope.pots, l.searchScopePots),
      if (config.has('honam'))
        (SearchScope.pharmacies, l.searchScopePharmacies),
      (SearchScope.channels, l.searchScopeChannels),
    ];

    final sections = <Widget>[
      if (show(SearchScope.chats) && contacts.isNotEmpty) ...[
        _section(l.homeXSearchContacts),
        for (final c in contacts)
          ListTile(
            leading: IdentityAvatar(
              userId: c.contactUserId,
              avatar: c.avatar,
              displayName: c.displayName,
              size: 40,
              showPresence: false,
              showStatusRing: false,
            ),
            title: Text(
              c.displayName,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
            subtitle: Text(c.phone),
            onTap: () => _openContact(c),
          ),
      ],
      if (show(SearchScope.chats) && groups.isNotEmpty) ...[
        _section(l.homeXSearchGroups),
        for (final d in groups) discussionTile(d),
      ],
      if (show(SearchScope.chats) && chats.isNotEmpty) ...[
        _section(l.searchChatsSection),
        for (final d in chats)
          ListTile(
            leading: IdentityAvatar(
              userId: d.kind == 'contact' ? d.contactUserId : null,
              avatar: d.avatar,
              displayName: d.name,
              size: 40,
              showPresence: false,
              showStatusRing: false,
            ),
            title: Text(
              d.name,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
            subtitle: d.lastMessage == null
                ? null
                : Text(
                    l.searchLastMessage(d.lastMessage!.displayTextOf(l)),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
            trailing: d.lastMessage == null
                ? null
                : Text(
                    _date(d.lastMessage!.createdAt),
                    style: TextStyle(fontSize: 11, color: AppColors.textMuted),
                  ),
            onTap: () => openDiscussion(context, ref, d),
          ),
      ],
      for (final (scope, title, hits) in [
        (
          SearchScope.messages,
          l.searchMessagesSection(textHits.length),
          textHits,
        ),
        (
          SearchScope.photos,
          l.searchPhotosSection(photoHits.length),
          photoHits,
        ),
        (SearchScope.links, l.searchLinksSection(linkHits.length), linkHits),
      ])
        if (show(scope) &&
            hits.isNotEmpty &&
            // « Tout » ne répète pas sous Liens ce que Messages montre déjà.
            !(_scope == SearchScope.all && scope == SearchScope.links)) ...[
          _section(title),
          for (final hit in hits)
            ListTile(
              leading: IdentityAvatar(
                userId: hit.contactUserId,
                avatar: null,
                displayName: hit.conversation,
                size: 40,
                showPresence: false,
                showStatusRing: false,
              ),
              title: Text(
                hit.conversation,
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
              subtitle: Text(
                hit.text,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              trailing: Text(
                _date(hit.at),
                style: TextStyle(fontSize: 11, color: AppColors.textMuted),
              ),
              onTap: () => _openHit(hit),
            ),
        ],
      if (show(SearchScope.channels) && _channels.isNotEmpty) ...[
        _section(l.navBroadcasts),
        for (final item in _channels)
          Builder(
            builder: (context) {
              final channel = PokouChannel.fromJson(item);
              return ListTile(
                leading: const Icon(Icons.campaign_outlined),
                title: Text(channel.name),
                subtitle: Text(channel.description ?? ''),
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => ChannelScreen(channel: channel),
                  ),
                ),
              );
            },
          ),
      ],
      if (show(SearchScope.pots) && _pots.isNotEmpty) ...[
        _section(l.homeXSearchKory),
        for (final pot in _pots)
          ListTile(
            leading: const PokouIcon(PokouModuleIcon.kory),
            title: Text(pot.title),
            subtitle: pot.groupName == null ? null : Text(pot.groupName!),
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => KoryPotScreen(potId: pot.id)),
            ),
          ),
      ],
      if (show(SearchScope.pharmacies) && _pharmacies.isNotEmpty) ...[
        _section(l.homeXSearchPharmacies),
        for (final pharmacy in _pharmacies)
          ListTile(
            leading: const Icon(Icons.local_pharmacy_outlined),
            title: Text(pharmacy.name),
            subtitle: Text(
              [
                if (pharmacy.isOnDuty) l.homeXOnDuty,
                pharmacy.address,
              ].join(' · '),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            onTap: () => Navigator.of(
              context,
            ).push(MaterialPageRoute(builder: (_) => const HonamSendScreen())),
          ),
      ],
      if (show(SearchScope.ads) && _products.isNotEmpty) ...[
        _section(l.homeXSearchAds),
        for (final item in _products)
          Builder(
            builder: (context) {
              final product = MarketplaceProduct.fromJson(item);
              return ListTile(
                leading: const PokouIcon(PokouModuleIcon.assime),
                title: Text(product.name),
                subtitle: Text('${product.price} ${product.currency}'),
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => ProductDetailScreen(product: product),
                  ),
                ),
              );
            },
          ),
      ],
    ];

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.surface,
        surfaceTintColor: Colors.transparent,
        titleSpacing: 0,
        title: TextField(
          contextMenuBuilder: pokouContextMenuBuilder,
          controller: _controller,
          autofocus: true,
          textInputAction: TextInputAction.search,
          onChanged: _onChanged,
          onSubmitted: (value) => _search(value.trim()),
          decoration: InputDecoration(
            hintText: l.homeSearchHint,
            prefixIcon: const Icon(Icons.search, size: 20),
            isDense: true,
            suffixIcon: _searching
                ? const Padding(
                    padding: EdgeInsets.all(12),
                    child: SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    ),
                  )
                : null,
          ),
        ),
      ),
      body: Column(
        children: [
          // Une seule ligne qui défile : avec les services, neuf puces en
          // Wrap mangeaient trois lignes au-dessus des résultats.
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.fromLTRB(12, 8, 12, 4),
            child: Row(
              children: [
                for (final (i, (scope, label)) in scopes.indexed)
                  Padding(
                    padding: EdgeInsetsDirectional.only(start: i == 0 ? 0 : 8),
                    child: ChoiceChip(
                      label: Text(label),
                      selected: _scope == scope,
                      onSelected: (_) => setState(() => _scope = scope),
                    ),
                  ),
              ],
            ),
          ),
          Expanded(
            child: ListView(
              children: [
                ...sections,
                // Avant toute recherche : quoi chercher, et les récentes.
                if (_query.isEmpty)
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l.searchIntro,
                          style: TextStyle(color: AppColors.textSecondary),
                        ),
                        if (_recent.isNotEmpty) ...[
                          const SizedBox(height: 16),
                          Text(
                            l.searchRecent,
                            style: const TextStyle(fontWeight: FontWeight.w600),
                          ),
                          const SizedBox(height: 8),
                          Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: [
                              for (final q in _recent)
                                ActionChip(
                                  avatar: const Icon(Icons.history, size: 16),
                                  label: Text(q),
                                  onPressed: () {
                                    _controller.text = q;
                                    _search(q);
                                  },
                                ),
                            ],
                          ),
                        ],
                      ],
                    ),
                  ),
                if (_query.isNotEmpty && !_searching && sections.isEmpty)
                  Padding(
                    padding: const EdgeInsets.all(24),
                    child: Center(child: Text(l.marketNoMatch)),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// « 16:05 » aujourd'hui, « Hier », sinon « 28/10 ».
  String _date(DateTime at) {
    final local = at.toLocal();
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final day = DateTime(local.year, local.month, local.day);
    final diff = today.difference(day).inDays;
    if (diff == 0) return DateFormat.Hm().format(local);
    if (diff == 1) return L.of(context).dayYesterday;
    return DateFormat('dd/MM').format(local);
  }

  Widget _section(String title) => Padding(
    padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
    child: Text(
      title.toUpperCase(),
      style: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w700,
        letterSpacing: 0.5,
        color: AppColors.textMuted,
      ),
    ),
  );
}
