cask "appgrid" do
  version "1.2.0"
  sha256 "bd7a34c69d32a10bd23e893f17bd1a9d090d37118c52329773eef48d5727cece"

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
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "AppGrid.app"], chdir: "{{appdir}}"
  end

  uninstall launchctl: "dev.appgrid.AppGrid",
            quit:      "dev.appgrid.AppGrid",
            delete:    "~/Library/LaunchAgents/dev.appgrid.AppGrid.plist"

  zap trash: "~/Library/Preferences/dev.appgrid.AppGrid.plist"

  caveats <<~EOS
    Open AppGrid from Applications; its icon appears in the menu bar.
    Pinch with your thumb and three fingers to open the grid.
  EOS
end
