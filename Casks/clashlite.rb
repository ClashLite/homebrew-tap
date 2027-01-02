cask "clashlite" do
  arch arm: "arm64", intel: "x64"

  version "0.7.0"
  sha256 arm:   "3fe61d113a82b59537d784363e2e5ea6411338945e0b30f25718be5cd10156f0",
         intel: "b503d13e712575cad63942c9f90094a34f4bf056c0038a8e1d287ccfc8089551"

  url "https://github.com/ClashLite/Clash-Lite/releases/download/v#{version}/ClashLite-#{version}-macos-#{arch}.dmg"
  name "Clash Lite"
  desc "Lightweight desktop proxy client powered by Concord"
  homepage "https://github.com/ClashLite/Clash-Lite/"

  depends_on macos: ">= :ventura"

  app "Clash Lite.app"
end
