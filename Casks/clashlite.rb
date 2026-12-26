cask "clashlite" do
  arch arm: "arm64", intel: "x64"

  version "0.6.0"
  sha256 arm:   "71a1852a9c90c46e9963aaa7690abe40603ab323d1755f3fcb83d689c13fb5d9",
         intel: "665ebaf0cd26285c23b18fbc094ff05352d2f4fb3ae0227398120d2b89ca3364"

  url "https://github.com/ClashLite/Clash-Lite/releases/download/v#{version}/ClashLite-#{version}-macos-#{arch}.dmg"
  name "Clash Lite"
  desc "Lightweight desktop proxy client powered by Concord"
  homepage "https://github.com/ClashLite/Clash-Lite/"

  depends_on macos: ">= :ventura"

  app "Clash Lite.app"
end
