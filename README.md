# Homebrew tap for rustyfiles

[rustyfiles](https://github.com/gelenmedya/rustyfiles) for macOS, from this repository's
releases (the same notarized disk image as on the Releases page).

```
brew install --cask gelenmedya/rustyfiles/rustyfiles
```

Newer Homebrew versions load casks from taps outside Homebrew only once you trust the tap:

```
brew trust gelenmedya/rustyfiles
```

rustyfiles needs macOS 26 (Tahoe) or later. It updates itself; `brew upgrade` works too.
The cask follows each new release within a few hours.

In a `Brewfile`:

```
tap "gelenmedya/rustyfiles"
cask "rustyfiles"
```
