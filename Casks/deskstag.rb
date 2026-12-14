cask "deskstag" do
  version "1.0.9"
  sha256 "8ecb657b5e984a0726a660317c0bb2ef221558f6142ce434d28f584ac6bd4f4c"

  url "https://deskstag.com/DeskStag-#{version}.dmg"
  name "DeskStag"
  desc "Name and colour-code your desktops inside Mission Control"
  homepage "https://deskstag.com/"

  livecheck do
    url "https://deskstag.com/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :ventura

  app "DeskStag.app"

  zap trash: "~/Library/Preferences/com.deskstag.app.plist"
end
