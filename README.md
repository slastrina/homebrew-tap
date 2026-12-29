# slastrina's Homebrew tap

Personal tap. Currently hosts:

- [CaffeinateMenubar](https://github.com/slastrina/caffeinate-menubar) — menubar app that wraps the macOS `caffeinate` command
- [Rattleboard](https://github.com/slastrina/rattleboard) — split-flap message board for the menu bar, desktop or full screen
- [Tokenrunway](https://github.com/slastrina/tokenrunway) — every AI subscription's allowance, resets and spend in the menu bar
- [Slotload](https://github.com/slastrina/slotload) — animates the drives, cards and discs you plug in, with their labels
- [Pakyard](https://github.com/slastrina/pakyard) — every app and package kept up to date: GitHub releases, Homebrew and more

- [Undernotch](https://github.com/slastrina/undernotch) — reach and hide the menu bar icons behind a MacBook's notch (macOS 27)
- [Third Eye](https://github.com/slastrina/third-eye) — macOS app for Apple Silicon

## Install

```bash
brew tap slastrina/tap
brew trust --tap slastrina/tap   # Homebrew 7+ only loads casks from taps you trust
brew install --cask caffeinatemenubar
brew install --cask rattleboard
brew install --cask tokenrunway
brew install --cask slotload
brew install --cask pakyard
brew install --cask undernotch
brew install --cask third-eye
```

## Maintenance

The [Sync Homebrew casks](https://github.com/slastrina/homebrew-tap/actions/workflows/sync-casks.yml)
workflow checks the seven apps' latest stable GitHub releases every six hours. It updates a cask when
a newer version has the exact installer its URL specifies. If the installer is still building,
the cask keeps its current version and the workflow checks again on the next run.

For an immediate check, open the workflow and select **Run workflow** on `main`. The workflow
uses the tap repository's built-in token. If GitHub pauses the schedule after 60 days of
inactivity, re-enable it from the workflow page.
