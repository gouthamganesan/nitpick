import SwiftUI

struct SettingsView: View {
    @State private var hasAccessibility = Permissions.hasAccessibility
    @State private var modelState = Permissions.modelState
    @State private var feedbackCount = FeedbackStore.count
    @StateObject private var detectors = DetectorSettings.shared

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

            // Detector pipeline UI, parked until there is a pipeline to configure.
            //
            // Shipping a settings section for a feature that does not exist means the
            // window lies about what it controls, which is worse than the window being
            // short. Restore this once the detector stage is wired and there is a real
            // choice to express. `DetectorSettings` is kept for the same reason.
            //
            // Section("Detectors") {
            //     Text("Drag to reorder. The first detector to claim a span owns it, "
            //          + "so order changes behaviour, not just speed.")
            //         .font(.caption).foregroundStyle(.secondary)
            //
            //     List {
            //         ForEach(detectors.order) { detector in
            //             DetectorRow(
            //                 detector: detector,
            //                 isOn: Binding(
            //                     get: { detectors.enabled.contains(detector) },
            //                     set: { detectors.setEnabled(detector, $0) }
            //                 )
            //             )
            //         }
            //         .onMove { detectors.move(from: $0, to: $1) }
            //     }
            //     .frame(height: 132)
            //     .scrollContentBackground(.hidden)
            //
            //     Text("Deterministic rules always run first and cannot be turned off. "
            //          + "They cost 61 microseconds, cannot delete a word, and beat "
            //          + "every model prompt measured.")
            //         .font(.caption).foregroundStyle(.secondary)
            // }

            Section("Feedback") {
                LabeledContent("Stored corrections", value: "\(feedbackCount)")
                LabeledContent("File") {
                    Text(FeedbackStore.fileURL.path)
                        .font(.caption.monospaced())
                        .foregroundStyle(.secondary)
                        .textSelection(.enabled)
                        .lineLimit(2)
                        .truncationMode(.head)
                }
                HStack {
                    Button("Reveal in Finder") { FeedbackStore.revealInFinder() }
                        .disabled(feedbackCount == 0)
                    Button("Delete all", role: .destructive) {
                        FeedbackStore.deleteAll()
                        refresh()
                    }
                    .disabled(feedbackCount == 0)
                }
                Text("Only corrections you rate with a thumb are saved, and only on your Mac. Nothing is uploaded and nothing is recorded automatically.")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }

            Section("About") {
                LabeledContent("Version", value: Self.version)
                LabeledContent("Bundle identifier", value: Bundle.main.bundleIdentifier ?? "unknown")
            }
        }
        .formStyle(.grouped)
        .frame(minWidth: 440, minHeight: 400)
        .onAppear(perform: refresh)
        .onReceive(NotificationCenter.default.publisher(
            for: NSApplication.didBecomeActiveNotification)) { _ in
            refresh()
        }
    }

    private func refresh() {
        hasAccessibility = Permissions.hasAccessibility
        modelState = Permissions.modelState
        feedbackCount = FeedbackStore.count
    }

    private static var version: String {
        let short = Bundle.main.object(forInfoDictionaryKey: "CFBundleShortVersionString") as? String
        let build = Bundle.main.object(forInfoDictionaryKey: "CFBundleVersion") as? String
        return "\(short ?? "?") (\(build ?? "?"))"
    }
}

private struct DetectorRow: View {
    let detector: DetectorSettings.Detector
    @Binding var isOn: Bool

    var body: some View {
        HStack(alignment: .firstTextBaseline, spacing: 8) {
            Toggle("", isOn: $isOn)
                .labelsHidden()
                .disabled(!detector.availability.isAvailable)

            VStack(alignment: .leading, spacing: 1) {
                HStack(spacing: 6) {
                    Text(detector.name)
                    if case .unavailable = detector.availability {
                        Text("unavailable")
                            .font(.caption2)
                            .padding(.horizontal, 5)
                            .padding(.vertical, 1)
                            .background(.quaternary, in: Capsule())
                    }
                }
                Text(reason)
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
            Spacer()
            Image(systemName: "line.3.horizontal")
                .foregroundStyle(.tertiary)
        }
        .opacity(detector.availability.isAvailable ? 1 : 0.55)
    }

    private var reason: String {
        if case .unavailable(let why) = detector.availability { return why }
        return detector.detail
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
