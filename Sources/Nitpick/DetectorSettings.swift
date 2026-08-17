import Foundation
import SwiftUI  // for move(fromOffsets:toOffset:)

/// Which error detectors run, and in what order.
///
/// The order is the pipeline. Each enabled detector gets the text in turn, and the
/// first one to claim a span owns it, so putting a conservative detector first and a
/// broader one after is a genuinely different tool from the reverse. That is why this
/// is ordered rather than a set of checkboxes.
///
/// The deterministic rules in `TextRules` are deliberately **not** in this list. They
/// cost 61 microseconds, cannot delete a word, and beat every LLM prompt measured, so
/// there is no configuration in which turning them off is the right answer. A setting
/// that only ever makes things worse is not a setting, it is a trap.
@MainActor
final class DetectorSettings: ObservableObject {

    static let shared = DetectorSettings()

    enum Detector: String, CaseIterable, Identifiable, Codable {
        case nsSpellChecker
        case harper
        case ollama

        var id: String { rawValue }

        var name: String {
            switch self {
            case .nsSpellChecker: "NSSpellChecker"
            case .harper: "Harper"
            case .ollama: "Ollama"
            }
        }

        var detail: String {
            switch self {
            case .nsSpellChecker:
                "Built into macOS. Scores 0.877 with the voted merge. Wrong word 5%, over-edits 1%."
            case .harper:
                "Rust engine from Automattic. Scores 0.872. Catches more but picks the wrong word twice as often."
            case .ollama:
                "A larger local model. Slower and heavier, but not limited to a 4096-token window."
            }
        }

        /// Honest about what is actually wired up. A toggle that silently does nothing
        /// is worse than one that says why it cannot.
        ///
        /// All three are unavailable today, and that is not a placeholder oversight:
        /// the detector stage does not exist yet. Corrections currently run
        /// `TextRules` and then hand the text to the model. Marking NSSpellChecker
        /// "available" here because it is the chosen one would have been a lie in the
        /// only place the user can see.
        var availability: Availability {
            switch self {
            case .nsSpellChecker:
                .unavailable("Chosen, but the detector stage is not built yet")
            case .harper:
                .unavailable("Needs a Rust toolchain; likely dropped in favour of NSSpellChecker")
            case .ollama:
                .unavailable("Still being evaluated, not integrated yet")
            }
        }
    }

    enum Availability: Equatable {
        case available
        case unavailable(String)

        var isAvailable: Bool { self == .available }
    }

    @Published var order: [Detector] {
        didSet { persist() }
    }

    @Published var enabled: Set<Detector> {
        didSet { persist() }
    }

    /// Detectors that will actually run, in order. Unavailable ones are skipped even
    /// if enabled, so a stale preference can never break a correction.
    var activePipeline: [Detector] {
        order.filter { enabled.contains($0) && $0.availability.isAvailable }
    }

    private static let orderKey = "detectorOrder"
    private static let enabledKey = "detectorsEnabled"

    private init() {
        let defaults = UserDefaults.standard

        let storedOrder = (defaults.array(forKey: Self.orderKey) as? [String] ?? [])
            .compactMap(Detector.init(rawValue:))
        // Append anything new so a version that adds a detector does not hide it from
        // someone with an existing preference saved.
        self.order = storedOrder + Detector.allCases.filter { !storedOrder.contains($0) }

        if let storedEnabled = defaults.array(forKey: Self.enabledKey) as? [String] {
            self.enabled = Set(storedEnabled.compactMap(Detector.init(rawValue:)))
        } else {
            self.enabled = [.nsSpellChecker]
        }
    }

    private func persist() {
        let defaults = UserDefaults.standard
        defaults.set(order.map(\.rawValue), forKey: Self.orderKey)
        defaults.set(enabled.map(\.rawValue), forKey: Self.enabledKey)
    }

    func move(from source: IndexSet, to destination: Int) {
        order.move(fromOffsets: source, toOffset: destination)
    }

    func setEnabled(_ detector: Detector, _ isOn: Bool) {
        if isOn { enabled.insert(detector) } else { enabled.remove(detector) }
    }
}
