# Tap requirements

Maintain [darylz/homebrew-taps](https://github.com/darylz/homebrew-taps) on main. Keep cask tokens stable and the [README](../README.md) aligned with the supported platforms, trust instructions and data-loss warnings. Distribute metadata only. Keep GitHub latest livecheck support.

## Release process

[GitHub Actions](../.github/workflows/update.yml) runs at 00:23, 06:23, 12:23 and 18:23 UTC and on manual dispatch. Only main publishes. Serialize runs and use the repository token with contents write access. Run [the updater](../update.py) from the repository root with Python 3, gh and curl.

1. Read each upstream's latest stable release. Require a non-draft, non-prerelease tag matching vX.Y.Z. Compare version components numerically and reject rollbacks.
2. Require exactly one matching asset per filename and its GitHub SHA-256. Download over HTTPS and verify the bytes. Reject digest changes at the same version. Review upstream repacks or naming changes manually.
3. Change only the version and checksums after every required asset for that cask passes. Report failures while allowing other verified casks to advance. Check Ruby syntax and push only changed casks. Never force-push.
4. Homebrew must verify every installation download. Evaluation and removal work offline without a metadata cache. A routine brew update followed by brew upgrade picks up published changes.

| Token | Repository | Required assets for version X.Y.Z |
| --- | --- | --- |
| openbot | openbot-hub/openbot | OpenBot-X.Y.Z-arm64.dmg, OpenBot-X.Y.Z-x64.dmg, OpenBot-X.Y.Z-arm64.AppImage, OpenBot-X.Y.Z-x86_64.AppImage |
| solomd | zhitongblog/solomd | SoloMD_X.Y.Z_universal.dmg, SoloMD_X.Y.Z_aarch64.AppImage, SoloMD_X.Y.Z_amd64.AppImage |
| unterm | zhitongblog/unterm | Unterm-macos-vX.Y.Z.dmg |
| try-omarchy | omacom/try-omarchy | TryOmarchy.dmg |

## Platform and data handling

- [OpenBot](../Casks/openbot.rb) installs OpenBot.app on Apple Silicon and Intel from macOS 13, or OpenBot.AppImage on Linux ARM64 and x86-64. Exclude the separate Host installer. Preserve user data on removal.
- [SoloMD](../Casks/solomd.rb) supports both Mac architectures from Big Sur and both Linux architectures listed above. Keep the Linux target SoloMD.AppImage. Preserve existing platform-specific zap paths, including legacy caches.
- [Try Omarchy](../Casks/try-omarchy.rb) requires Apple Silicon and Sequoia or later. Preserve the VM on ordinary removal and upgrades. Warn before zap and leave custom VM locations and shared folders alone. Keep guest updates independent. Watch upstream [signed appcast](https://github.com/omacom/try-omarchy/pull/480) and [in-app updater](https://github.com/omacom/try-omarchy/pull/481) proposals for packaging changes.
- [Unterm](../Casks/unterm.rb) supports Intel and Apple Silicon from Big Sur. Keep the bundled CLI in the same macOS cask. Linux remains out of scope.

## Unterm installation and removal

| Operation | Required behavior |
| --- | --- |
| Install | Install `Unterm.app` in Homebrew’s configured app directory, link its bundled `unterm-cli` into Homebrew’s bin directory, then run `unterm-cli setup-ai` as the installing user. |
| Upgrade or reinstall | Preserve user data and existing AI registrations throughout replacement. Never run `setup-ai --remove` or zap cleanup. Restore the CLI link and run `setup-ai` again from the replacement app. |
| Ordinary uninstall | Run `unterm-cli quit --this-install`, then `unterm-cli setup-ai --remove` while the CLI is available. Automatically move the designated leftovers to Trash and remove the app and CLI link. |
| Uninstall with `--zap` | Perform the same removal using Homebrew’s native zap list. Avoid duplicate cleanup. |

Use `postflight_steps` for registration. Pass the intended user home to the sandboxed hook and limit writable paths to Unterm and supported AI client settings. Setup must synchronize MCP registrations, managed context and hooks for detected clients while preserving unrelated configuration.

Homebrew saves uninstall instructions in the installation receipt and replays them during upgrades and reinstalls. Record cleanup instructions at install time. At execution time, skip destructive cleanup unless the command is an explicit uninstall. A normal upgrade or reinstall must refresh older receipts.

**Ordinary uninstall includes user data.** Warn users before removal that settings, profiles, screenshots and sessions may be shared with other installations. Use one [cleanup list](../Casks/unterm.rb) for both uninstall modes. It covers Unterm configuration, application support, caches, Finder integration, HTTP storage, logs, preferences, saved state and WebKit data. Preserve unrelated files and AI client backups.

## Acceptance checks

Use an isolated home and disposable app copy for lifecycle tests. Keep the user’s installed app, sessions and AI configuration intact.

- Verify the release asset, checksum, CLI path and link. Check unavailable GitHub, missing checksums and downgrade prevention.
- Run a real Homebrew upgrade between two test versions. Instrument the removal path so re-registration cannot mask a temporary removal. Confirm the replacement CLI runs `setup-ai` after linking. Check reinstall separately.
- Test ordinary uninstall and explicit `--zap` through Homebrew using saved receipts. Confirm both remove managed integrations and move the same leftovers to Trash. Check unrelated files survive.
- Cover all currently supported clients and cleanup paths. The baseline is nine clients and 16 paths. Update the tests as coverage changes.
- Confirm cask evaluation, install, upgrade, reinstall and both uninstall modes emit no Homebrew deprecation warnings.

## Tap acceptance checks

Run `python3 -B -m unittest discover -s test` for simulated release checks. Run `python3 -B update.py` to verify real assets and inspect any resulting diff. Check Ruby syntax and evaluate each cask with Homebrew on its supported systems. Test Linux AppImage targets and VM retention with disposable data. Verify the published Git revision against the local tap checkout and inspect the manual workflow run after deployment.
