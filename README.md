# darylz/taps

One unofficial Homebrew tap for three applications. Downloads come directly from upstream GitHub releases.

| Cask | Supported systems | Installed application |
| --- | --- | --- |
| [solomd](https://github.com/zhitongblog/solomd/releases) | macOS 11+ on Intel or Apple Silicon, Linux x86-64 or ARM64 with Homebrew AppImage support | SoloMD.app or `~/Applications/SoloMD.AppImage` |
| [unterm](https://github.com/zhitongblog/unterm/releases) | macOS 11+ on Intel or Apple Silicon | Unterm.app and `unterm-cli` |
| [tryomarchy](https://github.com/omacom/try-omarchy/releases) | macOS 15+ on Apple Silicon, about 15 GB free | Try Omarchy.app |

## Install

Run `brew tap darylz/taps` once. Choose the pair of commands for each app you want. Older Homebrew versions without `brew trust` can skip the trust step.

```sh
brew trust --cask darylz/taps/solomd
brew install --cask darylz/taps/solomd

brew trust --cask darylz/taps/unterm
brew install --cask darylz/taps/unterm

brew trust --cask darylz/taps/tryomarchy
brew install --cask darylz/taps/tryomarchy
```

For an identical manually installed Mac app, add `--adopt` to the install command. For a Homebrew installation from an older tap, see the migration notes below.

- Launch SoloMD from Applications or your Linux application menu.
- Unterm runs `unterm-cli setup-ai` as your user. It updates MCP registrations, managed context and hooks for detected clients. Open Unterm and restart those clients.
- Try Omarchy downloads about 3 GB on first launch. Shut down the VM and quit the app before upgrading, reinstalling or removing it. Update the guest separately with `omarchy update` inside the VM.

## Upgrade

GitHub Actions checks stable releases every six hours and verifies the downloads before publishing new versions. Homebrew uses the committed checksums. A failed check leaves that cask at its last verified version.

```sh
brew update
brew upgrade --cask darylz/taps/solomd
```

Substitute the desired cask or use your regular `brew upgrade` for all packages.

## Moving from the separate taps

The former taps were `darylz/solomd`, `darylz/unterm` and `darylz/tryomarchy`. Tap the new repository and trust each replacement first. An existing installation can still point at its original tap even when the versions match. Check the source with `brew info --cask <name>`. Avoid forced untapping, which can uninstall apps. **Do not uninstall Unterm to migrate it.** Its ordinary uninstall removes user data.

## Remove

Back up anything you want to keep. Use only the command for the intended app.

- `brew uninstall --cask darylz/taps/solomd` keeps settings. Add `--zap` to trash the [listed files](Casks/solomd.rb).
- **Ordinary Unterm removal trashes settings, profiles, screenshots and sessions, including data shared by other copies.** `brew uninstall --cask darylz/taps/unterm` quits this installation, runs `setup-ai --remove` and trashes the [designated paths](Casks/unterm.rb). AI client backups may remain. Older receipts acquire the current cleanup instructions on upgrade or reinstall.
- `brew uninstall --cask darylz/taps/tryomarchy` keeps the VM and settings. **Adding `--zap` trashes the default VM and its files.** Use Manage VMs first for custom locations. Shared folders and custom VM locations are left alone.

Once no installed casks depend on this tap, run `brew untap darylz/taps`.

See [maintenance requirements and tests](docs/REQUIREMENTS.md).
