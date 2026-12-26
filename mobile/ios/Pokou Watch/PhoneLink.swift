import Foundation
import WatchConnectivity
import WatchKit

/// La liaison avec l'iPhone, par WatchConnectivity (chiffrée par le système
/// entre l'iPhone et sa montre appairée).
///
/// - L'instantané arrive par le contexte d'application (le dernier est
///   toujours livré au réveil) ou par message quand les deux sont actifs.
///   On en garde une copie dans le conteneur de l'app, chiffrée par watchOS
///   et protégée par le code de la montre.
/// - Les actions partent par message quand l'iPhone est joignable, sinon par
///   la file du système (`transferUserInfo`), livrée dès qu'il revient.
@MainActor
final class PhoneLink: NSObject, ObservableObject {
  static let shared = PhoneLink()

  @Published private(set) var snapshot: Snapshot?
  @Published private(set) var reachable = true

  /// Sans nouvelles de l'iPhone depuis 7 jours, la copie est effacée.
  private static let maxAge: TimeInterval = 7 * 24 * 60 * 60

  private var fileURL: URL {
    let base =
      FileManager.default.urls(for: .applicationSupportDirectory, in: .userDomainMask).first
      ?? FileManager.default.temporaryDirectory
    return base.appendingPathComponent("snapshot.json")
  }

  func start() {
    if snapshot == nil, let raw = try? String(contentsOf: fileURL, encoding: .utf8) {
      accept(raw, persist: false)
    }
    guard WCSession.isSupported() else { return }
    let session = WCSession.default
    session.delegate = self
    session.activate()
  }

  /// Une démonstration pour les captures du simulateur (`-PokouDemo`).
  func loadDemo(_ raw: String, reachable: Bool) {
    accept(raw, persist: false)
    self.reachable = reachable
  }

  fileprivate func accept(_ raw: String, persist: Bool = true) {
    guard let parsed = Snapshot.parse(raw) else { return }
    if Date().timeIntervalSince(parsed.date) > Self.maxAge {
      purge()
      return
    }
    if let current = snapshot, current.at > parsed.at { return }
    let ringing = parsed.call != nil && parsed.call?.id != snapshot?.call?.id
    snapshot = parsed
    if ringing { WKInterfaceDevice.current().play(.notification) }
    guard persist else { return }
    do {
      try FileManager.default.createDirectory(
        at: fileURL.deletingLastPathComponent(), withIntermediateDirectories: true)
      try raw.write(to: fileURL, atomically: true, encoding: .utf8)
      try (fileURL as NSURL).setResourceValue(
        URLFileProtection.completeUntilFirstUserAuthentication, forKey: .fileProtectionKey)
    } catch {
      NSLog("[PokouWatch] Copie locale non écrite : \(error.localizedDescription)")
    }
  }

  /// Efface tout ce que la montre garde de Pokou.
  fileprivate func purge() {
    snapshot = nil
    try? FileManager.default.removeItem(at: fileURL)
  }

  fileprivate func handle(_ payload: [String: Any]) {
    if payload["purge"] != nil {
      purge()
    } else if let raw = payload["snapshot"] as? String {
      accept(raw)
    }
  }

  fileprivate func updateReachability() {
    guard WCSession.isSupported() else { return }
    reachable = WCSession.default.activationState == .activated && WCSession.default.isReachable
  }

  /// Envoie une action à l'iPhone. `false` si elle n'a pas pu partir tout
  /// de suite (elle est alors confiée à la file du système).
  @discardableResult
  func send(_ action: [String: String]) -> Bool {
    guard WCSession.isSupported(),
      let data = try? JSONSerialization.data(withJSONObject: action),
      let json = String(data: data, encoding: .utf8)
    else { return false }
    let session = WCSession.default
    guard session.activationState == .activated else { return false }
    let payload = ["action": json]
    if session.isReachable {
      session.sendMessage(payload, replyHandler: nil) { [weak self] _ in
        // Échec en route : la file du système prendra le relais.
        session.transferUserInfo(payload)
        Task { @MainActor in self?.reachable = false }
      }
      return true
    }
    // « hello », « open », « close » n'ont de sens que tout de suite.
    if ["reply", "react", "read", "call_decline", "call_answer"].contains(action["a"] ?? "") {
      session.transferUserInfo(payload)
    }
    reachable = false
    return false
  }
}

extension PhoneLink: WCSessionDelegate {
  nonisolated func session(
    _ session: WCSession, activationDidCompleteWith activationState: WCSessionActivationState,
    error: Error?
  ) {
    let context = session.receivedApplicationContext
    Task { @MainActor in
      self.handle(context)
      self.updateReachability()
      self.send(WatchActions.hello())
    }
  }

  nonisolated func sessionReachabilityDidChange(_ session: WCSession) {
    Task { @MainActor in
      self.updateReachability()
      if self.reachable { self.send(WatchActions.hello()) }
    }
  }

  nonisolated func session(
    _ session: WCSession, didReceiveApplicationContext applicationContext: [String: Any]
  ) {
    let payload = applicationContext
    Task { @MainActor in self.handle(payload) }
  }

  nonisolated func session(_ session: WCSession, didReceiveMessage message: [String: Any]) {
    let payload = message
    Task { @MainActor in self.handle(payload) }
  }

  nonisolated func session(_ session: WCSession, didReceiveUserInfo userInfo: [String: Any] = [:]) {
    let payload = userInfo
    Task { @MainActor in self.handle(payload) }
  }
}
