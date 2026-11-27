# Lumi Match · iOS

与 Android 配套的水果记忆翻牌小游戏：12 张卡片、6 组配对；步数、最佳成绩、重新开始，完全离线。

## 运行

使用完整 Xcode 15 或更新版本打开 `LumiMatch.xcodeproj`，选择 LumiMatch target 与 iOS 15 或更新的模拟器运行。真机运行需要在 Signing & Capabilities 选择开发团队，并按需修改 Bundle Identifier。

模拟器构建：`xcodebuild -project LumiMatch.xcodeproj -scheme LumiMatch -sdk iphonesimulator -configuration Debug CODE_SIGNING_ALLOWED=NO build`。

## 文件

- `LumiMatch/LumiMatchApp.swift`：SwiftUI 入口与 WKWebView。
- `LumiMatch/Web/index.html`：完整游戏界面、逻辑和样式。
- `LumiMatch/Web/platform.png`：从 `images/apple.png` 复制，在游戏底部实际展示。原图保留。

两端采用相同 HTML/CSS/JavaScript 游戏实现，分别由原生容器加载。最佳成绩保存在本机 localStorage。当前对局不跨页面重建恢复。发布前需配置正式签名与 App Store 图标。

## 验证

执行 `node tests/game.test.cjs` 可验证配对、误配锁定、重新开始取消计时、胜利和最佳成绩逻辑。此测试不替代真机测试。
