cask "lumnio-mirror" do
  version "3.0.3"
  sha256 "a7148de3803bb34c6270efe83f1d2882c628c9817d5963ef1d96152b0ae5cf06"

  url "https://mirror-api.lumnio.com/dl/mac/Lumnio-Mirror-#{version}.dmg"
  name "Lumnio Mirror"
  desc "Screen mirroring for RealWear and Vuzix headsets, Android phones and tablets"
  homepage "https://lumnio.com/getmirror"

  # HEAD on the never-changing link: not counted as a download
  livecheck do
    url "https://mirror-api.lumnio.com/dl/mac/latest"
    strategy :header_match
    regex(/Lumnio-Mirror[._-]v?(\d+(?:\.\d+)+)\.dmg/i)
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Lumnio Mirror.app"

  zap trash: [
    "~/Library/Application Support/LumnioMirror",
    "~/Library/Logs/LumnioMirror.log",
    "~/Library/Preferences/com.lumnio.mirror.plist",
  ]
end
