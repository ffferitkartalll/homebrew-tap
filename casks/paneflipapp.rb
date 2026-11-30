cask "paneflipapp" do
  # A release pull request raises this together with MARKETING_VERSION in macos/project.yml (the Tests workflow checks).
  version "1.9"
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
    What's new in PaneFlip 1.9:

    Zones carry the shadow and outline of the windows placed in them when System Integrity Protection is off (#822)

    With System Integrity Protection off, the windows placed in a zone lose the shadow and the one-point outline the system draws round them. Each zone that holds a window carries them instead, drawn like the edge of a card of the grid. Windows in no zone keep their own, and they come back when the app quits and after an app update. With the protection on, the app works as before.

    * The wheel of a Logitech mouse switches windows and screens in free spin and ratchet mode (#816)
    * Drag the screen frame in the island's picture to switch between screens (#818)
    * A card carried in a grid goes over the others, and the focus frame leaves and comes back softly (#823)
    * The grids ignore the pointer while they open and close and while a card settles (#824)
    * Zone edges fade out while Mission Control or App Exposé is open (#825)
    * Scrolling the layout grid with two fingers no longer stutters (#827)
    * The pointer is ignored while the layout grid scrolls from one screen to another (#828)
    * Both grids close with the edge and shadow of the card you chose (#830)
    * The focus line of a card shows once a grid is open, like the titles and buttons (#831)

  EOS
  # END release notes

  zap trash: [
    "~/Library/Application Support/PaneFlip",
    "~/Library/Preferences/dev.ffferitkartalll.paneflip.plist",
  ]
end
