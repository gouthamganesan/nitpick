import Foundation
import FoundationModels

/// The model stage, and the reason it is safe to have one again.
///
/// The first version of Nitpick asked a model to rewrite the user's text and pasted
/// back whatever came out. That deleted words and silently truncated paragraphs, so
/// the model was removed entirely. This is not that.
///
/// **Seq2edit, not seq2seq.** The model returns a list of `find`/`replace` pairs and
/// never emits prose. Every edit is validated against the original before anything is
/// applied: the `find` must actually occur, occur exactly once, sit outside every
/// protected span, and have a non-empty replacement. Anything failing validation is
/// dropped rather than applied. So the model can propose whatever it likes and still
/// cannot delete a word, drop a sentence, or truncate a paragraph — those are not
/// failures we guard against, they are outcomes the format cannot express.
///
/// It is also the fast shape. The output is a handful of short strings rather than a
/// regenerated paragraph, so there are far fewer tokens to produce.
///
/// It earns its place on cases the earlier stages structurally cannot reach:
/// `rite` -> `right` is a real word no spell checker will flag, and `it dont` ->
/// `it doesn't` needs agreement, which a context-free contraction rule gets wrong.
@MainActor
final class ModelEditor {

    @Generable
    struct Edit: Equatable {
        @Guide(description: "The exact text to replace, copied character for character from the input. Must appear in the input exactly once.")
        var find: String

        @Guide(description: "What that text should say instead. Never empty.")
        var replace: String
    }

    @Generable
    struct EditList {
        @Guide(description: "Every correction needed. Empty if the text is already correct.")
        var edits: [Edit]
    }

    enum Failure: Error {
        case instructionsMissing
        case modelUnavailable(Permissions.ModelState)
        case refused
        case failed(String)
    }

    /// Low but not zero. Zero can push small models into degenerate repetition.
    private static let temperature = 0.1

    /// Characters a single edit may add before it stops looking like a correction.
    /// "dont" to "does not" adds 4. Duplicating a clause added 26.
    private static let maxAbsoluteGrowth = 12

    /// Above this, the model is swapping one word for a different word rather than
    /// correcting it. Normalised by the longer of the two strings.
    private static let maxEditDistance = 0.6

    /// Levenshtein, case-insensitive, normalised to 0...1.
    ///
    /// Case-insensitive because `thsi` -> `This` is a legitimate correction that also
    /// fixes capitalisation, and comparing case-sensitively would inflate its distance
    /// and get it rejected.
    static func normalisedEditDistance(_ a: String, _ b: String) -> Double {
        let x = Array(a.lowercased()), y = Array(b.lowercased())
        guard !x.isEmpty || !y.isEmpty else { return 0 }
        guard !x.isEmpty else { return 1 }
        guard !y.isEmpty else { return 1 }

        var previous = Array(0...y.count)
        var current = [Int](repeating: 0, count: y.count + 1)

        for i in 1...x.count {
            current[0] = i
            for j in 1...y.count {
                let substitution = previous[j - 1] + (x[i - 1] == y[j - 1] ? 0 : 1)
                current[j] = min(previous[j] + 1, current[j - 1] + 1, substitution)
            }
            swap(&previous, &current)
        }
        return Double(previous[y.count]) / Double(max(x.count, y.count))
    }

    private let instructions: String?

    /// `instructions` is injectable so the eval harness can exercise the real
    /// validation path outside an app bundle. The app always uses the bundle resource.
    init(instructions: String? = nil) {
        self.instructions = instructions ?? Self.loadInstructions()
    }

    /// Exposed for the harness so scoring runs through the same filter that ships.
    /// A validator tested separately from the one in production is not a validator.
    func validatedForTesting(_ edits: [Edit], against text: String) -> [Edit] {
        validate(edits, against: text)
    }

    /// Shared with `evals/`, never inlined. Two copies drift, and then the prompt that
    /// shipped is not the one that was scored.
    private static func loadInstructions() -> String? {
        guard let url = Bundle.main.url(forResource: "correction-instructions", withExtension: "md"),
              let text = try? String(contentsOf: url, encoding: .utf8),
              !text.isBlank
        else { return nil }
        return text.trimmingCharacters(in: .whitespacesAndNewlines)
    }

    var isAvailable: Bool {
        instructions != nil && Permissions.modelState == .ready
    }

    /// Words that are spelled correctly but are commonly the wrong word. This is the
    /// only class the model exists to catch, so its absence is a reason not to call it.
    private static let realWordSuspects: Set<String> = [
        "of", "its", "it's", "to", "too", "two", "their", "there", "they're",
        "your", "you're", "then", "than", "affect", "effect", "quite", "quiet",
        "trail", "trial", "form", "from", "casual", "causal", "defiantly",
        "definitely", "unit", "until", "lose", "loose", "whose", "who's", "were",
        "we're", "where", "wear", "accept", "except", "advice", "advise", "lead",
        "led", "past", "passed", "principal", "principle", "role", "roll",
        "stationary", "stationery", "complement", "compliment", "discreet",
        "discrete", "ensure", "insure", "everyday", "every day", "into", "in to",
        "onto", "on to", "a", "an",
    ]

    /// Whether the model is worth waking at all.
    ///
    /// Two conditions, either of which justifies the call: the earlier stages already
    /// found something, so the text is demonstrably imperfect; or the text contains a
    /// word that is spelled correctly but frequently wrong.
    ///
    /// This is not only a latency optimisation, though it is the largest one available.
    /// It is a **safety** measure. Measured: on "Fix race condition in message send
    /// retry" the rules and spellchecker changed nothing, the model was called anyway,
    /// and it proposed `race` -> `rate`, damaging correct text. No string metric catches
    /// that, because a one-character real-word swap is small in magnitude and total in
    /// meaning. Not calling the model does catch it.
    ///
    /// It also removed all three of the six-second timeouts in the smoke run, which
    /// fired on clean sentences containing unknown proper nouns.
    static func isWorthCalling(original: String, afterDeterministic: String) -> Bool {
        if original != afterDeterministic { return true }

        let words = afterDeterministic
            .lowercased()
            .split(whereSeparator: { !$0.isLetter && $0 != "'" })
            .map(String.init)
        return words.contains { realWordSuspects.contains($0) }
    }

    /// Loads model assets so the first correction does not pay the cold start.
    /// Measured at 1281ms first call against 288-396ms after.
    func prewarm() {
        guard let instructions, Permissions.modelState == .ready else { return }
        LanguageModelSession(instructions: instructions).prewarm()
    }

    /// Returns edits the model proposes, already validated against `text`.
    func proposedEdits(for text: String) async throws -> [Edit] {
        guard let instructions else { throw Failure.instructionsMissing }

        let state = Permissions.modelState
        guard state == .ready else { throw Failure.modelUnavailable(state) }

        // A fresh session per correction. The context window is 4096 tokens shared
        // between prompt and response, and a reused session accumulates its transcript,
        // so it would overflow after a handful of corrections.
        let session = LanguageModelSession(instructions: instructions)

        do {
            let response = try await session.respond(
                to: text,
                generating: EditList.self,
                options: GenerationOptions(temperature: Self.temperature)
            )
            return validate(response.content.edits, against: text)
        } catch let error as LanguageModelSession.GenerationError {
            if case .guardrailViolation = error { throw Failure.refused }
            throw Failure.failed(String(describing: error))
        } catch {
            throw Failure.failed(error.localizedDescription)
        }
    }

    /// Drops anything that cannot be applied safely. This is the whole safety story,
    /// so it rejects rather than repairs: a malformed edit is the model being unclear
    /// about its intent, and guessing at intent is how text gets damaged.
    private func validate(_ edits: [Edit], against text: String) -> [Edit] {
        let ns = text as NSString
        let protected = TextRules.protectedRanges(in: text)

        return edits.filter { edit in
            guard !edit.find.isEmpty, !edit.replace.isBlank else {
                Log.model.notice("dropped edit: empty find or replace")
                return false
            }

            // Trimmed, because it emitted `the` -> `the ` — identical but for a
            // trailing space, which silently injects a double space.
            guard edit.find.trimmingCharacters(in: .whitespaces)
                    != edit.replace.trimmingCharacters(in: .whitespaces) else { return false }

            // The guard that matters most.
            //
            // The model produces plausible-looking edits that are pure substitution:
            // given "tl;dr: the pilot worked, we scale in q3" it proposed `the` -> `we`,
            // `pilot` -> `scale`, `in` -> `q3`, destroying the sentence. Every other
            // check here passes all three, because each find really does occur, each
            // replacement is non-empty, and none sit in a protected span.
            //
            // What separates them is that a spelling or grammar correction is a *small*
            // change to a word, while a substitution is a total one. Measured:
            // `retuning`/`returning` 0.13, `rite`/`right` 0.25, `it dont`/`it doesn't`
            // 0.43, against 1.00 for every harmful edit. 0.6 sits in real margin.
            let distance = Self.normalisedEditDistance(edit.find, edit.replace)
            guard distance <= Self.maxEditDistance else {
                Log.model.notice("dropped edit: distance \(distance, privacy: .public) is a substitution, not a correction")
                return false
            }

            // Must occur, and occur exactly once. A `find` matching two places gives us
            // no way to know which the model meant, and picking one is a coin flip on
            // the user's sentence.
            let first = ns.range(of: edit.find)
            guard first.location != NSNotFound else {
                Log.model.notice("dropped edit: find not present in the input")
                return false
            }
            let rest = NSRange(location: NSMaxRange(first), length: ns.length - NSMaxRange(first))
            guard ns.range(of: edit.find, options: [], range: rest).location == NSNotFound else {
                Log.model.notice("dropped edit: find is ambiguous, appears more than once")
                return false
            }

            guard !TextRules.isProtected(first, protected) else {
                Log.model.notice("dropped edit: inside a protected span")
                return false
            }

            // Reject runaway expansion.
            //
            // Seq2edit removes deletion as a failure mode but not duplication. Measured:
            // given "the badge work slipped, we ship storefronts first" the model
            // proposed find "badge work slipped" -> replace "badge work slipped, we ship
            // storefronts first", which appends a clause that is already in the sentence
            // and produces it twice. Every other check passes that edit happily.
            //
            // Two conditions together, because neither alone is safe. A ratio cap alone
            // would reject "dont" -> "does not"; an absolute cap alone would reject
            // legitimate long rewrites of long spans.
            let growth = edit.replace.count - edit.find.count
            if growth > Self.maxAbsoluteGrowth, edit.replace.count > edit.find.count * 2 {
                Log.model.notice("dropped edit: replacement expands the span implausibly")
                return false
            }
            return true
        }
    }

    /// Applies validated edits right to left so earlier offsets stay valid.
    static func apply(_ edits: [Edit], to text: String) -> String {
        let ns = text as NSString
        let ranges = edits.compactMap { edit -> (NSRange, String)? in
            let range = ns.range(of: edit.find)
            return range.location == NSNotFound ? nil : (range, edit.replace)
        }

        var result = text
        for (range, replacement) in ranges.sorted(by: { $0.0.location > $1.0.location }) {
            guard let swiftRange = Range(range, in: result) else { continue }
            result.replaceSubrange(swiftRange, with: replacement)
        }
        return result
    }
}
