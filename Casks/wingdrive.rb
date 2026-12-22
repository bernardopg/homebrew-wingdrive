cask "wingdrive" do
  arch arm: "aarch64", intel: "x86_64"

  version "3.17.0"
  sha256 arm:   "ae9bb19afe3da8c878bc4ca707e8e8b08988098875cb232eb33f06dddfb27da8",
         intel: "e00f6684e5280411783a495adae1737a694ac8d778f97178c35a70c9d51aa405"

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
