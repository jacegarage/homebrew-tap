class HjsCodexHud < Formula
  desc "Standalone terminal HUD for Codex CLI on macOS"
  homepage "https://github.com/jacegarage/hjs-codex-hud"
  url "https://github.com/jacegarage/hjs-codex-hud/releases/download/v0.3.0-hubery/hjs-codex-hud-0.3.0.tgz"
  sha256 "016a4027dffc087bf6a6cd304e5c5fe434d058583f3fb502c53ec7844e84f14b"
  license "MIT"

  depends_on :macos
  depends_on "node"

  def install
    libexec.install "bin", "src", "docs", "package.json", "LICENSE", "README.md", "CHANGELOG.md"
    (bin/"cxhud").write_env_script libexec/"bin/cxhud.mjs", PATH: "#{Formula["node"].opt_bin}:$PATH"
  end

  test do
    assert_match "38.6k", shell_output("#{bin}/cxhud preview --plain --columns 120")
  end
end
