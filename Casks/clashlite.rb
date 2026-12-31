cask "clashlite" do
  arch arm: "arm64", intel: "x64"

  version "0.6.3"
  sha256 arm:   "af49acf3173f96660edb96f8a1411eacf06b7ad3ca1b182d8caa45f3611a5348",
         intel: "89486f5ea8e6997170f6830a7fe72eab3865863555fe5d7aefe803c025d681d5"

  url "https://github.com/ClashLite/Clash-Lite/releases/download/v#{version}/ClashLite-#{version}-macos-#{arch}.dmg"
  name "Clash Lite"
  desc "Lightweight desktop proxy client powered by Concord"
  homepage "https://github.com/ClashLite/Clash-Lite/"

  depends_on macos: ">= :ventura"

  app "Clash Lite.app"
end
