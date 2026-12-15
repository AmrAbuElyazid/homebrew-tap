cask "hop" do
  version "0.5.3"
  sha256 "dfa72c4ef910df7a704c35cd54c67eaa36c057782735f07f2b0a83a99be654e0"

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
