import SwiftUI

/// Pokou sur Apple Watch — compagnon de l'app iPhone (docs/montres.md).
/// Elle affiche ce que l'iPhone lui confie et lui renvoie les gestes de
/// l'utilisateur ; elle ne parle jamais à l'API et n'a aucune clé.
@main
struct PokouWatchApp: App {
  @StateObject private var link = PhoneLink.shared
  @Environment(\.scenePhase) private var scenePhase

  var body: some Scene {
    WindowGroup {
      RootView()
        .environmentObject(link)
        .tint(.pokouAccent)
        .onAppear {
          if let demo = DemoData.requested {
            link.loadDemo(demo.snapshot, reachable: demo.reachable)
          } else {
            link.start()
          }
        }
    }
    .onChange(of: scenePhase) { _, phase in
      if phase == .active, DemoData.requested == nil { link.send(WatchActions.hello()) }
    }
  }
}

extension Color {
  static let pokouAccent = Color(red: 0xA4 / 255, green: 0x51 / 255, blue: 0x2A / 255)
  static let pokouAccentLight = Color(red: 0xD9 / 255, green: 0x8A / 255, blue: 0x5F / 255)
  static let pokouBubbleMine = Color(red: 0x5A / 255, green: 0x2E / 255, blue: 0x19 / 255)
  static let pokouBubbleTheirs = Color(red: 0x2B / 255, green: 0x24 / 255, blue: 0x20 / 255)
  static let pokouSuccess = Color(red: 0x2E / 255, green: 0x7D / 255, blue: 0x4F / 255)
  static let pokouDanger = Color(red: 0xC0 / 255, green: 0x39 / 255, blue: 0x2B / 255)
}
