cask "appgrid" do
  version "1.0.0"
  sha256 "1ae5ccb5af877327dc0d43c0690844510708058a473d3696cfd98aa1bb668931"

  url "https://github.com/ebgdev/AppGrid/releases/download/v#{version}/AppGrid-#{version}.dmg"
  name "AppGrid"
  desc "Launchpad-style full-screen app grid, opened with a pinch"
  homepage "https://github.com/ebgdev/AppGrid"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :ventura"

  app "AppGrid.app"

  # AppGrid is not notarized: clear the download quarantine so it opens without a Gatekeeper prompt.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/AppGrid.app"]
  end

  uninstall quit:       "dev.appgrid.AppGrid",
            launchctl:  "dev.appgrid.AppGrid",
            delete:     "~/Library/LaunchAgents/dev.appgrid.AppGrid.plist"

  zap trash: "~/Library/Preferences/dev.appgrid.AppGrid.plist"

  caveats <<~EOS
    Open AppGrid from Applications; its icon appears in the menu bar.
    Pinch with your thumb and three fingers to open the grid.
  EOS
end
