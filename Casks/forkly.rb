cask "forkly" do
  arch arm: "arm64", intel: "x64"

  version "0.72.18"
  sha256 arm:   "eb4ee68667cd6f4ef7c10c3f5e43b41a564a6cc9ac47c7b357c8153574b479d8",
         intel: "5194be4d3cc52b7b21d83e3ee926e53e1c28f30ac2a27bf6f1ac4d9ef2c57600"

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
