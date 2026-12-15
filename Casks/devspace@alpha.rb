cask "devspace@alpha" do
  version "0.1.3"
  sha256 "bf1853ccd2e2f11003eb49a6f8866956f9fd4c61395df3a9a9380278bcf66e67"

  url "https://amr.sh/devspace/updates/Devspace-#{version}.zip"
  name "Devspace (Alpha)"
  desc "Each project's terminals, browser and VS Code in one window"
  homepage "https://amr.sh/devspace"

  livecheck do
    url "https://amr.sh/devspace/updates/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Devspace (Alpha).app"

  zap trash: [
    "~/Library/Application Support/sh.amr.devspace",
    "~/Library/Caches/sh.amr.devspace",
    "~/Library/HTTPStorages/sh.amr.devspace",
    "~/Library/Preferences/sh.amr.devspace.plist",
    "~/Library/Saved Application State/sh.amr.devspace.savedState",
    "~/Library/WebKit/sh.amr.devspace",
  ]
end
