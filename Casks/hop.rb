cask "hop" do
  version "0.6.2"
  sha256 "b3c90f5d8fbc963fd3b514d0d25002b62a2ff3aa82f17d672ccd78d25d8305df"

  url "https://amr.sh/hop/updates/Hop-#{version}.zip"
  name "Hop"
  desc "WebKit-based browser with spaces and vertical tabs"
  homepage "https://amr.sh/hop"

  livecheck do
    url "https://amr.sh/hop/updates/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Hop.app"
  binary "#{appdir}/Hop.app/Contents/Helpers/hop"

  zap trash: [
    "~/Library/Application Support/Hop",
    "~/Library/Caches/sh.amr.hop",
    "~/Library/HTTPStorages/sh.amr.hop",
    "~/Library/Preferences/sh.amr.hop.plist",
    "~/Library/Saved Application State/sh.amr.hop.savedState",
    "~/Library/WebKit/sh.amr.hop",
  ]
end
