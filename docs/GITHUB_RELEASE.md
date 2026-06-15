# GitHub Release Notes

This repository is intended to be open source.

Recommended GitHub release asset:

- `ZombiesDirector-1.0.0.zip`

Do not commit generated folders such as `release`, `compiled`, `parsed`,
`build`, `.tools`, or `references`. They are ignored by `.gitignore` and should
be regenerated or downloaded locally.

For Plutonium T6, users should extract the ZIP and run `install.bat`. Manual
install requires moving the `zm_zdirector` folder to
`%LOCALAPPDATA%\Plutonium\storage\t6\mods` and copying
`runtime\zdirector.gsc` to
`%LOCALAPPDATA%\Plutonium\storage\t6\raw\scripts\zm`.

The release asset contains `install.bat`, the compiled runtime, and the compiled
`zm_zdirector` mod folder only. It intentionally does not include source files,
README, license, or developer documentation.

## Release Checklist

1. Close Plutonium so the installed IWD is not locked.
2. Run `clean.ps1` if you want a fresh build.
3. Run `package_release.bat`.
4. Confirm `release\ZombiesDirector-1.0.0.zip` exists.
5. Upload the ZIP as a GitHub Release asset.
6. Mention the SHA-256 hash in the release notes.

See [Publishing](PUBLISHING.md) for exact Git and GitHub CLI commands.

## Suggested Release Notes

```text
Zombies Director 1.0.0

- Adds a Plutonium T6 Zombies Director mod for BO2 Zombies.
- Adds an in-game setup panel for seed, challenge, difficulty, and contracts.
- Adds adaptive contracts, run challenges, pressure, upgrades, and Tank mutation.
- Installs as the zm_zdirector Mods-menu package plus a compiled gated runtime.
- Created and developed by PingusWasHere.
```
