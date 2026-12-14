# InfyniClick Homebrew Tap

Official Homebrew tap for macOS apps by [InfyniClick](https://infyniclick.com/):

- **[FlickPill](https://flickpill.infyniclick.com/)** — One-tap floating window switcher with a visual window wall, per-window shortcuts, and local clipboard history. Coexists with the native macOS Dock and works over remote desktop.
- **[InfyniDock](https://infyniclick.com/)** — Window-level macOS Dock replacement with live window previews, Option-Tab switching, Mini Window, and workspaces.

## Install

```bash
# FlickPill
brew install --cask yeelone/tap/flickpill

# InfyniDock
brew install --cask yeelone/tap/infynidock
```

Homebrew taps this repo automatically, with no separate `brew tap` step needed.

## Upgrade / Uninstall

```bash
brew upgrade --cask flickpill            # Both apps also self-update via Sparkle
brew uninstall --cask flickpill
brew uninstall --zap --cask flickpill    # also removes preferences, logs, and caches
```

```bash
brew upgrade --cask infynidock
brew uninstall --cask infynidock
brew uninstall --zap --cask infynidock
```

## Links

- FlickPill Website: https://flickpill.infyniclick.com/
- FlickPill Releases: https://github.com/yeelone/FlickPill/releases
- InfyniDock Website: https://infyniclick.com/
- InfyniDock Releases: https://github.com/yeelone/InfyniDock/releases

---

## Maintaining

Each cask downloads a versioned, Apple-notarized DMG from GitHub Releases. For each new release:

1. Upload the notarized DMG to GitHub Releases (`FlickPill-<version>.dmg` or `InfyniDock-Installer-<version>.dmg`)
2. Compute its checksum: `shasum -a 256 <file>.dmg`
3. Update `version` and `sha256` in `Casks/flickpill.rb` or `Casks/infynidock.rb`
4. `git commit && git push`

Check the latest published versions:

```bash
brew livecheck --cask yeelone/tap/flickpill
brew livecheck --cask yeelone/tap/infynidock
```
