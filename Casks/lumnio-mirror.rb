cask "lumnio-mirror" do
  version "3.0.0"
  sha256 "cada7616537192f1242ee3a9e43ad6c0f8a7e649647cd10a8113b557ae9e1378"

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
