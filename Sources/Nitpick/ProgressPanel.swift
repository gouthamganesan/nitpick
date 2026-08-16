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

    enum State: Equatable {
        case working
        case failed(String)
    }

    /// How long an error sits there before dismissing itself.
    private static let errorDuration = Duration.seconds(3)

    private var panel: NSPanel?
    private var dismissTask: Task<Void, Never>?

    func show(_ state: State, near selectionBounds: CGRect?) {
        dismissTask?.cancel()

        let panel = existingOrNewPanel()
        panel.contentView = NSHostingView(rootView: PanelContent(state: state))
        panel.setContentSize(panel.contentView?.fittingSize ?? CGSize(width: 120, height: 34))
        panel.setFrameOrigin(origin(near: selectionBounds, size: panel.frame.size))
        panel.orderFrontRegardless()

        if case .failed = state {
            dismissTask = Task { [weak self] in
                try? await Task.sleep(for: Self.errorDuration)
                guard !Task.isCancelled else { return }
                self?.dismiss()
            }
        }
    }

    func dismiss() {
        dismissTask?.cancel()
        dismissTask = nil
        panel?.orderOut(nil)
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
        // Never steal focus or clicks. The user is mid-sentence in another app.
        panel.ignoresMouseEvents = true
        panel.isFloatingPanel = true
        panel.hidesOnDeactivate = false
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
        let proposed = CGPoint(x: bounds.origin.x, y: flippedY - size.height - 8)
        return clamped(proposed, size: size)
    }

    /// Keep it on whichever screen it lands on, so a selection near an edge does not
    /// push the panel off it.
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

private struct PanelContent: View {
    let state: ProgressPanel.State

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
            }
        }
        .font(.system(size: 12, weight: .medium))
        .padding(.horizontal, 11)
        .padding(.vertical, 7)
        .background(.regularMaterial, in: Capsule())
        .fixedSize()
    }
}
