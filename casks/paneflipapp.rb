cask "paneflipapp" do
  # A release pull request raises this together with MARKETING_VERSION in macos/project.yml (the Tests workflow checks).
  version "2.2"
  # The disk image is built when the release is published, after this file is merged: its checksum cannot be known here.
  sha256 :no_check

  url "https://github.com/ffferitkartalll/paneflipapp/releases/download/v#{version}/PaneFlip-#{version}.dmg"
  name "PaneFlip"
  desc "Split displays into zones, stack apps in them and see each zone in the Dock"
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
    What's new in PaneFlip 2.2:

    A button in the Dock shows or hides a zone's closed apps (#1004)

    Every zone in the Dock that has closed apps now has a small button with an arrow. A click hides the icons of those apps and another click shows them again, so the Dock can stay short while every app keeps its zone.

    * The search in the layout's Mission Control is just above the Dock and uses the standard macOS search field (#1008)
    * The Dock's labels were hidden behind the search in the layout's Mission Control (#1010)
    * The layout's search bar comes up from the bottom edge of the display (#1012)
    * PaneFlip says so and does not start on a macOS version it was not made for (#1014)
    * PaneFlip says so and quits when it cannot change the Dock or Mission Control (#1016)
    * PaneFlip runs on every macOS 27 version, from 27.0 to 27.3.1 (#1018)
    * The PaneFlip button in the Dock has no icon on the first launch (#1021)
    * Snapping with ⌃⌥ does not work while macOS tiles windows with ⌥ (#1022)
    * A strip of a narrow window stays in view at the edge of the display (#1023)
    * An app of a zone stands twice in the Dock when recent apps are shown (#1025)
    * Mission Control leaves the wrong room under a zone on macOS 27.3 (#1026)
    * PaneFlip runs on macOS 26, from 26.0 to 26.7.5 (#1028)
    * An app opened and quit twice stands twice in the Dock (#1029)
    * A card dropped on another display goes to a zone out of sight (#1030)
    * An app in two zones has the running dot under only one of its Dock icons (#1032)

    PaneFlip runs only on macOS 26 and 27 with System Integrity Protection off: https://github.com/ffferitkartalll/paneflipapp#requirements

  EOS
  # END release notes

  zap trash: [
    "~/Library/Application Support/PaneFlip",
    "~/Library/Preferences/dev.ffferitkartalll.paneflip.plist",
  ]
end
