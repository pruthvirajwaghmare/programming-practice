import AppKit

enum Source: String, CaseIterable {
    case music = "Music"
    case spotify = "Spotify"

    var bundleID: String { self == .music ? "com.apple.Music" : "com.spotify.client" }
}

@MainActor
final class PlayerModel: ObservableObject {
    @Published var title = ""
    @Published var artist = ""
    @Published var artwork: NSImage? {
        didSet { palette = artwork.map(Palette.from) ?? Palette.fallback }
    }
    @Published var palette = Palette.fallback
    @Published var lines: [LyricLine] = []
    @Published var synced = false
    @Published var isPlaying = false
    @Published var message = "Play a song in Apple Music or Spotify"

    private var source: Source?
    private var trackKey = ""
    private var duration = 0.0
    private var position = 0.0
    private var readAt = Date()

    /// Playback position, estimated between the once-a-second readings.
    func position(at date: Date) -> Double {
        isPlaying ? position + date.timeIntervalSince(readAt) : position
    }

    func run() async {
        while !Task.isCancelled {
            poll()
            try? await Task.sleep(nanoseconds: 1_000_000_000)
        }
    }

    func command(_ verb: String) {
        guard let source else { return }
        _ = execute("tell application \"\(source.rawValue)\" to \(verb)")
        poll()
    }

    private func execute(_ text: String) -> NSAppleEventDescriptor? {
        var error: NSDictionary?
        let result = NSAppleScript(source: text)?.executeAndReturnError(&error)
        if let error {
            if error[NSAppleScript.errorNumber] as? Int == -1743 {
                message = "Allow access in System Settings > Privacy & Security > Automation"
            }
            return nil
        }
        return result
    }

    private func read(_ source: Source) -> [NSAppleEventDescriptor]? {
        // Never launch a player that is not already open.
        guard !NSRunningApplication.runningApplications(withBundleIdentifier: source.bundleID).isEmpty else { return nil }
        let script = """
        tell application "\(source.rawValue)"
            if player state is stopped then return {}
            set t to current track
            return {name of t, artist of t, duration of t, player position, (player state is playing)}
        end tell
        """
        guard let result = execute(script), result.numberOfItems == 5 else { return nil }
        return (1...5).compactMap { result.atIndex($0) }
    }

    private func poll() {
        var found: (Source, [NSAppleEventDescriptor])?
        for candidate in Source.allCases {
            guard let values = read(candidate) else { continue }
            if values[4].booleanValue { found = (candidate, values); break }
            if found == nil { found = (candidate, values) }
        }
        guard let (newSource, values) = found else {
            isPlaying = false
            return
        }
        source = newSource
        title = values[0].stringValue ?? ""
        artist = values[1].stringValue ?? ""
        // Spotify reports milliseconds, Music reports seconds.
        duration = values[2].doubleValue / (newSource == .spotify ? 1000 : 1)
        position = values[3].doubleValue
        isPlaying = values[4].booleanValue
        readAt = Date()

        let key = "\(newSource.rawValue)|\(title)|\(artist)"
        if key != trackKey {
            trackKey = key
            lines = []
            artwork = nil
            message = "Finding lyrics…"
            loadArtwork(newSource, key: key)
            loadLyrics(key: key)
        }
    }

    private func loadLyrics(key: String) {
        let (title, artist, duration) = (title, artist, duration)
        Task {
            do {
                let (found, isSynced) = try await Lyrics.fetch(title: title, artist: artist, duration: duration)
                guard key == trackKey else { return }
                lines = found
                synced = isSynced
                message = found.isEmpty ? "No lyrics found for this song" : ""
            } catch {
                guard key == trackKey else { return }
                message = "Could not reach the lyrics service"
            }
        }
    }

    private func loadArtwork(_ source: Source, key: String) {
        if source == .music {
            let script = "tell application \"Music\" to get data of artwork 1 of current track"
            if let data = execute(script)?.data { artwork = NSImage(data: data) }
            return
        }
        let script = "tell application \"Spotify\" to get artwork url of current track"
        guard let text = execute(script)?.stringValue, let url = URL(string: text) else { return }
        Task {
            guard let (data, _) = try? await URLSession.shared.data(from: url), key == trackKey else { return }
            artwork = NSImage(data: data)
        }
    }
}
