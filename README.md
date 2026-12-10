# Homebrew tap for Pinrail

Install [Pinrail](https://pinrail.dev/) on macOS with Homebrew:

```sh
brew install --cask forgeplane/tap/pinrail
```

This installs `Pinrail.app` in `/Applications` and links the `pinrail` command into your Homebrew `bin` directory.

Pinrail updates itself in the background. To upgrade through Homebrew instead:

```sh
brew upgrade --cask forgeplane/tap/pinrail
```

To uninstall:

```sh
brew uninstall --cask forgeplane/tap/pinrail
```

Add `--zap` to also remove Pinrail's local data directory (`~/.local/share/pinrail`), caches, and preferences.

This repository is updated automatically when a new [Pinrail release](https://github.com/forgeplane/pinrail/releases) is published.
