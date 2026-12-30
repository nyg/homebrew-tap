cask "wiktionary-to-kindle" do
  arch arm: "arm64", intel: "x64"

  version "2.5.1"
  sha256 arm:   "287c13a575a48ffafa54b69004d45695d9db89afcc6cff5b15966f837eea20c2",
         intel: "23fa31b2989b47fa8e18aad9eaa97f5e9dde68f4304394497ab89f6a6f9c283f"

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
