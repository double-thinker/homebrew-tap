# Homebrew tap

Install [Teleopen](https://github.com/double-thinker/teleopen) on macOS 14 or later.

```sh
brew install --cask double-thinker/tap/teleopen
teleopen install
```

Quit Teleopen before upgrading.

```sh
brew update
brew upgrade --cask teleopen
open -a Teleopen
```

The app is ad hoc signed and not notarized. See [macOS installation and Keychain access](https://github.com/double-thinker/teleopen#homebrew--macos-14).

## Updates

[Sync Homebrew casks](https://github.com/double-thinker/homebrew-tap/actions/workflows/sync.yml) checks the latest public release at minute 17 of each hour. You can also run it manually. For each new version, the job verifies the macOS ZIP against the SHA-256 digest from GitHub and fills in the local cask template. Only the tap's built-in GitHub Actions token can write changes from this job.
