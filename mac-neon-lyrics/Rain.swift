import SwiftUI

/// Falling streaks plus droplets that slide slowly down the window.
struct RainView: View {
    private func noise(_ index: Int, _ salt: Double) -> Double {
        let value = sin(Double(index) * 12.9898 + salt * 78.233) * 43758.5453
        return value - value.rounded(.down)
    }

    var body: some View {
        TimelineView(.animation) { timeline in
            Canvas { context, size in
                let time = timeline.date.timeIntervalSinceReferenceDate

                for i in 0..<120 {
                    let speed = 500 + 500 * noise(i, 1)
                    let y = (time * speed + noise(i, 2) * 2000).truncatingRemainder(dividingBy: size.height + 60) - 30
                    let x = noise(i, 3) * size.width
                    var streak = Path()
                    streak.move(to: CGPoint(x: x, y: y))
                    streak.addLine(to: CGPoint(x: x - 2, y: y + 14 + 12 * noise(i, 4)))
                    context.stroke(streak, with: .color(.white.opacity(0.08 + 0.12 * noise(i, 5))), lineWidth: 1)
                }

                for i in 0..<70 {
                    let radius = 2 + 6 * noise(i, 6)
                    let slide = time * (1 + 14 * noise(i, 7) * noise(i, 8))
                    let y = (noise(i, 9) * size.height + slide).truncatingRemainder(dividingBy: size.height + 20) - 10
                    let x = noise(i, 10) * size.width
                    let drop = CGRect(x: x, y: y, width: radius * 1.6, height: radius * 2.1)
                    context.fill(Path(ellipseIn: drop), with: .linearGradient(
                        Gradient(colors: [.black.opacity(0.35), .white.opacity(0.22)]),
                        startPoint: CGPoint(x: drop.midX, y: drop.minY),
                        endPoint: CGPoint(x: drop.midX, y: drop.maxY)))
                    let shine = CGRect(x: x + radius * 0.35, y: y + radius * 0.35,
                                       width: radius * 0.4, height: radius * 0.4)
                    context.fill(Path(ellipseIn: shine), with: .color(.white.opacity(0.8)))
                }
            }
        }
        .allowsHitTesting(false)
    }
}
