import ApplicationServices
import AppKit

let trusted = AXIsProcessTrusted()
guard trusted, let front = NSWorkspace.shared.frontmostApplication else {
    print("PROBE_ERR no_ax_or_front trusted=\(trusted)")
    exit(2)
}
let app = AXUIElementCreateApplication(front.processIdentifier)
var mb: CFTypeRef?
let r = AXUIElementCopyAttributeValue(app, kAXMenuBarAttribute as CFString, &mb)
guard r.rawValue == 0, let m = mb else {
    print("PROBE_ERR no_menubar front=\(front.localizedName ?? "?")")
    exit(3)
}
var ch: CFTypeRef?
AXUIElementCopyAttributeValue(m as! AXUIElement, kAXChildrenAttribute as CFString, &ch)
guard let arr = ch as? [AXUIElement], let apple = arr.first else {
    print("PROBE_ERR no_apple")
    exit(4)
}
// AXPress 苹果菜单：返回0代表菜单系统可响应
let pr = AXUIElementPerformAction(apple, "AXPress" as CFString)
print("PROBE front=\(front.localizedName ?? "?") pid=\(front.processIdentifier) press=\(pr.rawValue)")
// 立刻收起，减少干扰
usleep(120000)
_ = AXUIElementPerformAction(apple, "AXCancel" as CFString)
exit(pr.rawValue)
