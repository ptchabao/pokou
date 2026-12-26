import Flutter
import UIKit
import UserNotifications

/// « Répondre » (saisie de texte) et « Marquer comme lu » sur les
/// notifications de message — sur l'iPhone, et sur l'Apple Watch qui
/// reprend les actions de la catégorie (dictée, griffonnage, emoji).
///
/// Le serveur range les pushs de message dans la catégorie `POKOU_MESSAGE`
/// (backend/app/services/notifications/push_service.py). Le greffon de
/// notifications locales ignore les réponses aux notifications DISTANTES :
/// cet objet se place devant le délégué du centre de notifications,
/// intercepte ces deux actions et les confie à Dart
/// (lib/core/push/ios_message_actions.dart), qui chiffre et envoie. Tout le
/// reste est transmis, tel quel, au délégué précédent (Firebase Messaging).
///
/// Si Dart ne tourne pas encore, l'action est gardée en file et rendue au
/// prochain démarrage.
final class PokouNotificationActions: NSObject, UNUserNotificationCenterDelegate {
  static let shared = PokouNotificationActions()

  static let category = "POKOU_MESSAGE"
  static let replyAction = "reply"
  static let markReadAction = "mark_read"
  private static let titlesKey = "pokou_notification_action_titles"
  private static let pendingKey = "pokou_notification_actions_pending"

  /// Gardé fort : c'est le délégué de Firebase Messaging, qu'on enveloppe.
  private var previous: UNUserNotificationCenterDelegate?
  private var channel: FlutterMethodChannel?
  private var dartReady = false

  /// La catégorie, avec les libellés que Dart a donnés au dernier
  /// lancement (dans la langue de l'application).
  func registerSavedCategory() {
    if let titles = UserDefaults.standard.dictionary(forKey: Self.titlesKey) as? [String: String] {
      registerCategory(titles)
    }
  }

  func register(messenger: FlutterBinaryMessenger) {
    let channel = FlutterMethodChannel(name: "pokou/notification_actions", binaryMessenger: messenger)
    channel.setMethodCallHandler { [weak self] call, result in
      guard let self else { return }
      switch call.method {
      case "configure":
        let titles = call.arguments as? [String: String] ?? [:]
        UserDefaults.standard.set(titles, forKey: Self.titlesKey)
        self.registerCategory(titles)
        result(nil)
      case "attach":
        self.dartReady = true
        result(self.drain())
      default:
        result(FlutterMethodNotImplemented)
      }
    }
    self.channel = channel
  }

  /// Se place devant le délégué actuel du centre de notifications.
  func takeOverDelegate() {
    let center = UNUserNotificationCenter.current()
    guard center.delegate !== self else { return }
    previous = center.delegate
    center.delegate = self
  }

  private func registerCategory(_ titles: [String: String]) {
    let reply = UNTextInputNotificationAction(
      identifier: Self.replyAction,
      title: titles["reply"] ?? "Reply",
      options: [],
      textInputButtonTitle: titles["replyButton"] ?? "Send",
      textInputPlaceholder: titles["replyPlaceholder"] ?? "")
    let markRead = UNNotificationAction(
      identifier: Self.markReadAction,
      title: titles["markRead"] ?? "Mark as read",
      options: [])
    let category = UNNotificationCategory(
      identifier: Self.category,
      actions: [reply, markRead],
      intentIdentifiers: [],
      options: [])
    let center = UNUserNotificationCenter.current()
    center.getNotificationCategories { existing in
      var all = existing.filter { $0.identifier != Self.category }
      all.insert(category)
      center.setNotificationCategories(all)
    }
  }

  private func enqueue(_ event: [String: Any]) {
    var items = UserDefaults.standard.array(forKey: Self.pendingKey) as? [[String: Any]] ?? []
    items.append(event)
    if items.count > 20 { items.removeFirst(items.count - 20) }
    UserDefaults.standard.set(items, forKey: Self.pendingKey)
  }

  private func drain() -> [[String: Any]] {
    let items = UserDefaults.standard.array(forKey: Self.pendingKey) as? [[String: Any]] ?? []
    UserDefaults.standard.removeObject(forKey: Self.pendingKey)
    return items
  }

  /// Ce que la réponse doit savoir : la conversation et le message notifié.
  /// Seulement ces clés, en chaînes — jamais le reste du push.
  private func payload(of userInfo: [AnyHashable: Any]) -> [String: String] {
    var payload: [String: String] = [:]
    for key in ["type", "contact_user_id", "contact_name", "group_id", "group_name", "message_id"] {
      if let value = userInfo[key] {
        payload[key] = "\(value)"
      }
    }
    return payload
  }

  // MARK: UNUserNotificationCenterDelegate

  func userNotificationCenter(
    _ center: UNUserNotificationCenter, didReceive response: UNNotificationResponse,
    withCompletionHandler completionHandler: @escaping () -> Void
  ) {
    let content = response.notification.request.content
    let action = response.actionIdentifier
    guard content.categoryIdentifier == Self.category,
      action == Self.replyAction || action == Self.markReadAction
    else {
      if let previous, previous.responds(
        to: #selector(UNUserNotificationCenterDelegate.userNotificationCenter(_:didReceive:withCompletionHandler:)))
      {
        previous.userNotificationCenter?(center, didReceive: response, withCompletionHandler: completionHandler)
      } else {
        completionHandler()
      }
      return
    }
    var event: [String: Any] = ["action": action, "payload": payload(of: content.userInfo)]
    if let text = (response as? UNTextInputNotificationResponse)?.userText {
      event["input"] = text
    }
    guard dartReady, let channel else {
      enqueue(event)
      completionHandler()
      return
    }
    var task: UIBackgroundTaskIdentifier = .invalid
    var done = false
    let finish = {
      guard !done else { return }
      done = true
      completionHandler()
      if task != .invalid { UIApplication.shared.endBackgroundTask(task) }
    }
    task = UIApplication.shared.beginBackgroundTask(withName: "pokou.reply") { finish() }
    channel.invokeMethod("action", arguments: event) { _ in DispatchQueue.main.async { finish() } }
    DispatchQueue.main.asyncAfter(deadline: .now() + 25) { finish() }
  }

  func userNotificationCenter(
    _ center: UNUserNotificationCenter, willPresent notification: UNNotification,
    withCompletionHandler completionHandler: @escaping (UNNotificationPresentationOptions) -> Void
  ) {
    if let previous, previous.responds(
      to: #selector(UNUserNotificationCenterDelegate.userNotificationCenter(_:willPresent:withCompletionHandler:)))
    {
      previous.userNotificationCenter?(center, willPresent: notification, withCompletionHandler: completionHandler)
    } else {
      completionHandler([])
    }
  }

  func userNotificationCenter(
    _ center: UNUserNotificationCenter, openSettingsFor notification: UNNotification?
  ) {
    previous?.userNotificationCenter?(center, openSettingsFor: notification)
  }
}
