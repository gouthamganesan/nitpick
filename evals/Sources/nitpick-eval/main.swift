import Foundation
import FoundationModels

// Paths are resolved from the package root so the tool runs the same from
// anywhere. `swift run` sets the cwd to the package dir.
let root = URL(fileURLWithPath: FileManager.default.currentDirectoryPath)
let fixturesDir = root.appending(path: "fixtures")
let candidatesDir = root.appending(path: "candidates")
let resultsDir = root.appending(path: "results")
let sharedPrompt = root.deletingLastPathComponent()
    .appending(path: "prompt/correction-instructions.md")

func flag(_ name: String) -> String? {
    guard let i = CommandLine.arguments.firstIndex(of: name),
          i + 1 < CommandLine.arguments.count else { return nil }
    return CommandLine.arguments[i + 1]
}

// `--repeats N` sets how many times each fixture runs. Default 3, which is
// enough to see instability without tripling the wall clock for nothing.
let repeats = max(1, Int(flag("--repeats") ?? "") ?? 3)

// `--only NAME` runs a single candidate, and `--into DIR` appends to an
// existing run directory. Together they let each candidate run as its own
// process. That matters for more than tidiness: throughput on this machine
// degrades badly under sustained inference — a four-hour unbroken run ended
// up ~50x slower per call than its first minutes — so the work has to be
// chunked, and a chunk that dies must not take the other chunks with it.
let only = flag("--only")
let into = flag("--into")

// Edit-level majority voting (arXiv 2605.13624). `--vote K` samples K
// candidates per fixture; `--tau N` keeps only edits appearing in at least N
// of them (default: simple majority of K); `--vote-temp T` sets the sampling
// temperature for voting runs, default 1.0 per the paper — the diversity that
// looks like drift at 0.1 is the raw material the vote filters. All three are
// inert unless --vote is 2 or more, so existing runs are untouched.
let vote = max(1, Int(flag("--vote") ?? "") ?? 1)
let tau = max(1, Int(flag("--tau") ?? "") ?? (vote / 2 + 1))
let voteTemp = Double(flag("--vote-temp") ?? "") ?? 1.0

func fail(_ message: String) -> Never {
    FileHandle.standardError.write(Data("error: \(message)\n".utf8))
    exit(1)
}

guard #available(macOS 26.0, *) else { fail("needs macOS 26") }

switch SystemLanguageModel.default.availability {
case .available: break
case .unavailable(let reason): fail("model unavailable: \(reason)")
@unknown default: fail("model availability unknown")
}

let fixtures: [Fixture]
do {
    fixtures = try FixtureLoader.load(from: fixturesDir)
} catch {
    fail("\(error)")
}
guard !fixtures.isEmpty else { fail("no fixtures in \(fixturesDir.path)") }

var candidates: [Candidate]
do {
    candidates = try CandidateLoader.load(candidatesDir: candidatesDir, sharedPrompt: sharedPrompt)
} catch {
    fail("\(error)")
}
if let only {
    candidates = candidates.filter { $0.name.contains(only) }
    guard !candidates.isEmpty else { fail("no candidate matching '\(only)'") }
}
guard !candidates.isEmpty else { fail("no candidates") }

let stamp = into ?? ISO8601DateFormatter().string(from: Date())
    .replacingOccurrences(of: ":", with: "-")
let runDir = resultsDir.appending(path: stamp)
try? FileManager.default.createDirectory(at: runDir, withIntermediateDirectories: true)

print("""
    fixtures: \(fixtures.count)   candidates: \(candidates.count)   \
    repeats: \(repeats)   run: \(stamp)
    """)
if vote > 1 {
    print("voting: \(vote) samples, tau \(tau), temperature \(voteTemp)")
}
for kind in FixtureKind.allCases {
    let n = fixtures.filter { $0.kind == kind }.count
    if n > 0 { print("  \(kind.rawValue.padding(toLength: 14, withPad: " ", startingAt: 0)) \(n)") }
}
print("")

let runner = Runner(temperature: 0.1, repeats: repeats,
                    vote: vote, tau: tau, voteTemperature: voteTemp)
var summaries: [Summary] = []

let encoder = JSONEncoder()
encoder.outputFormatting = [.prettyPrinted, .sortedKeys]

for candidate in candidates {
    print("running \(candidate.name)")
    let records = await runner.run(candidate: candidate, fixtures: fixtures)

    // Persist THIS candidate before starting the next one. The previous
    // version accumulated everything in memory and wrote once at the end, so
    // killing a stalled run at 86% threw away all four completed candidates.
    // Hours of model time, unrecoverable, because the results only existed in
    // a variable.
    let safe = candidate.name.replacingOccurrences(of: " ", with: "-")
        .replacingOccurrences(of: "(", with: "").replacingOccurrences(of: ")", with: "")
    try? encoder.encode(records).write(to: runDir.appending(path: "raw-\(safe).json"))

    let byID = Dictionary(uniqueKeysWithValues: fixtures.map { ($0.id, $0) })
    let scores = records.compactMap { record -> Score? in
        guard let fixture = byID[record.fixtureID] else { return nil }
        var s = score(fixture: fixture, output: record.output,
                      error: record.error, latencyMS: record.latencyMS)
        s.distinctOutputs = record.distinctOutputs
        return s
    }
    summaries.append(summarise(candidate: candidate.name, scores: scores))
    Report.writeFailures(candidate: candidate.name, records: records, scores: scores, to: runDir)
}

Report.printTable(summaries)
print("\nraw outputs: \(runDir.path)")
