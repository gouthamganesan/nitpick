import AppKit

/// Gets the text the user wants corrected, and puts their clipboard back afterwards.
@MainActor
enum TextCapture {

    /// Longest input we will send to the model.
    ///
    /// The on-device model has a 4096-token context window shared between prompt and
    /// response, and a correction roughly doubles token count. Over the cap we abort
    /// rather than truncate, because silently correcting half a paragraph is worse
    /// than doing nothing.
    static let maxCharacters = 4000

    /// How long to wait for the target app to answer a synthetic Cmd+C.
    private static let copyTimeout = Duration.milliseconds(500)

    /// How long to wait for the *probe* copy, the one that asks "is anything selected
    /// at all". Much shorter than `copyTimeout` on purpose.
    ///
    /// When nothing is selected this probe never succeeds, so its timeout is pure dead
    /// time on the commonest path. Live logs showed the no-selection path costing a
    /// flat 560ms, essentially all of it this wait. An app that is going to answer a
    /// copy answers fast; one that has nothing to copy never answers at all.
    private static let probeCopyTimeout = Duration.milliseconds(120)

    /// Gap between posting Cmd+A and posting Cmd+C. Apps need a moment to update the
    /// selection before a copy will see it.
    private static let selectionSettleDelay = Duration.milliseconds(40)

    /// How long the user's text sits on the clipboard before we put theirs back.
    /// BUILD-56 measured Raycast at 190ms. Shorter risks the app not having finished
    /// reading; longer widens the window where a clipboard manager could record it.
    private static let restoreDelay = Duration.milliseconds(190)

    enum Failure: Error {
        case noFocusedElement
        case notATextField
        case nothingToCorrect
        case tooLong(Int)
        case copyProducedNothing
    }

    struct Result {
        let text: String
        let focus: FocusedElement
        /// True when we had to go through the clipboard, false when the Accessibility
        /// API answered directly. Useful for diagnosing app-specific failures.
        let usedClipboard: Bool
    }

    /// Takes the focus resolved by the caller rather than reading it again. The
    /// progress panel is already on screen by this point, and re-reading focus risks
    /// picking up whatever the panel did rather than where the user's cursor is.
    static func capture(focus: FocusedElement) async throws -> Result {
        // Fast path: the app told us what is selected, so the clipboard stays untouched.
        if let selected = focus.selectedText, !selected.isBlank {
            return Result(text: try validated(selected), focus: focus, usedClipboard: false)
        }

        // Slow path. The Accessibility API said nothing, which in Electron and web apps
        // means "I don't implement this" rather than "nothing is selected". So try a
        // plain copy first and let the clipboard tell us whether a selection existed.
        let snapshot = snapshotPasteboard()
        defer { scheduleRestore(snapshot) }

        if let copied = await copyViaClipboard(pid: focus.pid, selectAllFirst: false),
           !copied.isBlank {
            return Result(text: try validated(copied), focus: focus, usedClipboard: true)
        }

        // Nothing was selected. This is the only branch that sends Cmd+A, and it is
        // gated hard: Cmd+A in Finder selects every file, in Mail every message, and
        // the paste that follows would land on top of that.
        guard focus.isEditable else { throw Failure.notATextField }

        guard let selectedAll = await copyViaClipboard(pid: focus.pid, selectAllFirst: true),
              !selectedAll.isBlank else {
            throw Failure.nothingToCorrect
        }

        return Result(text: try validated(selectedAll), focus: focus, usedClipboard: true)
    }

    private static func validated(_ text: String) throws -> String {
        guard !text.isBlank else { throw Failure.nothingToCorrect }
        guard text.count <= maxCharacters else { throw Failure.tooLong(text.count) }
        return text
    }

    // MARK: Clipboard

    private static func copyViaClipboard(pid: pid_t, selectAllFirst: Bool) async -> String? {
        let pasteboard = NSPasteboard.general
        let before = pasteboard.changeCount

        if selectAllFirst {
            KeyPoster.postCommand(.a, to: pid)
            try? await Task.sleep(for: selectionSettleDelay)
        }
        KeyPoster.postCommand(.c, to: pid)

        // changeCount is the only reliable signal that the copy actually did something.
        // A Cmd+C with no selection is a no-op in most apps and leaves it unchanged.
        let timeout = selectAllFirst ? copyTimeout : probeCopyTimeout
        let deadline = ContinuousClock.now.advanced(by: timeout)
        while ContinuousClock.now < deadline {
            if pasteboard.changeCount != before {
                return pasteboard.string(forType: .string)
            }
            try? await Task.sleep(for: .milliseconds(10))
        }
        return nil
    }

    // MARK: Pasteboard snapshot and restore

    struct PasteboardSnapshot {
        let items: [[NSPasteboard.PasteboardType: Data]]
    }

    /// Marks writes that are Nitpick putting something back rather than the user
    /// copying something, so clipboard history tools can skip them.
    static let restoredMarker = NSPasteboard.PasteboardType("com.gouthamg.nitpick.RestoredType")

    /// The nspasteboard.org convention for "do not record this". We set it on anything
    /// we write ourselves.
    static let transientMarker = NSPasteboard.PasteboardType("org.nspasteboard.TransientType")

    /// Captures every type on every item, not just the string.
    ///
    /// A string-only snapshot would silently strip `org.nspasteboard.ConcealedType`,
    /// which is how password managers tell clipboard history apps not to record a
    /// value. Stripping it is the real leak, not the milliseconds the value spends
    /// in this process. Items backed by lazy data providers cannot be captured
    /// faithfully and degrade to whatever they will hand over on demand.
    static func snapshotPasteboard() -> PasteboardSnapshot {
        let items = NSPasteboard.general.pasteboardItems?.map { item -> [NSPasteboard.PasteboardType: Data] in
            var byType: [NSPasteboard.PasteboardType: Data] = [:]
            for type in item.types {
                if let data = item.data(forType: type) { byType[type] = data }
            }
            return byType
        } ?? []
        return PasteboardSnapshot(items: items)
    }

    static func restore(_ snapshot: PasteboardSnapshot) {
        let pasteboard = NSPasteboard.general
        pasteboard.clearContents()
        guard !snapshot.items.isEmpty else { return }

        let items = snapshot.items.map { byType -> NSPasteboardItem in
            let item = NSPasteboardItem()
            for (type, data) in byType { item.setData(data, forType: type) }
            item.setData(Data(), forType: restoredMarker)
            return item
        }
        pasteboard.writeObjects(items)
    }

    private static func scheduleRestore(_ snapshot: PasteboardSnapshot) {
        Task { @MainActor in
            try? await Task.sleep(for: restoreDelay)
            restore(snapshot)
        }
    }
}

extension String {
    var isBlank: Bool { trimmingCharacters(in: .whitespacesAndNewlines).isEmpty }
}
