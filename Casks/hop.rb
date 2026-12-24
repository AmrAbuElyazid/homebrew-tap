cask "hop" do
  version "0.7.12"
  sha256 "08257761b0faed78e09383b82e0be604cdaafd00961628d8756508491811e051"

  url "https://github.com/AmrAbuElyazid/Hop-browser/releases/download/v#{version}/Hop-#{version}.zip"
  name "Hop"
  desc "WebKit-based browser with spaces and vertical tabs"
  homepage "https://amr.sh/hop"

  livecheck do
    url :url
    strategy :github_latest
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
