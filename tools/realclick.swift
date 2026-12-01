import CoreGraphics
import ApplicationServices
import AppKit
// 苹果图标逻辑坐标 (24,11)
let pt = CGPoint(x: 24, y: 11)
let down = CGEvent(mouseEventSource: nil, mouseType: .leftMouseDown, mouseCursorPosition: pt, mouseButton: .left)
let up = CGEvent(mouseEventSource: nil, mouseType: .leftMouseUp, mouseCursorPosition: pt, mouseButton: .left)
down?.post(tap: .cghidEventTap)
usleep(150000)
up?.post(tap: .cghidEventTap)
print("clicked trusted=\(AXIsProcessTrusted()) front=\(NSWorkspace.shared.frontmostApplication?.localizedName ?? "?")")
