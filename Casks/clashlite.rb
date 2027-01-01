cask "clashlite" do
  arch arm: "arm64", intel: "x64"

  version "0.6.3-fix"
  sha256 arm:   "dee9089e826f3fba24c9e36920439e9623ea7d61ac46b289c5b4dbce90dfffd8",
         intel: "cada23766a0aac065d826e8408d1e78e039e0b8c30d63cc831dd16cddf7d5877"

  url "https://github.com/ClashLite/Clash-Lite/releases/download/v#{version}/ClashLite-#{version}-macos-#{arch}.dmg"
  name "Clash Lite"
  desc "Lightweight desktop proxy client powered by Concord"
  homepage "https://github.com/ClashLite/Clash-Lite/"

  depends_on macos: ">= :ventura"

  app "Clash Lite.app"
end
