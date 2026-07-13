# frozen_string_literal: true

cask "roll-capture" do
  version "0.3.3"
  sha256 "c3f5407fc12327a202b5005cd2727fbd948d52f2a9bca7023486e4b66b09fee8"

  # GitHub replaces spaces in uploaded asset names with dots: Roll.Capture-<ver>.dmg
  url "https://github.com/seanyao/roll-capture/releases/download/v#{version}/Roll.Capture-#{version}.dmg",
      verified: "github.com/seanyao/roll-capture/"
  name "Roll Capture"
  desc "Agent-focused physical screenshot tool for Roll"
  homepage "https://github.com/seanyao/roll-capture"

  depends_on macos: :ventura

  app "Roll Capture.app"

  caveats <<~EOS
    Roll Capture is self-signed (not notarized). On first launch, macOS
    Gatekeeper will block it. Bypass once:

      1. Right-click Roll Capture.app in Finder → Open, then confirm; or
      2. Run: xattr -dr com.apple.quarantine "~/Applications/Roll Capture.app"

    After first launch, grant Screen Recording permission when prompted:
      System Settings → Privacy & Security → Screen Recording → enable Roll Capture.

    Without this permission, captures will silently skip.
  EOS
end
