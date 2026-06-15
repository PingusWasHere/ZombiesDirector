# Changelog

## 1.0.0 - 2026-06-16

- Packaged the release as a Plutonium T6 Zombies installable mod package.
- Renamed the Mods-menu folder to `zm_zdirector` to follow T6 Zombies mod
  naming conventions.
- Fixed runtime unresolved external errors by building one monolithic compiled
  `scripts\zm\zdirector.gsc` payload.
- Added a compiled runtime installer target under `raw\scripts\zm`, gated by
  `fs_game`, so the script only activates when the mod is loaded.
- Added a deterministic random run challenge.
- Added an in-game setup menu for seed, challenge, difficulty, contracts, and
  Start Run confirmation.
- Added English-only player-facing text and documentation.
- Added installer support for standard, custom, and silent installation.
- Added installer detection for locked mod files when Plutonium is still open.
- Preserved main creator credit: PingusWasHere.
