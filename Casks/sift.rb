cask "sift" do
  version "0.1.1"
  sha256 "b7b28f2dea70051f4676cac99589e54d5ae974eeff740d2ed3d511d9f321aaf1"

  url "https://amr.sh/sift/updates/Sift-#{version}.zip"
  name "Sift"
  desc "Hold-to-talk dictation, transcribed on the Mac"
  homepage "https://amr.sh/sift"

  livecheck do
    url "https://amr.sh/sift/updates/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Sift.app"

  uninstall quit: "sh.amr.sift"

  zap trash: [
    "~/Library/Application Support/Sift",
    "~/Library/Caches/sh.amr.sift",
    "~/Library/HTTPStorages/sh.amr.sift",
    "~/Library/Preferences/sh.amr.sift.plist",
  ]
end
