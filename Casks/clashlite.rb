cask "clashlite" do
  arch arm: "arm64", intel: "x64"

  version "0.6.2"
  sha256 arm:   "b9aa0a907c5fa840bb20efb37319a40c8afe5cbe3fcf707347a721be3d8cf396",
         intel: "31e748dfe78f72606cbac6e1b5f7281dc40e7fb78bb7a5b0f140b327e06a47ed"

  url "https://github.com/ClashLite/Clash-Lite/releases/download/v#{version}/ClashLite-#{version}-macos-#{arch}.dmg"
  name "Clash Lite"
  desc "Lightweight desktop proxy client powered by Concord"
  homepage "https://github.com/ClashLite/Clash-Lite/"

  depends_on macos: ">= :ventura"

  app "Clash Lite.app"
end
