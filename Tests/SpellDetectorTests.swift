import XCTest
@testable import Nitpick

/// Tests for the detector and, mostly, for its guards.
///
/// The guards are the feature. Raw, this engine scores about as badly as any other;
/// the entire difference between usable and dangerous is what it declines to touch.
/// So most of what follows asserts that nothing happened.
@MainActor
final class SpellDetectorTests: XCTestCase {

    /// The full v1 correction path, in the order the pipeline runs it.
    private func correct(_ text: String) -> String {
        let contracted = TextRules.applyContractions(to: text)
        let candidates = SpellDetector.detect(in: contracted)
        let substituted = SpellDetector.apply(candidates, to: contracted) { $0.options.first }
        return TextRules.applyTerminalPunctuation(to: substituted)
    }

    // MARK: It does the job

    func testCorrectsOrdinaryTypos() {
        XCTAssertEqual(correct("teh badge experiment failed"),
                       "the badge experiment failed.")
        XCTAssertEqual(correct("we shoud ship this on monday"),
                       "we should ship this on Monday.")
    }

    /// Not a bug. The checker capitalises day and month names, which is a genuine
    /// correction and inside the stated scope. Written down because it looks like an
    /// over-edit until you notice `friday` really is wrong.
    func testCapitalisesDayNames() {
        XCTAssertEqual(correct("i receive the report on friday."),
                       "i receive the report on Friday.")
    }

    func testLeavesCleanTextCompletelyAlone() {
        let clean = [
            "The onboarding flow is complete and ready for review.",
            "Did we ever decide on the badge colour for verified merchants?",
        ]
        for text in clean {
            XCTAssertEqual(correct(text), text, "must not touch clean text: '\(text)'")
        }
    }

    // MARK: British English

    /// Regression, and the worst bug found in this project so far.
    ///
    /// `automaticallyIdentifiesLanguages` defaults to on and overrides the language set
    /// on the checker, so short British-English messages were read as American. It
    /// produced `prioritise` -> `priorities` and `Favouring` -> `Savouring` on text
    /// that was already correct. Two of those are different words, not variants.
    func testDoesNotAmericaniseBritishSpellings() {
        let british = [
            "I'd prioritise the onboarding drop-off over the badge work.",
            "Favouring option B; it degrades more gracefully offline.",
            "We optimised the image upload path.",
            "The problem is that they optimise for the business.",
            "Did we decide on the badge colour yet?",
        ]
        for text in british {
            XCTAssertEqual(correct(text), text, "Americanised: '\(text)'")
        }
    }

    // MARK: Guards

    /// A checker flags only `dr` out of `tl;dr`, so a guard matching the flagged range
    /// alone misses it. Harper turned `tl;dr` into `their` three times in 261 fixtures.
    func testLeavesAbbreviationsAlone() {
        let cases = [
            "tl;dr we ship storefronts first, verified accounts slips to q3.",
            "fyi the pilot worked, we scale to three cities next.",
            "iirc the eta was end of month.",
        ]
        for text in cases {
            XCTAssertEqual(correct(text), text, "mangled an abbreviation: '\(text)'")
        }
    }

    /// A dictionary cannot hold your colleagues' names, so it must decline rather than
    /// guess. Unguarded this produced Arvind -> Alvin, Karthik -> Kathie.
    func testLeavesProperNounsAndAcronymsAlone() {
        let cases = [
            "Arvind is reviewing the flow today.",
            "Karthik and Ajith signed off on it.",
            "The NPS survey goes out on Monday.",
            "We need the OTP path fixed before the API freeze.",
        ]
        for text in cases {
            XCTAssertEqual(correct(text), text, "mangled a name or acronym: '\(text)'")
        }
    }

    /// Unguarded, a spell checker inside a URL produced `@arvind` -> `@around`,
    /// `fixtures/*.json` -> `fixtures/*.job`, `?limit=` -> `?Limit=`.
    func testNeverEditsInsideProtectedSpans() {
        let cases = [
            "ping @arvind about the merchant flow.",
            "the failing case is in fixtures/*.json somewhere.",
            "hit /v2/merchants/{id} with ?limit= set.",
            "call `prewarm()` at launch.",
            "cold start dropped by 300ms.",
            "see BUILD-42 for the details.",
        ]
        for text in cases {
            XCTAssertEqual(correct(text), text, "edited inside a protected span: '\(text)'")
        }
    }

    /// A replacement with no letter or digit is not a correction, it is a deletion
    /// wearing punctuation. Harper offered "," for both `honestly` and `otherwise`,
    /// producing sentences that begin with a comma.
    func testNeverProducesTextBeginningWithPunctuation() {
        let cases = [
            "honestly the simplest fix is to remove the step entirely.",
            "otherwise the first request pays the model load cost.",
        ]
        for text in cases {
            let out = correct(text)
            XCTAssertFalse(out.hasPrefix(","), "produced a leading comma from '\(text)'")
            XCTAssertFalse(out.hasPrefix("."), "produced a leading full stop from '\(text)'")
        }
    }

    // MARK: Invariants

    /// The core promise. The tool may fail to fix something, but it must never lose a
    /// word. This is checked as net word count because a substitution is fine and a
    /// disappearance is not.
    func testNeverLosesWords() {
        let inputs = [
            "tl;dr we ship storefronts first, verified accounts slips to q3",
            "honestly the simplest fix is to remove the step entirely",
            "i recieve the report on friday and teh badge work slips",
            "ping @arvind about /v2/merchants/{id} before the freeze",
        ]
        for input in inputs {
            let before = input.split(whereSeparator: \.isWhitespace).count
            let after = correct(input).split(whereSeparator: \.isWhitespace).count
            XCTAssertGreaterThanOrEqual(after, before, "lost a word from '\(input)'")
        }
    }

    /// A second double-tap on already-corrected text must change nothing, or the text
    /// drifts every time the gesture is repeated.
    func testCorrectionIsIdempotent() {
        let inputs = [
            "i recieve the report on friday",
            "teh badge experiment failed",
            "tl;dr we ship storefronts first",
            "The onboarding flow is complete and ready for review.",
        ]
        for input in inputs {
            let once = correct(input)
            XCTAssertEqual(correct(once), once, "not idempotent for '\(input)'")
        }
    }

    func testHandlesEmptyAndWhitespaceWithoutCrashing() {
        XCTAssertTrue(SpellDetector.detect(in: "").isEmpty)
        XCTAssertTrue(SpellDetector.detect(in: "   ").isEmpty)
        XCTAssertTrue(SpellDetector.detect(in: "\n\n").isEmpty)
    }

    /// Emoji and non-Latin scripts push NSString and String indices out of step, which
    /// is exactly where range-based substitution goes wrong.
    func testSurvivesEmojiAndNonLatinText() {
        let cases = [
            "the badge work slipped 🎉 to next sprint",
            "shipping 🚀 the recieve flow tomorrow",
            "தமிழ் text mixed with english here",
        ]
        for text in cases {
            XCTAssertNoThrow(correct(text), "crashed on '\(text)'")
        }
    }
}
