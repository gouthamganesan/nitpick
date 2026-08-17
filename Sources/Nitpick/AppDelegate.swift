import AppKit

@MainActor
final class AppDelegate: NSObject, NSApplicationDelegate, ObservableObject {

    enum Status {
        case idle
        case notReady
        case working
        case failed

        var symbolName: String {
            switch self {
            case .idle: "text.badge.checkmark"
            case .notReady: "exclamationmark.triangle"
            case .working: "ellipsis.circle"
            case .failed: "xmark.circle"
            }
        }
    }

    @Published private(set) var status: Status = .idle

    private let pipeline = CorrectionPipeline()
    private lazy var hotkey: HotkeyMonitor = {
        let monitor = HotkeyMonitor { [weak self] in
            Task { @MainActor in await self?.pipeline.run() }
        }
        monitor.onKeystroke = { [weak self] in
            self?.pipeline.handleKeystroke()
        }
        return monitor
    }()

    func applicationDidFinishLaunching(_ notification: Notification) {
        pipeline.onStatusChange = { [weak self] newStatus in
            self?.status = newStatus
        }

        Log.app.notice("""
            launched, accessibility \(Permissions.hasAccessibility, privacy: .public), \
            model \(Permissions.modelState.label, privacy: .public)
            """)

        refreshReadiness()
        startHotkeyIfPermitted()

        // Loads the model into the process so the first correction is not the one that
        // pays the 1281ms cold-start cost.
        pipeline.prewarm()

        // Accessibility and Apple Intelligence are both changed in System Settings,
        // outside our process, with no notification when they flip. Re-checking on app
        // switch is the cheap way to notice the user came back from granting one.
        NSWorkspace.shared.notificationCenter.addObserver(
            forName: NSWorkspace.didActivateApplicationNotification,
            object: nil,
            queue: .main
        ) { [weak self] _ in
            Task { @MainActor in
                self?.refreshReadiness()
                self?.startHotkeyIfPermitted()
            }
        }
    }

    func applicationWillTerminate(_ notification: Notification) {
        hotkey.stop()
    }

    /// Safe to call repeatedly. The monitor ignores a second start, which lets this
    /// double as "did the user just grant Accessibility while we were running".
    private func startHotkeyIfPermitted() {
        guard Permissions.hasAccessibility else { return }
        if hotkey.start() {
            pipeline.prewarm()
        }
    }

    private func refreshReadiness() {
        // Never stomp on a correction that is mid-flight.
        guard status != .working else { return }
        status = Permissions.isReady ? .idle : .notReady
    }
}
