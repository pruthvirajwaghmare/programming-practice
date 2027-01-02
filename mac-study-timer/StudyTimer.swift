import SwiftUI

@main
struct StudyTimerApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}

struct ContentView: View {
    @State private var isBreak = false
    @State private var secondsLeft = 25 * 60
    @State private var endTime: Date?

    private let ticker = Timer.publish(every: 0.5, on: .main, in: .common).autoconnect()

    var body: some View {
        VStack(spacing: 20) {
            Text(isBreak ? "Break" : "Study")
                .font(.title)
            Text(String(format: "%02d:%02d", secondsLeft / 60, secondsLeft % 60))
                .font(.system(size: 64, weight: .bold, design: .monospaced))
            HStack {
                Button(endTime == nil ? "Start" : "Pause") { toggle() }
                    .keyboardShortcut(.space, modifiers: [])
                Button("Reset") { reset(toBreak: false) }
            }
        }
        .frame(width: 320, height: 240)
        .onReceive(ticker) { now in
            guard let end = endTime else { return }
            secondsLeft = max(0, Int(end.timeIntervalSince(now).rounded(.up)))
            if secondsLeft == 0 {
                NSSound.beep()
                reset(toBreak: !isBreak)
            }
        }
    }

    private func toggle() {
        endTime = endTime == nil ? Date().addingTimeInterval(Double(secondsLeft)) : nil
    }

    private func reset(toBreak: Bool) {
        isBreak = toBreak
        secondsLeft = (toBreak ? 5 : 25) * 60
        endTime = nil
    }
}
