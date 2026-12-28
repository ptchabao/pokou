import Intents
import UIKit
import UniformTypeIdentifiers

/// L'extension de partage de Pokou : « Pokou » dans la feuille de partage
/// d'iOS (Photos, Safari, Fichiers, YouTube, Contacts…).
///
/// ── Ce qu'elle fait, et seulement cela ──────────────────────────────────
///
/// Elle recopie ce qu'on lui confie dans le conteneur partagé avec
/// l'application (App Group `group.com.pokou.pokou`), puis ouvre Pokou. Tout
/// le reste — le choix des discussions, l'aperçu, la légende, le
/// chiffrement de bout en bout et l'envoi — se fait DANS l'application, par
/// le même chemin qu'un envoi ordinaire. L'extension ne voit aucune clé,
/// aucun message, et ne parle jamais au serveur.
///
/// ── Pourquoi pas la classe du greffon ───────────────────────────────────
///
/// `receive_sharing_intent` fournit `RSIShareViewController`, mais son module
/// dépend du moteur Flutter : il aurait fallu lier Flutter.framework dans
/// l'extension, dont la mémoire est plafonnée par iOS (~120 Mo). Celle-ci
/// n'importe que UIKit, et écrit EXACTEMENT ce que le greffon relit côté
/// application (clé `ShareKey` du conteneur partagé, adresse
/// `ShareMedia-<bundle>:share`) — voir ReceiveSharingIntentPlugin.swift.
///
/// ── Les limites de l'envoi normal ───────────────────────────────────────
///
/// 30 éléments au plus, 25 Mo par fichier (le plafond du serveur) : au-delà,
/// le fichier n'est PAS copié, et l'application dira pourquoi.
final class ShareViewController: UIViewController {
  private static let appGroupId = "group.com.pokou.pokou"
  private static let maxFiles = 30
  private static let maxBytes: Int64 = 25 * 1024 * 1024 - 1024

  /// Ce que relit le greffon (`SharedMediaFile` côté application).
  private struct SharedItem: Codable {
    var path: String
    var mimeType: String?
    var thumbnail: String?
    var duration: Double?
    var message: String?
    var type: String
  }

  private let lock = NSLock()
  private var items: [Int: SharedItem] = [:]
  private var texts: [Int: String] = [:]
  private var tooLarge: [String] = []
  private var dropped = 0
  private var finished = false

  override func viewDidLoad() {
    super.viewDidLoad()
    view.backgroundColor = .clear
    let spinner = UIActivityIndicatorView(style: .large)
    spinner.translatesAutoresizingMaskIntoConstraints = false
    spinner.startAnimating()
    view.addSubview(spinner)
    NSLayoutConstraint.activate([
      spinner.centerXAnchor.constraint(equalTo: view.centerXAnchor),
      spinner.centerYAnchor.constraint(equalTo: view.centerYAnchor),
    ])
  }

  override func viewDidAppear(_ animated: Bool) {
    super.viewDidAppear(animated)
    collect()
  }

  // MARK: - Lecture des pièces partagées

  private func collect() {
    let providers = (extensionContext?.inputItems as? [NSExtensionItem] ?? [])
      .flatMap { $0.attachments ?? [] }
    guard let folder = makeFolder() else {
      cancel()
      return
    }
    let group = DispatchGroup()
    var fileIndex = 0
    for (index, provider) in providers.enumerated() {
      if let type = fileType(of: provider) {
        if fileIndex >= Self.maxFiles {
          dropped += 1
          continue
        }
        fileIndex += 1
        group.enter()
        loadFile(provider, type: type, index: index, folder: folder) { group.leave() }
      } else if provider.hasItemConformingToTypeIdentifier(UTType.url.identifier) {
        group.enter()
        provider.loadItem(forTypeIdentifier: UTType.url.identifier, options: nil) { [weak self] data, _ in
          if let url = data as? URL, !url.isFileURL {
            self?.store(text: url.absoluteString, at: index)
          }
          group.leave()
        }
      } else if provider.hasItemConformingToTypeIdentifier(UTType.plainText.identifier) {
        group.enter()
        provider.loadItem(forTypeIdentifier: UTType.plainText.identifier, options: nil) { [weak self] data, _ in
          if let text = data as? String {
            self?.store(text: text, at: index)
          } else if let data = data as? Data, let text = String(data: data, encoding: .utf8) {
            self?.store(text: text, at: index)
          } else if let url = data as? URL, url.isFileURL {
            // Un fichier .txt de l'app Fichiers : un fichier, pas un texte.
            self?.copy(url, suggested: provider.suggestedName, kind: "file", index: index, folder: folder)
          }
          group.leave()
        }
      }
    }
    group.notify(queue: .main) { [weak self] in self?.handOver() }
  }

  /// Le type d'un fichier à copier, du plus précis au plus général. `nil`
  /// pour un texte ou un lien.
  private func fileType(of provider: NSItemProvider) -> (uti: UTType, kind: String)? {
    let ordered: [(UTType, String)] = [
      (.vCard, "file"),
      (.movie, "video"),
      (.image, "image"),
      (.audio, "file"),
      (.pdf, "file"),
      (.fileURL, "file"),
      (.data, "file"),
    ]
    for (uti, kind) in ordered where provider.hasItemConformingToTypeIdentifier(uti.identifier) {
      // Un lien web se déclare parfois aussi « data » : c'est un texte.
      if uti == .data && provider.hasItemConformingToTypeIdentifier(UTType.url.identifier)
        && !provider.hasItemConformingToTypeIdentifier(UTType.fileURL.identifier)
      {
        return nil
      }
      if uti == .data && provider.hasItemConformingToTypeIdentifier(UTType.plainText.identifier) {
        return nil
      }
      return (uti, kind)
    }
    return nil
  }

  private func loadFile(
    _ provider: NSItemProvider,
    type: (uti: UTType, kind: String),
    index: Int,
    folder: URL,
    done: @escaping () -> Void
  ) {
    let suggested = provider.suggestedName
    if type.uti == .vCard {
      // Une fiche contact arrive en données, pas en fichier.
      provider.loadDataRepresentation(forTypeIdentifier: UTType.vCard.identifier) { [weak self] data, _ in
        defer { done() }
        guard let self, let data else { return }
        let name = self.safeName(suggested ?? "Contact", ext: "vcf")
        let target = self.unique(folder.appendingPathComponent(name))
        if (try? data.write(to: target)) != nil {
          self.store(item: SharedItem(path: fileString(target), mimeType: "text/vcard", type: "file"), at: index)
        }
      }
      return
    }
    provider.loadFileRepresentation(forTypeIdentifier: type.uti.identifier) { [weak self] url, _ in
      guard let self else {
        done()
        return
      }
      if let url {
        self.copy(url, suggested: suggested, kind: type.kind, index: index, folder: folder)
        done()
        return
      }
      // Captures d'écran, images en mémoire : pas de fichier, une image.
      provider.loadItem(forTypeIdentifier: type.uti.identifier, options: nil) { data, _ in
        defer { done() }
        if let image = data as? UIImage, let jpeg = image.jpegData(compressionQuality: 0.92) {
          self.write(jpeg, name: self.safeName(suggested ?? "Image", ext: "jpg"), mime: "image/jpeg", kind: "image", index: index, folder: folder)
        } else if let data = data as? Data {
          let ext = type.uti.preferredFilenameExtension ?? "bin"
          self.write(data, name: self.safeName(suggested ?? "Fichier", ext: ext), mime: type.uti.preferredMIMEType, kind: type.kind, index: index, folder: folder)
        } else if let url = data as? URL, url.isFileURL {
          self.copy(url, suggested: suggested, kind: type.kind, index: index, folder: folder)
        }
      }
    }
  }

  /// Recopie [source] (valable seulement pendant l'appel) dans le conteneur
  /// partagé — sauf au-delà de 25 Mo.
  private func copy(_ source: URL, suggested: String?, kind: String, index: Int, folder: URL) {
    let size = (try? source.resourceValues(forKeys: [.fileSizeKey]).fileSize).map { Int64($0) } ?? 0
    let name = source.lastPathComponent.isEmpty
      ? safeName(suggested ?? "Fichier", ext: source.pathExtension)
      : source.lastPathComponent
    if size > Self.maxBytes {
      lock.lock()
      tooLarge.append(name)
      lock.unlock()
      return
    }
    let target = unique(folder.appendingPathComponent(name))
    do {
      try FileManager.default.copyItem(at: source, to: target)
      let mime = UTType(filenameExtension: target.pathExtension)?.preferredMIMEType
      store(item: SharedItem(path: fileString(target), mimeType: mime, type: kind), at: index)
    } catch {
      // Illisible : ignoré, comme sur Android.
    }
  }

  private func write(_ data: Data, name: String, mime: String?, kind: String, index: Int, folder: URL) {
    if Int64(data.count) > Self.maxBytes {
      lock.lock()
      tooLarge.append(name)
      lock.unlock()
      return
    }
    let target = unique(folder.appendingPathComponent(name))
    if (try? data.write(to: target)) != nil {
      store(item: SharedItem(path: fileString(target), mimeType: mime, type: kind), at: index)
    }
  }

  private func store(item: SharedItem, at index: Int) {
    lock.lock()
    items[index] = item
    lock.unlock()
  }

  private func store(text: String, at index: Int) {
    lock.lock()
    texts[index] = text
    lock.unlock()
  }

  // MARK: - Remise à l'application

  private func handOver() {
    guard !finished else { return }
    finished = true
    guard let defaults = UserDefaults(suiteName: Self.appGroupId) else {
      cancel()
      return
    }
    var shared = items.keys.sorted().compactMap { items[$0] }
    // Les textes et les liens voyagent en texte (un lien Safari arrive
    // souvent avec son titre) : l'application les rassemble.
    for key in texts.keys.sorted() {
      if let text = texts[key] { shared.append(SharedItem(path: text, mimeType: "text/plain", type: "text")) }
    }
    if shared.isEmpty && tooLarge.isEmpty {
      cancel()
      return
    }
    if shared.isEmpty {
      // Tout dépassait 25 Mo : Pokou s'ouvre quand même et le dit.
      shared.append(SharedItem(path: "", mimeType: "text/plain", type: "text"))
    }
    guard let json = try? JSONEncoder().encode(shared) else {
      cancel()
      return
    }
    // La discussion choisie dans les suggestions de partage d'iOS.
    let target = (extensionContext?.intent as? INSendMessageIntent)?.conversationIdentifier
    var extras: [String: Any] = ["tooLarge": tooLarge, "dropped": dropped]
    if let target { extras["target"] = target }
    defaults.set(json, forKey: "ShareKey")
    defaults.removeObject(forKey: "ShareMessageKey")
    defaults.set(extras, forKey: "PokouShareExtras")
    defaults.synchronize()
    openHostApp()
  }

  private func openHostApp() {
    // L'identifiant de l'application : celui de l'extension sans
    // « .ShareExtension ».
    let bundle = Bundle.main.bundleIdentifier ?? "com.pokou.pokou.ShareExtension"
    let host = bundle.hasSuffix(".ShareExtension")
      ? String(bundle.dropLast(".ShareExtension".count))
      : bundle
    guard let url = URL(string: "ShareMedia-\(host):share") else {
      cancel()
      return
    }
    // Une extension n'a pas `UIApplication.shared` : on remonte la chaîne
    // des répondeurs jusqu'à l'application, comme le fait le greffon.
    var responder: UIResponder? = self
    while let current = responder {
      if let application = current as? UIApplication {
        application.open(url, options: [:], completionHandler: nil)
        break
      }
      responder = current.next
    }
    extensionContext?.completeRequest(returningItems: [], completionHandler: nil)
  }

  private func cancel() {
    extensionContext?.cancelRequest(withError: NSError(domain: "com.pokou.pokou.ShareExtension", code: 0))
  }

  // MARK: - Fichiers

  private func makeFolder() -> URL? {
    guard let container = FileManager.default.containerURL(
      forSecurityApplicationGroupIdentifier: Self.appGroupId)
    else { return nil }
    let folder = container
      .appendingPathComponent("Partages", isDirectory: true)
      .appendingPathComponent(UUID().uuidString, isDirectory: true)
    do {
      try FileManager.default.createDirectory(at: folder, withIntermediateDirectories: true)
      return folder
    } catch {
      return nil
    }
  }

  /// `file://` suivi du chemin EN CLAIR : le greffon retire le préfixe et
  /// garde le reste tel quel (un `absoluteString` laisserait « %20 » dans
  /// un nom de fichier).
  private func fileString(_ url: URL) -> String { "file://\(url.path)" }

  private func safeName(_ base: String, ext: String) -> String {
    let cleaned = base.replacingOccurrences(of: "/", with: "_").trimmingCharacters(in: .whitespacesAndNewlines)
    let stem = cleaned.isEmpty ? "Fichier" : cleaned
    if ext.isEmpty || stem.lowercased().hasSuffix(".\(ext.lowercased())") { return stem }
    return "\(stem).\(ext)"
  }

  private func unique(_ url: URL) -> URL {
    var candidate = url
    var n = 1
    let stem = url.deletingPathExtension().lastPathComponent
    let ext = url.pathExtension
    while FileManager.default.fileExists(atPath: candidate.path) {
      let name = ext.isEmpty ? "\(stem) (\(n))" : "\(stem) (\(n)).\(ext)"
      candidate = url.deletingLastPathComponent().appendingPathComponent(name)
      n += 1
    }
    return candidate
  }
}
