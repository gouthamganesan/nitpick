import CoreGraphics
import Foundation

/// Posts synthetic keystrokes straight to one process.
///
/// BUILD-56 measured Raycast doing this rather than posting to the session, and the
/// reasoning holds up: a session-level event passes through every other app's event
/// tap on its way to the target, so it can trip someone else's global hotkey or be
/// swallowed by a tap ahead of ours. Posting to the pid avoids both.
enum KeyPoster {

    enum Key: CGKeyCode {
        case a = 0
        case c = 8
        case v = 9
    }

    /// Sends Command + `key` to `pid`.
    ///
    /// Flags are set explicitly rather than inherited. The user has usually just
    /// finished a double-tap and may still be physically holding shift, and an
    /// inherited Shift+Cmd+A means something quite different from Cmd+A.
    static func postCommand(_ key: Key, to pid: pid_t) {
        guard let source = CGEventSource(stateID: .privateState),
              let down = CGEvent(keyboardEventSource: source, virtualKey: key.rawValue, keyDown: true),
              let up = CGEvent(keyboardEventSource: source, virtualKey: key.rawValue, keyDown: false)
        else { return }

        down.flags = .maskCommand
        up.flags = .maskCommand
        down.postToPid(pid)
        up.postToPid(pid)
    }
}
