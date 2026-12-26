import SwiftUI
import WatchKit

private let reactions = ["👍", "❤️", "😂", "😮", "😢", "🙏"]
private let replyEmojis = ["👍", "❤️", "😂", "🙏", "👌", "🔥", "🎉", "😊", "👏", "😮", "😢", "💯"]

enum Route: Hashable {
  case chat(String)
  case reply(String)
  case emoji(String)
  case react(String, String)
}

struct RootView: View {
  @EnvironmentObject private var link: PhoneLink
  @State private var path: [Route] = []

  var body: some View {
    if let call = link.snapshot?.call {
      CallView(call: call)
    } else {
      NavigationStack(path: $path) {
        ChatListView()
          .navigationDestination(for: Route.self) { route in
            switch route {
            case .chat(let key): ConversationView(key: key)
            case .reply(let key): ReplyView(key: key, path: $path)
            case .emoji(let key): EmojiPicker(emojis: replyEmojis) { emoji in
                if link.send(WatchActions.reply(key, emoji)) { confirm() }
                path.removeLast(min(2, path.count))
              }
            case .react(let key, let messageId): EmojiPicker(emojis: reactions) { emoji in
                if link.send(WatchActions.react(key, messageId, emoji)) { confirm() }
                path.removeLast()
              }
            }
          }
      }
      .onAppear {
        switch DemoData.requested?.screen {
        case "chat": path = [.chat("contact:2")]
        case "reply": path = [.chat("contact:2"), .reply("contact:2")]
        default: break
        }
      }
    }
  }
}

func confirm() { WKInterfaceDevice.current().play(.success) }

struct UnreachableBanner: View {
  var body: some View {
    VStack(spacing: 2) {
      Label("phone.unreachable", systemImage: "iphone.slash")
        .font(.footnote.weight(.semibold))
      Text("phone.unreachable.hint")
        .font(.caption2)
        .foregroundStyle(.secondary)
        .multilineTextAlignment(.center)
    }
    .frame(maxWidth: .infinity)
    .padding(8)
    .background(Color.pokouDanger.opacity(0.25), in: RoundedRectangle(cornerRadius: 12))
  }
}

struct Avatar: View {
  let chat: Chat
  private static let palette: [Color] = [
    .pokouAccent, Color(red: 0.56, green: 0.42, blue: 0.23), Color(red: 0.31, green: 0.43, blue: 0.36),
    Color(red: 0.36, green: 0.37, blue: 0.55), Color(red: 0.55, green: 0.31, blue: 0.42),
    Color(red: 0.25, green: 0.43, blue: 0.48),
  ]

  var body: some View {
    let index = abs(chat.key.unicodeScalars.reduce(0) { ($0 &* 31) &+ Int($1.value) }) % Self.palette.count
    ZStack(alignment: .topTrailing) {
      Text(chat.initials)
        .font(.system(size: 13, weight: .bold))
        .foregroundStyle(.white)
        .frame(width: 32, height: 32)
        .background(Self.palette[index], in: Circle())
      if chat.unread > 0 {
        Text(chat.unread > 9 ? "9+" : "\(chat.unread)")
          .font(.system(size: 9, weight: .bold))
          .foregroundStyle(.black)
          .frame(minWidth: 14, minHeight: 14)
          .background(Color.pokouAccentLight, in: Circle())
          .offset(x: 4, y: -4)
      }
    }
  }
}

private extension Chat {
  var key: String { k }
}

struct ChatListView: View {
  @EnvironmentObject private var link: PhoneLink

  var body: some View {
    // La couronne fait défiler la liste ; la mise en page suit la taille
    // de l'écran.
    List {
      if !link.reachable { UnreachableBanner().listRowBackground(Color.clear) }
      if let snapshot = link.snapshot {
        if snapshot.chats.isEmpty {
          Text("chats.empty").foregroundStyle(.secondary).listRowBackground(Color.clear)
        }
        ForEach(snapshot.chats) { chat in
          NavigationLink(value: Route.chat(chat.k)) {
            ChatRow(chat: chat, preview: snapshot.preview)
          }
        }
      } else {
        Text("syncing").foregroundStyle(.secondary).listRowBackground(Color.clear)
      }
    }
    .navigationTitle("chats.title")
  }
}

struct ChatRow: View {
  let chat: Chat
  let preview: Bool

  private var line: String? {
    guard preview, let text = chat.preview else { return nil }
    let format = String(localized: "sender.line")
    if chat.me { return String(format: format, String(localized: "me"), text) }
    if chat.isGroup, let sender = chat.lastSender { return String(format: format, sender, text) }
    return text
  }

  var body: some View {
    HStack(spacing: 8) {
      Avatar(chat: chat)
      VStack(alignment: .leading, spacing: 1) {
        HStack {
          Text(chat.name)
            .font(.body.weight(chat.unread > 0 ? .bold : .regular))
            .lineLimit(1)
          Spacer(minLength: 2)
          if let date = chat.date {
            Text(shortTime(date)).font(.caption2).foregroundStyle(.secondary)
          }
        }
        if let line {
          Text(line).font(.footnote).foregroundStyle(.secondary).lineLimit(1)
        }
      }
    }
    .padding(.vertical, 2)
  }
}

func shortTime(_ date: Date) -> String {
  Calendar.current.isDateInToday(date)
    ? date.formatted(date: .omitted, time: .shortened)
    : date.formatted(.dateTime.day().month(.abbreviated))
}

struct ConversationView: View {
  let key: String
  @EnvironmentObject private var link: PhoneLink

  private var chat: Chat? { link.snapshot?.chats.first { $0.k == key } }
  private var messages: [Message]? { link.snapshot?.threads[key] }

  var body: some View {
    ScrollViewReader { proxy in
      List {
        if !link.reachable { UnreachableBanner().listRowBackground(Color.clear) }
        if link.snapshot?.preview == false {
          Text("preview.off").font(.footnote).foregroundStyle(.secondary)
            .listRowBackground(Color.clear)
        } else if let messages {
          ForEach(messages) { message in
            Bubble(message: message)
              .listRowBackground(Color.clear)
              .id(message.id)
              .onTapGesture {
                guard !message.fromMe else { return }
                pathPushReact(message)
              }
          }
        } else {
          Text("loading.messages").foregroundStyle(.secondary).listRowBackground(Color.clear)
        }
        NavigationLink(value: Route.reply(key)) {
          Label("reply", systemImage: "arrowshape.turn.up.left.fill")
        }
        .listItemTint(Color.pokouAccent)
        Button {
          if link.send(WatchActions.read(key, messages?.last(where: { !$0.fromMe })?.id)) {
            confirm()
          }
        } label: {
          Label("mark.read", systemImage: "checkmark.circle")
        }
      }
      .onChange(of: messages?.count) { _, _ in
        if let last = messages?.last { proxy.scrollTo(last.id, anchor: .bottom) }
      }
      .onAppear {
        if let last = messages?.last { proxy.scrollTo(last.id, anchor: .bottom) }
      }
    }
    .navigationTitle(chat?.name ?? "")
    .navigationDestination(item: $reactTo) { message in
      EmojiPicker(emojis: reactions) { emoji in
        if link.send(WatchActions.react(key, message.id, emoji)) { confirm() }
        reactTo = nil
      }
    }
    .onAppear {
      link.send(WatchActions.open(key))
      // Ouvrir la discussion sur la montre, c'est la lire.
      if (chat?.unread ?? 0) > 0 {
        link.send(WatchActions.read(key, messages?.last(where: { !$0.fromMe })?.id))
      }
    }
    .onDisappear { link.send(WatchActions.close(key)) }
  }

  @State private var reactTo: Message?

  private func pathPushReact(_ message: Message) { reactTo = message }
}

extension Message: Hashable {
  func hash(into hasher: inout Hasher) { hasher.combine(id) }
}

struct Bubble: View {
  let message: Message

  var body: some View {
    HStack {
      if message.fromMe { Spacer(minLength: 16) }
      VStack(alignment: .leading, spacing: 2) {
        if !message.fromMe {
          Text(message.sender).font(.caption2).foregroundStyle(Color.pokouAccentLight).lineLimit(1)
        }
        Text(message.text).font(.footnote)
        Text(shortTime(message.date)).font(.system(size: 9)).foregroundStyle(.secondary)
          .frame(maxWidth: .infinity, alignment: .trailing)
      }
      .padding(.horizontal, 9)
      .padding(.vertical, 6)
      .background(
        message.fromMe ? Color.pokouBubbleMine : Color.pokouBubbleTheirs,
        in: RoundedRectangle(cornerRadius: 12))
      if !message.fromMe { Spacer(minLength: 16) }
    }
  }
}

struct ReplyView: View {
  let key: String
  @Binding var path: [Route]
  @EnvironmentObject private var link: PhoneLink

  private func send(_ text: String) {
    let trimmed = text.trimmingCharacters(in: .whitespacesAndNewlines)
    guard !trimmed.isEmpty else { return }
    if link.send(WatchActions.reply(key, trimmed)) { confirm() }
    if !path.isEmpty { path.removeLast() }
  }

  var body: some View {
    List {
      // La saisie du système : dictée, griffonnage, emoji, clavier.
      TextFieldLink(prompt: Text("reply")) {
        Label("dictate", systemImage: "mic.fill")
      } onSubmit: { text in
        send(text)
      }
      .listItemTint(Color.pokouAccent)
      NavigationLink(value: Route.emoji(key)) {
        Label("emoji", systemImage: "face.smiling")
      }
      if let replies = link.snapshot?.replies, !replies.isEmpty {
        Section("quick.replies") {
          ForEach(replies, id: \.self) { reply in
            Button(reply) { send(reply) }
          }
        }
      }
    }
    .navigationTitle("reply")
  }
}

struct EmojiPicker: View {
  let emojis: [String]
  let onPick: (String) -> Void

  var body: some View {
    ScrollView {
      LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 3), spacing: 8) {
        ForEach(emojis, id: \.self) { emoji in
          Button { onPick(emoji) } label: {
            Text(emoji).font(.title2)
          }
          .buttonStyle(.bordered)
        }
      }
    }
  }
}

struct CallView: View {
  let call: Call
  @EnvironmentObject private var link: PhoneLink

  var body: some View {
    ScrollView {
      VStack(spacing: 6) {
        Text(call.video ? LocalizedStringKey("incoming.video.call") : LocalizedStringKey("incoming.call"))
          .font(.footnote).foregroundStyle(.secondary)
        Text(call.groupName ?? call.callerName)
          .font(.title3.weight(.bold))
          .multilineTextAlignment(.center)
          .lineLimit(2)
        if call.groupName != nil {
          Text(call.callerName).font(.footnote).foregroundStyle(.secondary)
        }
        Button {
          link.send(WatchActions.answerCall(call.id))
        } label: {
          Label("answer.on.phone", systemImage: "iphone")
        }
        .tint(.pokouSuccess)
        Button(role: .destructive) {
          link.send(WatchActions.declineCall(call.id))
        } label: {
          Label("decline", systemImage: "phone.down.fill")
        }
        .tint(.pokouDanger)
      }
    }
  }
}
