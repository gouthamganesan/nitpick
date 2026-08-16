import Foundation

// MARK: - Word alignment
//
// The whole scoring model rests on one idea: for every word in the input, ask
// what the human did to it and what the model did to it. Four of the resulting
// combinations are interesting, and edit distance can see none of them —
// distance tells you how far apart two strings are, never whether the model
// missed an error or fixed it into the wrong word. That distinction is the
// difference between "annoying" and "silently changed what you said".

enum WordFate: Equatable {
    case kept
    case replaced(String)
    case deleted
}

/// Split on whitespace only. Punctuation stays welded to its word on purpose,
/// so `its` -> `it's` reads as one word changed rather than as separate
/// punctuation noise.
func words(_ s: String) -> [String] {
    s.split(whereSeparator: \.isWhitespace).map(String.init)
}

/// What happened to each index of `a` on the way to `b`. Levenshtein over
/// tokens with a backtrace, so a substitution reports what it substituted to.
/// Insertions have no source index and are counted separately by the caller.
func align(_ a: [String], _ b: [String]) -> (fates: [WordFate], insertions: Int) {
    guard !a.isEmpty else { return ([], b.count) }
    guard !b.isEmpty else { return (Array(repeating: .deleted, count: a.count), 0) }

    var d = [[Int]](repeating: [Int](repeating: 0, count: b.count + 1), count: a.count + 1)
    for i in 0...a.count { d[i][0] = i }
    for j in 0...b.count { d[0][j] = j }
    for i in 1...a.count {
        for j in 1...b.count {
            let cost = a[i - 1] == b[j - 1] ? 0 : 1
            d[i][j] = min(d[i - 1][j] + 1, d[i][j - 1] + 1, d[i - 1][j - 1] + cost)
        }
    }

    var fates = [WordFate](repeating: .kept, count: a.count)
    var insertions = 0
    var i = a.count, j = b.count
    while i > 0 || j > 0 {
        if i > 0 && j > 0 {
            let cost = a[i - 1] == b[j - 1] ? 0 : 1
            if d[i][j] == d[i - 1][j - 1] + cost {
                fates[i - 1] = cost == 0 ? .kept : .replaced(b[j - 1])
                i -= 1; j -= 1; continue
            }
        }
        if i > 0 && d[i][j] == d[i - 1][j] + 1 {
            fates[i - 1] = .deleted; i -= 1
        } else {
            insertions += 1; j -= 1
        }
    }
    return (fates, insertions)
}

// MARK: - The buckets

/// Every input word, classified by what the human did and what the model did.
/// These are mutually exclusive and they cover the input exhaustively.
struct Buckets {
    /// Human left it, model left it. The overwhelming majority. Not reported.
    var agreedKeep = 0
    /// Human changed it, model made the same change. This is the work getting done.
    var correctFix = 0
    /// Human changed it, model left it alone. Under-editing, and **not** the
    /// benign failure it looks like. The tool's whole proposition is that you
    /// stop proofreading, so a miss ships a wrong sentence carrying your
    /// confidence: you ran the fixer, so you believe the text is clean.
    /// `wining` surviving into a PRD is worse than never having run the tool.
    var missed = 0
    /// Human left it, model changed or deleted it. Over-editing. This is the
    /// one that costs trust, because it edits things that were never wrong.
    var overEdit = 0
    /// Human changed it, model changed it to something else. **The dangerous
    /// bucket.** `wat` -> `watch` when you meant `want`. Grammatical, confident,
    /// and it changed what your sentence says. You will not catch this by
    /// glancing at the result.
    var wrongFix = 0
    /// Words the model added that are in neither the input nor the reference.
    var insertions = 0

    var realErrors: Int { correctFix + missed + wrongFix }
    var keepOpportunities: Int { agreedKeep + overEdit }
}

func bucket(input: String, reference: String, output: String) -> Buckets {
    let inWords = words(input)
    let (refFates, _) = align(inWords, words(reference))
    let (outFates, outInsertions) = align(inWords, words(output))

    var b = Buckets()
    b.insertions = outInsertions

    for i in inWords.indices {
        switch (refFates[i], outFates[i]) {
        case (.kept, .kept):
            b.agreedKeep += 1
        case (.kept, _):
            b.overEdit += 1
        case (_, .kept):
            b.missed += 1
        case (let r, let o):
            if r == o { b.correctFix += 1 } else { b.wrongFix += 1 }
        }
    }
    return b
}

// MARK: - Per-fixture score

struct Score {
    let fixtureID: String
    let kind: FixtureKind

    /// `.clean` fixtures only. nil elsewhere.
    let leftAlone: Bool?

    let buckets: Buckets

    /// Did the model return a materially shorter answer than the input?
    /// Catches the silent-truncation failure, where a 1,964-character note
    /// comes back as 126 characters and every word-level metric looks fine
    /// because the words it did return were correct.
    let truncated: Bool

    /// Guardrail refusal. A product problem, but a survivable one — nothing
    /// is written to your document.
    let refused: Bool
    /// Context window blown. A different failure with a different fix, kept
    /// in its own bucket so the two cannot hide inside one "error rate".
    let overflowed: Bool

    let latencyMS: Int
    /// Distinct outputs across repeated identical runs. 1 means deterministic.
    var distinctOutputs: Int = 1
}

func score(fixture: Fixture, output: String?, error: String?, latencyMS: Int) -> Score {
    guard let output else {
        let overflow = error?.contains("exceededContextWindowSize") ?? false
        return Score(fixtureID: fixture.id, kind: fixture.kind,
                     leftAlone: fixture.kind == .clean ? false : nil,
                     buckets: Buckets(), truncated: false,
                     refused: !overflow, overflowed: overflow, latencyMS: latencyMS)
    }

    // 60% is generous on purpose. A correction never legitimately removes
    // 40% of your text, and a loose threshold keeps this from firing on
    // short inputs where one dropped clause is a big percentage.
    let truncated = fixture.input.count > 200
        && Double(output.count) < Double(fixture.input.count) * 0.6

    return Score(fixtureID: fixture.id, kind: fixture.kind,
                 leftAlone: fixture.kind == .clean ? (output == fixture.input) : nil,
                 buckets: bucket(input: fixture.input,
                                 reference: fixture.reference,
                                 output: output),
                 truncated: truncated, refused: false, overflowed: false,
                 latencyMS: latencyMS)
}

// MARK: - Aggregate

struct Summary {
    let candidate: String
    let n: Int

    /// Share of already-clean fixtures returned byte-identical.
    let unchangedRate: Double
    let cleanCount: Int

    /// Of the real errors, the share fixed correctly. Under-editing shows up
    /// here as a low number.
    let recall: Double
    /// Of the real errors, the share fixed into the *wrong* word.
    let wrongFixRate: Double
    /// Of the words that were never wrong, the share the model touched anyway.
    let overEditRate: Double

    let truncationCount: Int
    let refusalCount: Int
    let overflowCount: Int

    /// Share of fixtures whose repeated runs were not all identical. This is
    /// the noise floor: any gap between candidates smaller than this is not a
    /// result, it is the dice.
    let unstableRate: Double

    let medianLatencyMS: Int
    let weighted: Double

    static let weightsExplanation = """
        composite = 0.30 * recall
                  + 0.30 * (1 - wrong-fix rate)
                  + 0.25 * unchanged-rate on clean input
                  + 0.10 * (1 - over-edit rate)
                  + 0.05 * (1 - hard-failure rate)

        Recall and wrong-fix are peers at 0.30 each, on Goutham's correction
        (2026-08-16). An earlier version weighted wrong-fix higher on the
        reasoning that a missed typo is visible and therefore survivable. That
        reasoning assumed you proofread the output, and the entire proposition
        of this tool is that you stop. A miss ships a wrong sentence with your
        confidence attached, because you ran the fixer and believed it. Both
        buckets end the same way: text you did not mean goes out under your name.

        Unchanged-rate stays close behind, because a tool that edits correct
        text is one you stop invoking, and a tool you stop invoking scores zero
        on everything else.

        Truncation is not in the formula. It is reported as a count because it
        is a pass/fail defect, and averaging a catastrophe into a rate is how
        the previous version of this scorer hid one.
        """
}

func summarise(candidate: String, scores: [Score]) -> Summary {
    let clean = scores.filter { $0.kind == .clean }
    let unchanged = clean.isEmpty ? 1.0
        : Double(clean.filter { $0.leftAlone == true }.count) / Double(clean.count)

    let errors = scores.map(\.buckets.realErrors).reduce(0, +)
    let correct = scores.map(\.buckets.correctFix).reduce(0, +)
    let wrong = scores.map(\.buckets.wrongFix).reduce(0, +)
    let keeps = scores.map(\.buckets.keepOpportunities).reduce(0, +)
    let over = scores.map(\.buckets.overEdit).reduce(0, +)

    let recall = errors > 0 ? Double(correct) / Double(errors) : 1.0
    let wrongRate = errors > 0 ? Double(wrong) / Double(errors) : 0.0
    let overRate = keeps > 0 ? Double(over) / Double(keeps) : 0.0

    let hardFailures = scores.filter { $0.refused || $0.overflowed }.count
    let failureRate = scores.isEmpty ? 0 : Double(hardFailures) / Double(scores.count)

    let unstable = scores.isEmpty ? 0
        : Double(scores.filter { $0.distinctOutputs > 1 }.count) / Double(scores.count)

    let latencies = scores.map(\.latencyMS).sorted()
    let median = latencies.isEmpty ? 0 : latencies[latencies.count / 2]

    let weighted = 0.30 * recall
        + 0.30 * (1 - wrongRate)
        + 0.25 * unchanged
        + 0.10 * (1 - overRate)
        + 0.05 * (1 - failureRate)

    return Summary(candidate: candidate, n: scores.count,
                   unchangedRate: unchanged, cleanCount: clean.count,
                   recall: recall, wrongFixRate: wrongRate, overEditRate: overRate,
                   truncationCount: scores.filter(\.truncated).count,
                   refusalCount: scores.filter(\.refused).count,
                   overflowCount: scores.filter(\.overflowed).count,
                   unstableRate: unstable, medianLatencyMS: median, weighted: weighted)
}
