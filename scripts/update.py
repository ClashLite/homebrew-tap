"""Generate the manifest only for a complete stable Clash Lite release."""
import json
import re
import sys
from pathlib import Path

release = json.load(sys.stdin)
tag = release["tag_name"]
if release["draft"] or release["prerelease"] or not re.fullmatch(r"v[0-9]+\.[0-9]+\.[0-9]+", tag):
    raise SystemExit("Expected a stable vX.Y.Z release")
version = tag[1:]
base = f"https://github.com/ClashLite/Clash-Lite/releases/download/{tag}"
assets = {a["name"]: a for a in release["assets"]}


def package(arch):
    name = f"ClashLite-{version}-macos-{arch}.dmg"
    asset = assets[name]
    url = f"{base}/{name}"
    digest = asset.get("digest") or ""
    if (asset["state"] != "uploaded" or asset["browser_download_url"] != url
            or not re.fullmatch("sha256:[a-f0-9]{64}", digest)):
        raise SystemExit(f"Invalid asset: {name}")
    return url, digest[7:]


_, arm = package("arm64")
_, intel = package("x64")
cask = f'''cask "clashlite" do
  arch arm: "arm64", intel: "x64"

  version "{version}"
  sha256 arm:   "{arm}",
         intel: "{intel}"

  url "https://github.com/ClashLite/Clash-Lite/releases/download/v#{{version}}/ClashLite-#{{version}}-macos-#{{arch}}.dmg"
  name "Clash Lite"
  desc "Lightweight desktop proxy client powered by Concord"
  homepage "https://github.com/ClashLite/Clash-Lite/"

  depends_on macos: ">= :ventura"

  app "Clash Lite.app"
end
'''
Path("Casks/clashlite.rb").write_text(cask, encoding="utf-8")
