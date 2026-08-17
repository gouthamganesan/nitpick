import SwiftUI

struct MenuContent: View {
    var body: some View {
        Text(statusLine)

        Divider()

        // Not SettingsLink. Nitpick is an accessory app (LSUIElement), so it is never
        // the active app, and the Settings window opens behind whatever the user is
        // looking at — which reads as the menu item doing nothing at all. Activating
        // first is what makes it appear.
        Button("Settings…") {
            openSettings()
        }
        .keyboardShortcut(",", modifiers: .command)

        Divider()

        Button("Quit Nitpick") {
            NSApplication.shared.terminate(nil)
        }
        .keyboardShortcut("q", modifiers: .command)
    }

    private func openSettings() {
        SettingsWindowController.shared.show()
    }

    /// Lead with whatever is actually blocking, because that is the only reason
    /// anyone opens this menu.
    private var statusLine: String {
        guard Permissions.hasAccessibility else { return "Accessibility not granted" }
        let model = Permissions.modelState
        return model == .ready ? "Ready" : "Apple Intelligence: \(model.label)"
    }
}
