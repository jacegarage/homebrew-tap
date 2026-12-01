# Jace Garage Homebrew Tap

在 macOS 上通过 Homebrew 安装 Jace Garage 的命令行工具。

## HJS Codex HUD

在终端显示 Codex 会话状态、上下文和额度。Homebrew 安装 Node.js，Codex CLI 由你单独安装。cmux 可用于自动分屏。

```sh
brew install jacegarage/tap/hjs-codex-hud
cxhud preview --plain
```

Homebrew 会自动添加该配方源。命令使用 `cxhud`。重名时可用 `brew install --skip-link jacegarage/tap/hjs-codex-hud`，再执行 `"$(brew --prefix jacegarage/tap/hjs-codex-hud)/bin/cxhud"`。用 `brew update && brew upgrade jacegarage/tap/hjs-codex-hud` 更新。

[项目说明](https://github.com/jacegarage/hjs-codex-hud) · [主题预览](https://jacegarage.github.io/hjs-codex-hud/) · [发行版本](https://github.com/jacegarage/hjs-codex-hud/releases)

## 维护

配方的 URL 和 SHA-256 校验来自项目的 GitHub Release。每次改动配方后，GitHub Actions 会在 macOS 上从公开 tap 安装并运行 `brew test`。
