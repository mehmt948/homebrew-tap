cask "chatforge" do
  version "0.1.1"
  sha256 "a20b2abdc9a4b57fac3d3760407ee11c7592b6c81e8310bd1e1ff61b27ef3e26"

  url "https://github.com/mehmt948/chatforge/releases/download/v#{version}/ChatForge-#{version}.dmg"
  name "ChatForge"
  desc "Browse Claude Code and Codex chats and fork them into new sessions"
  homepage "https://github.com/mehmt948/chatforge"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "ChatForge.app"
  binary "#{appdir}/ChatForge.app/Contents/MacOS/ChatForge", target: "chatforge"

  # The app is ad-hoc signed, not notarized: drop the quarantine flag before it is moved
  # to Applications so Gatekeeper doesn't block it.
  preflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "ChatForge.app"],
                          chdir: ".", writable_paths: ["ChatForge.app"]
  end

  zap trash: "~/Library/Preferences/io.github.mehmt948.chatforge.plist"
end
