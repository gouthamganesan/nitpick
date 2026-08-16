import AppKit

/// Puts the corrected text back where the original was.
@MainActor
enum TextReplacer {

    /// Time for the target app to read the pasteboard before we take it back.
    private static let pasteSettleDelay = Duration.milliseconds(150)

    /// Pastes rather than writing through the Accessibility API.
    ///
    /// This is the reverse of the first design, and the reason is undo. Nitpick
    /// replaces text with no confirmation, so Cmd+Z is the entire safety net. AX
    /// writes frequently bypass the host app's undo manager, which would leave the
    /// user with no way back from a bad correction. A paste registers as an ordinary
    /// undoable edit almost everywhere. The tidier path loses to the recoverable one.
    static func replace(with text: String, focus: FocusedElement) async {
        let snapshot = TextCapture.snapshotPasteboard()

        let pasteboard = NSPasteboard.general
        pasteboard.clearContents()

        let item = NSPasteboardItem()
        item.setString(text, forType: .string)
        // We are writing this one, so unlike the capture side we can mark it. Clipboard
        // history tools honouring the nspasteboard.org convention will skip it.
        item.setData(Data(), forType: TextCapture.transientMarker)
        pasteboard.writeObjects([item])

        KeyPoster.postCommand(.v, to: focus.pid)

        try? await Task.sleep(for: pasteSettleDelay)
        TextCapture.restore(snapshot)
    }

    /// Not currently reachable.
    ///
    /// The PRD calls for falling back to an AX write when pasting fails, but there is
    /// no reliable way to detect a failed paste without re-reading the field and
    /// comparing, which is its own source of false positives. Left here so the
    /// intent is visible; wire it up if a real app turns out to need it.
    static func replaceViaAccessibility(with text: String, focus: FocusedElement) -> Bool {
        FocusInspector.setSelectedText(text, on: focus.element)
    }
}
