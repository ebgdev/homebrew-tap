cask "appgrid" do
  version "1.3.2"
  sha256 "34191ffb8edd6fcec2127d4690ec3898cdc555003e26821d7a833ec7982bbddd"

  url "https://github.com/ebgdev/AppGrid/releases/download/v#{version}/AppGrid-#{version}.dmg"
  name "AppGrid"
  desc "Launchpad-style full-screen app grid, opened with a pinch"
  homepage "https://github.com/ebgdev/AppGrid"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :ventura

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
