cask "paneflipapp" do
  # A release pull request raises this together with MARKETING_VERSION in macos/project.yml (the Tests workflow checks).
  version "2.0.2"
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
    What's new in PaneFlip 2.0.2:

    * A window chosen in Mission Control no longer shows the app's other window first (#873)
    * Notices stand in their own panel above the Dock and stay out of Mission Control (#877)
    * Notices slide in from the bottom of the screen and out to it (#879)
    * Apps show their own icons, and no icons are downloaded anymore (#881)
    * A minimized window now grows out of the Dock straight to its zone after you scroll (#883)
    * Closing Mission Control no longer changes the front window of other zones (#885)
    * A window chosen in Mission Control grows out of its zone, not from the edge of the screen (#887)
    * The island opens with a click, not when the pointer is on it (#889)

    PaneFlip runs only on macOS 27 with System Integrity Protection off: https://github.com/ffferitkartalll/paneflipapp#requirements

  EOS
  # END release notes

  zap trash: [
    "~/Library/Application Support/PaneFlip",
    "~/Library/Preferences/dev.ffferitkartalll.paneflip.plist",
  ]
end
