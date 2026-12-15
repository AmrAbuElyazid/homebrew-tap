cask "devspace@alpha" do
  version "0.1.1"
  sha256 "b7dd91925fae7545a35f6bfb6000876fb5cebd90b5e0469bbc88db0a5fbc0826"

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
