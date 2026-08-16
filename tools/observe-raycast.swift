// Diagnostic for BUILD-56. Answers two questions about Raycast Quick Fix AI:
//   1. Does it read the selection via a synthetic Cmd+C, or via the Accessibility API?
//   2. If it copies, when does it put the clipboard back relative to the AI call?
//
// Listen-only event tap, so it cannot swallow or alter your keystrokes.
// Throwaway research tool. It prints clipboard contents, so do not run it
// with anything sensitive on the clipboard.
//
// Run: swift tools/observe-raycast.swift

import Foundation
import AppKit
import CoreGraphics

let kA: Int64 = 0, kC: Int64 = 8, kV: Int64 = 9, kX: Int64 = 7
let rightShift: Int64 = 60

func keyName(_ kc: Int64) -> String? {
    switch kc {
    case kA: return "A"
    case kC: return "C"
    case kV: return "V"
    case kX: return "X"
    default: return nil
    }
}

let startedAt = Date()
func stamp() -> String { String(format: "%7.3fs", Date().timeIntervalSince(startedAt)) }

guard AXIsProcessTrusted() else {
    print("Accessibility is not granted to this process, which is your terminal app.")
    print("System Settings > Privacy & Security > Accessibility, add the terminal, then rerun.")
    exit(1)
}

let mask = (1 << CGEventType.keyDown.rawValue) | (1 << CGEventType.flagsChanged.rawValue)

let callback: CGEventTapCallBack = { _, type, event, _ in
    let kc = event.getIntegerValueField(.keyboardEventKeycode)
    let pid = event.getIntegerValueField(.eventSourceUnixProcessID)
    let stateID = event.getIntegerValueField(.eventSourceStateID)

    if type == .keyDown, event.flags.contains(.maskCommand), let n = keyName(kc) {
        // pid 0 with stateID 1 is real hardware. A non-zero pid names the app that posted it.
        let origin = pid == 0 ? "hardware" : "posted by pid \(pid)"
        print("\(stamp())  KEY    Cmd+\(n)   \(origin), stateID=\(stateID)")
    }
    if type == .flagsChanged, kc == rightShift {
        let down = event.flags.contains(.maskShift)
        print("\(stamp())  SHIFT  right shift \(down ? "down" : "up")")
    }
    return Unmanaged.passUnretained(event)
}

guard let tap = CGEvent.tapCreate(tap: .cgSessionEventTap,
                                  place: .headInsertEventTap,
                                  options: .listenOnly,
                                  eventsOfInterest: CGEventMask(mask),
                                  callback: callback,
                                  userInfo: nil) else {
    print("Failed to create the event tap even though Accessibility is granted.")
    exit(1)
}

let source = CFMachPortCreateRunLoopSource(kCFAllocatorDefault, tap, 0)
CFRunLoopAddSource(CFRunLoopGetCurrent(), source, .commonModes)
CGEvent.tapEnable(tap: tap, enable: true)

// Poll the pasteboard hard enough to catch a copy-then-restore that happens in a few ms.
var lastCount = NSPasteboard.general.changeCount
Timer.scheduledTimer(withTimeInterval: 0.005, repeats: true) { _ in
    let pb = NSPasteboard.general
    let count = pb.changeCount
    guard count != lastCount else { return }
    lastCount = count

    let types = pb.types?.map { $0.rawValue }.joined(separator: ", ") ?? "none"
    var preview = pb.string(forType: .string) ?? "<non-text>"
    if preview.count > 40 { preview = String(preview.prefix(40)) + "..." }
    preview = preview.replacingOccurrences(of: "\n", with: "\\n")
    print("\(stamp())  CLIP   #\(count)  \"\(preview)\"")
    print("\(stamp())         types: \(types)")
}

print("""
Watching keystrokes and the clipboard. Ctrl+C to stop.

Run these two trials, saying out loud in the terminal which is which:
  Trial 1  select some misspelled text, then trigger Raycast Quick Fix.
  Trial 2  click into a text field with misspelled text, select nothing, trigger it.

What to look for:
  a Cmd+C posted by a non-zero pid  ->  Raycast captures via the clipboard
  no Cmd+C at all                   ->  Raycast captures via the Accessibility API
  two CLIP lines close together     ->  it copies and restores immediately
  CLIP lines seconds apart          ->  it holds your text across the AI call

""")
RunLoop.current.run()
