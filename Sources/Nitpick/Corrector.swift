import Foundation
import FoundationModels

/// Runs the correction through Apple's on-device model.
@MainActor
final class Corrector {

    /// Guided generation rather than a free-form string.
    ///
    /// Asked for raw text, the model tends to answer "Here is the corrected text: ..."
    /// and that preamble would be pasted straight into the user's document. A
    /// @Generable struct makes the shape a constraint rather than a hope.
    @Generable
    struct Correction {
        @Guide(description: "The corrected text only. No preamble, no explanation, no quotes around it.")
        var correctedText: String
    }

    enum Failure: Error {
        case instructionsMissing
        case modelUnavailable(Permissions.ModelState)
        case refused
        case failed(String)
    }

    /// Low but not zero. Zero can push small models into degenerate repetition.
    private static let temperature = 0.1

    private let instructions: String?

    init() {
        self.instructions = Self.loadInstructions()
    }

    /// The prompt is a bundle resource shared with `evals/`, never inlined here.
    /// Two copies drift, and then the prompt that shipped is not the one that scored.
    private static func loadInstructions() -> String? {
        guard let url = Bundle.main.url(forResource: "correction-instructions", withExtension: "md"),
              let text = try? String(contentsOf: url, encoding: .utf8),
              !text.isBlank
        else { return nil }
        return text.trimmingCharacters(in: .whitespacesAndNewlines)
    }

    /// Loads model assets into the process so the first real correction is not the one
    /// that pays for it.
    ///
    /// Measured by the evals session on this machine: 1281ms for the first call in a
    /// process against 288-396ms afterwards. Raycast's entire gesture-to-capture
    /// budget is 730ms, so that first-call cost is the difference between feeling
    /// instant and feeling broken.
    func prewarm() {
        guard let instructions, Permissions.modelState == .ready else { return }
        LanguageModelSession(instructions: instructions).prewarm()
    }

    func correct(_ text: String) async throws -> String {
        guard let instructions else { throw Failure.instructionsMissing }

        let state = Permissions.modelState
        guard state == .ready else { throw Failure.modelUnavailable(state) }

        // A fresh session per correction, deliberately.
        //
        // The context window is 4096 tokens shared between prompt and response, and a
        // reused session accumulates its whole transcript. Three or four corrections
        // in and it would overflow, so a long-lived session trades a few milliseconds
        // of setup for a bug that only shows up after the tool has earned your trust.
        let session = LanguageModelSession(instructions: instructions)

        do {
            let response = try await session.respond(
                to: text,
                generating: Correction.self,
                options: GenerationOptions(temperature: Self.temperature)
            )
            return response.content.correctedText
        } catch let error as LanguageModelSession.GenerationError {
            // Guardrail refusals on innocuous text are a known trait of this model and
            // the likeliest source of confusing behaviour in daily use. The eval suite
            // tracks the rate; here we just make sure it never eats the user's text.
            if case .guardrailViolation = error { throw Failure.refused }
            throw Failure.failed(String(describing: error))
        } catch {
            throw Failure.failed(error.localizedDescription)
        }
    }
}
