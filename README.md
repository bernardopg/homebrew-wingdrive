# WingDrive for Homebrew

Install the [WingDrive](https://wingdrive.org/) desktop preview on Apple silicon or Intel Macs.

```sh
brew install --cask bernardopg/wingdrive/wingdrive
brew upgrade --cask wingdrive
brew uninstall --cask wingdrive
```

The macOS app is ad hoc signed. Apple has not notarized the preview, so Gatekeeper may block launch.
Uninstalling the app leaves libraries and preferences in place.
