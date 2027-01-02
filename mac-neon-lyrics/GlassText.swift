import SwiftUI
import CoreText

/// The outlines of wrapped, centred text in SF Pro, so glass can be cut to the letters themselves.
struct TextShape: Shape {
    let text: String
    let font: NSFont

    private var attributed: NSAttributedString {
        let style = NSMutableParagraphStyle()
        style.alignment = .center
        return NSAttributedString(string: text, attributes: [
            .font: font,
            .paragraphStyle: style,
        ])
    }

    func sizeThatFits(_ proposal: ProposedViewSize) -> CGSize {
        let width = proposal.replacingUnspecifiedDimensions(by: CGSize(width: 800, height: 400)).width
        let setter = CTFramesetterCreateWithAttributedString(attributed)
        let fit = CTFramesetterSuggestFrameSizeWithConstraints(
            setter, CFRange(), nil, CGSize(width: width, height: .greatestFiniteMagnitude), nil)
        return CGSize(width: width, height: ceil(fit.height) + font.pointSize * 0.25)
    }

    func path(in rect: CGRect) -> Path {
        let setter = CTFramesetterCreateWithAttributedString(attributed)
        let box = CGPath(rect: CGRect(origin: .zero, size: rect.size), transform: nil)
        let frame = CTFramesetterCreateFrame(setter, CFRange(), box, nil)
        let lines = CTFrameGetLines(frame) as! [CTLine]
        var origins = [CGPoint](repeating: .zero, count: lines.count)
        CTFrameGetLineOrigins(frame, CFRange(), &origins)

        let letters = CGMutablePath()
        for (line, origin) in zip(lines, origins) {
            for run in CTLineGetGlyphRuns(line) as! [CTRun] {
                let attributes = CTRunGetAttributes(run) as NSDictionary
                let font = attributes[kCTFontAttributeName as String] as! CTFont
                for index in 0..<CTRunGetGlyphCount(run) {
                    var glyph = CGGlyph()
                    var point = CGPoint.zero
                    CTRunGetGlyphs(run, CFRange(location: index, length: 1), &glyph)
                    CTRunGetPositions(run, CFRange(location: index, length: 1), &point)
                    // Core Text counts upwards, SwiftUI counts downwards.
                    let move = CGAffineTransform(a: 1, b: 0, c: 0, d: -1,
                                                 tx: rect.minX + origin.x + point.x,
                                                 ty: rect.maxY - origin.y - point.y)
                    if let outline = CTFontCreatePathForGlyph(font, glyph, nil) {
                        letters.addPath(outline, transform: move)
                    }
                }
            }
        }
        return Path(letters)
    }
}

struct GlassText: View {
    let text: String
    let color: Color
    var face: Face = .sanFrancisco
    var size: CGFloat = 52

    var body: some View {
        let shape = TextShape(text: text, font: face.font(size: size))
        shape
            .fill(LinearGradient(colors: [.white.opacity(0.55), color.opacity(0.5)],
                                 startPoint: .top, endPoint: .bottom))
            .glassEffect(.regular.tint(color.opacity(0.65)), in: shape)
            .accessibilityElement()
            .accessibilityLabel(text)
    }
}
