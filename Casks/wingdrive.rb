cask "wingdrive" do
  arch arm: "aarch64", intel: "x86_64"

  version "3.20.0"
  sha256 arm:   "a8d1a8d4097ecb48dcc175d6ad34bf9575b67d65d1420612c5f6edb74c8cdf93",
         intel: "d19e6baa47b1a8e17c9e0a08b52a29fe6c394dc5b3e0351ece664dc2901a5a54"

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
