import Foundation

/// Des données fictives pour les captures du simulateur, en DEBUG
/// seulement : `xcrun simctl launch … com.pokou.pokou.watchkitapp
/// -PokouDemo list|chat|reply|call|unreachable`. Jamais dans une version
/// publiée.
enum DemoData {
  struct Request {
    let screen: String
    let snapshot: String
    let reachable: Bool
  }

  static var requested: Request? {
    #if DEBUG
      guard let screen = UserDefaults.standard.string(forKey: "PokouDemo") else { return nil }
      let now = Int64(Date().timeIntervalSince1970 * 1000)
      let minute: Int64 = 60_000
      let call =
        screen == "call" ? #","call":{"id":"room-1","n":"Awa Koné","video":false}"# : ""
      let json = """
        {"v":1,"at":\(now),"preview":true,
        "replies":["J'arrive","Oui","Non","Je te réponds plus tard","Merci !","Appelle-moi"],
        "chats":[
        {"k":"contact:2","n":"Awa Koné","i":"AK","g":false,"t":"On se retrouve au marché ?","me":false,"ts":\(now - 2 * minute),"u":2,"m":false},
        {"k":"group:7","n":"Famille Traoré","i":"FT","g":true,"t":"📷 Photo","s":"Mariam","me":false,"ts":\(now - 25 * minute),"u":5,"m":false},
        {"k":"contact:5","n":"Kofi Mensah","i":"KM","g":false,"t":"🎤 Message vocal","me":false,"ts":\(now - 80 * minute),"u":0,"m":false},
        {"k":"contact:9","n":"Fatou Diallo","i":"FD","g":false,"t":"Merci pour hier !","me":true,"ts":\(now - 300 * minute),"u":0,"m":false}
        ],
        "threads":{"contact:2":[
        {"id":"m1","me":false,"s":"Awa Koné","t":"Bonjour ! Tu es libre cet après-midi ?","ts":\(now - 30 * minute)},
        {"id":"m2","me":true,"s":"Moi","t":"Oui, après 15 h","ts":\(now - 28 * minute)},
        {"id":"m3","me":false,"s":"Awa Koné","t":"📷 Photo","ts":\(now - 5 * minute)},
        {"id":"m4","me":false,"s":"Awa Koné","t":"On se retrouve au marché ?","ts":\(now - 2 * minute)}
        ]}\(call)}
        """
      return Request(screen: screen, snapshot: json, reachable: screen != "unreachable")
    #else
      return nil
    #endif
  }
}
