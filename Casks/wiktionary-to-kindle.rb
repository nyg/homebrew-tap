cask "wiktionary-to-kindle" do
  arch arm: "arm64", intel: "x64"

  version "2.5.0"
  sha256 arm:   "549737688f7f82fd13e5b5a9b08a119f77b5bdaa57b6d54af2128c58a31cf536",
         intel: "a066735b5694f4f969dd08a431d5823afcd58dfa15de467462efd81c9574a257"

  url "https://github.com/nyg/wiktionary-to-kindle/releases/download/v#{version}/wiktionary-to-kindle-#{version}-macos-#{arch}.dmg"
  name "Wiktionary to Kindle"
  desc "Converts Wiktionary data into Kindle-compatible MOBI dictionaries"
  homepage "https://github.com/nyg/wiktionary-to-kindle"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sequoia

  app "Wiktionary to Kindle.app"

  postflight_steps do
    # The app is ad-hoc signed but not notarized; Homebrew quarantines it on install, which makes
    # Gatekeeper report it as "damaged". Strip the quarantine attribute so it launches without a
    # manual right-click → Open.
    run "/usr/bin/xattr",
        args: ["-dr", "com.apple.quarantine", "{{appdir}}/Wiktionary to Kindle.app"]
  end

  # Dumps and generated dictionaries are deliberately left alone: they live under ~/Documents,
  # they are multi-gigabyte, and a .mobi already copied to a Kindle is the point of the app.
  zap trash: [
    "~/.cache/wiktionary-to-kindle",
    "~/.config/wiktionary-to-kindle",
    "~/.local/state/wiktionary-to-kindle",
  ]

  caveats <<~EOS
    Wiktionary to Kindle is not notarized. If blocked, click Open Anyway in System Settings → Privacy & Security.

    Dumps and generated dictionaries default to ~/Documents/wiktionary-to-kindle.
    Downloaded dumps are 100 MB to several GB per language edition.
  EOS
end
