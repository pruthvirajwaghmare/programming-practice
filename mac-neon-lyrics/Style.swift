import SwiftUI

/// What a lyric line is about, guessed from English keywords.
enum Mood: CaseIterable {
    case love, sad, energy, night

    private var words: Set<String> {
        switch self {
        case .love: return ["love", "heart", "kiss", "baby", "darling", "forever"]
        case .sad: return ["cry", "tears", "alone", "goodbye", "lost", "pain", "sorry", "rain"]
        case .energy: return ["dance", "fire", "party", "run", "jump", "alive", "wild"]
        case .night: return ["night", "moon", "stars", "dream", "dark", "sleep", "sky"]
        }
    }

    static func of(_ text: String) -> Mood? {
        let found = Set(text.lowercased().split { !$0.isLetter }.map(String.init))
        return allCases.first { !$0.words.isDisjoint(with: found) }
    }

    var color: NSColor {
        switch self {
        case .love: return NSColor(srgbRed: 1.0, green: 0.4, blue: 0.62, alpha: 1)
        case .sad: return NSColor(srgbRed: 0.4, green: 0.65, blue: 1.0, alpha: 1)
        case .energy: return NSColor(srgbRed: 1.0, green: 0.55, blue: 0.2, alpha: 1)
        case .night: return NSColor(srgbRed: 0.65, green: 0.5, blue: 1.0, alpha: 1)
        }
    }

    var face: Face {
        switch self {
        case .love: return .script
        case .sad: return .newYork
        case .energy: return .futura
        case .night: return .didot
        }
    }
}

/// Fonts that ship with macOS.
enum Face: CaseIterable {
    case sanFrancisco, newYork, rounded, avenir, didot, futura, baskerville, script

    func font(size: CGFloat) -> NSFont {
        let system = NSFont.systemFont(ofSize: size, weight: .heavy)
        func design(_ design: NSFontDescriptor.SystemDesign) -> NSFont {
            system.fontDescriptor.withDesign(design).flatMap { NSFont(descriptor: $0, size: size) } ?? system
        }
        switch self {
        case .sanFrancisco: return system
        case .newYork: return design(.serif)
        case .rounded: return design(.rounded)
        case .avenir: return NSFont(name: "AvenirNext-Heavy", size: size) ?? system
        case .didot: return NSFont(name: "Didot-Bold", size: size) ?? system
        case .futura: return NSFont(name: "Futura-Bold", size: size) ?? system
        case .baskerville: return NSFont(name: "Baskerville-BoldItalic", size: size) ?? system
        case .script: return NSFont(name: "SnellRoundhand-Black", size: size * 1.2) ?? system
        }
    }
}

enum Palette {
    static let fallback: [NSColor] = [
        NSColor(srgbRed: 0.75, green: 0.9, blue: 1.0, alpha: 1),
        NSColor(srgbRed: 1.0, green: 0.8, blue: 0.9, alpha: 1),
        NSColor(srgbRed: 0.85, green: 0.8, blue: 1.0, alpha: 1),
    ]

    /// The three strongest hues of the album art, brightened so they read on a dark background.
    static func from(_ image: NSImage) -> [NSColor] {
        let side = 32
        guard let cg = image.cgImage(forProposedRect: nil, context: nil, hints: nil),
              let context = CGContext(data: nil, width: side, height: side, bitsPerComponent: 8,
                                      bytesPerRow: side * 4, space: CGColorSpaceCreateDeviceRGB(),
                                      bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue)
        else { return fallback }
        context.draw(cg, in: CGRect(x: 0, y: 0, width: side, height: side))
        guard let data = context.data else { return fallback }
        let pixels = data.bindMemory(to: UInt8.self, capacity: side * side * 4)

        var weights = [Double](repeating: 0, count: 12)
        var strength = [Double](repeating: 0, count: 12)
        for i in 0..<(side * side) {
            let color = NSColor(deviceRed: CGFloat(pixels[i * 4]) / 255, green: CGFloat(pixels[i * 4 + 1]) / 255,
                                blue: CGFloat(pixels[i * 4 + 2]) / 255, alpha: 1)
            let saturation = Double(color.saturationComponent)
            let weight = saturation * Double(color.brightnessComponent)
            guard weight > 0.12 else { continue }
            let bucket = Int(color.hueComponent * 12) % 12
            weights[bucket] += weight
            strength[bucket] += weight * saturation
        }
        let best = weights.indices.filter { weights[$0] > 2 }.sorted { weights[$0] > weights[$1] }.prefix(3)
        let colors = best.map { bucket in
            NSColor(hue: (CGFloat(bucket) + 0.5) / 12,
                    saturation: CGFloat(min(0.7, strength[bucket] / weights[bucket])),
                    brightness: 1, alpha: 1)
        }
        return colors.isEmpty ? fallback : colors
    }
}
