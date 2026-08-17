import AppKit

/// One invocation, start to finish.
///
/// The invariant that matters: every failure path leaves the user's original text
/// exactly as it was. Nitpick replaces text without asking, so the cost of a bug
/// here is someone's sentence, and the only acceptable failure is doing nothing.
@MainActor
final class CorrectionPipeline {

    /// How long to wait for the model before giving up.
    ///
    /// Measured worst case on this machine is 1114ms, and under the rules-first
    /// architecture most short messages never reach the model at all. Six seconds is
    /// therefore enormously generous, which is the point: anything past it is a hang
    /// rather than a slow answer, and the right response to a hang is to fail.
    private static let modelTimeout = Duration.seconds(6)

    private let corrector = Corrector()
    private let panel = ProgressPanel()
    private var isRunning = false

    /// Reported to the menu bar so the icon can reflect what is happening.
    var onStatusChange: ((AppDelegate.Status) -> Void)?

    /// Deliberately does nothing now.
    ///
    /// This used to load the on-device model at launch so the first correction did not
    /// pay a 1281ms cold start. With no model in the correction path, prewarming would
    /// hold several hundred megabytes of model weights resident all day for something
    /// nothing calls. Kept as a hook because the voted-merge experiment may bring a
    /// model back for a second stage.
    func prewarm() {}

    func run() async {
        // A second double-tap while one correction is in flight would race the first
        // for the clipboard and the selection. Drop it.
        guard !isRunning else { return }
        isRunning = true
        defer { isRunning = false }

        guard let focus = FocusInspector.current() else {
            Log.pipeline.error("no focused element")
            fail("Nothing is focused", near: nil)
            return
        }

        Log.pipeline.notice("""
            run started, role \(focus.role ?? "unknown", privacy: .public), \
            editable \(focus.isEditable, privacy: .public), \
            bounds \(focus.selectionBounds != nil, privacy: .public)
            """)

        panel.show(.working, near: focus.selectionBounds)
        onStatusChange?(.working)

        do {
            let started = ContinuousClock.now
            let captured = try await TextCapture.capture(focus: focus)
            let captureTook = started.duration(to: .now)
            Log.capture.notice("""
                got \(captured.text.count, privacy: .public) chars in \
                \(captureTook.milliseconds, privacy: .public)ms via \
                \(captured.usedClipboard ? "clipboard" : "accessibility", privacy: .public)
                """)

            // No model in the correction path. This is the whole architecture, and it
            // is what makes deletion and truncation impossible rather than guarded:
            // nothing here writes prose, it only substitutes over ranges a checker
            // identified. Measured at 156 exact of 261 against the best prompt's 58,
            // with zero damaged fixtures, in about 3ms with no model call at all.
            let modelStarted = ContinuousClock.now

            let contracted = TextRules.applyContractions(to: captured.text)
            let candidates = SpellDetector.detect(in: contracted)
            let substituted = SpellDetector.apply(candidates, to: contracted) { $0.options.first }
            // Terminal punctuation last, so it cannot shift the offsets the detector
            // reported against the pre-substitution string.
            let corrected = TextRules.applyTerminalPunctuation(to: substituted)

            let modelTook = modelStarted.duration(to: .now)
            Log.capture.notice("\(candidates.count, privacy: .public) candidates from the checker")

            // Nothing changed. Pasting anyway would dirty the undo stack and the
            // clipboard to achieve exactly nothing.
            guard corrected != captured.text else {
                Log.model.notice("no change, \(modelTook.milliseconds, privacy: .public)ms")
                finish()
                return
            }

            Log.model.notice("""
                corrected in \(modelTook.milliseconds, privacy: .public)ms, \
                \(captured.text.count, privacy: .public) -> \
                \(corrected.count, privacy: .public) chars
                """)

            await TextReplacer.replace(with: corrected, focus: captured.focus)
            let total = started.duration(to: .now)
            Log.pipeline.notice("done in \(total.milliseconds, privacy: .public)ms")

            // Offer the thumbs. Nothing is recorded unless one is clicked; the click
            // is the consent, which is what makes writing text to disk defensible in
            // a tool whose whole pitch is that your text stays put.
            onStatusChange?(.idle)
            panel.show(.rate(.init(
                input: captured.text,
                output: corrected,
                appName: appName(for: captured.focus.pid),
                ms: total.milliseconds
            )), near: focus.selectionBounds)
        } catch {
            handle(error, near: focus.selectionBounds)
        }
    }

    /// Any keystroke clears a pending rating. Typing on is the clearest possible
    /// signal that the user is done with the panel.
    func handleKeystroke() {
        panel.dismissIfRating()
    }

    /// Which app a correction happened in. Which apps produce bad corrections is a
    /// real signal, and it costs nothing to record since the pid is already in hand.
    private func appName(for pid: pid_t) -> String {
        let app = NSRunningApplication(processIdentifier: pid)
        return app?.bundleIdentifier ?? app?.localizedName ?? "unknown"
    }

    private func finish() {
        panel.dismiss()
        onStatusChange?(.idle)
    }

    private func fail(_ message: String, near bounds: CGRect?) {
        Log.pipeline.error("failed: \(message, privacy: .public)")
        panel.show(.failed(message), near: bounds)
        onStatusChange?(.failed)
    }

    /// Silent for the cases where the user almost certainly hit the gesture by
    /// accident, loud for the ones where they meant it and something went wrong.
    private func handle(_ error: Error, near bounds: CGRect?) {
        switch error {
        case TextCapture.Failure.nothingToCorrect:
            finish()

        case TextCapture.Failure.notATextField:
            fail("Not a text field", near: bounds)

        case TextCapture.Failure.tooLong(let count):
            fail("Too long: \(count) of \(TextCapture.maxCharacters)", near: bounds)

        case TextCapture.Failure.copyProducedNothing, TextCapture.Failure.noFocusedElement:
            fail("Couldn't read the text", near: bounds)

        case Corrector.Failure.instructionsMissing:
            fail("Prompt file missing from the app", near: bounds)

        case Corrector.Failure.modelUnavailable(let state):
            fail("Apple Intelligence: \(state.label)", near: bounds)

        case is TimedOut:
            fail("Timed out, nothing changed", near: bounds)

        case Corrector.Failure.refused:
            fail("The model declined this text", near: bounds)

        case Corrector.Failure.truncated(let from, let to):
            fail("Model dropped text (\(from) to \(to)), nothing changed", near: bounds)

        default:
            fail("Correction failed", near: bounds)
        }
    }
}
