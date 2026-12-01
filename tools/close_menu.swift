import ApplicationServices
import AppKit
if let front = NSWorkspace.shared.frontmostApplication {
    let app = AXUIElementCreateApplication(front.processIdentifier)
    var mb: CFTypeRef?
    AXUIElementCopyAttributeValue(app, kAXMenuBarAttribute as CFString, &mb)
    if let m = mb {
        var ch: CFTypeRef?
        AXUIElementCopyAttributeValue(m as! AXUIElement, kAXChildrenAttribute as CFString, &ch)
        if let arr = ch as? [AXUIElement], let apple = arr.first {
            AXUIElementPerformAction(apple, "AXCancel" as CFString)
        }
    }
}
