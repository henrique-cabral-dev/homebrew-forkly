cask "forkly" do
  arch arm: "arm64", intel: "x64"

  version "0.72.10"
  sha256 arm:   "7bcef0ac3f816bb609c2e1b71c6b30fba3b5ea16e11837eaaa19d09e6c9905f3",
         intel: "6fc4c94e96c8ab146c5ac066d3b0407428a95fef5d5ce93d4e60b699cf5f135c"

  url "https://github.com/henrique-cabral-dev/forkly-updates/releases/download/v#{version}/forkly-#{version}-#{arch}.dmg"
  name "Forkly"
  desc "Orchestrator for AI coding agents"
  homepage "https://forkly.studio/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :monterey

  app "Forkly.app"

  zap trash: [
    "~/Library/Application Support/forkly",
    "~/Library/Caches/cabraldevlog.forkly.app",
    "~/Library/Caches/cabraldevlog.forkly.app.ShipIt",
    "~/Library/Caches/forkly-updater",
    "~/Library/Logs/forkly",
    "~/Library/Preferences/cabraldevlog.forkly.app.plist",
    "~/Library/Saved Application State/cabraldevlog.forkly.app.savedState",
  ]
end
