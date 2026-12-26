import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import '../../l10n/app_localizations.dart';

/// « Répondre » et « Marquer comme lu » sur les notifications de message de
/// l'iPhone — et donc de l'Apple Watch, qui reprend les actions de la
/// catégorie (dictée, griffonnage, emoji, réponses suggérées).
///
/// Sur iPhone, la notification de message est celle du SYSTÈME : un push
/// APNs que le serveur range dans la catégorie `POKOU_MESSAGE` (voir
/// backend/app/services/notifications/push_service.py). Le greffon de
/// notifications locales ignore les réponses aux notifications distantes ;
/// `PokouNotificationActions.swift` les intercepte et les confie ici.
///
/// La réponse est chiffrée par l'application, par le même gestionnaire que
/// sur Android ([MessageNotificationHandler.onAction]) : le natif ne
/// voit que le texte saisi et ne l'envoie nulle part. Si Dart ne tourne pas
/// (lancement en arrière-plan sans moteur), le natif garde l'action en file
/// et la rend à [start] au prochain lancement.
class IosMessageActions {
  IosMessageActions({MethodChannel? channel})
    : _channel = channel ?? const MethodChannel('pokou/notification_actions');

  final MethodChannel _channel;

  /// Les identifiants partagés avec le natif et le serveur.
  static const category = 'POKOU_MESSAGE';

  /// Enregistre la catégorie (libellés dans la langue de l'application),
  /// puis traite les actions en file et celles qui arriveront.
  Future<void> start(
    L l, {
    required Future<void> Function(
      String actionId,
      Map<String, dynamic> payload,
      String? input,
    )
    onAction,
  }) async {
    _channel.setMethodCallHandler((call) async {
      if (call.method != 'action') return null;
      await _dispatch(call.arguments, onAction);
      return true;
    });
    try {
      await _channel.invokeMethod<void>('configure', {
        'reply': l.notifReply,
        'replyButton': l.actionSend,
        'replyPlaceholder': l.notifReplyHint,
        'markRead': l.notifMarkRead,
      });
      final pending = await _channel.invokeMethod<List<dynamic>>('attach');
      for (final item in pending ?? const []) {
        await _dispatch(item, onAction);
      }
    } catch (exc) {
      debugPrint('[Push] Actions de notification iOS indisponibles: $exc');
    }
  }

  Future<void> _dispatch(
    Object? raw,
    Future<void> Function(String, Map<String, dynamic>, String?) onAction,
  ) async {
    if (raw is! Map) return;
    final action = raw['action'] as String?;
    final payload = raw['payload'];
    if (action == null || payload is! Map) return;
    try {
      await onAction(
        action,
        Map<String, dynamic>.from(payload),
        raw['input'] as String?,
      );
    } catch (exc) {
      debugPrint('[Push] Action $action échouée: $exc');
    }
  }
}
