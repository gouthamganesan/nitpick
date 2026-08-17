import AppKit
import SwiftUI

/// A small floating capsule shown next to whatever text is being corrected.
///
/// The menu bar was the original plan and it was the wrong surface: during a
/// correction the user is looking at their cursor, not the top of the screen. This
/// does not contradict the fire-and-forget decision, which was about not asking for
/// confirmation *after* the edit lands. Feedback *during* the wait matters more in a
/// fire-and-forget design, not less, because nothing else says the tool heard you.
@MainActor
final class ProgressPanel {

    struct Rating: Equatable {
        let input: String
        let output: String
        let appName: String
        let ms: Int
    }

    enum State: Equatable {
        case working
        case failed(String)
        /// Correction landed. Offers thumbs so the pair can become training data.
        case rate(Rating)
    }

    private static let errorDuration = Duration.seconds(3)

    /// How long the thumbs stay clickable.
    ///
    /// Long enough to click deliberately, short enough that it never sits in the way.
    /// It is also cancelled the moment the user types, which is the more important
    /// half: carrying on writing should make it vanish instantly.
    private static let rateDuration = Duration.seconds(4)

    /// Longer than every pipeline deadline combined, so it only fires when something
    /// has genuinely gone wrong rather than merely slow.
    private static let workingWatchdog = Duration.seconds(15)

    private var panel: NSPanel?
    private var dismissTask: Task<Void, Never>?

    func show(_ state: State, near selectionBounds: CGRect?) {
        dismissTask?.cancel()

        let panel = existingOrNewPanel()

        // Click-through during the spinner, clickable only once there is something to
        // click. Getting this backwards would eat clicks in the app underneath while
        // the user is mid-sentence.
        panel.ignoresMouseEvents = !state.isInteractive

        let content = PanelContent(state: state) { [weak self] rating, verdict in
            FeedbackStore.record(
                input: rating.input,
                output: rating.output,
                verdict: verdict,
                appName: rating.appName,
                elapsedMS: rating.ms
            )
            self?.dismiss()
        }

        panel.contentView = NSHostingView(rootView: content)
        panel.setContentSize(panel.contentView?.fittingSize ?? CGSize(width: 120, height: 34))
        panel.setFrameOrigin(origin(near: selectionBounds, size: panel.frame.size))
        panel.orderFrontRegardless()

        switch state {
        case .working:
            // Backstop only. The pipeline puts its own deadline on the model call, so
            // this should never fire. It exists because a spinner that never clears is
            // the most visible way this tool can look broken, and a backstop that
            // never fires costs nothing.
            dismissTask = Task { [weak self] in
                try? await Task.sleep(for: Self.workingWatchdog)
                guard !Task.isCancelled else { return }
                Log.pipeline.error("watchdog cleared a stuck spinner, pipeline did not finish")
                self?.dismiss()
            }
        case .failed:
            scheduleDismiss(after: Self.errorDuration)
        case .rate:
            scheduleDismiss(after: Self.rateDuration)
        }
    }

    /// Called on any keystroke. Carrying on typing should clear the panel at once.
    func dismissIfRating() {
        guard panel?.isVisible == true, panel?.ignoresMouseEvents == false else { return }
        dismiss()
    }

    func dismiss() {
        dismissTask?.cancel()
        dismissTask = nil
        panel?.ignoresMouseEvents = true
        panel?.orderOut(nil)
    }

    private func scheduleDismiss(after duration: Duration) {
        dismissTask = Task { [weak self] in
            try? await Task.sleep(for: duration)
            guard !Task.isCancelled else { return }
            self?.dismiss()
        }
    }

    private func existingOrNewPanel() -> NSPanel {
        if let panel { return panel }

        let panel = NSPanel(
            contentRect: .zero,
            styleMask: [.borderless, .nonactivatingPanel],
            backing: .buffered,
            defer: false
        )
        panel.level = .statusBar
        panel.isOpaque = false
        panel.backgroundColor = .clear
        panel.hasShadow = true
        panel.isFloatingPanel = true
        panel.hidesOnDeactivate = false

        // The panel must never take focus. Clicking a thumb has to leave the cursor in
        // the text field the user just corrected; if Nitpick activates, the whole
        // fire-and-forget flow breaks and they have to click back into their sentence.
        panel.becomesKeyOnlyIfNeeded = true

        panel.collectionBehavior = [.canJoinAllSpaces, .stationary, .ignoresCycle, .fullScreenAuxiliary]

        self.panel = panel
        return panel
    }

    /// Places the capsule just below the selection, falling back to the mouse.
    ///
    /// The Accessibility API reports rects with a top-left origin on the primary
    /// display, while AppKit windows use a bottom-left origin, so the y axis has to be
    /// flipped. Many apps do not answer the bounds query at all, which is why the
    /// mouse fallback exists rather than being a nicety.
    private func origin(near selectionBounds: CGRect?, size: CGSize) -> CGPoint {
        guard let bounds = selectionBounds, bounds.width > 0 || bounds.height > 0,
              let primary = NSScreen.screens.first else {
            let mouse = NSEvent.mouseLocation
            return CGPoint(x: mouse.x + 14, y: mouse.y - size.height - 14)
        }

        let flippedY = primary.frame.height - (bounds.origin.y + bounds.height)
        return clamped(CGPoint(x: bounds.origin.x, y: flippedY - size.height - 8), size: size)
    }

    private func clamped(_ point: CGPoint, size: CGSize) -> CGPoint {
        let rect = CGRect(origin: point, size: size)
        let screen = NSScreen.screens.first { $0.frame.intersects(rect) } ?? NSScreen.main
        guard let visible = screen?.visibleFrame else { return point }
        return CGPoint(
            x: min(max(point.x, visible.minX + 4), visible.maxX - size.width - 4),
            y: min(max(point.y, visible.minY + 4), visible.maxY - size.height - 4)
        )
    }
}

private extension ProgressPanel.State {
    var isInteractive: Bool {
        if case .rate = self { return true }
        return false
    }
}

private struct PanelContent: View {
    let state: ProgressPanel.State
    let onRate: (ProgressPanel.Rating, FeedbackStore.Verdict) -> Void

    var body: some View {
        HStack(spacing: 7) {
            switch state {
            case .working:
                ProgressView()
                    .controlSize(.small)
                    .scaleEffect(0.7)
                Text("Fixing")

            case .failed(let message):
                Image(systemName: "exclamationmark.triangle.fill")
                    .foregroundStyle(.orange)
                Text(message)

            case .rate(let rating):
                Image(systemName: "checkmark.circle.fill")
                    .foregroundStyle(.green)
                ThumbButton(symbol: "hand.thumbsup", help: "Good correction") {
                    onRate(rating, .up)
                }
                ThumbButton(symbol: "hand.thumbsdown", help: "Bad correction") {
                    onRate(rating, .down)
                }
            }
        }
        .font(.system(size: 12, weight: .medium))
        .padding(.horizontal, 11)
        .padding(.vertical, 7)
        .background(.regularMaterial, in: Capsule())
        .fixedSize()
    }
}

private struct ThumbButton: View {
    let symbol: String
    let help: String
    let action: () -> Void

    @State private var hovering = false

    var body: some View {
        Button(action: action) {
            Image(systemName: hovering ? "\(symbol).fill" : symbol)
                .frame(width: 18, height: 18)
                .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .onHover { hovering = $0 }
        .help(help)
    }
}
