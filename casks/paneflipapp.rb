cask "paneflipapp" do
  # A release pull request raises this together with MARKETING_VERSION in macos/project.yml (the Tests workflow checks).
  version "2.0.1"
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
    What's new in PaneFlip 2.0.1:

    * The grid view no longer leaves a search bar stuck on screen when no zone has a window (#849)
    * A zone's Mission Control no longer opens on a display with a full screen app (#851)
    * Mission Control views no longer touch a display with a full screen app (#853)
    * The undo message stays for three seconds (#855)
    * Windows slide when another one comes to the front of a zone (#857)
    * The button to open selected apps is gone (#859)
    * The island's buttons show only their symbols when their words do not fit (#861)
    * A window brought to the front of a zone slides wrongly when the layout scrolls to it (#863)
    * A new window of a zone's app slides into its zone (#865)
    * Windows waiting behind a zone stay at the nearest display edge (#867)
    * A hidden or minimized window comes back without jumping into its zone (#869)

    PaneFlip runs only on macOS 27 with System Integrity Protection off: https://github.com/ffferitkartalll/paneflipapp#requirements

  EOS
  # END release notes

  zap trash: [
    "~/Library/Application Support/PaneFlip",
    "~/Library/Preferences/dev.ffferitkartalll.paneflip.plist",
  ]
end
