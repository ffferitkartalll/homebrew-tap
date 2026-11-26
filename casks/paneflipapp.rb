cask "paneflipapp" do
  # A release pull request raises this together with MARKETING_VERSION in macos/project.yml (the Tests workflow checks).
  version "1.8.2"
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
    What's new in PaneFlip 1.8.2:

    * Search the windows of every zone of every display from a search bar over the grid view (#765)
    * The grid view scrolls between the screens also while the pointer is between its zones (#766)
    * Keep the dashed line of the place a carried card would be put down in fading in and out where it is, as the card is carried between places (#768)
    * Open an app from an empty zone with an app launcher, turned on for each zone in the layout editor (#770)
    * Give the zones beyond the screen's edges the same buttons as the zones on the screen: default zone, app launcher and aspect ratio (#771)
    * Start the gap between zones and the margin at the screen's edges at 20 points (#773)
    * Follow the light appearance everywhere: the layout editor, the grids, the launcher and the app's green (#775)
    * Stop squeezing the title, the buttons and the app icon of a card in the grid of a whole layout while the search bar makes room (#777)
    * Apply a zone's app launcher choice as soon as the layout editor closes (#779)
    * Move the island's picture along when the grid of the whole layout scrolls to another screen (#781)
    * Keep the ticks of "Open selected apps" with the windows of a scene when a display is unplugged (#785)
    * Stop the windows of a grid view from running past their ends while two fingers scroll it (#787)
    * Stop the windows of a grid view from moving in steps when the fingers are lifted and put back (#788)
    * Remove the stutter every half second of an open layout grid (#789)
    * Remove the stall when the grid of a whole layout finishes opening (#790)
    * Make the cards of the grid cheaper to move while it opens, closes and scrolls (#791)
    * Ask the system about running apps only for the apps that have no open window in a zone (#792)
    * Stop pictures asked for a closed grid from showing in the grid that opens next for the same zone (#793)
    * Stop a window picture that never comes from holding up the grid, the swipe and the slides (#794)
    * Stop the give-up timer of an earlier slide from ending a swipe that began after it (#795)
    * Ask each window once, not once for every slot, when windows return to their zones (#796)
    * Move a dropped window at 60 steps a second at most (#797)
    * Stop the list of slow window titles from keeping closed windows (#798)
    * Stop the zones from waiting for a Dock that cannot be read after a display was unplugged (#799)
    * Refuse an imported layout file whose numbers the layout editor cannot make (#800)
    * Keep markup other than a few safe tags out of the translated text of the website (#801)
    * Load brand glyphs again when one has arrived, and warm the window list when the island opens (#803)
    * Apps inside a folder of the application folders show up in the zone launcher (#809)
    * Scrolling between screens with a Bluetooth trackpad no longer stutters (#811)
    * Scrolling through a zone's windows with a Bluetooth trackpad no longer stutters (#812)

  EOS
  # END release notes

  zap trash: [
    "~/Library/Application Support/PaneFlip",
    "~/Library/Preferences/dev.ffferitkartalll.paneflip.plist",
  ]
end
