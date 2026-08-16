import AppKit
import ApplicationServices
import FoundationModels

/// The two things Nitpick needs from the system before it can do anything:
/// permission to observe and drive other apps, and a working on-device model.
///
/// Both can be missing, and both are fixed in System Settings rather than by us,
/// so every check here has a matching way to send the user to the right pane.
enum Permissions {

    // MARK: Accessibility

    /// Whether this process may hold an event tap and read other apps' UI.
    /// Never prompts, so it is safe to poll.
    static var hasAccessibility: Bool {
        AXIsProcessTrusted()
    }

    /// Shows the system's one-time prompt, then reports current state.
    ///
    /// macOS only shows this prompt once per app identity, so a second call after
    /// the user dismisses it does nothing visible. That is why `openAccessibilitySettings`
    /// exists as the fallback.
    @discardableResult
    static func requestAccessibility() -> Bool {
        // kAXTrustedCheckOptionPrompt is declared as a global var, which Swift 6
        // rejects as shared mutable state. The literal is its documented value.
        let key = "AXTrustedCheckOptionPrompt"
        return AXIsProcessTrustedWithOptions([key: true] as CFDictionary)
    }

    static func openAccessibilitySettings() {
        open("x-apple.systempreferences:com.apple.preference.security?Privacy_Accessibility")
    }

    // MARK: On-device model

    enum ModelState: Equatable {
        case ready
        case appleIntelligenceOff
        case deviceIneligible
        case downloading
        case unknown

        var label: String {
            switch self {
            case .ready: "Ready"
            case .appleIntelligenceOff: "Turned off"
            case .deviceIneligible: "Not supported on this Mac"
            case .downloading: "Still downloading"
            case .unknown: "Unavailable"
            }
        }

        /// Only one of these is something the user can actually fix.
        var isFixableInSettings: Bool { self == .appleIntelligenceOff }
    }

    static var modelState: ModelState {
        switch SystemLanguageModel.default.availability {
        case .available:
            return .ready
        case .unavailable(let reason):
            switch reason {
            case .appleIntelligenceNotEnabled: return .appleIntelligenceOff
            case .deviceNotEligible: return .deviceIneligible
            case .modelNotReady: return .downloading
            @unknown default: return .unknown
            }
        @unknown default:
            return .unknown
        }
    }

    /// No API can turn Apple Intelligence on, so the most we can do is open the pane.
    static func openAppleIntelligenceSettings() {
        open("x-apple.systempreferences:com.apple.Siri-Settings.extension")
    }

    // MARK: Overall

    /// True when a correction could actually run right now.
    static var isReady: Bool {
        hasAccessibility && modelState == .ready
    }

    private static func open(_ urlString: String) {
        guard let url = URL(string: urlString) else { return }
        NSWorkspace.shared.open(url)
    }
}
