# macOS 27 菜单栏无响应诊断工具集

配套 [Issue #1](https://github.com/nigellic-hash/macos-issues/issues/1)（macOS 27.2.1 整条菜单栏忽略点击，`killall MenuBarAgent` 可恢复）的排查工具。

环境：macOS 27.x / Apple Silicon。编译 Swift 脚本需要 Xcode Command Line Tools（`xcode-select --install`）；AX 相关工具首次运行需在 系统设置 → 隐私与安全性 → 辅助功能 中授权终端。

## 工具清单

| 工具 | 用途 | 用法 |
|---|---|---|
| `menu_probe.swift` | **定性核心**：对前台应用菜单栏做 AX 探测并 `AXPress` 苹果菜单。press=0 说明菜单系统可被 AX 响应（此时无响应=事件路由层问题）；非 0 说明菜单系统本身挂了 | `swift menu_probe.swift` |
| `verify_menu.swift` | 检查 AX 授权状态、前台应用、菜单栏可读性、菜单项数量，并触发一次 AXPress | `swift verify_menu.swift` |
| `win_top.swift` | 枚举所有覆盖屏幕顶部区域（y<40）的窗口。**发现根因的功臣**：bug 发生时可见 `MenuBarAgent` 的 layer=24 窗口与系统 Menubar 完全重叠 | `swift win_top.swift` |
| `list_windows.swift` | 简化版顶部窗口枚举（y<60） | `swift list_windows.swift` |
| `realclick.swift` | 在苹果图标 (24,11) 注入一对真实的 CGEvent 鼠标按下/抬起，区分"事件没送达"与"菜单弹了没画" | `swift realclick.swift` |
| `close_menu.swift` | 通过 `AXCancel` 收起意外弹出的菜单（探测后清理现场用） | `swift close_menu.swift` |
| `menuhang_monitor.sh` | 后台长跑采样：每 ~5 秒对 WorkBuddy / SystemUIServer / WindowServer 各做一次 0.4 秒 sample，记录 mach_msg 调用计数与调用栈首行到 `/tmp/menuhang_monitor.log`。卡死发生前后跑它，能拿到进程视角的证据 | `chmod +x menuhang_monitor.sh && ./menuhang_monitor.sh &` |

## 已知结论（27.2.1 / 26B131 / MacBook Air M4）

- 触控板点击、键盘快捷键均无法弹出菜单；进入全屏后菜单栏恢复可点。
- `killall MenuBarAgent` 立即恢复，无需重启。
- bug 发生时 `MenuBarAgent` 的窗口与 WindowServer Menubar 同层重叠——疑似事件被该窗口吞掉。
- 上游同类报告：[jizhi0v0/macos27-beta-issues#35](https://github.com/jizhi0v0/macos27-beta-issues/issues/35)，Apple Feedback FB25347429。

## 免责

个人排查脚本，随系统版本更新可能失效；采样脚本仅读取进程信息，不上传任何数据。
