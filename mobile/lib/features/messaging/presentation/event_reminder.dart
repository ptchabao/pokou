import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:timezone/data/latest.dart' as tz_data;
import 'package:timezone/timezone.dart' as tz;

import '../../../core/push/push_service.dart';
import '../../../core/theme/app_colors.dart';
import '../../../l10n/app_localizations.dart';
import '../data/event_content.dart';

final eventReminderProvider = Provider<EventReminder>((ref) {
  return EventReminder(
    // Même greffon singleton que les messages et les versets : initialisé
    // une fois par PushService.
    plugin: FlutterLocalNotificationsPlugin(),
    ensurePluginReady: () => ref.read(pushServiceProvider).initialize(),
  );
});

/// Rappel LOCAL d'un évènement, une heure avant son début.
///
/// Local et non poussé par le serveur : le serveur ne connaît ni le titre
/// ni l'heure (tout est chiffré). Le téléphone, lui, les a déchiffrés — il
/// est le seul à pouvoir prévenir.
class EventReminder {
  EventReminder({
    required FlutterLocalNotificationsPlugin plugin,
    required Future<void> Function() ensurePluginReady,
  }) : _plugin = plugin,
       _ensurePluginReady = ensurePluginReady;

  final FlutterLocalNotificationsPlugin _plugin;
  final Future<void> Function() _ensurePluginReady;
  bool _timezoneReady = false;

  static const channelId = 'pokou_event_reminders';
  static const lead = Duration(hours: 1);

  /// Identifiant de notification stable pour un message : une plage à part
  /// (0x3A……) pour ne pas croiser celles des messages et des versets.
  static int notificationIdFor(String messageId) {
    var hash = 0;
    for (final unit in messageId.codeUnits) {
      hash = (hash * 31 + unit) & 0xFFFFFF;
    }
    return 0x3A000000 | hash;
  }

  /// L'instant du rappel : une heure avant, ou tout de suite si l'évènement
  /// commence dans moins d'une heure ; `null` s'il a déjà commencé.
  static DateTime? fireAt(DateTime startsAt, {DateTime? now}) {
    final current = now ?? DateTime.now();
    if (!startsAt.isAfter(current)) return null;
    final at = startsAt.subtract(lead);
    return at.isAfter(current) ? at : current.add(const Duration(seconds: 5));
  }

  Future<void> _ensureTimezone() async {
    if (_timezoneReady) return;
    tz_data.initializeTimeZones();
    try {
      final local = await FlutterTimezone.getLocalTimezone();
      tz.setLocalLocation(tz.getLocation(local.identifier));
    } catch (exc) {
      // Les dates sont posées en absolu (UTC) : un fuseau inconnu ne
      // décale pas le rappel.
      debugPrint('[Évènement] Fuseau introuvable, UTC: $exc');
    }
    _timezoneReady = true;
  }

  Future<bool> isScheduled(String messageId) async {
    try {
      final pending = await _plugin.pendingNotificationRequests();
      final id = notificationIdFor(messageId);
      return pending.any((request) => request.id == id);
    } catch (_) {
      return false;
    }
  }

  /// Pose le rappel. `false` si l'évènement a déjà commencé.
  Future<bool> schedule({
    required String messageId,
    required EventDefinition event,
    required L l,
  }) async {
    final at = fireAt(event.startsAt);
    if (at == null) return false;
    await _ensurePluginReady();
    await _ensureTimezone();
    final android = _plugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >();
    await android?.createNotificationChannel(
      AndroidNotificationChannel(
        channelId,
        l.eventReminderChannel,
        importance: Importance.high,
      ),
    );
    final place = event.online ? l.eventOnline : event.place;
    final body = [_time(event.startsAt), ?place].join(' · ');
    await _plugin.zonedSchedule(
      notificationIdFor(messageId),
      l.eventReminderTitle(event.title),
      body,
      tz.TZDateTime.from(at.toUtc(), tz.UTC),
      NotificationDetails(
        android: AndroidNotificationDetails(
          channelId,
          l.eventReminderChannel,
          color: AppColors.accentPrimary,
          importance: Importance.high,
          priority: Priority.high,
          category: AndroidNotificationCategory.reminder,
        ),
        iOS: const DarwinNotificationDetails(),
      ),
      androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
      uiLocalNotificationDateInterpretation:
          UILocalNotificationDateInterpretation.absoluteTime,
      payload: jsonEncode({'type': 'event_reminder', 'message_id': messageId}),
    );
    return true;
  }

  Future<void> cancel(String messageId) =>
      _plugin.cancel(notificationIdFor(messageId));

  static String _time(DateTime value) {
    final local = value.toLocal();
    String two(int n) => n.toString().padLeft(2, '0');
    return '${two(local.hour)}:${two(local.minute)}';
  }
}
