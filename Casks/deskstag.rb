cask "deskstag" do
  version "1.0.10"
  sha256 "9c065213db256a27d66f404fc411dba282ee91671e1142dfdffc69c9dd05b26a"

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
