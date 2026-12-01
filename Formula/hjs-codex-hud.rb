class HjsCodexHud < Formula
  desc "Standalone terminal HUD for Codex CLI on macOS"
  homepage "https://github.com/jacegarage/hjs-codex-hud"
  url "https://github.com/jacegarage/hjs-codex-hud/releases/download/v0.2.0-hubery/hjs-codex-hud-0.2.0.tgz"
  sha256 "2264b64f251f86a07f39a96c8cfd3af352ef3701cbaf4bdce5b3deacd6ab4963"
  license "MIT"
  revision 1

  depends_on :macos
  depends_on "node"

  def install
    libexec.install "bin", "src", "docs", "package.json", "LICENSE", "README.md", "CHANGELOG.md"
    (bin/"hjs-codex-hud").write_env_script libexec/"bin/hjs-codex-hud.mjs", PATH: "#{Formula["node"].opt_bin}:$PATH"
  end

  test do
    assert_match "38.6k", shell_output("#{bin}/hjs-codex-hud preview --plain --columns 120")
  end
end
