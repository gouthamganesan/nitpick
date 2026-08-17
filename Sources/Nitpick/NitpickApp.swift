import SwiftUI

@main
struct NitpickApp: App {
    @NSApplicationDelegateAdaptor(AppDelegate.self) private var delegate

    var body: some Scene {
        MenuBarExtra {
            MenuContent()
        } label: {
            Image(systemName: delegate.status.symbolName)
        }

        // No `Settings` scene. It does not create a window in an LSUIElement app;
        // see SettingsWindowController for the measurement behind that.
    }
}
