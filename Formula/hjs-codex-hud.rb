class HjsCodexHud < Formula
  desc "Standalone terminal HUD for Codex CLI on macOS"
  homepage "https://github.com/jacegarage/hjs-codex-hud"
  url "https://github.com/jacegarage/hjs-codex-hud/releases/download/v0.3.1-hubery/hjs-codex-hud-0.3.1.tgz"
  sha256 "3e91e726afdd169d504693b62e03de84c8878899e001d8a9c0fe78bd45576531"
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
