cask "clashlite" do
  arch arm: "arm64", intel: "x64"

  version "0.6.1"
  sha256 arm:   "df37fe0decaf849063f09d1d24b2efb7063e632a268088d32e42a65651e538f5",
         intel: "f788e593f6ddaab94dea3ae3b85f18346b0757f45fa76e7ce65b64eedd343bb2"

  url "https://github.com/ClashLite/Clash-Lite/releases/download/v#{version}/ClashLite-#{version}-macos-#{arch}.dmg"
  name "Clash Lite"
  desc "Lightweight desktop proxy client powered by Concord"
  homepage "https://github.com/ClashLite/Clash-Lite/"

  depends_on macos: ">= :ventura"

  app "Clash Lite.app"
end
