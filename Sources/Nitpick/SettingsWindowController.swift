import AppKit
import SwiftUI

/// Owns the Settings window directly instead of using SwiftUI's `Settings` scene.
///
/// The scene version did not work. Driving the menu through the Accessibility API
/// showed the item being clicked and **no window being created at all**, and the app
/// never even becoming frontmost — so this was not a window sitting behind another
/// one, the scene was simply not responding. That is a known rough edge for
/// `LSUIElement` apps, which have no standard main menu for the Settings scene to
/// attach itself to.
///
/// An `NSWindow` we create and retain ourselves has no such dependency. More code,
/// but it is code whose behaviour can be tested rather than hoped for.
@MainActor
final class SettingsWindowController: NSObject, NSWindowDelegate {

    static let shared = SettingsWindowController()

    private var window: NSWindow?

    func show() {
        // An accessory app is never frontmost, so without this the window appears
        // behind whatever the user is looking at.
        NSApp.activate(ignoringOtherApps: true)

        if let window {
            window.makeKeyAndOrderFront(nil)
            window.center()
            return
        }

        let hosting = NSHostingController(rootView: SettingsView())

        // An explicit size, not the intrinsic one. A `Form` containing a `List` gives
        // the hosting controller no usable height: the first version of this window
        // opened at 460 by 32 points, which looks identical to "nothing happened".
        hosting.preferredContentSize = NSSize(width: 480, height: 620)

        let window = NSWindow(contentViewController: hosting)
        window.title = "Nitpick Settings"
        window.styleMask = [.titled, .closable, .miniaturizable, .resizable]
        window.setContentSize(NSSize(width: 480, height: 620))
        window.contentMinSize = NSSize(width: 440, height: 400)
        window.isReleasedWhenClosed = false  // we keep it and reuse it
        window.delegate = self
        window.center()
        window.makeKeyAndOrderFront(nil)

        self.window = window
        Log.app.notice("settings window opened")
    }

    /// Keep the window object around after a close so reopening is instant and the
    /// scroll position survives. Only the reference to the content is dropped when the
    /// app quits.
    func windowWillClose(_ notification: Notification) {
        NSApp.hide(nil)
    }
}
