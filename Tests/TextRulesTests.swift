import XCTest
@testable import Nitpick

/// Tests for the deterministic stage.
///
/// Every case here is either a behaviour the product promises or a regression that
/// actually happened. Nothing is tested because it was easy to test.
@MainActor
final class TextRulesTests: XCTestCase {

    // MARK: Contractions

    func testInsertsApostropheWhereBareFormIsNotAWord() {
        XCTAssertEqual(TextRules.applyContractions(to: "i dont think so"), "i don't think so")
        XCTAssertEqual(TextRules.applyContractions(to: "we cant ship it"), "we can't ship it")
        XCTAssertEqual(TextRules.applyContractions(to: "that isnt right"), "that isn't right")
    }

    func testPreservesTheWritersCapitalisation() {
        XCTAssertEqual(TextRules.applyContractions(to: "Dont do that"), "Don't do that")
        XCTAssertEqual(TextRules.applyContractions(to: "dont do that"), "don't do that")
    }

    /// The excluded set is the whole reason this rule is safe to run without context.
    /// Each of these is a real English word, so "correcting" it is the confidently
    /// wrong edit the project exists to avoid.
    func testLeavesWordsThatAreAlreadyRealWords() {
        for text in ["its broken", "lets go", "he wont come", "we were there", "the shed"] {
            XCTAssertEqual(TextRules.applyContractions(to: text), text,
                           "must not touch '\(text)'")
        }
    }

    func testDoesNotEditInsideProtectedSpans() {
        let cases = [
            "run `dont` first",
            "see https://example.com/dont/care",
            "ping @dont for this",
            "open dont.json to check",
        ]
        for text in cases {
            XCTAssertEqual(TextRules.applyContractions(to: text), text,
                           "must not touch protected span in '\(text)'")
        }
    }

    // MARK: Terminal punctuation

    func testAddsFullStopToACompleteSentence() {
        XCTAssertEqual(
            TextRules.applyTerminalPunctuation(to: "the onboarding flow is ready for review"),
            "the onboarding flow is ready for review.")
    }

    func testAddsQuestionMarkWhenTheFinalClauseOpensAsAQuestion() {
        XCTAssertEqual(
            TextRules.applyTerminalPunctuation(to: "what is the eta on this"),
            "what is the eta on this?")
        XCTAssertEqual(
            TextRules.applyTerminalPunctuation(to: "can we ship it today"),
            "can we ship it today?")
    }

    /// Only the FINAL clause decides. "What is the ETA? Nobody knows" opens as a
    /// question and closes as a statement, and getting that backwards is visibly silly.
    func testOnlyTheFinalClauseChoosesTheMark() {
        XCTAssertEqual(
            TextRules.applyTerminalPunctuation(to: "What is the ETA? nobody knows yet"),
            "What is the ETA? nobody knows yet.")
    }

    func testLeavesShortRepliesAlone() {
        for text in ["ok", "sounds good", "yes", "on it"] {
            XCTAssertEqual(TextRules.applyTerminalPunctuation(to: text), text,
                           "must not punctuate '\(text)'")
        }
    }

    func testLeavesStructuralLinesAlone() {
        let cases = [
            "# A heading that is quite long",
            "| a | b | c |",
            "```swift",
            "> quoted text from somewhere else",
        ]
        for text in cases {
            XCTAssertEqual(TextRules.applyTerminalPunctuation(to: text), text,
                           "must not punctuate '\(text)'")
        }
    }

    func testLeavesConventionalCommitPrefixesAlone() {
        XCTAssertEqual(
            TextRules.applyTerminalPunctuation(to: "fix: race condition in the retry path"),
            "fix: race condition in the retry path")
        XCTAssertEqual(
            TextRules.applyTerminalPunctuation(to: "feat(auth): add device binding"),
            "feat(auth): add device binding")
    }

    /// Regression. Bare imperative commit subjects were getting a full stop, because
    /// the conventional-commit guard only matched the `fix:` form with a colon. Commit
    /// messages are in scope, and a full stop there is damage in a permanent record.
    func testLeavesBareCommitSubjectsAlone() {
        let subjects = [
            "Fix race condition in message send retry",
            "Add device binding to the auth flow",
            "Remove the unused prewarm call",
        ]
        for subject in subjects {
            XCTAssertEqual(TextRules.applyTerminalPunctuation(to: subject), subject,
                           "must not punctuate commit subject '\(subject)'")
        }
    }

    /// The commit-subject guard must not swallow ordinary sentences that happen to
    /// begin with the same verb. A subject pronoun is the tell.
    func testStillPunctuatesSentencesThatOpenWithAnImperativeVerb() {
        XCTAssertEqual(
            TextRules.applyTerminalPunctuation(to: "fix this before we ship it, please"),
            "fix this before we ship it, please.")
    }

    func testLeavesLinesThatAlreadyEndInPunctuation() {
        for text in ["already done.", "really?", "stop!", "as follows:", "run `make`"] {
            XCTAssertEqual(TextRules.applyTerminalPunctuation(to: text), text,
                           "must not double-punctuate '\(text)'")
        }
    }

    func testHandlesBulletsWithoutCountingTheMarker() {
        XCTAssertEqual(
            TextRules.applyTerminalPunctuation(to: "- the badge work slipped to next sprint"),
            "- the badge work slipped to next sprint.")
    }

    func testPunctuatesEachLineOfMultilineTextIndependently() {
        let input = "the first point is done\nthe second one is not"
        XCTAssertEqual(
            TextRules.applyTerminalPunctuation(to: input),
            "the first point is done.\nthe second one is not.")
    }

    // MARK: Protected spans

    func testProtectedSpansCoverEverythingAControllerShouldNotTouch() {
        let samples = [
            "`inline code`", "https://example.com/x", "www.example.com",
            "@arvind", "/v2/merchants/{id}", "?limit=", "fixtures.json",
            "BUILD-42", "v2.1", "prewarm()", "300ms", "*.json",
        ]
        for sample in samples {
            let text = "before \(sample) after"
            let ranges = TextRules.protectedRanges(in: text)
            let ns = text as NSString
            let target = ns.range(of: sample)
            XCTAssertTrue(TextRules.isProtected(target, ranges),
                          "'\(sample)' should be protected")
        }
    }

    func testOrdinaryWordsAreNotProtected() {
        let text = "the badge experiment failed"
        let ranges = TextRules.protectedRanges(in: text)
        let target = (text as NSString).range(of: "badge")
        XCTAssertFalse(TextRules.isProtected(target, ranges))
    }

    // MARK: Idempotence

    /// Running the tool on its own output must be a no-op. Without this, a second
    /// double-tap keeps editing and the text drifts.
    func testRulesAreIdempotent() {
        let inputs = [
            "i dont think the badge work is ready",
            "what is the eta on this",
            "Fix race condition in message send retry",
            "- the second point is done",
        ]
        for input in inputs {
            let once = TextRules.apply(to: input)
            XCTAssertEqual(TextRules.apply(to: once), once, "not idempotent for '\(input)'")
        }
    }
}
