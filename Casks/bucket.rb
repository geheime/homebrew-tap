cask "bucket" do
  version "0.6.1"
  sha256 "9202e318e7ee8f6ea2cf1a55c7b988fed5683232c519dc83b86589e4f5692cc2"

  url "https://github.com/geheime/bucket/releases/download/v#{version}/Bucket-#{version}.zip"
  name "Bucket"
  desc "Menu bar app that hands your screenshots to your terminal AI agent"
  homepage "https://github.com/geheime/bucket"

  depends_on macos: :sonoma

  app "Bucket.app"
  # `bucket search "<words>" --json` from any shell; the app binary is also the CLI.
  binary "#{appdir}/Bucket.app/Contents/MacOS/Bucket", target: "bucket"

  # ~/Bucket holds the user's screenshots and is never removed, not even by zap.
  zap trash: "~/Library/Preferences/studio.bast.bucket.plist"

  caveats <<~EOS
    Bucket is open source but not notarized, so macOS blocks the first launch once:
      open #{appdir}/Bucket.app
      then System Settings > Privacy & Security > Open Anyway.

    Then allow Screen Recording when Bucket asks, and turn off the macOS Cmd+Shift+4
    shortcut (System Settings > Keyboard > Keyboard Shortcuts > Screenshots).

    The Claude Code skill is in:
      #{staged_path}/integrations/claude-code/bucket-search
  EOS
end
