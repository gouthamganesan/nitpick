import AppKit
import ApplicationServices

/// What we know about wherever the user's cursor currently is.
struct FocusedElement {
    let element: AXUIElement
    let pid: pid_t
    let role: String?

    /// Text the user has already selected, if the app will tell us.
    let selectedText: String?

    /// Whether it is safe to send Cmd+A here. See `FocusInspector` for why this matters.
    let isEditable: Bool

    /// Screen rect of the current selection, for positioning the progress panel.
    let selectionBounds: CGRect?
}

/// Reads the focused UI element through the Accessibility API.
///
/// This type is the safety gate for the whole feature. Nitpick sends Cmd+A when
/// nothing is selected, and Cmd+A in the wrong place is destructive: in Finder it
/// selects every file in the window, in Mail's message list it selects every message.
/// A paste on top of that selection would do real damage. So nothing sends Cmd+A
/// unless this type has confirmed the focus is genuinely an editable text field.
enum FocusInspector {

    /// Roles we are willing to select-all inside.
    private static let editableRoles: Set<String> = [
        kAXTextFieldRole,
        kAXTextAreaRole,
        kAXComboBoxRole,
    ]

    static func current() -> FocusedElement? {
        let system = AXUIElementCreateSystemWide()

        guard let focused = copyElement(system, kAXFocusedUIElementAttribute) else { return nil }

        var pid: pid_t = 0
        guard AXUIElementGetPid(focused, &pid) == .success else { return nil }

        let role = copyString(focused, kAXRoleAttribute)
        let selected = copyString(focused, kAXSelectedTextAttribute)

        return FocusedElement(
            element: focused,
            pid: pid,
            role: role,
            selectedText: selected?.isEmpty == true ? nil : selected,
            isEditable: isEditable(focused, role: role),
            selectionBounds: selectionBounds(of: focused)
        )
    }

    /// Deliberately conservative. A false negative costs the user one beep; a false
    /// positive costs them their files.
    private static func isEditable(_ element: AXUIElement, role: String?) -> Bool {
        if let role, editableRoles.contains(role) { return true }

        // Some apps use custom roles but still expose a settable value, which is a
        // reasonable proxy for "this is a text box".
        var settable = DarwinBoolean(false)
        let status = AXUIElementIsAttributeSettable(element, kAXValueAttribute as CFString, &settable)
        return status == .success && settable.boolValue
    }

    /// Screen rect of the selected range, used to place the progress panel next to
    /// what is being corrected. Many apps do not answer this, hence the optional.
    private static func selectionBounds(of element: AXUIElement) -> CGRect? {
        var rangeValue: CFTypeRef?
        guard AXUIElementCopyAttributeValue(
            element, kAXSelectedTextRangeAttribute as CFString, &rangeValue) == .success,
            let rangeValue else { return nil }

        var boundsValue: CFTypeRef?
        guard AXUIElementCopyParameterizedAttributeValue(
            element,
            kAXBoundsForRangeParameterizedAttribute as CFString,
            rangeValue,
            &boundsValue) == .success,
            let boundsValue,
            CFGetTypeID(boundsValue) == AXValueGetTypeID() else { return nil }

        var rect = CGRect.zero
        guard AXValueGetValue(boundsValue as! AXValue, .cgRect, &rect) else { return nil }
        return rect
    }

    // MARK: AX plumbing

    private static func copyElement(_ element: AXUIElement, _ attribute: String) -> AXUIElement? {
        var value: CFTypeRef?
        guard AXUIElementCopyAttributeValue(element, attribute as CFString, &value) == .success,
              let value, CFGetTypeID(value) == AXUIElementGetTypeID() else { return nil }
        return (value as! AXUIElement)
    }

    private static func copyString(_ element: AXUIElement, _ attribute: String) -> String? {
        var value: CFTypeRef?
        guard AXUIElementCopyAttributeValue(element, attribute as CFString, &value) == .success
        else { return nil }
        return value as? String
    }

    /// Writes text into the current selection. Only used when pasting fails, because
    /// AX writes commonly bypass the host app's undo manager and undo is the only
    /// recovery path Nitpick offers.
    @discardableResult
    static func setSelectedText(_ text: String, on element: AXUIElement) -> Bool {
        AXUIElementSetAttributeValue(
            element, kAXSelectedTextAttribute as CFString, text as CFTypeRef) == .success
    }
}
