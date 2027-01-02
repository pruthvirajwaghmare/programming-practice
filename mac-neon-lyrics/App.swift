import SwiftUI

@main
enum Main {
    static func main() {
        if CommandLine.arguments.contains("--selftest") {
            let lines = Lyrics.parse("[ar:x]\n[00:10.50][01:00.00] two\n[00:05.00]one\n")
            let ok = lines.map(\.time) == [5, 10.5, 60] && lines.map(\.text) == ["one", "two", "two"]
            print(ok ? "selftest passed" : "selftest FAILED")
            exit(ok ? 0 : 1)
        }
        NeonLyricsApp.main()
    }
}

struct NeonLyricsApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .windowStyle(.hiddenTitleBar)
    }
}

private let neon: [Color] = [
    Color(red: 0.0, green: 0.95, blue: 1.0),
    Color(red: 1.0, green: 0.18, blue: 0.75),
    Color(red: 0.55, green: 1.0, blue: 0.2),
    Color(red: 0.7, green: 0.4, blue: 1.0),
    Color(red: 1.0, green: 0.8, blue: 0.1),
]

struct ContentView: View {
    @StateObject private var player = PlayerModel()

    var body: some View {
        ZStack {
            background
            RainView()
            VStack {
                header
                Spacer()
                lyrics
                Spacer()
                controls
            }
            .padding(32)
        }
        .frame(minWidth: 720, minHeight: 520)
        .preferredColorScheme(.dark)
        .task { await player.run() }
    }

    private var background: some View {
        GeometryReader { proxy in
            ZStack {
                LinearGradient(colors: [.indigo, .black, .purple], startPoint: .topLeading, endPoint: .bottomTrailing)
                if let artwork = player.artwork {
                    Image(nsImage: artwork)
                        .resizable()
                        .scaledToFill()
                        .frame(width: proxy.size.width, height: proxy.size.height)
                        .blur(radius: 50, opaque: true)
                }
                Color.black.opacity(0.45)
            }
            .clipped()
        }
        .ignoresSafeArea()
    }

    private var header: some View {
        VStack(spacing: 4) {
            Text(player.title.isEmpty ? "Neon Lyrics" : player.title).font(.title2.bold())
            Text(player.artist).font(.headline).foregroundStyle(.secondary)
        }
    }

    private var lyrics: some View {
        TimelineView(.periodic(from: .now, by: 0.1)) { timeline in
            if player.lines.isEmpty {
                GlassText(text: player.message, color: neon[0])
            } else if player.synced {
                syncedLyrics(at: player.position(at: timeline.date))
            } else {
                ScrollView {
                    Text(player.lines.map(\.text).joined(separator: "\n"))
                        .font(.title.weight(.semibold))
                        .multilineTextAlignment(.center)
                        .foregroundStyle(neon[0])
                        .shadow(color: neon[0], radius: 8)
                        .frame(maxWidth: .infinity)
                }
            }
        }
    }

    private func syncedLyrics(at time: Double) -> some View {
        let index = player.lines.lastIndex { $0.time <= time } ?? -1
        return VStack(spacing: 22) {
            side(index - 1)
            GlassText(text: index < 0 ? "♪" : player.lines[index].text,
                      color: neon[max(index, 0) % neon.count])
                .id(index)
                .transition(.asymmetric(
                    insertion: .move(edge: .bottom).combined(with: .opacity).combined(with: .scale(scale: 0.8)),
                    removal: .move(edge: .top).combined(with: .opacity)))
            side(index + 1)
        }
        .animation(.spring(duration: 0.5), value: index)
    }

    private func side(_ index: Int) -> some View {
        Text(player.lines.indices.contains(index) ? player.lines[index].text : " ")
            .font(.title2.weight(.semibold))
            .foregroundStyle(.white.opacity(0.4))
            .multilineTextAlignment(.center)
    }

    private var controls: some View {
        GlassEffectContainer {
            HStack(spacing: 14) {
                button("backward.fill", "Previous") { player.command("previous track") }
                button(player.isPlaying ? "pause.fill" : "play.fill", "Play or pause") { player.command("playpause") }
                    .keyboardShortcut(.space, modifiers: [])
                button("forward.fill", "Next") { player.command("next track") }
            }
        }
    }

    private func button(_ icon: String, _ label: String, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Image(systemName: icon).font(.title2).frame(width: 36, height: 28)
        }
        .buttonStyle(.glass)
        .accessibilityLabel(label)
    }
}
