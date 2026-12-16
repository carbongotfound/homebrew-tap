cask "altitude" do
  version "1.1.1"
  sha256 "b8c409fecfc215ea6a8a14310f35f027ef6344888d3769a9b6130a5a39b97dcc"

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
