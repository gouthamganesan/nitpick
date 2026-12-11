// Alternative to Harper: macOS's own NSSpellChecker as the detector.
//
// Same architecture, different detector. Worth measuring because if it lands
// near Harper's guarded score it removes the whole dependency question — no
// Rust toolchain, no staticlib, no added binary size, ships with the OS.
//
// The guards are the transferable part and are ported verbatim in spirit from
// poc-harper/harper_correct.mjs: raw NSSpellChecker will mangle names and code
// exactly as raw Harper did, because the failure is not the dictionary, it is
// running a dictionary over text that is not prose.
//
//   swift nsspell.swift <runDir> <variant>            # emit corrections
//   swift nsspell.swift <runDir> <variant> --choices f # emit ambiguous choices

import Foundation
import AppKit

// ---------------------------------------------------------------- fixtures

struct Fixture: Codable {
    let id: String, kind: String, input: String, reference: String
}
struct RunRecord: Codable {
    let candidate: String, fixtureID: String, kind: String
    let input: String, reference: String
    let output: String?, error: String?
    let latencyMS: Int, distinctOutputs: Int
    let variants: [String]?
    let proposedEdits: Int?, survivingEdits: Int?
}
struct Choice: Codable {
    let id: String, input: String, word: String
    let start: Int, end: Int, candidates: [String]
}

let args = CommandLine.arguments
guard args.count >= 3 else { fputs("usage: nsspell.swift <runDir> <variant> [--choices f]\n", stderr); exit(1) }
let runDir = URL(fileURLWithPath: args[1])
let variant = args[2]
let choicesOut = args.firstIndex(of: "--choices").map { args[$0 + 1] }
let picksIn = args.firstIndex(of: "--picks").map { args[$0 + 1] }

let evalsRoot = URL(fileURLWithPath: FileManager.default.currentDirectoryPath)
    .appending(path: "..").standardized
let fxDir = evalsRoot.appending(path: "fixtures")
var fixtures: [Fixture] = []
for f in try FileManager.default.contentsOfDirectory(at: fxDir, includingPropertiesForKeys: nil)
    .filter({ $0.pathExtension == "json" }).sorted(by: { $0.lastPathComponent < $1.lastPathComponent }) {
    fixtures += try JSONDecoder().decode([Fixture].self, from: Data(contentsOf: f))
}

struct Pick: Codable { let id: String; let start: Int; let end: Int; let chosen: String }
var picksByID: [String: [Pick]] = [:]
if let p = picksIn, let d = try? Data(contentsOf: URL(fileURLWithPath: p)),
   let picks = try? JSONDecoder().decode([Pick].self, from: d) {
    for pick in picks { picksByID[pick.id, default: []].append(pick) }
}

// ---------------------------------------------------------------- guards

let protectedPatterns = [
    "`[^`]*`", "https?://\\S+", "www\\.\\S+", "@[A-Za-z0-9_.-]+",
    "(?<![A-Za-z0-9])/[A-Za-z0-9_{}/.-]+", "\\?[A-Za-z0-9_]+=",
    "\\b[A-Za-z0-9_-]+\\.(json|md|swift|js|mjs|py|ts|txt|png|pdf|yaml|yml|toml|sh)\\b",
    "\\b[A-Z]{2,}-\\d+\\b", "\\b[vV]\\d+(\\.\\d+)*\\b", "\\b\\w+\\(\\)",
    "\\b\\d+(\\.\\d+)?(ms|s|kb|mb|gb|px|%)\\b", "\\*[\\w.*/-]+\\*?",
].compactMap { try? NSRegularExpression(pattern: $0, options: [.caseInsensitive]) }

func protectedRanges(_ s: String) -> [NSRange] {
    let full = NSRange(s.startIndex..., in: s)
    return protectedPatterns.flatMap { $0.matches(in: s, range: full).map(\.range) }
}
func isProtected(_ ranges: [NSRange], _ r: NSRange) -> Bool {
    ranges.contains { NSIntersectionRange($0, r).length > 0 }
}

/// Abbreviations a working PM types constantly and no dictionary holds.
/// Harper turned `tl;dr` into `their` three times in 261 fixtures and `q3`
/// into `qr`. NSSpellChecker leaves all of them alone, so this is insurance
/// rather than a fix — but the guard set is the portable part of this design
/// and it should not depend on which detector happens to be underneath.
let abbreviations: Set<String> = ["tl;dr", "tldr", "fyi", "iirc", "afaik", "wrt", "eta",
    "poc", "mvp", "kpi", "wip", "eod", "eow", "ooo", "asap", "faq", "roi", "nps",
    "q1", "q2", "q3", "q4", "h1", "h2", "d7", "d30", "api", "otp", "ui", "ux"]

/// A suggestion whose replacement contains no letter or digit is not a
/// correction, it is a deletion wearing punctuation. Harper offered "," for
/// both `honestly` and `otherwise`, producing sentences that begin with a
/// comma — visibly broken, and in one case on text that was already correct.
func isWordReplacement(_ s: String) -> Bool {
    s.rangeOfCharacter(from: .alphanumerics) != nil
}

/// Same rule as the Harper pipeline: an all-caps token or a mid-sentence
/// capital is a name, a product or an initialism far more often than a
/// misspelling, and a dictionary cannot hold your colleagues' names.
func looksLikeName(_ word: String, in s: NSString, at start: Int) -> Bool {
    if word.range(of: "^[A-Z0-9][A-Z0-9.]+$", options: .regularExpression) != nil { return true }
    guard word.first?.isUppercase == true else { return false }
    let before = s.substring(to: start).trimmingCharacters(in: .whitespaces)
    if before.isEmpty { return false }
    return !(before.hasSuffix(".") || before.hasSuffix("?") || before.hasSuffix("!"))
}

// ---------------------------------------------------------------- terminal rule

let questionOpeners: Set<String> = ["what","why","when","where","who","whom","whose","which","how",
    "is","are","was","were","do","does","did","can","could","should","would","will","shall",
    "have","has","had","any","anyone","anybody"]
let imperatives: Set<String> = ["fix","add","remove","update","refactor","bump","drop","move",
    "rename","handle","prevent","revert","support","allow","disable","enable","make","use",
    "avoid","cache","expose","extract","inline","guard","skip","split","merge","wire","port",
    "clean","correct","restore","replace","reduce","improve","implement"]
let pronouns: Set<String> = ["i","we","you","he","she","it","they","this","that","let's","lets"]

func looksLikeCommitSubject(_ t: String) -> Bool {
    if t.contains("\n") || t.contains(",") || t.contains(";") { return false }
    let w = t.split(separator: " ").map(String.init)
    guard w.count >= 3, w.count <= 12, imperatives.contains(w[0].lowercased()) else { return false }
    return !w.contains { pronouns.contains($0.lowercased()) }
}

func addTerminal(_ text: String) -> String {
    text.split(separator: "\n", omittingEmptySubsequences: false).map { line -> String in
        let t = String(line).trimmingCharacters(in: .whitespaces)
        if t.isEmpty { return String(line) }
        if t.hasPrefix("#") || t.hasPrefix("|") || t.hasPrefix("```") || t.hasPrefix(">") { return String(line) }
        if t.range(of: "^(fix|feat|chore|refactor|docs|test|perf|build|ci|style|revert)(\\([^)]*\\))?:\\s",
                   options: [.regularExpression, .caseInsensitive]) != nil { return String(line) }
        if let last = t.last, ".?!:;`".contains(last) { return String(line) }
        if looksLikeCommitSubject(t) { return String(line) }
        var body = t
        if let m = t.range(of: "^\\s*[-*+]\\s+", options: .regularExpression) { body = String(t[m.upperBound...]) }
        let words = body.split(separator: " ")
        if words.count <= 2 { return String(line) }
        let sentences = body.components(separatedBy: ". ")
        let lastSentence = sentences.last ?? body
        let opener = lastSentence.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
            .split(separator: " ").first.map(String.init)?.lowercased() ?? ""
        return String(line) + (questionOpeners.contains(opener) ? "?" : ".")
    }.joined(separator: "\n")
}

// ---------------------------------------------------------------- run

let checker = NSSpellChecker.shared
let tag = NSSpellChecker.uniqueSpellDocumentTag()
checker.setLanguage("en_GB")

var records: [RunRecord] = []
var choices: [Choice] = []
var proposedTotal = 0, appliedTotal = 0

for fx in fixtures {
    let t0 = Date()
    let ns = fx.input as NSString
    let ranges = protectedRanges(fx.input)
    let full = NSRange(location: 0, length: ns.length)

    let results = checker.check(
        fx.input, range: full,
        types: NSTextCheckingResult.CheckingType.spelling.rawValue
             | NSTextCheckingResult.CheckingType.grammar.rawValue,
        options: nil, inSpellDocumentWithTag: tag, orthography: nil, wordCount: nil)

    struct Edit { let range: NSRange; let replacement: String }
    var edits: [Edit] = []
    var proposed = 0

    for r in results {
        let range = r.range
        guard range.location != NSNotFound, range.length > 0 else { continue }
        proposed += 1
        if isProtected(ranges, range) { continue }
        let word = ns.substring(with: range)
        if looksLikeName(word, in: ns, at: range.location) { continue }
        // The abbreviation guard has to look at the surrounding token, not the
        // flagged range: a checker may flag only `dr` out of `tl;dr`.
        let tokenStart = ns.substring(to: range.location)
            .lastIndex(where: { $0 == " " || $0 == "\n" })
            .map { ns.substring(to: range.location).distance(from: ns.substring(to: range.location).startIndex, to: $0) + 1 } ?? 0
        let tokenEnd = (ns.substring(from: range.location).firstIndex(where: { $0 == " " || $0 == "\n" })
            .map { range.location + ns.substring(from: range.location).distance(from: ns.substring(from: range.location).startIndex, to: $0) }) ?? ns.length
        let token = ns.substring(with: NSRange(location: tokenStart, length: max(0, tokenEnd - tokenStart)))
            .trimmingCharacters(in: CharacterSet(charactersIn: ".,:!?")).lowercased()
        if abbreviations.contains(token) || abbreviations.contains(word.lowercased()) { continue }

        var cands = checker.guesses(forWordRange: range, in: fx.input,
                                    language: "en_GB", inSpellDocumentWithTag: tag) ?? []
        cands = cands.filter {
            !$0.trimmingCharacters(in: .whitespaces).isEmpty && $0 != word && isWordReplacement($0)
        }
        guard let first = cands.first else { continue }

        if choicesOut != nil {
            if cands.count > 1 {
                choices.append(Choice(id: fx.id, input: fx.input, word: word,
                                      start: range.location, end: range.location + range.length,
                                      candidates: Array(cands.prefix(5))))
            }
            continue
        }
        // The model's pick, when one was made for this exact span.
        let chosen = picksByID[fx.id]?.first {
            $0.start == range.location && $0.end == range.location + range.length
        }?.chosen ?? first
        edits.append(Edit(range: range, replacement: chosen))
    }

    if choicesOut != nil { continue }

    var out = fx.input
    var applied = 0
    for e in edits.sorted(by: { $0.range.location > $1.range.location }) {
        guard let r = Range(e.range, in: out) else { continue }
        out.replaceSubrange(r, with: e.replacement)
        applied += 1
    }
    out = addTerminal(out)
    proposedTotal += proposed; appliedTotal += applied

    records.append(RunRecord(
        candidate: variant, fixtureID: fx.id, kind: fx.kind,
        input: fx.input, reference: fx.reference, output: out, error: nil,
        latencyMS: Int(Date().timeIntervalSince(t0) * 1000),
        distinctOutputs: 1, variants: nil,
        proposedEdits: proposed, survivingEdits: applied))
}

let enc = JSONEncoder()
enc.outputFormatting = [.prettyPrinted, .sortedKeys]

if let out = choicesOut {
    try enc.encode(choices).write(to: URL(fileURLWithPath: out))
    print("emitted \(choices.count) ambiguous choices from \(Set(choices.map(\.id)).count) messages")
} else {
    try FileManager.default.createDirectory(at: runDir, withIntermediateDirectories: true)
    try enc.encode(records).write(to: runDir.appending(path: "raw-\(variant).json"))
    let lat = records.map(\.latencyMS).sorted()
    print("\(variant): \(records.count) fixtures, \(proposedTotal) flagged, \(appliedTotal) applied, "
          + "p50 \(lat[lat.count / 2])ms")
}
