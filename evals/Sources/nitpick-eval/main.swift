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

// `--repeats N` sets how many times each fixture runs. Default 3, which is
// enough to see instability without tripling the wall clock for nothing.
var repeats = 3
if let i = CommandLine.arguments.firstIndex(of: "--repeats"),
   i + 1 < CommandLine.arguments.count,
   let n = Int(CommandLine.arguments[i + 1]) {
    repeats = max(1, n)
}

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

let candidates: [Candidate]
do {
    candidates = try CandidateLoader.load(candidatesDir: candidatesDir, sharedPrompt: sharedPrompt)
} catch {
    fail("\(error)")
}
guard !candidates.isEmpty else { fail("no candidates") }

let stamp = ISO8601DateFormatter().string(from: Date())
    .replacingOccurrences(of: ":", with: "-")
let runDir = resultsDir.appending(path: stamp)
try? FileManager.default.createDirectory(at: runDir, withIntermediateDirectories: true)

print("""
    fixtures: \(fixtures.count)   candidates: \(candidates.count)   \
    repeats: \(repeats)   run: \(stamp)
    """)
for kind in FixtureKind.allCases {
    let n = fixtures.filter { $0.kind == kind }.count
    if n > 0 { print("  \(kind.rawValue.padding(toLength: 14, withPad: " ", startingAt: 0)) \(n)") }
}
print("")

let runner = Runner(temperature: 0.1, repeats: repeats)
var summaries: [Summary] = []
var allRecords: [RunRecord] = []

for candidate in candidates {
    print("running \(candidate.name)")
    let records = await runner.run(candidate: candidate, fixtures: fixtures)
    allRecords.append(contentsOf: records)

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

let encoder = JSONEncoder()
encoder.outputFormatting = [.prettyPrinted, .sortedKeys]
try? encoder.encode(allRecords).write(to: runDir.appending(path: "raw.json"))

Report.printTable(summaries)
print("\nraw outputs: \(runDir.path)")
