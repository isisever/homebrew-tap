cask "agent-office" do
  arch arm: "arm64", intel: "x64"

  version "1.1.39"
  sha256 arm:   "7f0ccc0ad4254e02194fa3c51fdffd0ae080570ae9cb943adb970ebec2d3addb",
         intel: "2eb9b390d1b35e093cc1c7a5b147d54d8aa9a6737aa7a203d930587e67692f2b"

  url "https://github.com/isisever/agent-office/releases/download/v#{version}/AgentOffice-#{version}-#{arch}.dmg"
  name "Agent Office"
  desc "Pixel-art office for Claude Code agents, with a terminal per project"
  homepage "https://github.com/isisever/agent-office"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :monterey

  app "Agent Office.app"

  zap trash: [
    "~/.claude/agent-office",
    "~/Library/Application Support/Agent Office",
    "~/Library/Preferences/io.github.isisever.agentoffice.plist",
    "~/Library/Saved Application State/io.github.isisever.agentoffice.savedState",
  ]

  caveats <<~EOS
    Agent Office runs the Claude Code CLI; install it first if needed:
      https://code.claude.com

  EOS
end
