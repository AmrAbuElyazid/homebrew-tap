cask "sift" do
  version "0.1.2"
  sha256 "4358e6d61e9aa54ff5f8b2fdecc0b0856daa9c33a3c753f1108a602964dc5f41"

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
