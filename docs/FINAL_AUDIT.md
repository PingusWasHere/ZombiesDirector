# Final Vertical Slice Audit

- PingusWasHere credit is present in the README, license, HUD, localization,
  release manifest, and credits file.
- Runtime payload is one compiled `zdirector.gsc` file.
- The Mods-menu folder is `zm_zdirector`, and the installer places the compiled
  runtime under `raw\scripts\zm` with an `fs_game` gate.
- Server-side logic owns votes, contracts, challenge completion, pressure,
  mutations, and rewards.
- Long-running threads have waits and cleanup conditions.
- The setup panel uses HUD elements and native input polling; raw menu files are
  not replaced.
- `zd_enabled 0` exits before gameplay systems are started.
- Three contracts, three upgrades, one Tank mutation, and one random challenge
  system exist.
- English localization is present.
- GSC Tool compiles the release payload.
- Local Plutonium logs confirmed the previous `mods/zdirector` folder was
  mounted but the compiled IWD script did not execute. The installer now uses
  Plutonium's observed `raw\scripts\zm` runtime path.
