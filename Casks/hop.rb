cask "hop" do
  version "0.4.2"
  sha256 "338e6fa4706c9b2e20e6f5d0f0d1bb1ce1a2e584474fe07f85b35090bdfc1644"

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
