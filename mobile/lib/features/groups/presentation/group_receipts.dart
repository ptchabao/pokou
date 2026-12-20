import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../core/api/api_client.dart';
import '../../../core/providers.dart';
import '../../../core/storage/pokou_message_store.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/time/server_time.dart';
import '../../../core/widgets/pokou_sheet.dart';
import '../../../l10n/app_localizations.dart';

/// Les accusés d'un groupe, du point de vue de l'EXPÉDITEUR.
///
/// Le serveur ne garde pas un accusé par message et par membre mais un
/// « filigrane » par membre (voir api/app/models/group_receipts.py) ; ce que
/// l'application reçoit est donc déjà agrégé :
///
///   `sent`       ✓      envoyé
///   `delivered`  ✓✓     remis à TOUS les membres
///   `read`       ✓✓     lu par TOUS (même bleu que les coches à deux)
///
/// et un événement `group:receipts` ne tombe que lorsque l'agrégat d'un
/// message CHANGE — jamais une rafale par lecture individuelle.
class GroupReceiptsController extends StateNotifier<Map<String, String>> {
  GroupReceiptsController(this._api, this._events, this.groupId)
    : super(const {}) {
    _subscription = _events.listen(_onEvent);
    unawaited(refresh());
  }

  final ApiClient _api;
  final Stream<Map<String, dynamic>> _events;
  final int groupId;
  StreamSubscription<Map<String, dynamic>>? _subscription;

  /// Le message le plus récent déjà déclaré lu : on ne répète pas un appel
  /// que le serveur a déjà pris en compte.
  String? _lastReported;
  Timer? _debounce;
  String? _pending;

  /// Statut agrégé de mes derniers messages, à l'ouverture : les événements
  /// ne disent que ce qui change depuis.
  Future<void> refresh() async {
    try {
      final response = await _api.get('/groups/$groupId/receipts/summary');
      final items = (response['items'] as List? ?? [])
          .whereType<Map<String, dynamic>>();
      if (!mounted) return;
      state = {
        ...state,
        for (final item in items)
          if (item['message_id'] is String && item['status'] is String)
            item['message_id'] as String: item['status'] as String,
      };
    } catch (_) {
      // Hors ligne ou serveur plus ancien : les coches restent à « envoyé ».
    }
  }

  void _onEvent(Map<String, dynamic> event) {
    if (event['type'] != 'group:receipts' || event['group_id'] != groupId) {
      return;
    }
    final updates = (event['updates'] as List? ?? [])
        .whereType<Map<String, dynamic>>();
    final next = {...state};
    for (final update in updates) {
      final id = update['message_id'];
      final status = update['status'];
      if (id is String && status is String) next[id] = status;
    }
    if (mounted) state = next;
  }

  /// Le message le plus récent d'un AUTRE actuellement affiché : lire
  /// jusqu'à lui vaut lire tout ce qui précède, donc un seul appel par lot,
  /// regroupé sur quelques centaines de millisecondes.
  void reportRead(String newestIncomingMessageId) {
    if (PokouMessageStore.isLocalId(newestIncomingMessageId)) return;
    if (newestIncomingMessageId == _lastReported) return;
    _pending = newestIncomingMessageId;
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 500), _flush);
  }

  Future<void> _flush() async {
    final id = _pending;
    if (id == null) return;
    _pending = null;
    try {
      await _api.post(
        '/groups/$groupId/receipts/read',
        body: {'up_to_message_id': id},
      );
      _lastReported = id;
    } catch (_) {
      // Rejoué à la prochaine ouverture : `_lastReported` n'a pas bougé.
    }
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _subscription?.cancel();
    super.dispose();
  }
}

final groupReceiptsProvider = StateNotifierProvider.autoDispose
    .family<GroupReceiptsController, Map<String, String>, int>((ref, groupId) {
      return GroupReceiptsController(
        ref.watch(apiClientProvider),
        ref.watch(wsClientProvider).events,
        groupId,
      );
    });

/// « Reçu sur ce téléphone » : global, monté dans main.dart. Un message de
/// groupe qui arrive par le socket est déclaré remis, un appel par groupe et
/// par rafale (le serveur couvre tout ce qui précède).
///
/// Ce que ça ne couvre pas : un message rattrapé après une coupure ne passe
/// pas par ici (le rattrapage ne donne pas son identifiant) ; il sera
/// déclaré remis, avec le reste, à l'ouverture du groupe.
final groupDeliveryReporterProvider = Provider<void>((ref) {
  final api = ref.watch(apiClientProvider);
  final timers = <int, Timer>{};
  final newest = <int, String>{};
  final sub = ref.watch(wsClientProvider).events.listen((event) {
    if (event['type'] != 'group:message:new') return;
    final raw = event['message'];
    if (raw is! Map<String, dynamic>) return;
    final id = raw['id'];
    final groupId = raw['group_id'];
    if (id is! String || groupId is! int) return;
    newest[groupId] = id;
    timers[groupId]?.cancel();
    timers[groupId] = Timer(const Duration(seconds: 1), () async {
      final upTo = newest.remove(groupId);
      if (upTo == null) return;
      try {
        await api.post(
          '/groups/$groupId/receipts/delivered',
          body: {'up_to_message_id': upTo},
        );
      } catch (_) {
        // Sans conséquence : l'ouverture du groupe le déclarera lu.
      }
    });
  });
  ref.onDispose(() {
    sub.cancel();
    for (final timer in timers.values) {
      timer.cancel();
    }
  });
});

/// Les coches d'un de MES messages de groupe : mêmes icônes et mêmes
/// couleurs qu'à deux (voir `_Bubble._statusIcon`).
class GroupTicks extends StatelessWidget {
  const GroupTicks({super.key, required this.status});

  /// `sent`, `delivered` ou `read` ; tout le reste vaut « envoyé ».
  final String? status;

  @override
  Widget build(BuildContext context) {
    final read = status == 'read';
    final delivered = read || status == 'delivered';
    return Icon(
      delivered ? Icons.done_all : Icons.done,
      size: 14,
      color: read ? AppColors.readReceiptBlue : AppColors.deliveredGray,
    );
  }
}

/// « Infos du message » en groupe : qui l'a reçu, qui l'a lu, quand.
/// Réservé à l'expéditeur — le serveur refuse tout autre.
Future<void> showGroupMessageInfo(
  BuildContext context, {
  required ApiClient api,
  required int groupId,
  required String messageId,
}) {
  return showPokouSheet<void>(
    context: context,
    backgroundColor: AppColors.surface,
    scrollable: true,
    builder: (sheetContext) => SafeArea(
      child: _GroupMessageInfoBody(
        load: () async {
          final response = await api.get(
            '/groups/$groupId/messages/$messageId/info',
          );
          return (response['members'] as List? ?? [])
              .whereType<Map<String, dynamic>>()
              .map(GroupReceiptMember.fromJson)
              .toList();
        },
      ),
    ),
  );
}

class GroupReceiptMember {
  const GroupReceiptMember({
    required this.userId,
    required this.name,
    this.deliveredAt,
    this.readAt,
  });

  final int userId;
  final String name;
  final DateTime? deliveredAt;
  final DateTime? readAt;

  factory GroupReceiptMember.fromJson(Map<String, dynamic> json) =>
      GroupReceiptMember(
        userId: json['user_id'] as int,
        name: (json['name'] as String?) ?? '',
        deliveredAt: tryParseServerTime(json['delivered_at']),
        readAt: tryParseServerTime(json['read_at']),
      );
}

class _GroupMessageInfoBody extends StatefulWidget {
  const _GroupMessageInfoBody({required this.load});

  final Future<List<GroupReceiptMember>> Function() load;

  @override
  State<_GroupMessageInfoBody> createState() => _GroupMessageInfoBodyState();
}

class _GroupMessageInfoBodyState extends State<_GroupMessageInfoBody> {
  late final Future<List<GroupReceiptMember>> _future = widget.load();

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    return Padding(
      padding: const EdgeInsets.all(20),
      child: FutureBuilder<List<GroupReceiptMember>>(
        future: _future,
        builder: (context, snapshot) {
          final children = <Widget>[
            Text(
              l.messageInfoTitle,
              style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 16),
            ),
            const SizedBox(height: 12),
          ];
          if (snapshot.hasError) {
            children.add(Text(l.groupReceiptsLoadFailed));
          } else if (!snapshot.hasData) {
            children.add(
              const Center(
                child: Padding(
                  padding: EdgeInsets.all(16),
                  child: CircularProgressIndicator(),
                ),
              ),
            );
          } else {
            final members = snapshot.data!;
            final read = members.where((m) => m.readAt != null).toList();
            final delivered = members
                .where((m) => m.readAt == null && m.deliveredAt != null)
                .toList();
            final remaining = members
                .where((m) => m.readAt == null && m.deliveredAt == null)
                .toList();
            children
              ..addAll(
                _section(
                  l.groupReceiptsReadBy,
                  read,
                  (m) => m.readAt,
                  AppColors.readReceiptBlue,
                  Icons.done_all,
                ),
              )
              ..addAll(
                _section(
                  l.groupReceiptsDeliveredTo,
                  delivered,
                  (m) => m.deliveredAt,
                  AppColors.deliveredGray,
                  Icons.done_all,
                ),
              )
              ..addAll(
                _section(
                  l.groupReceiptsRemaining,
                  remaining,
                  (_) => null,
                  AppColors.deliveredGray,
                  Icons.done,
                ),
              );
          }
          return Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: children,
          );
        },
      ),
    );
  }

  List<Widget> _section(
    String title,
    List<GroupReceiptMember> members,
    DateTime? Function(GroupReceiptMember) at,
    Color color,
    IconData icon,
  ) {
    if (members.isEmpty) return const [];
    final hm = DateFormat.Hm();
    return [
      Padding(
        padding: const EdgeInsets.only(top: 8, bottom: 4),
        child: Row(
          children: [
            Icon(icon, size: 16, color: color),
            const SizedBox(width: 6),
            Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
          ],
        ),
      ),
      for (final member in members)
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 4),
          child: Row(
            children: [
              Expanded(
                child: Text(member.name, overflow: TextOverflow.ellipsis),
              ),
              if (at(member) != null)
                Text(
                  hm.format(at(member)!.toLocal()),
                  style: TextStyle(
                    fontSize: 12,
                    color: AppColors.textSecondary,
                  ),
                ),
            ],
          ),
        ),
    ];
  }
}
