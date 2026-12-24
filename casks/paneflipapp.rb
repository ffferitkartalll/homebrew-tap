cask "paneflipapp" do
  # A release pull request raises this together with MARKETING_VERSION in macos/project.yml (the Tests workflow checks).
  version "2.1"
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
    What's new in PaneFlip 2.1:

    The Dock shows your apps by zone, on every display (#893)

    The Dock groups app icons by the zone they belong to, with each zone's number, and every other display gets a Dock of its own showing that display's zones.

    The Dock shows which zones are in view and which one has the focus (#957)

    The zone groups in the Dock now show at a glance what is on screen. A band behind the groups marks the zones in view, a second band in the accent colour marks the focused zone, and the bands move with the layout as it scrolls.

    * Apps that returned to a reconnected display stay listed on the other display (#895)
    * Open a zone's Mission Control from its number in the Dock (#897)
    * Open the Mission Control of all zones from the separator in the Dock (#899)
    * Fix the Mission Control buttons of the zone numbers in the Dock, and add one with the number 0 (#901)
    * The number 0 in the Dock is off-centre when no app is outside the zones (#903)
    * Finder's icon in the Dock can be moved and shows its dot only with a window open (#905)
    * Fix the space for a dragged icon in the Dock's zones (#907)
    * The Dock no longer floats or blinks zone numbers and lines while an icon is dragged (#909)
    * The Dock no longer freezes while hovering zone numbers or dragging icons in zones (#910)
    * Icons dropped on a zone of the other display now stay in that zone (#911)
    * The Dock can crash while dragging icons between zones (#912)
    * While PaneFlip runs, the Dock shows PaneFlip's own apps and leaves your Dock untouched (#917)
    * After quitting an app, its running dot stays on a second display's Dock and the icon then disappears (#919)
    * A zoned app's icon stands twice in the Dock, the second copy behind another icon (#921)
    * Dragging an icon in the Dock hung the Dock and stalled macOS (#923)
    * Dragging an app out of the Dock made icons jump, and the app did not fly straight back (#925)
    * The Dock on the second display jumped and redrew its background while an icon was dragged (#927)
    * The line before a Dock's first zone now appears and disappears together with the other lines while an icon is dragged (#933)
    * Settings and Quit buttons at the left end of every Dock (#935)
    * The Dock changes once when PaneFlip starts and quits, on every display (#937)
    * The name over the Settings and Quit buttons stays on the other button (#939)
    * The Dock appears twice when PaneFlip starts (#941)
    * A PaneFlip button at the left end of the Dock opens Settings (#943)
    * No Dock icon for PaneFlip, and its Dock button stays lit while Settings is open (#945)
    * The app can no longer be switched off from its settings or the menu (#947)
    * Right-click the PaneFlip button in the Dock for the app's menu (#949)
    * The Dock no longer crashes while PaneFlip sets itself up on a second display (#951)
    * Finder's running dot and closed windows work without the Screen Recording permission (#955)
    * Turn the focused zone's band in the Dock on or off (#959)
    * Every word of the PaneFlip button's Dock menu now starts with a capital letter (#962)
    * Add To Zone, Remove From Zone and Send To Another Zone in an app's Dock menu (#964)
    * Adding an app to a zone now brings its open windows into the zone (#966)
    * Dock icons no longer fade while an icon is dragged to the start of the Dock (#968)
    * An app's name label no longer stays in the Dock after its icon is removed (#970)
    * Drag an app's icon into or out of a zone in the Dock to add or remove it (#972)
    * Zone and layout Mission Control no longer open the Desktop row at the top edge (#974)
    * The island and the menu bar icon are gone; the Dock and Mission Control do their work (#976)
    * Scrolling in a zone's Mission Control no longer enlarges the window under the pointer (#978)
    * The Dock always shows every zone, also when none of them has an app (#980)
    * Windows, frames and names stay together when the layout's Mission Control scrolls (#982)
    * The scroll shortcuts also work in the layout's Mission Control (#984)
    * The arrow keys reach every window in the layout's Mission Control (#986)
    * A System Settings button at the end of every Dock (#988)

    PaneFlip runs only on macOS 27 with System Integrity Protection off: https://github.com/ffferitkartalll/paneflipapp#requirements

  EOS
  # END release notes

  zap trash: [
    "~/Library/Application Support/PaneFlip",
    "~/Library/Preferences/dev.ffferitkartalll.paneflip.plist",
  ]
end
