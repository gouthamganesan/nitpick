// End-to-end: rules -> NSSpellChecker + guards -> model edit-list -> validate.
// This is the shipping pipeline shape, run over the 20 discriminating fixtures.
// Testing the prompt alone would test something production never does, because
// the model only ever sees post-spellcheck text.
//
//   swift e2e.swift [--no-model]

import Foundation
import AppKit
import FoundationModels

struct Fixture: Codable { let id: String; let kind: String; let input: String; let reference: String }
@available(macOS 26.0, *) @Generable struct Edit {
    @Guide(description: "exact substring from the input, copied verbatim") var find: String
    @Guide(description: "what it should say instead") var replace: String
}
@available(macOS 26.0, *) @Generable struct EditList { var edits: [Edit] }

let useModel = !CommandLine.arguments.contains("--no-model")
let root = URL(fileURLWithPath: FileManager.default.currentDirectoryPath).appending(path: "..").standardizedFileURL
let fixtures = try JSONDecoder().decode([Fixture].self,
    from: Data(contentsOf: root.appending(path: "fixtures/smoke/20-discriminating.json")))
let instructions = try String(contentsOf: root.deletingLastPathComponent()
    .appending(path: "prompt/correction-instructions.md"), encoding: .utf8)
    .trimmingCharacters(in: .whitespacesAndNewlines)

// ------------------------------------------------------------------ guards

let protectedPatterns = ["`[^`]*`", "https?://\\S+", "@[A-Za-z0-9_.-]+",
    "(?<![A-Za-z0-9])/[A-Za-z0-9_{}/.-]+", "\\?[A-Za-z0-9_]+=",
    "\\b[A-Za-z0-9_-]+\\.(json|md|swift|py|txt|sh)\\b", "\\b[A-Z]{2,}-\\d+\\b",
    "\\b[vV]\\d+(\\.\\d+)*\\b", "\\b\\w+\\(\\)", "\\b\\d+(\\.\\d+)?(ms|s|kb|mb|gb|px|%)\\b",
].compactMap { try? NSRegularExpression(pattern: $0, options: [.caseInsensitive]) }
func protectedRanges(_ s: String) -> [NSRange] {
    protectedPatterns.flatMap { $0.matches(in: s, range: NSRange(s.startIndex..., in: s)).map(\.range) }
}
func isProtected(_ r: [NSRange], _ x: NSRange) -> Bool { r.contains { NSIntersectionRange($0, x).length > 0 } }

let abbreviations: Set<String> = ["tl;dr","tldr","fyi","iirc","afaik","wrt","eta","poc","mvp",
    "kpi","wip","eod","asap","roi","nps","q1","q2","q3","q4","d7","api","otp","ui","ux"]
let contractions: [String: String] = ["dont":"don't","cant":"can't","isnt":"isn't","arent":"aren't",
    "wasnt":"wasn't","hasnt":"hasn't","havent":"haven't","doesnt":"doesn't","didnt":"didn't",
    "couldnt":"couldn't","shouldnt":"shouldn't","wouldnt":"wouldn't","youre":"you're",
    "theyre":"they're","weve":"we've","ive":"I've","im":"I'm","thats":"that's","whats":"what's",
    "theres":"there's","youve":"you've","havnt":"haven't"]
let questionOpeners: Set<String> = ["what","why","when","where","who","which","how","is","are",
    "was","were","do","does","did","can","could","should","would","will","have","has","any"]
let imperatives: Set<String> = ["fix","add","remove","update","refactor","bump","drop","move",
    "rename","handle","prevent","support","allow","disable","enable","make","use","avoid","port"]
let pronouns: Set<String> = ["i","we","you","he","she","it","they","this","that","let's","lets"]

func looksLikeName(_ w: String, _ s: NSString, _ at: Int) -> Bool {
    if w.range(of: "^[A-Z0-9][A-Z0-9.]+$", options: .regularExpression) != nil { return true }
    guard w.first?.isUppercase == true else { return false }
    let before = s.substring(to: at).trimmingCharacters(in: .whitespaces)
    return !before.isEmpty && !(before.hasSuffix(".") || before.hasSuffix("?") || before.hasSuffix("!"))
}
func fixContractions(_ t: String) -> String {
    let pr = protectedRanges(t)
    let ns = t as NSString
    var out = ""; var i = 0
    let re = try! NSRegularExpression(pattern: "[A-Za-z]+")
    var last = 0
    for m in re.matches(in: t, range: NSRange(location: 0, length: ns.length)) {
        out += ns.substring(with: NSRange(location: last, length: m.range.location - last))
        let w = ns.substring(with: m.range)
        if !isProtected(pr, m.range), let f = contractions[w.lowercased()] {
            out += w.first!.isUppercase ? f.prefix(1).uppercased() + f.dropFirst() : f
        } else { out += w }
        last = m.range.location + m.range.length; i += 1
    }
    out += ns.substring(from: last)
    return out
}
func addTerminal(_ t: String) -> String {
    let s = t.trimmingCharacters(in: .whitespaces)
    if s.isEmpty { return t }
    if let l = s.last, ".?!:;`".contains(l) { return t }
    let w = s.split(separator: " ").map(String.init)
    if w.count <= 2 { return t }
    if imperatives.contains(w[0].lowercased()) && !s.contains(",") && !s.contains(";")
        && w.count <= 12 && !w.contains(where: { pronouns.contains($0.lowercased()) }) { return t }
    let lastSentence = s.components(separatedBy: ". ").last ?? s
    let opener = lastSentence.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        .split(separator: " ").first.map(String.init)?.lowercased() ?? ""
    return t + (questionOpeners.contains(opener) ? "?" : ".")
}

// ------------------------------------------------------------------ stages

let checker = NSSpellChecker.shared
let tag = NSSpellChecker.uniqueSpellDocumentTag()
checker.setLanguage("en_GB")

func spellStage(_ text: String) -> String {
    let ns = text as NSString
    let pr = protectedRanges(text)
    let results = checker.check(text, range: NSRange(location: 0, length: ns.length),
        types: NSTextCheckingResult.CheckingType.spelling.rawValue
             | NSTextCheckingResult.CheckingType.grammar.rawValue,
        options: nil, inSpellDocumentWithTag: tag, orthography: nil, wordCount: nil)
    var edits: [(NSRange, String)] = []
    for r in results {
        let range = r.range
        guard range.location != NSNotFound, range.length > 0, !isProtected(pr, range) else { continue }
        let word = ns.substring(with: range)
        if looksLikeName(word, ns, range.location) { continue }
        if abbreviations.contains(word.lowercased()) { continue }
        let tok = ns.substring(with: NSRange(location: max(0, range.location - 3),
            length: min(ns.length - max(0, range.location - 3), range.length + 6)))
            .trimmingCharacters(in: CharacterSet(charactersIn: " .,:!?")).lowercased()
        if abbreviations.contains(tok) { continue }
        guard let g = checker.guesses(forWordRange: range, in: text, language: "en_GB",
                                      inSpellDocumentWithTag: tag)?
            .first(where: { $0 != word && $0.rangeOfCharacter(from: .alphanumerics) != nil })
        else { continue }
        edits.append((range, g))
    }
    var out = text
    for (r, rep) in edits.sorted(by: { $0.0.location > $1.0.location }) {
        if let rr = Range(r, in: out) { out.replaceSubrange(rr, with: rep) }
    }
    return out
}

func lev(_ a: [Character], _ b: [Character]) -> Int {
    if a.isEmpty { return b.count }; if b.isEmpty { return a.count }
    var prev = Array(0...b.count), cur = [Int](repeating: 0, count: b.count + 1)
    for i in 1...a.count { cur[0] = i
        for j in 1...b.count { cur[j] = min(prev[j] + 1, cur[j-1] + 1, prev[j-1] + (a[i-1] == b[j-1] ? 0 : 1)) }
        swap(&prev, &cur) }
    return prev[b.count]
}

/// Every guard that stands between the model and the user's text.
func validate(_ e: Edit, in text: String) -> String? {
    let find = e.find, rep = e.replace
    if find.isEmpty || rep.trimmingCharacters(in: .whitespaces).isEmpty { return "empty" }
    if find.trimmingCharacters(in: .whitespaces) == rep.trimmingCharacters(in: .whitespaces) { return "no-op" }
    guard text.contains(find) else { return "not found" }
    let ns = text as NSString
    let r = ns.range(of: find)
    if isProtected(protectedRanges(text), r) { return "protected" }
    // Duplication: a correction never appends a clause.
    if rep.count > find.count + 12 && rep.count > find.count * 2 { return "duplication" }
    // Substitution: a correction is a small change to the same word.
    let d = Double(lev(Array(find.lowercased()), Array(rep.lowercased())))
    if d / Double(max(find.count, rep.count)) > 0.6 { return "too far" }
    return nil
}

// ------------------------------------------------------------------ run

var exact = 0, damaged = 0, rejects: [String: Int] = [:]
var totalMS = 0

for fx in fixtures {
    var text = addTerminal(spellStage(fixContractions(fx.input)))
    let afterRules = text
    var applied: [String] = []
    var note = ""

    if useModel, #available(macOS 26.0, *) {
        let t0 = Date()
        do {
            let s = LanguageModelSession(instructions: instructions)
            let r = try await s.respond(to: text, generating: EditList.self,
                                        options: GenerationOptions(temperature: 0.1))
            for e in r.content.edits {
                if let why = validate(e, in: text) { rejects[why, default: 0] += 1; continue }
                if let rr = text.range(of: e.find) {
                    text.replaceSubrange(rr, with: e.replace)
                    applied.append("\(e.find)→\(e.replace)")
                }
            }
        } catch {
            note = String(describing: error).contains("exceededContext") ? "  [MODEL RAN AWAY]" : "  [MODEL ERROR]"
        }
        totalMS += Int(Date().timeIntervalSince(t0) * 1000)
    }

    let ok = text == fx.reference
    if ok { exact += 1 }
    // "Damaged" = the model made it worse than the rules alone had it.
    let wasOK = afterRules == fx.reference
    if wasOK && !ok { damaged += 1 }

    print("\(ok ? "PASS" : "FAIL") \(fx.id)\(note)")
    if !ok {
        print("   typed  \(fx.input)")
        print("   want   \(fx.reference)")
        print("   rules  \(afterRules)")
        if useModel { print("   final  \(text)") }
        if !applied.isEmpty { print("   model  \(applied.joined(separator: " | "))") }
    }
}

print("\n\(exact)/\(fixtures.count) exact, \(damaged) damaged by the model"
      + (useModel ? ", \(totalMS / fixtures.count)ms avg model time" : " (rules only)"))
if !rejects.isEmpty {
    print("rejected edits: " + rejects.sorted { $0.value > $1.value }
        .map { "\($0.key) \($0.value)" }.joined(separator: ", "))
}
