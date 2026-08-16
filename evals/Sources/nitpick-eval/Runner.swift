import Foundation
import FoundationModels

@available(macOS 26.0, *)
@Generable
struct CorrectionResult {
    @Guide(description: "The corrected text, and nothing else. No preamble, no explanation.")
    var corrected: String
}

struct Candidate {
    let name: String
    let instructions: String
}

/// One fixture through one candidate. Kept on disk so a surprising score can be
/// read rather than guessed at. `output` is the first attempt; the repeats exist
/// to populate `distinctOutputs` and are not scored individually.
struct RunRecord: Codable {
    let candidate: String
    let fixtureID: String
    let kind: String
    let input: String
    let reference: String
    let output: String?
    let error: String?
    let latencyMS: Int
    /// How many different strings came back across identical repeated runs.
    /// 1 means deterministic. Anything higher is the noise floor made visible.
    let distinctOutputs: Int
    /// Every distinct output, when there was more than one. This is the
    /// evidence for the instability claim rather than a summary of it.
    let variants: [String]?
}

@available(macOS 26.0, *)
struct Runner {
    let temperature: Double
    /// How many times to run each fixture. Anything above 1 exists to measure
    /// the noise floor: the app session reported that identical input produces
    /// different capitalisation across runs, which means a candidate can win a
    /// fixture on a coin flip. Without this number there is no way to tell a
    /// real gap from the dice.
    let repeats: Int

    func run(candidate: Candidate, fixtures: [Fixture]) async -> [RunRecord] {
        var records: [RunRecord] = []
        let options = GenerationOptions(temperature: temperature)

        for fixture in fixtures {
            var seen: [String] = []
            var firstOutput: String?
            var firstError: String?
            var firstLatency = 0

            for attempt in 0..<repeats {
                // A fresh session per fixture, matching what the app now does.
                // Reuse would carry the transcript forward, so fixture 12 would
                // be corrected by a model that has already seen fixtures 1-11 —
                // which contaminates every number in the table and is invisible
                // unless you go looking for it.
                let session = LanguageModelSession(instructions: candidate.instructions)
                let start = Date()

                do {
                    let response = try await session.respond(
                        to: fixture.input,
                        generating: CorrectionResult.self,
                        options: options
                    )
                    let text = response.content.corrected
                    if !seen.contains(text) { seen.append(text) }
                    if attempt == 0 {
                        firstOutput = text
                        firstLatency = Int(Date().timeIntervalSince(start) * 1000)
                    }
                } catch {
                    if attempt == 0 {
                        firstError = String(describing: error)
                        firstLatency = Int(Date().timeIntervalSince(start) * 1000)
                    }
                    // A hard failure on one attempt still counts as an outcome
                    // that differs from a successful one.
                    let marker = "<error>"
                    if !seen.contains(marker) { seen.append(marker) }
                }
            }

            records.append(RunRecord(
                candidate: candidate.name,
                fixtureID: fixture.id,
                kind: fixture.kind.rawValue,
                input: fixture.input,
                reference: fixture.reference,
                output: firstOutput,
                error: firstError,
                latencyMS: firstLatency,
                distinctOutputs: max(1, seen.count),
                variants: seen.count > 1 ? seen : nil
            ))

            FileHandle.standardError.write(Data((seen.count > 1 ? "~" : ".").utf8))
        }
        FileHandle.standardError.write(Data("\n".utf8))
        return records
    }
}

enum CandidateLoader {
    /// Candidates are plain files: the whole file is the instructions string.
    /// The baseline is the live shared prompt, read from `prompt/` at the repo
    /// root, so the table always shows what would ship today.
    static func load(candidatesDir: URL, sharedPrompt: URL) throws -> [Candidate] {
        var out: [Candidate] = []

        if FileManager.default.fileExists(atPath: sharedPrompt.path) {
            let text = try String(contentsOf: sharedPrompt, encoding: .utf8)
            out.append(Candidate(name: "baseline (shipping)",
                                 instructions: text.trimmingCharacters(in: .whitespacesAndNewlines)))
        }

        guard FileManager.default.fileExists(atPath: candidatesDir.path) else { return out }
        let files = try FileManager.default
            .contentsOfDirectory(at: candidatesDir, includingPropertiesForKeys: nil)
            .filter { $0.pathExtension == "md" || $0.pathExtension == "txt" }
            .sorted { $0.lastPathComponent < $1.lastPathComponent }

        for file in files {
            let text = try String(contentsOf: file, encoding: .utf8)
            out.append(Candidate(name: file.deletingPathExtension().lastPathComponent,
                                 instructions: text.trimmingCharacters(in: .whitespacesAndNewlines)))
        }
        return out
    }
}
