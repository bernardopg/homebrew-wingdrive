cask "wingdrive" do
  arch arm: "aarch64", intel: "x86_64"

  version "3.19.0"
  sha256 arm:   "ffa3df82727c6bcd3e8a6d861714c4c1adaae675843408bbcbb3261d06b8b666",
         intel: "8cca06793f328734312566ff4f560d80e48735a291aa54d3595320b73efe3d10"

  url "https://github.com/bernardopg/wingdrive/releases/download/v#{version}/WingDrive-#{version}-#{arch}.dmg"
  name "WingDrive"
  desc "File manager for browsing, indexing and syncing folders across devices"
  homepage "https://wingdrive.org/"

  app "WingDrive.app"

  caveats do
    <<~EOS
      This macOS preview is ad hoc signed and has not been notarized by Apple.
      Gatekeeper may block the first launch. Homebrew manages updates.
    EOS
  end
end
