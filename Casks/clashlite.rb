cask "clashlite" do
  arch arm: "arm64", intel: "x64"

  version "0.5.6"
  sha256 arm:   "154c863d6e35c649b9548ab4e293367f181db40742f907dd51d0b6f10e420672",
         intel: "c90c26a2607ee7ea9f2a34a1b792a706b3bfb2f152881522b173b38a11d23bf0"

  url "https://github.com/ClashLite/Clash-Lite/releases/download/v#{version}/ClashLite-#{version}-macos-#{arch}.dmg"
  name "Clash Lite"
  desc "Lightweight desktop proxy client powered by Concord"
  homepage "https://github.com/ClashLite/Clash-Lite/"

  depends_on macos: ">= :ventura"

  app "Clash Lite.app"
end
