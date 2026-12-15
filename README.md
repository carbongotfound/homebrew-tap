# carbongotfound/tap

Homebrew casks for [Altitude](https://github.com/carbongotfound/altitude), a computer-use assistant for macOS.

```sh
brew tap carbongotfound/tap
brew trust --cask carbongotfound/tap/altitude   # Homebrew 7 and later; leave out on older versions
brew install --cask carbongotfound/tap/altitude
```

Upgrade with `brew upgrade --cask altitude`. Altitude isn't notarized, so allow its first launch in
System Settings › Privacy & Security › **Open Anyway**.
