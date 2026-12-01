import CoreGraphics
let opts: CGWindowListOption = [.optionOnScreenOnly, .excludeDesktopElements]
guard let wins = CGWindowListCopyWindowInfo(opts, kCGNullWindowID) as? [[String: Any]] else { exit(1) }
print("窗口总数: \(wins.count)")
print("--- 覆盖屏幕顶部区域(y<60, h>40)的窗口 ---")
for w in wins {
    guard let b = w[kCGWindowBounds as String] as? [String: Any] else { continue }
    let y = b["Y"] as? Double ?? 0
    let hh = b["Height"] as? Double ?? 0
    let ww = b["Width"] as? Double ?? 0
    let layer = w[kCGWindowLayer as String] as? Int ?? -99
    let owner = w[kCGWindowOwnerName as String] as? String ?? "?"
    let name = w[kCGWindowName as String] as? String ?? ""
    let alpha = w[kCGWindowAlpha as String] as? Double ?? 1.0
    if y < 60 && hh > 40 {
        print("layer=\(layer) y=\(Int(y)) w=\(Int(ww)) h=\(Int(hh)) alpha=\(String(format:"%.2f",alpha)) | \(owner) | \(name)")
    }
}
