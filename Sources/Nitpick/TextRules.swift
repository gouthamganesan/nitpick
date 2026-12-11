import Foundation

/// Deterministic corrections applied before any model is involved.
///
/// These exist because the eval measured them as the single largest win available:
/// **69% of everything the model failed to catch was a missing full stop**, and the
/// terminal-punctuation rule alone is worth 36 points of recall. No model is needed
/// to notice that a sentence has no full stop, and none should be asked.
///
/// Everything here runs in microseconds on precompiled patterns, with no allocation
/// beyond the output string. On short messages, which is the whole product, most
/// corrections should finish here and never wake the model at all.
enum TextRules {

    /// Applies every deterministic rule, in order. Convenience for tests and tooling;
    /// the live pipeline calls the two phases separately so the detector runs between
    /// them.
    static func apply(to text: String) -> String {
        applyTerminalPunctuation(to: applyContractions(to: text))
    }

    /// Phase one, before detection. Safe to run first because it only ever lengthens a
    /// word by an apostrophe, and the detector re-scans the result anyway.
    static func applyContractions(to text: String) -> String {
        fixContractions(in: text, protectedRanges: protectedRanges(in: text))
    }

    /// Phase two, and it must run **last**, after any detector substitutions have been
    /// applied. Adding a full stop first would shift every offset the detector reported
    /// against the original string.
    static func applyTerminalPunctuation(to text: String) -> String {
        addTerminalPunctuation(to: text)
    }

    // Sentence-initial capitalisation is deliberately NOT applied, and this is a
    // measured decision rather than an omission.
    //
    // The 20-fixture smoke set expects it: several of its references differ from our
    // output only by a leading capital. But applying it to the 261-fixture set took
    // exact matches from 157 to 58 and damaged from 0 to 6, because Goutham's real
    // messages are lowercase by convention and their references are lowercase too.
    //
    // The two fixture sets encode contradictory expectations about the same behaviour.
    // The 261 set reflects how he actually writes, so it wins until he says otherwise.
    // `capitaliseFirstLetter` is kept below, unused, so the next person does not have
    // to rediscover this by shipping it.

    /// Capitalises the opening letter of the message.
    ///
    /// This was the model's job and it should never have been: it is a deterministic
    /// property of the first character, and the model got it wrong often enough to fail
    /// fixtures on that alone. Measured on the 20-fixture smoke set, two failures were
    /// *only* a missing leading capital.
    ///
    /// Skips anything that is not prose: code fences, quotes, headings, table rows,
    /// bullets, URLs, mentions and paths all legitimately start lowercase.
    private static func capitaliseFirstLetter(in text: String) -> String {
        guard let first = text.first, first.isLowercase, first.isLetter else { return text }

        let opener = text.prefix(while: { !$0.isWhitespace })
        // A lowercase first token that is protected is deliberate, not an error.
        let protectedOpeners = ["http", "www.", "@", "/", "`", "#", ">", "|", "-", "*"]
        guard !protectedOpeners.contains(where: { opener.lowercased().hasPrefix($0) }) else {
            return text
        }
        // A bare commit subject is conventionally lowercase-safe but usually already
        // capitalised; leaving it alone costs nothing and avoids a fight.
        guard !looksLikeCommitSubject(text.trimmingCharacters(in: .whitespaces)) else {
            return text
        }

        return first.uppercased() + text.dropFirst()
    }

    // MARK: Protected spans

    /// Regions no corrector may touch: code, URLs, mentions, paths, endpoints,
    /// work-item keys, query params, filenames, version tokens, globs.
    ///
    /// This is not caution for its own sake. Measured damage from an unguarded
    /// spell-checker on exactly these spans: `@arvind` became `@around`,
    /// `fixtures/*.json` became `fixtures/*.job`, `/v2/merchants/` became
    /// `/vi/merchants/`, `?limit=` became `?Limit=`. A dictionary has no business
    /// inside a URL, so the fix is a hard exclusion rather than a better dictionary.
    private static let protectedPatterns: [NSRegularExpression] = [
        "`[^`]*`",                                  // inline code
        "```[\\s\\S]*?```",                         // fenced blocks
        "\\bhttps?://\\S+",
        "\\bwww\\.\\S+",
        "@[A-Za-z0-9_.-]+",                         // @mentions
        "\\B/[A-Za-z0-9_{}/.-]+",                   // /v2/merchants/{id}
        "\\?[A-Za-z0-9_]+=",                        // ?limit=  ?cursor=
        "\\b[A-Za-z0-9_-]+\\.(json|md|swift|js|mjs|py|ts|txt|png|pdf|yaml|yml|toml|sh)\\b",
        "\\b[A-Z]{2,}-\\d+\\b",                     // BUILD-42
        "\\b[vV]\\d+(\\.\\d+)*\\b",                 // v1, v2.1
        "\\b\\w+\\(\\)",                            // prewarm()
        "\\b\\d+(\\.\\d+)?(ms|s|kb|mb|gb|px|%)\\b",
        "\\*[\\w.*/-]+\\*?",                        // globs
    ].compactMap { try? NSRegularExpression(pattern: $0, options: [.caseInsensitive]) }

    /// Shared with `SpellDetector`. The guards are the portable part of this design and
    /// must not depend on which detector happens to be underneath: an unguarded
    /// dictionary run across a URL is bad regardless of whose dictionary it is.
    static func protectedRanges(in text: String) -> [NSRange] {
        let full = NSRange(text.startIndex..., in: text)
        return protectedPatterns.flatMap { regex in
            regex.matches(in: text, range: full).map(\.range)
        }
    }

    static func isProtected(_ range: NSRange, _ ranges: [NSRange]) -> Bool {
        ranges.contains { NSIntersectionRange($0, range).length > 0 }
    }

    // MARK: Contractions

    /// Contractions whose bare form is **not** itself a normal English word, so the
    /// apostrophe can be inserted without reading the context.
    ///
    /// Deliberately excludes `its`, `lets`, `ill`, `wont`, `were` and `shed`. Each is
    /// a real word, and "fixing" one is the confidently-wrong correction this project
    /// exists to avoid. Those stay a judgement call, which means they stay the
    /// model's problem.
    private static let contractions: [String: String] = [
        "dont": "don't", "cant": "can't", "isnt": "isn't", "arent": "aren't",
        "wasnt": "wasn't", "werent": "weren't", "hasnt": "hasn't", "havent": "haven't",
        "hadnt": "hadn't", "doesnt": "doesn't", "didnt": "didn't", "couldnt": "couldn't",
        "shouldnt": "shouldn't", "wouldnt": "wouldn't", "youre": "you're",
        "theyre": "they're", "weve": "we've", "ive": "I've", "im": "I'm",
        "thats": "that's", "whats": "what's", "wheres": "where's", "theres": "there's",
        "heres": "here's", "youve": "you've", "wouldve": "would've",
        "couldve": "could've", "shouldve": "should've", "aint": "ain't",
        "mustnt": "mustn't", "neednt": "needn't", "theyve": "they've",
        "theyll": "they'll", "youll": "you'll",
    ]

    private static let wordPattern = try! NSRegularExpression(pattern: "\\b[A-Za-z]+\\b")

    private static func fixContractions(in text: String, protectedRanges: [NSRange]) -> String {
        let full = NSRange(text.startIndex..., in: text)
        let matches = wordPattern.matches(in: text, range: full)

        var result = text
        // Right to left, so earlier offsets stay valid as the string changes length.
        for match in matches.reversed() {
            guard !isProtected(match.range, protectedRanges),
                  let range = Range(match.range, in: text)
            else { continue }

            let word = String(text[range])
            guard let fixed = contractions[word.lowercased()] else { continue }

            result.replaceSubrange(range, with: matchingCase(of: word, in: fixed))
        }
        return result
    }

    /// Keeps the writer's own capitalisation of the first letter.
    private static func matchingCase(of original: String, in replacement: String) -> String {
        guard let first = original.first, first.isUppercase else { return replacement }
        return replacement.prefix(1).uppercased() + replacement.dropFirst()
    }

    // MARK: Terminal punctuation

    /// Openers that make the final clause a question rather than a statement.
    private static let questionOpener = try! NSRegularExpression(
        pattern: "^(what|why|when|where|who|whom|whose|which|how|is|are|was|were|do|does|did|can|could|should|would|will|shall|have|has|had|any|anyone|anybody)\\b",
        options: [.caseInsensitive])

    private static let commitPrefix = try! NSRegularExpression(
        pattern: "^(fix|feat|chore|refactor|docs|test|perf|build|ci|style|revert)(\\([^)]*\\))?:\\s",
        options: [.caseInsensitive])

    /// A bare commit subject: one line, opening with an imperative verb, no full stop.
    ///
    /// The conventional-commit guard only catches the `fix:` / `feat(x):` form. Git
    /// subjects written in plain imperative, "Fix race condition in message send
    /// retry", look exactly like a sentence to a rule and are conventionally written
    /// *without* a full stop. Commit messages are in scope for this tool, so adding
    /// one there is damage rather than a correction.
    ///
    /// The asymmetry is deliberate. If this guard fires on a genuine Slack message
    /// the cost is one missing full stop, which nobody notices. If it fails to fire
    /// on a commit subject the cost is visibly wrong punctuation in a permanent
    /// record. Under-correcting is the cheaper mistake, so this leans that way.
    private static let imperativeVerbs: Set<String> = [
        "fix", "add", "remove", "update", "refactor", "bump", "drop", "move", "rename",
        "handle", "prevent", "revert", "support", "allow", "disable", "enable", "make",
        "use", "avoid", "cache", "expose", "extract", "inline", "guard", "skip",
        "split", "merge", "wire", "port", "clean", "correct", "restore", "replace",
        "reduce", "improve", "implement",
    ]

    /// A subject pronoun means someone is talking, not labelling a commit.
    private static let subjectPronouns: Set<String> = [
        "i", "we", "you", "he", "she", "it", "they", "this", "that", "let's", "lets",
    ]

    /// Four signals together, because the leading verb alone is not enough.
    ///
    /// A test caught this: "fix this before we ship it, please" was being read as a
    /// commit subject and left unpunctuated, purely because it starts with "fix". Real
    /// git subjects are short, have no internal punctuation, and never say "we".
    private static func looksLikeCommitSubject(_ text: String) -> Bool {
        guard !text.contains(","), !text.contains(";") else { return false }

        let words = text.split(separator: " ").map(String.init)
        guard words.count >= 3, words.count <= 12,
              let first = words.first,
              imperativeVerbs.contains(first.lowercased())
        else { return false }

        return !words.contains { subjectPronouns.contains($0.lowercased()) }
    }

    private static let structuralLine = try! NSRegularExpression(
        pattern: "^\\s*(#{1,6}\\s|\\||```|>)")

    private static let bulletPrefix = try! NSRegularExpression(pattern: "^(\\s*[-*+]\\s+)(.*)$")

    /// Adds the terminal mark to anything reading as a complete sentence.
    ///
    /// Deliberately conservative, because this runs on the user's text with no
    /// confirmation. Fragments, one and two word replies, commit messages, headings,
    /// table rows and code all keep their bare ending.
    ///
    /// Only the **final** clause chooses between a full stop and a question mark.
    /// "What is the ETA? Nobody knows" opens as a question and closes as a statement,
    /// and getting that backwards would be a visible, silly error.
    private static func addTerminalPunctuation(to text: String) -> String {
        let lines = text.components(separatedBy: "\n")

        // The commit-subject guard only makes sense for a single line. A git subject
        // is one line by definition, and the same words inside a paragraph are just
        // a sentence.
        if lines.count == 1, looksLikeCommitSubject(text.trimmingCharacters(in: .whitespaces)) {
            return text
        }

        return lines.map(terminalMark(forLine:)).joined(separator: "\n")
    }

    private static func terminalMark(forLine line: String) -> String {
        let trimmed = line.replacingOccurrences(
            of: "\\s+$", with: "", options: .regularExpression)
        guard !trimmed.isEmpty else { return line }

        if matches(structuralLine, trimmed) { return line }
        if matches(commitPrefix, trimmed.trimmingCharacters(in: .whitespaces)) { return line }
        if let last = trimmed.last, ".?!:;`".contains(last) { return line }

        // A bullet's marker is not part of the sentence being judged.
        let body = capturedGroup(bulletPrefix, in: trimmed, group: 2) ?? trimmed

        let words = body.split(whereSeparator: \.isWhitespace)
        guard words.count > 2 else { return line }

        let finalClause = body
            .components(separatedBy: .init(charactersIn: ".?!"))
            .last?
            .trimmingCharacters(in: .whitespaces) ?? body
        let stripped = finalClause.replacingOccurrences(
            of: "^[\\W_]+", with: "", options: .regularExpression)

        return trimmed + (matches(questionOpener, stripped) ? "?" : ".")
    }

    // MARK: Regex helpers

    private static func matches(_ regex: NSRegularExpression, _ string: String) -> Bool {
        regex.firstMatch(in: string, range: NSRange(string.startIndex..., in: string)) != nil
    }

    private static func capturedGroup(
        _ regex: NSRegularExpression, in string: String, group: Int
    ) -> String? {
        let range = NSRange(string.startIndex..., in: string)
        guard let match = regex.firstMatch(in: string, range: range),
              match.numberOfRanges > group,
              let captured = Range(match.range(at: group), in: string)
        else { return nil }
        return String(string[captured])
    }
}
