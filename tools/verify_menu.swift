import ApplicationServices
import CoreGraphics
import AppKit

print("AX trusted: \(AXIsProcessTrusted())")
let trusted = AXIsProcessTrusted()
if trusted {
    // 找前台应用的菜单栏
    let ws = NSWorkspace.shared
    if let front = ws.frontmostApplication {
        print("前台应用: \(front.localizedName ?? "?") (pid=\(front.processIdentifier))")
        let app = AXUIElementCreateApplication(front.processIdentifier)
        var mb: CFTypeRef?
        let r = AXUIElementCopyAttributeValue(app, kAXMenuBarAttribute as CFString, &mb)
        print("菜单栏读取: \(r.rawValue==0 ? "成功" : "失败(\(r.rawValue))")")
        if r.rawValue == 0, let m = mb {
            let el = m as! AXUIElement
            var ch: CFTypeRef?
            AXUIElementCopyAttributeValue(el, kAXChildrenAttribute as CFString, &ch)
            if let arr = ch as? [AXUIElement] {
                print("菜单项数: \(arr.count)")
                // 触发苹果菜单
                if let apple = arr.first {
                    let pr = AXUIElementPerformAction(apple, "AXPress" as CFString)
                    print("AXPress苹果菜单: \(pr.rawValue==0 ? "成功" : "失败")")
                }
            }
        }
    }
}
