cask "paneflipapp" do
  # A release pull request raises this together with MARKETING_VERSION in macos/project.yml (the Tests workflow checks).
  version "2.0"
  # The disk image is built when the release is published, after this file is merged: its checksum cannot be known here.
  sha256 :no_check

  url "https://github.com/ffferitkartalll/paneflipapp/releases/download/v#{version}/PaneFlip-#{version}.dmg"
  name "PaneFlip"
  desc "Zones for displays, with stacked apps switched from an island in the menu bar"
  homepage "https://github.com/ffferitkartalll/paneflipapp"

  livecheck do
    url :url
    strategy :github_latest
  end

  app "PaneFlip.app"

  # The app is signed with a certificate of its own, not an Apple developer one: without this macOS refuses the first open.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/PaneFlip.app"]
  end





















  # BEGIN release notes (written by the Release workflow of the app)
  caveats <<~'EOS'
    What's new in PaneFlip 2.0:

    Zone and layout grids open in the system's Mission Control, and the island is simpler (#839)

    A zone's windows, and every zone of every display at once, now open in the system's own Mission Control, laid out inside their zones. You choose a window with the mouse, the arrow keys and Return, or a search; the layout grid scrolls smoothly and cards can be dropped on other zones.

    * The three and four fingers choice no longer shows a warning (#835)
    * The active layout can be edited with a right click in the scene's layout choice (#837)

    PaneFlip runs only on macOS 27 with System Integrity Protection off: https://github.com/ffferitkartalll/paneflipapp#requirements

  EOS
  # END release notes

  zap trash: [
    "~/Library/Application Support/PaneFlip",
    "~/Library/Preferences/dev.ffferitkartalll.paneflip.plist",
  ]
end
