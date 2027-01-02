import SwiftUI

@main
enum Main {
    static func main() {
        if CommandLine.arguments.contains("--selftest") {
            let lines = Lyrics.parse("[ar:x]\n[00:10.50][01:00.00] two\n[00:05.00]one\n")
            let ok = lines.map(\.time) == [5, 10.5, 60] && lines.map(\.text) == ["one", "two", "two"]
            let moodOK = Mood.of("I love you") == .love && Mood.of("glove") == nil
            print(ok && moodOK ? "selftest passed" : "selftest FAILED")
            exit(ok && moodOK ? 0 : 1)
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

struct ContentView: View {
    @StateObject private var player = PlayerModel()
    @StateObject private var saver = IdleSaver()
    @AppStorage("idleSaver") private var saverEnabled = false
    @State private var window: NSWindow?

    private let ticker = Timer.publish(every: 1, on: .main, in: .common).autoconnect()

    /// A colour from the album art, pulled towards the mood of the line.
    private func color(_ index: Int, _ text: String) -> Color {
        let base = player.palette[max(index, 0) % player.palette.count]
        guard let mood = Mood.of(text) else { return Color(nsColor: base) }
        return Color(nsColor: base.blended(withFraction: 0.6, of: mood.color) ?? base)
    }

    /// The mood picks the font; otherwise each song starts at its own place in the list.
    private func face(_ index: Int, _ text: String) -> Face {
        if let mood = Mood.of(text) { return mood.face }
        let start = player.title.unicodeScalars.reduce(0) { $0 + Int($1.value) }
        return Face.allCases[(start + max(index, 0)) % Face.allCases.count]
    }

    private var clock: some View {
        TimelineView(.periodic(from: .now, by: 1)) { timeline in
            VStack(spacing: 2) {
                Text(timeline.date, format: .dateTime.weekday(.wide).day().month(.wide))
                    .font(.title3.weight(.medium))
                    .foregroundStyle(.white.opacity(0.8))
                GlassText(text: timeline.date.formatted(date: .omitted, time: .shortened),
                          color: Color(nsColor: player.palette[0]), face: .rounded, size: 80)
            }
        }
    }

    var body: some View {
        ZStack {
            background
            RainView()
            VStack {
                clock
                header
                Spacer()
                lyrics
                Spacer()
                if !saver.active { controls }
            }
            .padding(32)
        }
        .frame(minWidth: 720, minHeight: 640)
        .preferredColorScheme(.dark)
        .background(WindowReader { window = $0 })
        .task { await player.run() }
        .onReceive(ticker) { _ in
            saver.update(enabled: saverEnabled, playing: player.isPlaying, window: window)
        }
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
                GlassText(text: player.message, color: Color(nsColor: player.palette[0]), size: 34)
            } else if player.synced {
                syncedLyrics(at: player.position(at: timeline.date))
            } else {
                ScrollView {
                    Text(player.lines.map(\.text).joined(separator: "\n"))
                        .font(Font(Face.newYork.font(size: 26)))
                        .multilineTextAlignment(.center)
                        .foregroundStyle(Color(nsColor: player.palette[0]))
                        .frame(maxWidth: .infinity)
                }
            }
        }
    }

    private func syncedLyrics(at time: Double) -> some View {
        let index = player.lines.lastIndex { $0.time <= time } ?? -1
        return VStack(spacing: 22) {
            side(index - 1)
            let text = index < 0 ? "♪" : player.lines[index].text
            GlassText(text: text, color: color(index, text), face: face(index, text))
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
            .font(Font(Face.avenir.font(size: 20)))
            .foregroundStyle(Color(nsColor: player.palette[0]).opacity(0.5))
            .multilineTextAlignment(.center)
    }

    private var controls: some View {
        GlassEffectContainer {
            HStack(spacing: 14) {
                button("backward.fill", "Previous") { player.command("previous track") }
                button(player.isPlaying ? "pause.fill" : "play.fill", "Play or pause") { player.command("playpause") }
                    .keyboardShortcut(.space, modifiers: [])
                button("forward.fill", "Next") { player.command("next track") }
                Toggle("Idle screen", isOn: $saverEnabled)
                    .toggleStyle(.button)
                    .buttonStyle(.glass)
                    .help("Go full screen after 2 idle minutes while music plays")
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
