cask "devspace@alpha" do
  version "0.1.7"
  sha256 "3639963e015c7db9538b3f76d87d27b23bf9bb004793062c19ddef5e55e5b4d3"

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
