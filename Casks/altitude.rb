cask "altitude" do
  version "1.1.0"
  sha256 "71706e5c1fde41849a4f7f9a7d00e9a3822797126934bb8def803527a8c8f84f"

  url "https://github.com/carbongotfound/altitude/releases/download/v#{version}/Altitude.dmg"
  name "Altitude"
  desc "Computer-use assistant: say or type what to do and it clicks and types in your apps"
  homepage "https://github.com/carbongotfound/altitude"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sonoma"

  app "Altitude.app"

  zap trash: [
    "~/Library/Application Support/Altitude",
    "~/Library/Preferences/dev.altitude.Altitude.plist",
  ]

  caveats <<~EOS
    Altitude is not notarized. On first launch, allow it in
    System Settings › Privacy & Security › Open Anyway.
  EOS
end
