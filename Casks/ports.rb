cask "ports" do
  version "1.1.0"
  sha256 "b4c03c0dd7fe4dfc4e9a25dc93f09489a1425dd8911f4d32175b6310502a583a"

  url "https://ports.graffio.co/Ports-#{version}.zip"
  name "Ports"
  desc "Menu bar list of local dev servers, databases and containers"
  homepage "https://ports.graffio.co/"

  livecheck do
    url "https://ports.graffio.co/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Ports.app"
  binary "#{appdir}/Ports.app/Contents/Helpers/ports"

  uninstall quit: "dev.miko.ports"

  zap trash: [
    "~/Library/Caches/dev.miko.ports",
    "~/Library/HTTPStorages/dev.miko.ports",
    "~/Library/Preferences/dev.miko.ports.plist",
    "~/Library/WebKit/dev.miko.ports",
  ]
end
