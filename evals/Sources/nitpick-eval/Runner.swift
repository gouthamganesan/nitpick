import Foundation
import FoundationModels

@available(macOS 26.0, *)
@Generable
struct CorrectionResult {
    @Guide(description: "The corrected text, and nothing else. No preamble, no explanation.")
    var corrected: String
}

/// Guided generation fills fields in declaration order, so whatever lands in
/// `scan` is in the model's context by the time it writes `corrected`. That
/// makes this a real chain-of-thought channel rather than a decorative one —
/// which is why the staged candidate gets its own struct instead of being told
/// to "think step by step" into a single string field it cannot use.
@available(macOS 26.0, *)
@Generable
struct StagedCorrection {
    @Guide(description: "Your scan of the input, in the format the instructions specify. Terse.")
    var scan: String
    @Guide(description: "The corrected text, and nothing else. No preamble, no explanation.")
    var corrected: String
}

struct Candidate {
    let name: String
    let instructions: String
    /// Opt-in to the two-field schema, by naming convention: any candidate file
    /// whose name begins with `staged` gets the scan field. Kept as a
    /// convention rather than config because the alternative is a marker line
    /// inside the prompt file, and the whole file has to *be* the prompt.
    var usesScanField: Bool = false
    /// Same convention: `edits*` candidates get the EditList schema. The model
    /// emits edits, EditApplier substitutes them into the original text, and
    /// the corrected string never passes through the model at all.
    var usesEditList: Bool = false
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
    /// Edit accounting, present for edit-list candidates and for voting runs.
    /// `proposedEdits` is what the model (or the union across vote samples)
    /// put forward; `survivingEdits` is what passed validation or the vote
    /// threshold. The gap between them is what the mechanism filtered.
    var proposedEdits: Int? = nil
    var survivingEdits: Int? = nil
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
    /// Edit-level majority voting (arXiv 2605.13624). `vote` samples per
    /// fixture instead of 1; only edits appearing in at least `tau` samples
    /// are applied. 1 means off. When on, sampling runs at `voteTemperature`
    /// — the paper uses 1.0 deliberately: high temperature buys diverse
    /// samples, and the vote turns that diversity into a filter. The drift
    /// the pinned-temperature runs treat as a defect is the signal here.
    var vote: Int = 1
    var tau: Int = 1
    var voteTemperature: Double = 1.0

    /// One model call: whichever schema the candidate opted into, reduced to
    /// corrected text. For an edit-list candidate the reduction runs the
    /// edits through EditApplier, so its safety rules hold on every sample.
    private struct Sample {
        let text: String
        let proposed: Int?
        let applied: Int?
    }

    private func sample(candidate: Candidate, input: String,
                        options: GenerationOptions) async throws -> Sample {
        // A fresh session per call, matching what the app now does. Reuse
        // would carry the transcript forward, so fixture 12 would be
        // corrected by a model that has already seen fixtures 1-11 — which
        // contaminates every number in the table and is invisible unless you
        // go looking for it.
        let session = LanguageModelSession(instructions: candidate.instructions)
        if candidate.usesEditList {
            let response = try await session.respond(
                to: input, generating: EditList.self, options: options)
            let result = EditApplier.apply(response.content.edits, to: input)
            return Sample(text: result.text, proposed: result.proposed, applied: result.applied)
        } else if candidate.usesScanField {
            let response = try await session.respond(
                to: input, generating: StagedCorrection.self, options: options)
            return Sample(text: response.content.corrected, proposed: nil, applied: nil)
        } else {
            let response = try await session.respond(
                to: input, generating: CorrectionResult.self, options: options)
            return Sample(text: response.content.corrected, proposed: nil, applied: nil)
        }
    }

    /// One voted attempt: k samples, edit sets derived by diffing each
    /// sample's text against the input, threshold at tau, apply winners.
    /// Samples that error are skipped; tau stays absolute, so lost samples
    /// make the vote stricter, never looser. If every sample fails the
    /// attempt fails.
    private func votedAttempt(candidate: Candidate, input: String,
                              options: GenerationOptions) async throws -> Sample {
        let inputWords = words(input)
        var sets: [Set<VoteEdit>] = []
        var lastError: Error?
        for _ in 0..<vote {
            do {
                let s = try await sample(candidate: candidate, input: input, options: options)
                sets.append(Voting.deriveEdits(input: inputWords, output: s.text))
            } catch {
                lastError = error
            }
        }
        guard !sets.isEmpty else { throw lastError! }
        let (winners, proposed) = Voting.vote(sets: sets, tau: tau)
        return Sample(text: Voting.apply(winners: winners, to: input),
                      proposed: proposed, applied: winners.count)
    }

    func run(candidate: Candidate, fixtures: [Fixture]) async -> [RunRecord] {
        var records: [RunRecord] = []
        let voting = vote > 1
        let options = GenerationOptions(temperature: voting ? voteTemperature : temperature)

        for fixture in fixtures {
            var seen: [String] = []
            var firstOutput: String?
            var firstError: String?
            var firstLatency = 0
            var firstProposed: Int?
            var firstSurviving: Int?

            for attempt in 0..<repeats {
                let start = Date()
                do {
                    let s: Sample = voting
                        ? try await votedAttempt(candidate: candidate, input: fixture.input, options: options)
                        : try await sample(candidate: candidate, input: fixture.input, options: options)
                    if !seen.contains(s.text) { seen.append(s.text) }
                    if attempt == 0 {
                        firstOutput = s.text
                        firstLatency = Int(Date().timeIntervalSince(start) * 1000)
                        firstProposed = s.proposed
                        firstSurviving = s.applied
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
                variants: seen.count > 1 ? seen : nil,
                proposedEdits: firstProposed,
                survivingEdits: firstSurviving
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
            let name = file.deletingPathExtension().lastPathComponent
            out.append(Candidate(name: name,
                                 instructions: text.trimmingCharacters(in: .whitespacesAndNewlines),
                                 usesScanField: name.hasPrefix("staged"),
                                 usesEditList: name.hasPrefix("edits")))
        }
        return out
    }
}
