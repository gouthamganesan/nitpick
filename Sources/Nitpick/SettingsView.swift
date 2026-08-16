import SwiftUI

struct SettingsView: View {
    @State private var hasAccessibility = Permissions.hasAccessibility
    @State private var modelState = Permissions.modelState

    var body: some View {
        Form {
            Section("Permissions") {
                LabeledContent("Accessibility") {
                    StatusText(ok: hasAccessibility,
                               text: hasAccessibility ? "Granted" : "Not granted")
                }
                if !hasAccessibility {
                    HStack {
                        Button("Ask for permission") {
                            Permissions.requestAccessibility()
                        }
                        Button("Open System Settings") {
                            Permissions.openAccessibilitySettings()
                        }
                    }
                    Text("macOS shows its prompt only once per app. If nothing appears, use System Settings.")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }

                LabeledContent("Apple Intelligence") {
                    StatusText(ok: modelState == .ready, text: modelState.label)
                }
                if modelState.isFixableInSettings {
                    Button("Open Apple Intelligence settings") {
                        Permissions.openAppleIntelligenceSettings()
                    }
                    Text("No app can switch this on for you. First enable downloads several GB.")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
            }

            Section("About") {
                LabeledContent("Version", value: Self.version)
                LabeledContent("Bundle identifier", value: Bundle.main.bundleIdentifier ?? "unknown")
            }
        }
        .formStyle(.grouped)
        .frame(width: 460)
        .onAppear(perform: refresh)
        .onReceive(NotificationCenter.default.publisher(
            for: NSApplication.didBecomeActiveNotification)) { _ in
            refresh()
        }
    }

    private func refresh() {
        hasAccessibility = Permissions.hasAccessibility
        modelState = Permissions.modelState
    }

    private static var version: String {
        let short = Bundle.main.object(forInfoDictionaryKey: "CFBundleShortVersionString") as? String
        let build = Bundle.main.object(forInfoDictionaryKey: "CFBundleVersion") as? String
        return "\(short ?? "?") (\(build ?? "?"))"
    }
}

private struct StatusText: View {
    let ok: Bool
    let text: String

    var body: some View {
        Label(text, systemImage: ok ? "checkmark.circle.fill" : "exclamationmark.circle.fill")
            .foregroundStyle(ok ? Color.green : Color.orange)
            .labelStyle(.titleAndIcon)
    }
}
