class HjsCodexHud < Formula
  desc "Standalone terminal HUD for Codex CLI on macOS"
  homepage "https://github.com/jacegarage/hjs-codex-hud"
  url "https://github.com/jacegarage/hjs-codex-hud/releases/download/v0.1.0-hubery/hjs-codex-hud-0.1.0.tgz"
  sha256 "aca52fc01fe6d0b919c5cc8ba66b0840385c9a39739d526cd8c304239e026e37"
  license "MIT"
  revision 1

  depends_on :macos
  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    (bin/"hjs-codex-hud").write_env_script libexec/"bin/hjs-codex-hud", PATH: "#{Formula["node"].opt_bin}:$PATH"
  end

  test do
    assert_match "38.6k", shell_output("#{bin}/hjs-codex-hud preview --plain --columns 120")
  end
end
