import Flutter
import Intents
import UIKit

/// Ce que Flutter demande à iOS autour du partage reçu, et que le greffon
/// `receive_sharing_intent` ne fait pas (canal `com.pokou.pokou/share_target`,
/// le même que sur Android) :
///
/// - `takeShareExtras` : ce que l'extension a laissé à côté du contenu — la
///   discussion choisie dans les suggestions de partage, les fichiers
///   écartés (plus de 25 Mo, au-delà de trente) ;
/// - `publishShortcuts` / `reportSent` : les « donations »
///   `INSendMessageIntent` d'où iOS tire ses suggestions de partage (les
///   discussions en tête de la feuille). Un identifiant et un nom — jamais
///   le contenu d'un message ;
/// - `clearShortcuts` : à la déconnexion, toutes les donations sont
///   effacées.
final class ShareTargetBridge {
  static let shared = ShareTargetBridge()

  private static let appGroupId = "group.com.pokou.pokou"
  private static let extrasKey = "PokouShareExtras"
  private static let donatedKey = "PokouShareDonatedMessages"

  private var channel: FlutterMethodChannel?

  func register(messenger: FlutterBinaryMessenger) {
    let channel = FlutterMethodChannel(name: "com.pokou.pokou/share_target", binaryMessenger: messenger)
    channel.setMethodCallHandler { [weak self] call, result in
      guard let self else {
        result(nil)
        return
      }
      switch call.method {
      case "takeShareExtras":
        result(self.takeExtras())
      case "takeLaunchConversation":
        // Pas de raccourcis de lanceur sur iOS.
        result(nil)
      case "publishShortcuts":
        let entries = call.arguments as? [[String: Any]] ?? []
        self.donateNewSends(entries)
        result(nil)
      case "reportSent":
        if let entry = call.arguments as? [String: Any] { self.donate(entry) }
        result(nil)
      case "clearShortcuts":
        INInteraction.deleteAll(completion: nil)
        UserDefaults.standard.removeObject(forKey: Self.donatedKey)
        result(nil)
      default:
        result(FlutterMethodNotImplemented)
      }
    }
    self.channel = channel
  }

  private func takeExtras() -> [String: Any]? {
    guard let defaults = UserDefaults(suiteName: Self.appGroupId),
      let extras = defaults.dictionary(forKey: Self.extrasKey)
    else { return nil }
    defaults.removeObject(forKey: Self.extrasKey)
    return extras
  }

  /// Une donation par message envoyé, pas une de plus : le dernier message
  /// d'une discussion, quand c'est moi qui l'ai écrit, n'est signalé qu'une
  /// fois (mémorisé par discussion).
  private func donateNewSends(_ entries: [[String: Any]]) {
    var donated = UserDefaults.standard.dictionary(forKey: Self.donatedKey) as? [String: String] ?? [:]
    for entry in entries {
      guard let key = entry["key"] as? String,
        let messageId = entry["lastSentMessageId"] as? String,
        donated[key] != messageId
      else { continue }
      donate(entry)
      donated[key] = messageId
    }
    UserDefaults.standard.set(donated, forKey: Self.donatedKey)
  }

  private func donate(_ entry: [String: Any]) {
    guard let key = entry["key"] as? String else { return }
    let name = (entry["name"] as? String) ?? "Pokou"
    let isGroup = (entry["isGroup"] as? Bool) ?? false
    var image: INImage?
    if let path = entry["avatarPath"] as? String,
      let data = FileManager.default.contents(atPath: path),
      UIImage(data: data) != nil
    {
      image = INImage(imageData: data)
    }
    let person = INPerson(
      personHandle: INPersonHandle(value: key, type: .unknown),
      nameComponents: nil,
      displayName: name,
      image: image,
      contactIdentifier: nil,
      customIdentifier: key
    )
    let intent = INSendMessageIntent(
      recipients: isGroup ? nil : [person],
      outgoingMessageType: .outgoingMessageText,
      content: nil,
      speakableGroupName: isGroup ? INSpeakableString(spokenPhrase: name) : nil,
      conversationIdentifier: key,
      serviceName: nil,
      sender: nil,
      attachments: nil
    )
    if isGroup, let image {
      intent.setImage(image, forParameterNamed: \.speakableGroupName)
    }
    let interaction = INInteraction(intent: intent, response: nil)
    interaction.direction = .outgoing
    interaction.donate(completion: nil)
  }
}
