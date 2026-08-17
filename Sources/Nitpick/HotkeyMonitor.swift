import AppKit
import CoreGraphics

/// Watches for a double-tap of the right shift key.
///
/// The tap is listen-only, which is not a detail. A tap that can alter events would
/// sit in the path of every keystroke on the system, and a bug in it would break
/// typing everywhere. Listen-only means the worst case is that Nitpick misses a
/// gesture.
@MainActor
final class HotkeyMonitor {

    /// Maximum gap between the two key-downs.
    ///
    /// BUILD-56 measured Goutham's natural double-tap at 121ms and 137ms, so 300ms is
    /// comfortable. Tighten before loosening: a long window makes two deliberate
    /// separate shifts read as a gesture.
    var window: Duration = .milliseconds(300)

    private var tap: CFMachPort?
    private var source: CFRunLoopSource?
    private var lastShiftDown: ContinuousClock.Instant?
    private let onTrigger: () -> Void

    /// Fired on any ordinary keystroke. Used to clear the feedback panel the instant
    /// the user carries on typing, which is what keeps it from ever being in the way.
    /// Reuses the tap we already hold rather than adding a second monitor, because a
    /// background utility should not cost two event taps to do one job.
    var onKeystroke: (() -> Void)?

    /// Right shift, as opposed to keycode 56 for the left one.
    private static let rightShiftKeycode: Int64 = 60

    /// Device-specific right shift bit. `.maskShift` is set for either shift key, so
    /// it cannot tell us which one the user pressed.
    private static let rightShiftDeviceMask: UInt64 = 0x0000_0004

    init(onTrigger: @escaping () -> Void) {
        self.onTrigger = onTrigger
    }

    @discardableResult
    func start() -> Bool {
        guard tap == nil else { return true }
        guard Permissions.hasAccessibility else {
            Log.hotkey.notice("not starting, Accessibility not granted")
            return false
        }

        let mask = (1 << CGEventType.keyDown.rawValue)
            | (1 << CGEventType.flagsChanged.rawValue)

        guard let tap = CGEvent.tapCreate(
            tap: .cgSessionEventTap,
            place: .headInsertEventTap,
            options: .listenOnly,
            eventsOfInterest: CGEventMask(mask),
            callback: { _, type, event, refcon in
                guard let refcon else { return Unmanaged.passUnretained(event) }
                // The run loop source is attached to the main run loop below, so this
                // callback is already on the main thread.
                MainActor.assumeIsolated {
                    Unmanaged<HotkeyMonitor>.fromOpaque(refcon)
                        .takeUnretainedValue()
                        .handle(type: type, event: event)
                }
                return Unmanaged.passUnretained(event)
            },
            userInfo: Unmanaged.passUnretained(self).toOpaque()
        ) else {
            Log.hotkey.error("tapCreate failed despite Accessibility being granted")
            return false
        }

        let source = CFMachPortCreateRunLoopSource(kCFAllocatorDefault, tap, 0)
        CFRunLoopAddSource(CFRunLoopGetMain(), source, .commonModes)
        CGEvent.tapEnable(tap: tap, enable: true)

        self.tap = tap
        self.source = source
        Log.hotkey.notice("event tap live, listening for double-tap right shift")
        return true
    }

    func stop() {
        if let tap {
            CGEvent.tapEnable(tap: tap, enable: false)
            CFMachPortInvalidate(tap)
        }
        if let source {
            CFRunLoopRemoveSource(CFRunLoopGetMain(), source, .commonModes)
        }
        tap = nil
        source = nil
    }

    private func handle(type: CGEventType, event: CGEvent) {
        // macOS disables taps that take too long or when the system is under load, and
        // it does so silently. Without this the app looks alive and simply stops working.
        if type == .tapDisabledByTimeout || type == .tapDisabledByUserInput {
            Log.hotkey.error("tap disabled by the system, re-enabling")
            if let tap { CGEvent.tapEnable(tap: tap, enable: true) }
            return
        }

        // Any other keystroke between the two taps means the user was typing, not
        // gesturing.
        if type == .keyDown {
            lastShiftDown = nil
            onKeystroke?()
            return
        }

        guard type == .flagsChanged,
              event.getIntegerValueField(.keyboardEventKeycode) == Self.rightShiftKeycode
        else { return }

        let isDown = (event.flags.rawValue & Self.rightShiftDeviceMask) != 0
        guard isDown else { return }

        // Ignore the gesture while another modifier is held, so Cmd+Shift and friends
        // never fire a correction.
        let otherModifiers: CGEventFlags = [.maskCommand, .maskAlternate, .maskControl]
        guard event.flags.intersection(otherModifiers).isEmpty else {
            lastShiftDown = nil
            return
        }

        let now = ContinuousClock.now
        if let previous = lastShiftDown, previous.duration(to: now) <= window {
            let gap = previous.duration(to: now)
            lastShiftDown = nil
            Log.hotkey.notice("double-tap fired, gap \(gap.milliseconds, privacy: .public)ms")
            onTrigger()
        } else {
            lastShiftDown = now
        }
    }
}
