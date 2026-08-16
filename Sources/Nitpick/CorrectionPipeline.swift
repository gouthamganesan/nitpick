import AppKit

/// One invocation, start to finish.
///
/// The invariant that matters: every failure path leaves the user's original text
/// exactly as it was. Nitpick replaces text without asking, so the cost of a bug
/// here is someone's sentence, and the only acceptable failure is doing nothing.
@MainActor
final class CorrectionPipeline {

    private let corrector = Corrector()
    private let panel = ProgressPanel()
    private var isRunning = false

    /// Reported to the menu bar so the icon can reflect what is happening.
    var onStatusChange: ((AppDelegate.Status) -> Void)?

    func prewarm() {
        corrector.prewarm()
    }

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

            let modelStarted = ContinuousClock.now
            let corrected = try await corrector.correct(captured.text)
            let modelTook = modelStarted.duration(to: .now)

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
            Log.pipeline.notice("done in \(started.duration(to: .now).milliseconds, privacy: .public)ms")
            finish()
        } catch {
            handle(error, near: focus.selectionBounds)
        }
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

        case Corrector.Failure.refused:
            fail("The model declined this text", near: bounds)

        case Corrector.Failure.truncated(let from, let to):
            fail("Model dropped text (\(from) to \(to)), nothing changed", near: bounds)

        default:
            fail("Correction failed", near: bounds)
        }
    }
}
