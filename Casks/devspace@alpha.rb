cask "devspace@alpha" do
  version "0.1.5"
  sha256 "a9a29399a4715010bf23fc2d94c06884c6a2b975cf8fbaa5720dfec6cc6389fd"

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
