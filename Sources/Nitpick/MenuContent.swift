import SwiftUI

struct MenuContent: View {
    var body: some View {
        Text(statusLine)

        Divider()

        SettingsLink {
            Text("Settings…")
        }
        .keyboardShortcut(",", modifiers: .command)

        Divider()

        Button("Quit Nitpick") {
            NSApplication.shared.terminate(nil)
        }
        .keyboardShortcut("q", modifiers: .command)
    }

    /// Lead with whatever is actually blocking, because that is the only reason
    /// anyone opens this menu.
    private var statusLine: String {
        guard Permissions.hasAccessibility else { return "Accessibility not granted" }
        let model = Permissions.modelState
        return model == .ready ? "Ready" : "Apple Intelligence: \(model.label)"
    }
}
