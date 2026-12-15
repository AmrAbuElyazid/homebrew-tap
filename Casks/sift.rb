cask "sift" do
  version "0.1.0"
  sha256 "9333024e736e31c59b27a7b85cf26236991f3d65dbb4b3706130fbeaf5d35550"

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
