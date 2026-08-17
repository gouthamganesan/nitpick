import AppKit

/// Finds errors using the spell and grammar checker already built into macOS, and
/// proposes candidate replacements without ever writing prose itself.
///
/// This is the stage that changes the shape of the whole tool. Previously the model
/// received the user's text and returned new text, which is why it could delete a word
/// or discard a paragraph. Here the detector proposes bounded edits over specific
/// ranges, and the only decision left is *which candidate*, never *what to write*.
/// Deletion and truncation stop being failure modes to guard against and become
/// impossible to express.
///
/// NSSpellChecker was chosen over Harper on measurement, not convenience: 0.877
/// against 0.872, picking the wrong word 5% of the time against 11%, and touching
/// already-correct words 1% of the time against 5%. It also happens to need no
/// dependency, no Rust toolchain and no FFI, and it updates with the OS.
///
/// **The guards are the feature, not the dictionary.** Raw Harper scored 0.672, the
/// worst of everything tested; the same engine guarded scored 0.837. Every guard below
/// exists because something specific and embarrassing happened without it.
@MainActor
enum SpellDetector {

    /// British spellings are correct in Goutham's writing and must not be Americanised.
    private static let language = "en_GB"

    struct Candidate {
        let range: NSRange
        /// The exact substring the checker flagged.
        let original: String
        /// Ranked replacements. The checker orders by dictionary proximity rather than
        /// by context, so the first is not reliably the right one; that is precisely
        /// what a picker stage is for.
        let options: [String]
    }

    private static let checker = NSSpellChecker.shared

    /// Created once and reused. A fresh tag per call throws away the checker's
    /// per-document state on every correction.
    private static let documentTag = NSSpellChecker.uniqueSpellDocumentTag()

    private static var isConfigured = false

    /// Sets the language once, and **turns off automatic language identification**.
    ///
    /// That second line is not housekeeping, it is the difference between working and
    /// quietly wrong. With automatic identification on, `check` ignores the language
    /// set on the checker and guesses per string, which on short British-English
    /// messages it reads as American. Measured damage with it left on, all five on
    /// text that was already correct:
    ///
    ///     prioritise -> priorities        Favouring -> Savouring
    ///     colour     -> colours           optimise  -> optimised
    ///
    /// Two of those are not even spelling variants, they are different words. Goutham
    /// writes British English, so this would have been a steady drip of confident
    /// corruption on text that was fine.
    private static func configureOnce() {
        guard !isConfigured else { return }
        isConfigured = true

        checker.automaticallyIdentifiesLanguages = false
        let accepted = checker.setLanguage(language)
        Log.capture.notice("""
            spell checker language \(language, privacy: .public), \
            accepted \(accepted, privacy: .public), auto-identify off
            """)
    }

    /// Abbreviations a working PM types constantly and no dictionary holds.
    ///
    /// Harper turned `tl;dr` into `their` three times in 261 fixtures and `q3` into
    /// `qr`. NSSpellChecker leaves these alone, so this is insurance rather than a
    /// live fix, but the guard set should not quietly depend on which engine is
    /// underneath.
    private static let abbreviations: Set<String> = [
        "tl;dr", "tldr", "fyi", "iirc", "afaik", "wrt", "eta", "poc", "mvp", "kpi",
        "wip", "eod", "eow", "ooo", "asap", "faq", "roi", "nps", "ui", "ux", "api",
        "otp", "q1", "q2", "q3", "q4", "h1", "h2", "d7", "d30", "prd", "qa",
    ]

    static func detect(in text: String) -> [Candidate] {
        guard !text.isEmpty else { return [] }

        configureOnce()
        let ns = text as NSString
        let protected = TextRules.protectedRanges(in: text)
        let full = NSRange(location: 0, length: ns.length)

        let results = checker.check(
            text,
            range: full,
            types: NSTextCheckingResult.CheckingType.spelling.rawValue
                 | NSTextCheckingResult.CheckingType.grammar.rawValue,
            options: nil,
            inSpellDocumentWithTag: documentTag,
            orthography: nil,
            wordCount: nil
        )

        return results.compactMap { result -> Candidate? in
            let range = result.range
            guard range.location != NSNotFound, range.length > 0,
                  NSMaxRange(range) <= ns.length
            else { return nil }

            // Never edit inside code, URLs, mentions, paths, filenames or versions.
            guard !TextRules.isProtected(range, protected) else { return nil }

            let word = ns.substring(with: range)
            guard !looksLikeName(word, in: ns, at: range.location) else { return nil }

            // The abbreviation guard must look at the whole surrounding token, not the
            // flagged range. A checker flags only `dr` out of `tl;dr`, so comparing the
            // flagged substring against the allowlist misses it entirely.
            let token = surroundingToken(in: ns, around: range)
            guard !abbreviations.contains(token),
                  !abbreviations.contains(word.lowercased())
            else { return nil }

            let guesses = checker.guesses(
                forWordRange: range, in: text,
                language: language, inSpellDocumentWithTag: documentTag) ?? []

            let options = guesses.filter {
                !$0.trimmingCharacters(in: .whitespaces).isEmpty
                    && $0 != word
                    && isWordReplacement($0)
            }

            guard !options.isEmpty else { return nil }
            return Candidate(range: range, original: word, options: options)
        }
    }

    /// Applies chosen replacements. `choose` receives each candidate and returns the
    /// replacement; returning nil skips that edit entirely.
    ///
    /// Edits are applied right to left so earlier offsets stay valid. Never recompute
    /// ranges after mutating the string: compute once, apply in reverse, never re-scan.
    static func apply(
        _ candidates: [Candidate],
        to text: String,
        choose: (Candidate) -> String?
    ) -> String {
        var result = text
        for candidate in candidates.sorted(by: { $0.range.location > $1.range.location }) {
            guard let replacement = choose(candidate),
                  let range = Range(candidate.range, in: result)
            else { continue }
            result.replaceSubrange(range, with: replacement)
        }
        return result
    }

    // MARK: Guards

    /// A replacement containing no letter or digit is not a correction, it is a
    /// deletion wearing punctuation. Harper offered "," for both `honestly` and
    /// `otherwise`, producing sentences that begin with a comma, and in one case on
    /// text that was already correct.
    private static func isWordReplacement(_ candidate: String) -> Bool {
        candidate.contains { $0.isLetter || $0.isNumber }
    }

    /// An all-caps token or a mid-sentence capital is a name, a product or an
    /// initialism far more often than a misspelling. A dictionary cannot hold your
    /// colleagues' names, so the right move is to decline rather than guess.
    ///
    /// Unguarded, this class produced Arvind to Alvin, Karthik to Kathie, Ajith to
    /// Alioth, Priya to Oriya.
    private static func looksLikeName(_ word: String, in text: NSString, at start: Int) -> Bool {
        if word.count > 1, word.allSatisfy({ $0.isUppercase || $0.isNumber || $0 == "." }) {
            return true
        }
        guard let first = word.first, first.isUppercase else { return false }

        let before = text.substring(to: start).trimmingCharacters(in: .whitespacesAndNewlines)
        // A sentence-initial capital is just grammar, not a name.
        guard let last = before.last else { return false }
        return !".?!".contains(last)
    }

    private static func surroundingToken(in text: NSString, around range: NSRange) -> String {
        let separators: Set<unichar> = [32, 10, 9]  // space, newline, tab

        var start = range.location
        while start > 0, !separators.contains(text.character(at: start - 1)) { start -= 1 }

        var end = NSMaxRange(range)
        while end < text.length, !separators.contains(text.character(at: end)) { end += 1 }

        return text.substring(with: NSRange(location: start, length: end - start))
            .trimmingCharacters(in: CharacterSet(charactersIn: ".,:;!?\"'()[]"))
            .lowercased()
    }
}
