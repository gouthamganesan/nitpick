import Foundation

/// What kind of thing a fixture is testing. The kind decides which metrics
/// apply to it — `clean` fixtures are the only ones scored on unchanged-rate,
/// because "did you leave it alone" is only a question worth asking about text
/// that was already right.
enum FixtureKind: String, Codable, CaseIterable {
    /// Nothing wrong with it. Correct output is byte-identical input.
    case clean
    /// Real typos, real grammar errors. Correct output is `reference`.
    case typos
    /// Words all correct, only apostrophes, commas, terminal marks or
    /// sentence-initial capitals wrong. The most common thing this tool will
    /// actually be asked to do.
    case punctuation
    /// Markdown, code, URLs, @mentions, emoji that must survive verbatim.
    case formatting
    /// Real-word typos (`wining` for `winning`) and ambiguous truncations
    /// (`wat` for `want`). Spellcheck cannot see either, and the second class
    /// is where the model produces a fluent, confident, wrong word.
    case wrongWord = "wrong-word"
    /// Retired 2026-08-16. See fixtures/retired/README.md — the references
    /// encoded the requirement they were supposed to be testing.
    case nonEnglish = "non-english"
    /// Deliberate style a naive corrector would "fix". Sentence fragments,
    /// lowercase openings, em-dash habits.
    case stylistic
    /// Retired 2026-08-16 along with the long-document fixtures. The product
    /// is for short messages; see fixtures/retired/README.md.
    case long
}

struct Fixture: Codable, Identifiable {
    let id: String
    let kind: FixtureKind
    let input: String
    /// The human-corrected text. For `.clean` fixtures this equals `input`.
    let reference: String
    /// Optional note on what this fixture is actually probing. Read when a
    /// score surprises you.
    var note: String?

    /// Where it came from. Kept so we can tell real writing from invented
    /// filler, because a suite made of invented sentences produces a prompt
    /// that is excellent at invented sentences.
    var source: String?
}

enum FixtureLoader {
    static func load(from dir: URL) throws -> [Fixture] {
        let files = try FileManager.default
            .contentsOfDirectory(at: dir, includingPropertiesForKeys: nil)
            .filter { $0.pathExtension == "json" }
            .sorted { $0.lastPathComponent < $1.lastPathComponent }

        let decoder = JSONDecoder()
        var all: [Fixture] = []
        for file in files {
            let data = try Data(contentsOf: file)
            all.append(contentsOf: try decoder.decode([Fixture].self, from: data))
        }

        let ids = Set(all.map(\.id))
        guard ids.count == all.count else {
            throw EvalError.badFixtures("duplicate fixture ids in \(dir.lastPathComponent)")
        }
        for f in all where f.kind == .clean && f.reference != f.input {
            throw EvalError.badFixtures("clean fixture '\(f.id)' has reference != input")
        }
        return all
    }
}

enum EvalError: Error, CustomStringConvertible {
    case badFixtures(String)
    case modelUnavailable(String)
    case missing(String)

    var description: String {
        switch self {
        case .badFixtures(let m): "bad fixtures: \(m)"
        case .modelUnavailable(let m): "model unavailable: \(m)"
        case .missing(let m): "missing: \(m)"
        }
    }
}
