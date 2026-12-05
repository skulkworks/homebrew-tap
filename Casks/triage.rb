cask "triage" do
  version "1.0.2,5" # marketing,build for the build-stamped DMG URL below
  sha256 "63defd5825b28c4ac756540b7b228f7d18a0de87a911aeaa0e22a48eac9094a6" # set by the first release

  url "https://updates.skulkworks.dev/triage/Triage-#{version.csv.first}-#{version.csv.second}.dmg"
  name "Triage"
  desc "Menu bar inbox for GitHub notifications"
  homepage "https://github.com/skulkworks/triage"

  livecheck do
    url "https://updates.skulkworks.dev/triage/appcast.xml"
    strategy :sparkle
  end

  depends_on macos: :tahoe

  app "Triage.app"
  binary "#{appdir}/Triage.app/Contents/MacOS/Triage", target: "triage"

  uninstall quit: "dev.skulkworks.triage"

  zap trash: [
    "~/Library/Application Support/dev.skulkworks.triage",
    "~/Library/Caches/dev.skulkworks.triage",
    "~/Library/HTTPStorages/dev.skulkworks.triage",
    "~/Library/Preferences/dev.skulkworks.triage.plist",
  ]
end
