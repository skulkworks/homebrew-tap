cask "triage" do
  version "1.0.1,4" # marketing,build for the build-stamped DMG URL below
  sha256 "d9f551c26adc0a39869590d18aa0db651316fb6c6d31504353d5514c1e9b3339" # set by the first release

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

  uninstall quit: "dev.skulkworks.triage"

  zap trash: [
    "~/Library/Application Support/dev.skulkworks.triage",
    "~/Library/Caches/dev.skulkworks.triage",
    "~/Library/HTTPStorages/dev.skulkworks.triage",
    "~/Library/Preferences/dev.skulkworks.triage.plist",
  ]
end
