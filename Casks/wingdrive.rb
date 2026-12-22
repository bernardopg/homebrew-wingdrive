cask "wingdrive" do
  arch arm: "aarch64", intel: "x86_64"

  version "3.16.1"
  sha256 arm:   "c4271e96b826d6112f750bc2c65e11344e31a507b122553358b9e5a3d1e315f7",
         intel: "8c4e781c7cc6c79dd7d51a1e8a4fdc08d2473101d8c56cd0f9e10f63914896db"

  url "https://github.com/bernardopg/wingdrive/releases/download/v#{version}/WingDrive-#{version}-#{arch}.dmg"
  name "WingDrive"
  desc "File manager for browsing, indexing and syncing folders across devices"
  homepage "https://wingdrive.org/"

  depends_on macos: ">= :catalina"

  app "WingDrive.app"

  caveats do
    <<~EOS
      This macOS preview is ad hoc signed and has not been notarized by Apple.
      Gatekeeper may block the first launch. Homebrew manages updates.
    EOS
  end
end
