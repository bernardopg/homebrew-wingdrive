cask "wingdrive" do
  arch arm: "aarch64", intel: "x86_64"

  version "3.21.0"
  sha256 arm:   "93379a510fe8ca6a15489085200b9460b0a14b36f1379752066e578c0affaa68",
         intel: "e75ab10b7ec03d7612d9d0d1af26ea6fca3acc331f6c14d603f32dd4d7f491f9"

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
