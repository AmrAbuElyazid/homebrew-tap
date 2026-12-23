cask "devspace@alpha" do
  version "0.3.0"
  sha256 "99ed8f7e57b8ecdea9cc536c9a7be65364cec4a8b16a79579460d2873c38c3bb"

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
