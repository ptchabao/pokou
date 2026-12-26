import Foundation

/// L'instantané envoyé par l'iPhone (mobile/lib/core/watch/watch_protocol.dart).
/// Déjà déchiffré et borné par le téléphone : la montre n'a aucune clé.
struct Snapshot: Codable, Equatable {
  static let version = 1

  let v: Int
  let at: Int64
  let preview: Bool
  let replies: [String]
  let chats: [Chat]
  let threads: [String: [Message]]
  let call: Call?

  static func parse(_ raw: String) -> Snapshot? {
    guard let data = raw.data(using: .utf8),
      let snapshot = try? JSONDecoder().decode(Snapshot.self, from: data),
      snapshot.v == version
    else { return nil }
    return snapshot
  }

  var date: Date { Date(timeIntervalSince1970: TimeInterval(at) / 1000) }
}

struct Chat: Codable, Equatable, Identifiable, Hashable {
  let k: String
  let n: String
  let i: String
  let g: Bool
  let t: String?
  let s: String?
  let me: Bool
  let ts: Int64?
  let u: Int
  let m: Bool

  var id: String { k }
  var name: String { n }
  var initials: String { i }
  var isGroup: Bool { g }
  var preview: String? { t }
  var lastSender: String? { s }
  var unread: Int { u }
  var date: Date? { ts.map { Date(timeIntervalSince1970: TimeInterval($0) / 1000) } }
}

struct Message: Codable, Equatable, Identifiable {
  let id: String
  let me: Bool
  let s: String
  let t: String
  let ts: Int64

  var fromMe: Bool { me }
  var sender: String { s }
  var text: String { t }
  var date: Date { Date(timeIntervalSince1970: TimeInterval(ts) / 1000) }
}

struct Call: Codable, Equatable {
  let id: String
  let n: String
  let video: Bool
  let gn: String?

  var callerName: String { n }
  var groupName: String? { gn }
}

/// Les actions envoyées à l'iPhone — voir WatchAction côté Dart.
enum WatchActions {
  static func hello() -> [String: String] { ["a": "hello"] }
  static func open(_ key: String) -> [String: String] { ["a": "open", "k": key] }
  static func close(_ key: String) -> [String: String] { ["a": "close", "k": key] }
  static func reply(_ key: String, _ text: String) -> [String: String] {
    ["a": "reply", "k": key, "t": text]
  }
  static func react(_ key: String, _ messageId: String, _ emoji: String) -> [String: String] {
    ["a": "react", "k": key, "m": messageId, "e": emoji]
  }
  static func read(_ key: String, _ lastMessageId: String?) -> [String: String] {
    var action = ["a": "read", "k": key]
    if let lastMessageId { action["m"] = lastMessageId }
    return action
  }
  static func answerCall(_ id: String) -> [String: String] { ["a": "call_answer", "c": id] }
  static func declineCall(_ id: String) -> [String: String] { ["a": "call_decline", "c": id] }
}
