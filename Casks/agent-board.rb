cask "agent-board" do
  version "1.2.0"
  sha256 "36d1ef2c90a36df67e93236791464efa0209706d560487410a6f5caccfafc5ca"

  url "https://github.com/agentnative-labs/agent-board/releases/download/v#{version}/AgentBoard-#{version}.zip"
  name "AgentBoard"
  desc "Kanban board for running coding agents in terminals and Git worktrees"
  homepage "https://github.com/agentnative-labs/agent-board"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "AgentBoard.app"

  # Releases are ad-hoc signed and not notarized, so Gatekeeper would refuse the quarantined app.
  # Remove this block once releases are Developer ID signed and notarized; publish-cask.sh already omits it for those.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/AgentBoard.app"]
  end

  uninstall quit: "dev.agentnative-labs.AgentBoard"

  zap trash: [
    "~/Library/Application Support/AgentBoard",
    "~/Library/Caches/dev.agentnative-labs.AgentBoard",
    "~/Library/HTTPStorages/dev.agentnative-labs.AgentBoard",
    "~/Library/HTTPStorages/dev.agentnative-labs.AgentBoard.binarycookies",
    "~/Library/Preferences/dev.agentnative-labs.AgentBoard.plist",
  ]
end
