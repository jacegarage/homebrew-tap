class HjsCodexHud < Formula
  desc "Standalone terminal HUD for Codex CLI on macOS"
  homepage "https://github.com/jacegarage/hjs-codex-hud"
  url "https://github.com/jacegarage/hjs-codex-hud/releases/download/v0.3.2-hubery/hjs-codex-hud-0.3.2.tgz"
  sha256 "3321f4013a4118f11e65b65998c6e9cd146066eee5be67894d571ff6e362813e"
  license "MIT"

  depends_on :macos
  depends_on "node"

  def install
    libexec.install "bin", "src", "docs", "package.json", "LICENSE", "README.md", "CHANGELOG.md"
    (bin/"cxhud").write_env_script libexec/"bin/cxhud.mjs", PATH: "#{Formula["node"].opt_bin}:$PATH"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/cxhud --version").strip
    assert_match "38.6k", shell_output("#{bin}/cxhud preview --plain --columns 120")
  end
end
