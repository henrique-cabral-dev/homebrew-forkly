cask "forkly" do
  arch arm: "arm64", intel: "x64"

  version "0.71.0"
  sha256 arm:   "c65ecdb9ee35d55e46f7546dc997b25df5136fc49906b9eb4671c5a1fa7c9a4c",
         intel: "ec1bf0c3922edc6ee61adb569e64059d62e1ac7ffcbed63ea9ec7eeb66cd167c"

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
