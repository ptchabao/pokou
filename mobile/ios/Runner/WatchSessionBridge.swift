import Flutter
import UIKit
import WatchConnectivity

/// Le pont iPhone ↔ Apple Watch, par WatchConnectivity (liaison chiffrée
/// du système entre l'iPhone et sa montre appairée).
///
/// - iPhone → montre : l'instantané JSON préparé par Dart (déjà déchiffré,
///   borné à 60 000 octets), par `updateApplicationContext` — le système
///   garde le dernier et le livre dès que la montre se réveille — et par
///   `sendMessage` quand elle est joignable, pour l'immédiateté.
/// - Montre → iPhone : des actions JSON (`sendMessage`, ou
///   `transferUserInfo` en file quand l'iPhone n'est pas joignable). Elles
///   vont à l'isolat Dart de l'application, ou à un moteur Flutter sans
///   écran si elle ne tourne pas (`watchBackgroundMain`).
///
/// La montre n'a aucune clé : c'est Dart qui chiffre ses réponses.
final class WatchSessionBridge: NSObject, WCSessionDelegate {
  static let shared = WatchSessionBridge()

  static let channelName = "pokou/watch"
  private static let pendingKey = "pokou_watch_pending_actions"
  private static let maxPending = 50

  /// Enregistre les greffons sur un moteur (voir AppDelegate : certains
  /// exigent une fenêtre pendant leur enregistrement).
  var registerPlugins: ((FlutterPluginRegistry) -> Void)?

  private var appChannel: FlutterMethodChannel?
  private var headlessEngine: FlutterEngine?
  private var headlessChannel: FlutterMethodChannel?
  private var headlessTask: UIBackgroundTaskIdentifier = .invalid

  private var session: WCSession? { WCSession.isSupported() ? WCSession.default : nil }

  /// Au lancement, avant tout : une action de la montre peut être la raison
  /// même du réveil de l'application.
  func activate() {
    guard let session else { return }
    session.delegate = self
    session.activate()
  }

  /// Le canal du moteur de l'application.
  func register(messenger: FlutterBinaryMessenger) {
    appChannel = makeChannel(messenger: messenger, headless: false)
  }

  private func makeChannel(messenger: FlutterBinaryMessenger, headless: Bool) -> FlutterMethodChannel {
    let channel = FlutterMethodChannel(name: Self.channelName, binaryMessenger: messenger)
    channel.setMethodCallHandler { [weak self] call, result in
      self?.handle(call, result: result, headless: headless)
    }
    return channel
  }

  private func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult, headless: Bool) {
    switch call.method {
    case "status":
      result(statusMap())
    case "send":
      guard let json = call.arguments as? String else {
        result(FlutterError(code: "args", message: "instantané manquant", details: nil))
        return
      }
      send(json)
      result(nil)
    case "purge":
      purge()
      result(nil)
    case "attach":
      result(drain())
    case "finished":
      result(nil)
      if headless { finishHeadless() }
    default:
      result(FlutterMethodNotImplemented)
    }
  }

  private func statusMap() -> [String: Bool] {
    guard let session, session.activationState == .activated else {
      return ["paired": false, "installed": false]
    }
    return ["paired": session.isPaired, "installed": session.isWatchAppInstalled]
  }

  private func send(_ json: String) {
    guard let session, session.activationState == .activated,
      session.isPaired, session.isWatchAppInstalled
    else { return }
    do {
      try session.updateApplicationContext(["snapshot": json])
    } catch {
      NSLog("[PokouWatch] Contexte non envoyé : \(error.localizedDescription)")
    }
    if session.isReachable {
      session.sendMessage(["snapshot": json], replyHandler: nil, errorHandler: nil)
    }
  }

  /// Efface la copie de la montre : tout de suite si elle est joignable,
  /// sinon dès qu'elle se réveille (contexte et file d'informations).
  private func purge() {
    guard let session, session.activationState == .activated, session.isPaired else { return }
    let order: [String: Any] = ["purge": Date().timeIntervalSince1970]
    try? session.updateApplicationContext(order)
    session.transferUserInfo(order)
    if session.isReachable {
      session.sendMessage(order, replyHandler: nil, errorHandler: nil)
    }
  }

  // MARK: Actions de la montre

  private func dispatch(_ json: String) {
    DispatchQueue.main.async { [self] in
      if let channel = appChannel {
        channel.invokeMethod("action", arguments: json)
        return
      }
      enqueue(json)
      startHeadless()
    }
  }

  private func enqueue(_ json: String) {
    var items = UserDefaults.standard.stringArray(forKey: Self.pendingKey) ?? []
    items.append(json)
    if items.count > Self.maxPending { items.removeFirst(items.count - Self.maxPending) }
    UserDefaults.standard.set(items, forKey: Self.pendingKey)
  }

  private func drain() -> [String] {
    let items = UserDefaults.standard.stringArray(forKey: Self.pendingKey) ?? []
    UserDefaults.standard.removeObject(forKey: Self.pendingKey)
    return items
  }

  /// Un moteur Flutter sans écran, le temps d'exécuter les actions avec les
  /// clés et le cache de l'application — comme l'isolat des notifications
  /// sur Android.
  private func startHeadless() {
    guard headlessEngine == nil else { return }
    headlessTask = UIApplication.shared.beginBackgroundTask(withName: "pokou.watch") { [weak self] in
      self?.finishHeadless()
    }
    let engine = FlutterEngine(name: "pokou.watch", project: nil, allowHeadlessExecution: true)
    guard
      engine.run(
        withEntrypoint: "watchBackgroundMain",
        libraryURI: "package:pokou/core/watch/watch_background.dart")
    else {
      finishHeadless()
      return
    }
    registerPlugins?(engine)
    headlessChannel = makeChannel(messenger: engine.binaryMessenger, headless: true)
    headlessEngine = engine
    // Filet : le système accorde une trentaine de secondes en arrière-plan.
    DispatchQueue.main.asyncAfter(deadline: .now() + 25) { [weak self] in
      self?.finishHeadless()
    }
  }

  private func finishHeadless() {
    DispatchQueue.main.async { [self] in
      headlessChannel?.setMethodCallHandler(nil)
      headlessChannel = nil
      headlessEngine?.destroyContext()
      headlessEngine = nil
      if headlessTask != .invalid {
        UIApplication.shared.endBackgroundTask(headlessTask)
        headlessTask = .invalid
      }
    }
  }

  private func receive(_ payload: [String: Any]) {
    guard let json = payload["action"] as? String, json.count <= 8000 else { return }
    dispatch(json)
  }

  private func notifyStatus() {
    DispatchQueue.main.async { [self] in
      appChannel?.invokeMethod("status", arguments: statusMap())
    }
  }

  // MARK: WCSessionDelegate

  func session(
    _ session: WCSession, activationDidCompleteWith activationState: WCSessionActivationState,
    error: Error?
  ) {
    notifyStatus()
  }

  func sessionDidBecomeInactive(_ session: WCSession) {}

  /// Changement de montre : on réactive pour la nouvelle.
  func sessionDidDeactivate(_ session: WCSession) {
    session.activate()
  }

  func sessionWatchStateDidChange(_ session: WCSession) {
    notifyStatus()
  }

  func session(_ session: WCSession, didReceiveMessage message: [String: Any]) {
    receive(message)
  }

  func session(
    _ session: WCSession, didReceiveMessage message: [String: Any],
    replyHandler: @escaping ([String: Any]) -> Void
  ) {
    receive(message)
    replyHandler(["ok": true])
  }

  func session(_ session: WCSession, didReceiveUserInfo userInfo: [String: Any] = [:]) {
    receive(userInfo)
  }
}
