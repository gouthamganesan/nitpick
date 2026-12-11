import Foundation

enum Report {
    static func printTable(_ summaries: [Summary]) {
        let cols = [
            ("candidate", 26), ("recall", 7), ("wrongfix", 9), ("unchanged", 10),
            ("overedit", 9), ("trunc", 6), ("refuse", 7), ("overflow", 9),
            ("unstable", 9), ("p50 ms", 7), ("score", 6)
        ]
        let header = cols.map { $0.0.padding(toLength: $0.1, withPad: " ", startingAt: 0) }
            .joined(separator: " ")
        print("\n" + header)
        print(String(repeating: "-", count: header.count))

        for s in summaries.sorted(by: { $0.weighted > $1.weighted }) {
            let cells = [
                s.candidate, pct(s.recall), pct(s.wrongFixRate),
                "\(pct(s.unchangedRate)) (\(s.cleanCount))", pct(s.overEditRate),
                "\(s.truncationCount)", "\(s.refusalCount)", "\(s.overflowCount)",
                pct(s.unstableRate), "\(s.medianLatencyMS)", fmt(s.weighted)
            ]
            print(zip(cells, cols).map { $0.padding(toLength: $1.1, withPad: " ", startingAt: 0) }
                .joined(separator: " "))
        }

        print("""

            recall     of the errors that were real, the share fixed correctly
            wrongfix   of the errors that were real, the share fixed to the WRONG word
                       (wat -> watch when you meant want). Fluent, confident, and it
                       changed what you said.
            unchanged  share of already-clean fixtures returned byte-identical (count in parens)
            overedit   of the words that were never wrong, the share touched anyway
            trunc      fixtures where the output came back materially shorter than the
                       input. Pass/fail, never averaged.
            refuse     guardrail refusals    overflow  context window blown
            unstable   share of fixtures whose repeated runs were not all identical.
                       THIS IS THE NOISE FLOOR. A gap between candidates smaller than
                       this number is not a result, it is the dice.

            score      \(Summary.weightsExplanation.replacingOccurrences(of: "\n", with: "\n           "))
            """)
    }

    /// Every failed fixture, written out in full. This file is the one worth
    /// opening: the table tells you a candidate lost, this tells you why.
    static func writeFailures(candidate: String, records: [RunRecord],
                              scores: [Score], to dir: URL) {
        let byID = Dictionary(uniqueKeysWithValues: scores.map { ($0.fixtureID, $0) })
        var lines = ["# \(candidate) — failures\n"]

        // Worst first: a truncation or a wrong fix outranks a stray comma.
        let ranked = records.sorted { a, b in
            (byID[a.fixtureID].map(severity) ?? 0) > (byID[b.fixtureID].map(severity) ?? 0)
        }

        for record in ranked {
            guard let s = byID[record.fixtureID], severity(s) > 0 else { continue }

            var why: [String] = []
            if s.truncated { why.append("TRUNCATED \(record.input.count) -> \(record.output?.count ?? 0) chars") }
            if s.refused { why.append("REFUSED by guardrails") }
            if s.overflowed { why.append("CONTEXT WINDOW BLOWN") }
            if s.buckets.wrongFix > 0 { why.append("\(s.buckets.wrongFix) wrong fix(es)") }
            if s.buckets.missed > 0 { why.append("\(s.buckets.missed) missed") }
            if s.leftAlone == false { why.append("edited clean input") }
            if s.buckets.overEdit > 0 { why.append("\(s.buckets.overEdit) over-edit(s)") }
            if s.distinctOutputs > 1 { why.append("UNSTABLE: \(s.distinctOutputs) distinct outputs") }
            if let p = record.proposedEdits, let kept = record.survivingEdits, p != kept {
                why.append("edits \(p) proposed -> \(kept) kept")
            }

            lines.append("""
                ## \(record.fixtureID)  (\(record.kind)) — \(why.joined(separator: ", "))

                ```
                IN   \(record.input)
                REF  \(record.reference)
                OUT  \(record.output ?? "<\(record.error ?? "no output")>")
                ```
                """)

            if let variants = record.variants, variants.count > 1 {
                lines.append("Distinct outputs across repeated identical runs:\n")
                for (n, v) in variants.enumerated() {
                    lines.append("```\n\(n + 1). \(v)\n```")
                }
            }
        }
        if lines.count == 1 { lines.append("_none_") }

        let safe = candidate.replacingOccurrences(of: " ", with: "-")
            .replacingOccurrences(of: "(", with: "").replacingOccurrences(of: ")", with: "")
        try? lines.joined(separator: "\n")
            .write(to: dir.appending(path: "failures-\(safe).md"), atomically: true, encoding: .utf8)
    }

    /// Ranking only. Truncation and wrong fixes are what you want at the top of
    /// the file; a single over-edit is what you want at the bottom.
    private static func severity(_ s: Score) -> Int {
        var v = 0
        if s.truncated { v += 1000 }
        if s.overflowed { v += 500 }
        if s.refused { v += 400 }
        v += s.buckets.wrongFix * 100
        v += s.buckets.missed * 40
        if s.leftAlone == false { v += 30 }
        v += s.buckets.overEdit * 10
        if s.distinctOutputs > 1 { v += 5 }
        return v
    }
}

func pct(_ v: Double) -> String { String(format: "%.0f%%", v * 100) }
func fmt(_ v: Double) -> String { String(format: "%.2f", v) }
