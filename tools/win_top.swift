import CoreGraphics
import AppKit

print("=== 主屏尺寸 ===")
if let s = NSScreen.main { print("frame=\(s.frame) visible=\(s.visibleFrame)") }

let opts: CGWindowListOption = [.optionOnScreenOnly, .excludeDesktopElements]
guard let wins = CGWindowListCopyWindowInfo(opts, kCGNullWindowID) as? [[String:Any]] else { exit(1) }
print("屏幕窗口总数: \(wins.count)")
print("--- 所有 y<40 或高度覆盖顶部的窗口 ---")
for w in wins {
    guard let b = w[kCGWindowBounds as String] as? [String:Any] else { continue }
    let x = b["X"] as? Double ?? 0
    let y = b["Y"] as? Double ?? 0
    let ww = b["Width"] as? Double ?? 0
    let hh = b["Height"] as? Double ?? 0
    let layer = w[kCGWindowLayer as String] as? Int ?? -99
    let alpha = w[kCGWindowAlpha as String] as? Double ?? 1.0
    let owner = w[kCGWindowOwnerName as String] as? String ?? "?"
    let name = w[kCGWindowName as String] as? String ?? ""
    let pid = w[kCGWindowOwnerPID as String] as? Int ?? 0
    // 覆盖顶部 y<40，且宽度够大
    if y < 40 && (y + hh) > 5 {
        print("layer=\(layer) alpha=\(String(format:"%.2f",alpha)) x=\(Int(x)) y=\(Int(y)) w=\(Int(ww)) h=\(Int(hh)) pid=\(pid) | \(owner) | \(name)")
    }
}
