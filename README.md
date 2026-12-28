# darylz/taps

One unofficial Homebrew tap for four applications. Downloads come directly from upstream GitHub releases.

| Cask | Supported systems | Installed application |
| --- | --- | --- |
| [openbot](https://github.com/openbot-hub/openbot/releases) | macOS 13+ on Intel or Apple Silicon, Linux x86-64 or ARM64 with Homebrew AppImage support | OpenBot.app or `~/Applications/OpenBot.AppImage` |
| [solomd](https://github.com/zhitongblog/solomd/releases) | macOS 11+ on Intel or Apple Silicon, Linux x86-64 or ARM64 with Homebrew AppImage support | SoloMD.app or `~/Applications/SoloMD.AppImage` |
| [unterm](https://github.com/zhitongblog/unterm/releases) | macOS 11+ on Intel or Apple Silicon | Unterm.app and `unterm-cli` |
| [try-omarchy](https://github.com/omacom/try-omarchy/releases) | macOS 15+ on Apple Silicon, about 15 GB free | Try Omarchy.app |

## Install

Run `brew tap darylz/taps` once. Choose the pair of commands for each app you want. Older Homebrew versions without `brew trust` can skip the trust step.

```sh
brew trust --cask darylz/taps/openbot
brew install --cask darylz/taps/openbot

brew trust --cask darylz/taps/solomd
brew install --cask darylz/taps/solomd

brew trust --cask darylz/taps/unterm
brew install --cask darylz/taps/unterm

brew trust --cask darylz/taps/try-omarchy
brew install --cask darylz/taps/try-omarchy
```

For an identical manually installed Mac app, add `--adopt` to the install command. For a Homebrew installation from an older tap, see the migration notes below.

- OpenBot installs the desktop app. The standalone OpenBot Host package is separate. See the [Linux instructions](https://github.com/openbot-hub/openbot#linux) for AppArmor requirements.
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

## Renaming an installed Try Omarchy cask

If you installed `darylz/taps/tryomarchy`, migrate the existing installation without reinstalling the app or removing the VM.

```sh
brew update
brew trust --cask darylz/taps/try-omarchy
brew migrate --cask darylz/taps/try-omarchy
```

## Moving from the separate taps

The former taps were `darylz/solomd`, `darylz/unterm` and `darylz/tryomarchy`. Tap the new repository and trust each replacement first. An existing installation can still point at its original tap even when the versions match. Check the source with `brew info --cask <name>`. Avoid forced untapping, which can uninstall apps. **Do not uninstall Unterm to migrate it.** Its ordinary uninstall removes user data.

For Homebrew 7.0.21, the following example uses Homebrew’s internal Ruby API to change only the tap recorded in the installation receipt. Back up the receipt first. For Unterm, replace `solomd` throughout with `unterm`. For Try Omarchy, use the original token `tryomarchy` for the receipt and old tap. Run the rename steps above after switching taps. Run this after tapping and trusting the replacement. If a check fails, stop before untapping.

```sh
HOMEBREW_DEVELOPER=1 brew ruby -e '
  require "cask/cask_loader"
  name = "solomd"
  tab = Cask::CaskLoader.load_installed_tab(name)
  abort "Unexpected source" unless tab.tap&.name == "darylz/#{name}"
  token = name == "tryomarchy" ? "try-omarchy" : name
  target = Cask::CaskLoader.load("darylz/taps/#{token}")
  abort "Unexpected target" unless target.tap&.name == "darylz/taps" && target.token == token
  tab.tap = target.tap
  tab.write
'
```

Verify that `source.tap` in `$(brew --prefix)/Caskroom/solomd/.metadata/INSTALL_RECEIPT.json` is now `darylz/taps`. Then run `brew untap darylz/solomd`. Cancel if Homebrew proposes uninstalling anything. The next normal upgrade refreshes the remaining installation metadata.

## Remove

Back up anything you want to keep. Use only the command for the intended app.

- `brew uninstall --cask darylz/taps/openbot` leaves user settings and data in place.
- `brew uninstall --cask darylz/taps/solomd` keeps settings. Add `--zap` to trash the [listed files](Casks/solomd.rb).
- **Ordinary Unterm removal trashes settings, profiles, screenshots and sessions, including data shared by other copies.** `brew uninstall --cask darylz/taps/unterm` quits this installation, runs `setup-ai --remove` and trashes the [designated paths](Casks/unterm.rb). AI client backups may remain. Older receipts acquire the current cleanup instructions on upgrade or reinstall.
- `brew uninstall --cask darylz/taps/try-omarchy` keeps the VM and settings. **Adding `--zap` trashes the default VM and its files.** Use Manage VMs first for custom locations. Shared folders and custom VM locations are left alone.

Once no installed casks depend on this tap, run `brew untap darylz/taps`.

See [maintenance requirements and tests](docs/REQUIREMENTS.md).
