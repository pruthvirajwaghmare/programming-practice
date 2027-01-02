import SwiftUI

/// Goes full screen after two idle minutes while music plays, and leaves again on any input.
/// The app has to stay open. This is not the macOS lock screen.
@MainActor
final class IdleSaver: ObservableObject {
    @Published private(set) var active = false
    private var enteredFullScreen = false
    private var activity: NSObjectProtocol?

    func update(enabled: Bool, playing: Bool, window: NSWindow?) {
        let idle = CGEventSource.secondsSinceLastEventType(
            .combinedSessionState, eventType: CGEventType(rawValue: ~0)!)

        // Keep the display awake only while there is something to show.
        if enabled && playing && activity == nil {
            activity = ProcessInfo.processInfo.beginActivity(
                options: .idleDisplaySleepDisabled, reason: "Showing lyrics")
        } else if !(enabled && playing), let current = activity {
            ProcessInfo.processInfo.endActivity(current)
            activity = nil
        }

        guard let window else { return }
        if !active && enabled && playing && idle > 120 {
            active = true
            window.orderFrontRegardless()
            if !window.styleMask.contains(.fullScreen) {
                window.toggleFullScreen(nil)
                enteredFullScreen = true
            }
            NSCursor.setHiddenUntilMouseMoves(true)
        } else if active && (idle < 2 || !enabled) {
            active = false
            if enteredFullScreen && window.styleMask.contains(.fullScreen) {
                window.toggleFullScreen(nil)
            }
            enteredFullScreen = false
        }
    }
}

/// Hands the SwiftUI view its window.
struct WindowReader: NSViewRepresentable {
    let found: (NSWindow?) -> Void

    func makeNSView(context: Context) -> NSView {
        let view = NSView()
        DispatchQueue.main.async { found(view.window) }
        return view
    }

    func updateNSView(_ view: NSView, context: Context) {}
}
