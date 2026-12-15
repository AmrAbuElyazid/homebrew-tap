cask "hop" do
  version "0.5.1"
  sha256 "e104460489c41f5636ce7ee1a3b36f2ab3806be9a4f16a94e49c3cf160b6a072"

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
