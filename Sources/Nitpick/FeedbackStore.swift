import AppKit

/// Append-only local record of corrections you explicitly rated.
///
/// **This is the only thing in Nitpick that writes your text to disk and keeps it**,
/// which sits against everything else the product does: transient pasteboard marking,
/// restore in ~190ms, contents never logged at any level. So the consent model has to
/// carry the weight, and it does: *nothing is recorded unless you click a thumb*.
/// That is per-item consent, given at the moment of the item, with the text in front
/// of you.
///
/// Three things must never be added here, because each one breaks that consent:
/// automatic capture, sampling, and recording the un-rated cases "for balance".
/// The click is the consent. No click, no record.
///
/// Local file only. There is no network path in this type and there must never be one.
@MainActor
enum FeedbackStore {

    enum Verdict: String {
        case up
        case down
    }

    /// Deliberately the same shape as the eval fixtures, so rated pairs can flow
    /// straight into the test set with no conversion step.
    private struct Entry: Encodable {
        let id: String
        let kind: String
        let source: String
        let input: String
        let reference: String
        let note: String
        let verdict: String
        let app: String
        let ms: Int
        let version: String
    }

    static var fileURL: URL {
        let base = FileManager.default.urls(for: .applicationSupportDirectory, in: .userDomainMask)[0]
        return base.appending(path: "Nitpick", directoryHint: .isDirectory)
            .appending(path: "feedback.jsonl")
    }

    /// Records one rated correction.
    ///
    /// On a thumbs **up**, `reference` is the corrected output and the pair is ground
    /// truth. On a thumbs **down** it is what Nitpick wrongly produced, so it is a
    /// negative example and emphatically *not* the answer. The `note` field says which,
    /// in words, so nothing downstream can mistake one for the other by reading only
    /// the schema.
    static func record(
        input: String,
        output: String,
        verdict: Verdict,
        appName: String,
        elapsedMS: Int
    ) {
        let entry = Entry(
            id: "fb-\(timestamp())",
            kind: "unknown",
            source: "feedback",
            input: input,
            reference: output,
            note: verdict == .up
                ? "thumbs up: confirmed good correction, reference is ground truth"
                : "thumbs down: WRONG output, reference is a negative example not the answer",
            verdict: verdict.rawValue,
            app: appName,
            ms: elapsedMS,
            version: Bundle.main.object(forInfoDictionaryKey: "CFBundleShortVersionString") as? String ?? "?"
        )

        append(entry)
    }

    private static func append(_ entry: Entry) {
        let url = fileURL
        do {
            try FileManager.default.createDirectory(
                at: url.deletingLastPathComponent(), withIntermediateDirectories: true)

            let encoder = JSONEncoder()
            encoder.outputFormatting = [.withoutEscapingSlashes]
            var line = try encoder.encode(entry)
            line.append(0x0A)

            if FileManager.default.fileExists(atPath: url.path) {
                // Append rather than rewrite, so the file stays cheap regardless of size.
                let handle = try FileHandle(forWritingTo: url)
                defer { try? handle.close() }
                try handle.seekToEnd()
                try handle.write(contentsOf: line)
            } else {
                try line.write(to: url, options: .atomic)
            }
            Log.app.notice("feedback recorded, verdict \(entry.verdict, privacy: .public)")
        } catch {
            // Never surface this to the user mid-correction. A failed rating is an
            // annoyance; interrupting them over it would be worse.
            Log.app.error("feedback write failed: \(error.localizedDescription, privacy: .public)")
        }
    }

    /// Number of stored entries. Counts newlines rather than parsing, since this is
    /// only ever shown as a count in Settings.
    static var count: Int {
        guard let data = try? Data(contentsOf: fileURL) else { return 0 }
        return data.reduce(into: 0) { total, byte in if byte == 0x0A { total += 1 } }
    }

    static func revealInFinder() {
        let url = fileURL
        guard FileManager.default.fileExists(atPath: url.path) else { return }
        NSWorkspace.shared.activateFileViewerSelecting([url])
    }

    /// Anyone who rated a correction on text they did not mean to keep needs a way to
    /// get it back out. That is why this exists and why Settings surfaces it.
    static func deleteAll() {
        try? FileManager.default.removeItem(at: fileURL)
        Log.app.notice("feedback file deleted")
    }

    private static func timestamp() -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd'T'HH-mm-ss'Z'"
        formatter.timeZone = TimeZone(identifier: "UTC")
        return formatter.string(from: Date())
    }
}
