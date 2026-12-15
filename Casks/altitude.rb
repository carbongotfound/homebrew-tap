cask "altitude" do
  version "1.0.0"
  sha256 "4fe056e585bc0730e101c810d3a1889968d876812d40010f719363d505f47e88"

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
