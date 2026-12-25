import Cocoa
import FlutterMacOS

class MainFlutterWindow: NSWindow {
  override func awakeFromNib() {
    let flutterViewController = FlutterViewController()
    self.contentViewController = flutterViewController

    // Pokou pour ordinateur : 1280 × 820 par défaut, jamais moins de
    // 960 × 640 — en dessous, les trois colonnes ne tiennent plus (voir
    // DesktopLayout dans lib/desktop/shell/desktop_shell_state.dart).
    self.title = "Pokou"
    self.contentMinSize = NSSize(width: 960, height: 640)
    self.setContentSize(NSSize(width: 1280, height: 820))
    self.center()
    self.setFrameAutosaveName("PokouMainWindow")

    RegisterGeneratedPlugins(registry: flutterViewController)

    super.awakeFromNib()
  }
}
