import Foundation

struct LyricLine {
    let time: Double
    let text: String
}

enum Lyrics {
    /// Parses LRC text such as "[01:02.50] words". A line may carry several time tags.
    static func parse(_ lrc: String) -> [LyricLine] {
        var result: [LyricLine] = []
        for raw in lrc.split(whereSeparator: \.isNewline) {
            var rest = Substring(raw)
            var times: [Double] = []
            while rest.hasPrefix("["), let close = rest.firstIndex(of: "]") {
                let parts = rest[rest.index(after: rest.startIndex)..<close].split(separator: ":")
                if parts.count == 2, let minutes = Double(parts[0]), let seconds = Double(parts[1]) {
                    times.append(minutes * 60 + seconds)
                }
                rest = rest[rest.index(after: close)...]
            }
            let text = rest.trimmingCharacters(in: .whitespaces)
            for time in times {
                result.append(LyricLine(time: time, text: text.isEmpty ? "♪" : text))
            }
        }
        return result.sorted { $0.time < $1.time }
    }

    private struct Record: Decodable {
        let duration: Double?
        let syncedLyrics: String?
        let plainLyrics: String?
    }

    /// Looks up lyrics on lrclib.net. Returns the lines and whether they are time-synced.
    static func fetch(title: String, artist: String, duration: Double) async throws -> ([LyricLine], Bool) {
        var components = URLComponents(string: "https://lrclib.net/api/search")!
        components.queryItems = [
            URLQueryItem(name: "track_name", value: title),
            URLQueryItem(name: "artist_name", value: artist),
        ]
        var request = URLRequest(url: components.url!)
        request.setValue("NeonLyrics/1.0 (https://github.com/pruthvirajwaghmare/programming-practice)",
                         forHTTPHeaderField: "User-Agent")
        let (data, response) = try await URLSession.shared.data(for: request)
        guard (response as? HTTPURLResponse)?.statusCode == 200 else { throw URLError(.badServerResponse) }
        let records = try JSONDecoder().decode([Record].self, from: data)

        // Synced timings only fit a recording of about the same length.
        let close = records
            .filter { abs(($0.duration ?? 0) - duration) <= 4 && !($0.syncedLyrics ?? "").isEmpty }
            .min { abs(($0.duration ?? 0) - duration) < abs(($1.duration ?? 0) - duration) }
        if let synced = close?.syncedLyrics {
            return (parse(synced), true)
        }
        let plain = records.compactMap(\.plainLyrics).first { !$0.isEmpty } ?? ""
        let lines = plain.split(whereSeparator: \.isNewline).map { LyricLine(time: 0, text: String($0)) }
        return (lines, false)
    }
}
