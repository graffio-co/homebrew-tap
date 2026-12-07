cask "ports" do
  version "1.1.3"
  sha256 "b2fad4543a99e5ec0166a0835245c0acc7db3878d84c79d44a630f603a642065"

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
