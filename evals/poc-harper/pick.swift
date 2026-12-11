// POC stage 2 of 3: the model chooses between Harper's candidates.
//
// This is the detection/correction split the GEC literature describes, with
// Harper as the detector. Harper is very good at finding that a word is wrong
// and very bad at deciding which word was meant, because its suggestions are
// ranked by dictionary proximity rather than context — for "shoud" it offers
// ["shod", "should", "shout"] and the right answer is second.
//
// So the model never writes text here. It picks an index from a closed list.
// It cannot invent "watch" for "wat", cannot delete a word, and cannot truncate
// a sentence, because none of those are expressible in the output space.
//
//   swift pick.swift choices.json picks.json

import Foundation
import FoundationModels

struct Choice: Codable {
    let id: String        // fixtureID
    let input: String
    let word: String
    let start: Int
    let end: Int
    let candidates: [String]
}

struct Pick: Codable {
    let id: String
    let start: Int
    let end: Int
    let chosen: String
    let fellBack: Bool
    let latencyMS: Int
}

@available(macOS 26.0, *)
@Generable
struct Chosen {
    @Guide(description: "Exactly one word, copied verbatim from the numbered options. Nothing else.")
    var word: String
}

let args = CommandLine.arguments
guard args.count >= 3 else {
    FileHandle.standardError.write(Data("usage: swift pick.swift <choices.json> <picks.json>\n".utf8))
    exit(1)
}

let choices = try JSONDecoder().decode([Choice].self, from: Data(contentsOf: URL(fileURLWithPath: args[1])))

let instructions = """
You resolve misspellings. You are given a sentence, one misspelled word from it, \
and a numbered list of candidate corrections. Exactly one candidate is the word \
the writer meant.

Choose the candidate that fits the meaning of the sentence. Reply with that \
candidate copied exactly as written. Never reply with a word that is not on the \
list, and never reply with the misspelling itself.
"""

var picks: [Pick] = []
if #available(macOS 26.0, *) {
    let options = GenerationOptions(temperature: 0.1)
    for (n, c) in choices.enumerated() {
        let numbered = c.candidates.enumerated()
            .map { "\($0.offset + 1). \($0.element)" }.joined(separator: "\n")
        let prompt = """
            Sentence: \(c.input)

            Misspelled word: \(c.word)

            Candidates:
            \(numbered)
            """
        let start = Date()
        var chosen = c.candidates[0]
        var fellBack = true
        do {
            let session = LanguageModelSession(instructions: instructions)
            let r = try await session.respond(to: prompt, generating: Chosen.self, options: options)
            let answer = r.content.word.trimmingCharacters(in: .whitespacesAndNewlines)
            // Validate against the closed list. An answer outside it is the one
            // failure mode left, and it degrades to Harper's own ranking rather
            // than putting an invented word into the user's sentence.
            if let match = c.candidates.first(where: { $0.caseInsensitiveCompare(answer) == .orderedSame }) {
                chosen = match
                fellBack = false
            }
        } catch {
            // Guardrail refusal or overflow: keep Harper's first suggestion.
        }
        picks.append(Pick(id: c.id, start: c.start, end: c.end, chosen: chosen,
                          fellBack: fellBack, latencyMS: Int(Date().timeIntervalSince(start) * 1000)))
        if (n + 1) % 25 == 0 {
            FileHandle.standardError.write(Data("  \(n + 1)/\(choices.count)\n".utf8))
        }
    }
}

let encoder = JSONEncoder()
encoder.outputFormatting = [.prettyPrinted, .sortedKeys]
try encoder.encode(picks).write(to: URL(fileURLWithPath: args[2]))

let fell = picks.filter(\.fellBack).count
let lat = picks.map(\.latencyMS).sorted()
print("picked \(picks.count), model answered off-list \(fell) times (fell back to Harper), "
      + "p50 \(lat.isEmpty ? 0 : lat[lat.count / 2])ms")
