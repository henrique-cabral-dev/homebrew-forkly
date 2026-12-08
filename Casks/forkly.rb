cask "forkly" do
  arch arm: "arm64", intel: "x64"

  version "0.62.0"
  sha256 arm:   "4de74ded28b43ae81c2134dfec987fc35d5ac2343198b2b2e6e1e6838d7208e4",
         intel: "2fe03d9aea43f97dc8fd5779d56ddfe4e8b4d5ff45bc560ca0c7cf2f22efad61"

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
