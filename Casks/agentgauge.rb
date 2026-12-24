cask "agentgauge" do
  version "0.1.0"
  sha256 "00bc1274705de94416b589f01d552191315f45cb8bc50523d17796c9131c3329"

  url "https://github.com/mehmt948/agentgauge/releases/download/v#{version}/AgentGauge-#{version}.dmg"
  name "AgentGauge"
  desc "Show Codex plan limits and Claude Code activity for local profiles"
  homepage "https://github.com/mehmt948/agentgauge"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "AgentGauge.app"

  # The app is ad-hoc signed, not notarized: drop the quarantine flag before it is moved
  # to Applications so Gatekeeper doesn't block it.
  preflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "AgentGauge.app"],
                          chdir: ".", writable_paths: ["AgentGauge.app"]
  end

  zap trash: "~/Library/Preferences/io.github.mehmt948.agentgauge.plist"
end
