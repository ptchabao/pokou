import Flutter
import StoreKit
import UIKit

@main
@objc class AppDelegate: FlutterAppDelegate, FlutterImplicitEngineDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    // La montre compagnon : la session WatchConnectivity s'active tout de
    // suite — une action de la montre peut être la raison du réveil.
    WatchSessionBridge.shared.registerPlugins = { [weak self] registry in
      self?.registerPlugins(registry)
    }
    WatchSessionBridge.shared.activate()
    // « Répondre » / « Marquer comme lu » des notifications de message,
    // avec les libellés du dernier lancement.
    PokouNotificationActions.shared.registerSavedCategory()
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  func didInitializeImplicitFlutterEngine(_ engineBridge: FlutterImplicitEngineBridge) {
    registerPlugins(engineBridge.pluginRegistry)
    if let registrar = engineBridge.pluginRegistry.registrar(forPlugin: "PokouStoreKit") {
      PokouStoreKit.register(messenger: registrar.messenger())
    }
    if let registrar = engineBridge.pluginRegistry.registrar(forPlugin: "PokouWatch") {
      WatchSessionBridge.shared.register(messenger: registrar.messenger())
    }
    if let registrar = engineBridge.pluginRegistry.registrar(forPlugin: "PokouNotificationActions") {
      PokouNotificationActions.shared.register(messenger: registrar.messenger())
    }
    // Le partage reçu (extension ShareExtension) : la discussion choisie,
    // les fichiers écartés, et les suggestions de partage.
    if let registrar = engineBridge.pluginRegistry.registrar(forPlugin: "PokouShareTarget") {
      ShareTargetBridge.shared.register(messenger: registrar.messenger())
    }
    // Après les greffons : Firebase Messaging vient de se poser en délégué
    // du centre de notifications, on se place devant lui.
    PokouNotificationActions.shared.takeOverDelegate()
  }

  /// flutter_contacts lit `delegate.window!!.rootViewController!` pendant son
  /// enregistrement, et plante si elle est absente. Avec les scènes, les
  /// greffons s'enregistrent pendant la création de la vue Flutter, avant
  /// qu'aucune fenêtre n'existe — et le moteur sans écran de la montre n'en a
  /// jamais. Une fenêtre provisoire le temps de l'enregistrement, retirée
  /// aussitôt : les autres greffons, qui lisent la fenêtre au moment de s'en
  /// servir, trouvent alors la vraie.
  func registerPlugins(_ registry: FlutterPluginRegistry) {
    let placeholder = window == nil
    if placeholder {
      let provisoire = UIWindow(frame: UIScreen.main.bounds)
      provisoire.rootViewController = UIViewController()
      window = provisoire
    }
    GeneratedPluginRegistrant.register(with: registry)
    if placeholder { window = nil }
  }
}

/// Achats intégrés (StoreKit 2) pour Dart : produits, achat, restauration.
///
/// Dart reçoit la transaction SIGNÉE (JWS) : c'est le serveur qui la
/// vérifie (backend/app/services/certified/app_store.py), l'application ne
/// décide jamais seule qu'un achat est valable.
enum PokouStoreKit {
  static func register(messenger: FlutterBinaryMessenger) {
    let channel = FlutterMethodChannel(name: "pokou/storekit", binaryMessenger: messenger)
    channel.setMethodCallHandler { call, result in
      guard #available(iOS 15.0, *) else {
        result(FlutterError(code: "unavailable", message: "iOS 15 requis", details: nil))
        return
      }
      let ids = (call.arguments as? [String: Any])?["ids"] as? [String] ?? []
      let productId = (call.arguments as? [String: Any])?["id"] as? String
      Task {
        switch call.method {
        case "products":
          do {
            let products = try await Product.products(for: ids)
            result(products.map { ["id": $0.id, "displayPrice": $0.displayPrice, "price": ($0.price as NSDecimalNumber).doubleValue] })
          } catch {
            result(FlutterError(code: "products", message: error.localizedDescription, details: nil))
          }
        case "purchase":
          guard let productId = productId else {
            result(FlutterError(code: "args", message: "id manquant", details: nil))
            return
          }
          do {
            guard let product = try await Product.products(for: [productId]).first else {
              result(FlutterError(code: "unknown_product", message: productId, details: nil))
              return
            }
            switch try await product.purchase() {
            case .success(let verification):
              let jws = verification.jwsRepresentation
              if case .verified(let transaction) = verification {
                await transaction.finish()
              }
              result(["status": "purchased", "signed": jws])
            case .pending:
              result(["status": "pending"])
            case .userCancelled:
              result(["status": "cancelled"])
            @unknown default:
              result(["status": "cancelled"])
            }
          } catch {
            result(FlutterError(code: "purchase", message: error.localizedDescription, details: nil))
          }
        case "restore":
          do {
            try await AppStore.sync()
            var signed: [String] = []
            for await entitlement in Transaction.currentEntitlements {
              signed.append(entitlement.jwsRepresentation)
            }
            result(signed)
          } catch {
            result(FlutterError(code: "restore", message: error.localizedDescription, details: nil))
          }
        default:
          result(FlutterMethodNotImplemented)
        }
      }
    }
  }
}
