cask "wingdrive" do
  arch arm: "aarch64", intel: "x86_64"

  version "3.18.0"
  sha256 arm:   "4dedc076f064eb6a553f3d50dc14842b946edcf37b648c7755b1dbd900b9fe4d",
         intel: "373f73b16302a97cc3ce14c9d93e271fceb20cd4a63e3d10e561fd841b0e3261"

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
