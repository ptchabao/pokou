import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../../../core/providers.dart';
import '../../../core/theme/app_colors.dart';
import '../../../l10n/app_localizations.dart';
import '../../auth/presentation/auth_controller.dart';
import '../data/event_content.dart';
import '../data/event_rsvp_repository.dart';
import 'event_reminder.dart';

final eventRsvpRepositoryProvider = Provider<EventRsvpRepository>(
  (ref) => EventRsvpRepository(ref.watch(apiClientProvider)),
);

/// Un évènement dans le fil — la même bulle en discussion à deux et en
/// groupe. Les réponses chiffrées se chargent à l'affichage, puis suivent en
/// direct l'événement `event:rsvp` ; chaque bulle n'écoute que le sien.
class EventBubble extends ConsumerStatefulWidget {
  const EventBubble({
    super.key,
    required this.messageId,
    required this.event,
    required this.scope,
  });

  final String messageId;
  final EventDefinition event;
  final EventScope scope;

  @override
  ConsumerState<EventBubble> createState() => _EventBubbleState();
}

class _EventBubbleState extends ConsumerState<EventBubble> {
  Map<int, EventRsvp> _responses = const {};
  bool _sending = false;
  bool _reminderOn = false;
  StreamSubscription<Map<String, dynamic>>? _events;

  int? get _myUserId => ref.read(authControllerProvider).user?.id;

  /// Un message pas encore parti (identifiant local) n'a pas de réponses.
  bool get _isSent => !widget.messageId.startsWith('local');

  @override
  void initState() {
    super.initState();
    _events = ref.read(wsClientProvider).events.listen(_onEvent);
    _load();
    _readReminder();
  }

  @override
  void dispose() {
    _events?.cancel();
    super.dispose();
  }

  Future<void> _load() async {
    if (!_isSent) return;
    try {
      final responses = await ref
          .read(eventRsvpRepositoryProvider)
          .load(
            scope: widget.scope,
            messageId: widget.messageId,
            event: widget.event,
          );
      if (mounted) setState(() => _responses = responses);
    } catch (_) {
      // Hors ligne : la bulle s'affiche sans compteurs, la prochaine
      // ouverture ou le prochain événement les rattrapera.
    }
  }

  Future<void> _readReminder() async {
    final on = await ref
        .read(eventReminderProvider)
        .isScheduled(widget.messageId);
    if (mounted && on != _reminderOn) setState(() => _reminderOn = on);
  }

  Future<void> _onEvent(Map<String, dynamic> event) async {
    if (!widget.scope.matches(event, widget.messageId)) return;
    final rsvp = event['rsvp'];
    if (rsvp is! Map<String, dynamic> || rsvp['user_id'] is! int) return;
    final userId = rsvp['user_id'] as int;
    final opened = rsvp['ciphertext'] == null
        ? null
        : await ref
              .read(eventRsvpRepositoryProvider)
              .open(
                messageId: widget.messageId,
                event: widget.event,
                rsvp: rsvp,
              );
    if (!mounted) return;
    setState(() {
      final next = Map<int, EventRsvp>.of(_responses);
      opened == null ? next.remove(userId) : next[userId] = opened;
      _responses = next;
    });
  }

  /// Toucher sa réponse actuelle la retire ; toucher une autre la remplace.
  Future<void> _answer(EventRsvp tapped) async {
    final myUserId = _myUserId;
    if (myUserId == null || _sending || !_isSent) return;
    final previous = _responses[myUserId];
    final wanted = previous == tapped ? null : tapped;
    setState(() {
      _sending = true;
      final next = Map<int, EventRsvp>.of(_responses);
      wanted == null ? next.remove(myUserId) : next[myUserId] = wanted;
      _responses = next;
    });
    try {
      await ref
          .read(eventRsvpRepositoryProvider)
          .set(
            scope: widget.scope,
            messageId: widget.messageId,
            event: widget.event,
            myUserId: myUserId,
            rsvp: wanted,
          );
    } catch (_) {
      if (!mounted) return;
      setState(() {
        final next = Map<int, EventRsvp>.of(_responses);
        previous == null ? next.remove(myUserId) : next[myUserId] = previous;
        _responses = next;
      });
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(L.of(context).eventRsvpFailed)));
    } finally {
      if (mounted) setState(() => _sending = false);
    }
  }

  /// « Ajouter à mon agenda » : un fichier .ics partagé — l'agenda du
  /// téléphone l'ouvre, sans permission d'accès au calendrier.
  Future<void> _addToCalendar() async {
    final l = L.of(context);
    final messenger = ScaffoldMessenger.of(context);
    try {
      final dir = await getTemporaryDirectory();
      final file = File('${dir.path}/pokou-evenement-${widget.messageId}.ics');
      await file.writeAsString(widget.event.toIcs(uid: widget.messageId));
      await Share.shareXFiles([
        XFile(file.path, mimeType: 'text/calendar'),
      ], subject: widget.event.title);
    } catch (_) {
      messenger.showSnackBar(SnackBar(content: Text(l.eventCalendarFailed)));
    }
  }

  Future<void> _toggleReminder() async {
    final l = L.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final reminder = ref.read(eventReminderProvider);
    try {
      if (_reminderOn) {
        await reminder.cancel(widget.messageId);
        if (mounted) setState(() => _reminderOn = false);
        messenger.showSnackBar(
          SnackBar(content: Text(l.eventReminderCancelled)),
        );
        return;
      }
      final scheduled = await reminder.schedule(
        messageId: widget.messageId,
        event: widget.event,
        l: l,
      );
      if (mounted) setState(() => _reminderOn = scheduled);
      messenger.showSnackBar(
        SnackBar(content: Text(scheduled ? l.eventReminderSet : l.eventPast)),
      );
    } catch (_) {
      messenger.showSnackBar(SnackBar(content: Text(l.eventReminderFailed)));
    }
  }

  String _when(L l) {
    final locale = l.localeName;
    final start = widget.event.startsAt;
    final day = DateFormat.yMMMMEEEEd(locale).format(start);
    final from = DateFormat.Hm(locale).format(start);
    final end = widget.event.endsAt;
    if (end == null) return '$day · $from';
    final sameDay =
        end.year == start.year &&
        end.month == start.month &&
        end.day == start.day;
    final to = sameDay
        ? DateFormat.Hm(locale).format(end)
        : '${DateFormat.MMMd(locale).format(end)} ${DateFormat.Hm(locale).format(end)}';
    return '$day · $from – $to';
  }

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final event = widget.event;
    final tally = EventRsvpTally(_responses);
    final mine = tally.of(_myUserId);
    final past = !(event.endsAt ?? event.startsAt).isAfter(DateTime.now());
    final place = event.online ? l.eventOnline : event.place;
    final secondary = TextStyle(
      fontSize: 13,
      height: 1.35,
      color: AppColors.textSecondary,
    );
    return ConstrainedBox(
      constraints: const BoxConstraints(minWidth: 220, maxWidth: 300),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: AppColors.accentPrimary.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(
                  Icons.event_outlined,
                  color: AppColors.accentPrimary,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      event.title,
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: AppColors.chatTextReceived,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(_when(l), style: secondary),
                    if (place != null)
                      Row(
                        children: [
                          Icon(
                            event.online
                                ? Icons.videocam_outlined
                                : Icons.place_outlined,
                            size: 14,
                            color: AppColors.textSecondary,
                          ),
                          const SizedBox(width: 3),
                          Flexible(child: Text(place, style: secondary)),
                        ],
                      ),
                    if (past)
                      Text(
                        l.eventPast,
                        style: secondary.copyWith(fontStyle: FontStyle.italic),
                      ),
                  ],
                ),
              ),
            ],
          ),
          if (event.description != null) ...[
            const SizedBox(height: 8),
            Text(
              event.description!,
              style: TextStyle(
                fontSize: 13.5,
                height: 1.4,
                color: AppColors.chatTextReceived,
              ),
            ),
          ],
          const SizedBox(height: 10),
          Row(
            children: [
              for (final (rsvp, label) in [
                (EventRsvp.yes, l.eventRsvpYes),
                (EventRsvp.maybe, l.eventRsvpMaybe),
                (EventRsvp.no, l.eventRsvpNo),
              ]) ...[
                Expanded(
                  child: _RsvpButton(
                    label: label,
                    count: tally.count(rsvp),
                    selected: mine == rsvp,
                    onTap: past || !_isSent ? null : () => _answer(rsvp),
                  ),
                ),
                if (rsvp != EventRsvp.no) const SizedBox(width: 6),
              ],
            ],
          ),
          if (!past) ...[
            const SizedBox(height: 4),
            Wrap(
              spacing: 4,
              children: [
                TextButton.icon(
                  onPressed: _addToCalendar,
                  icon: const Icon(Icons.calendar_month_outlined, size: 18),
                  label: Text(l.eventAddToCalendar),
                ),
                TextButton.icon(
                  onPressed: _toggleReminder,
                  icon: Icon(
                    _reminderOn
                        ? Icons.notifications_active
                        : Icons.notifications_none,
                    size: 18,
                  ),
                  label: Text(
                    _reminderOn ? l.eventReminderOn : l.eventRemindMe,
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class _RsvpButton extends StatelessWidget {
  const _RsvpButton({
    required this.label,
    required this.count,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final int count;
  final bool selected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final tint = selected ? AppColors.accentPrimary : AppColors.textSecondary;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 7, horizontal: 4),
        decoration: BoxDecoration(
          color: selected
              ? AppColors.accentPrimary.withValues(alpha: 0.14)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: selected ? AppColors.accentPrimary : AppColors.border,
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.w600,
                color: tint,
              ),
            ),
            Text(
              '$count',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: tint,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
