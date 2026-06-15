# Architecture

`source\scripts\zm\zdirector.gsc` is the source entry point. Modules live under
`source\scripts\zm\zdirector`.

The release build generates a merged source file under `build\generated`, then
compiles one Plutonium runtime payload: `zdirector.gsc`.

The release package contains:

- `zm_zdirector`: the Mods-menu folder with `mod.json` and `zm_zdirector.iwd`.
- `runtime\zdirector.gsc`: the compiled auto-loaded runtime installed to
  `raw\scripts\zm` and gated by `fs_game`.

- `_zd_config`: dvar loading and validation.
- `_zd_rng`: deterministic seed streams.
- `_zd_state`: run state changes.
- `_zd_pressure`: smoothed pressure calculation.
- `_zd_challenges`: run challenge selection and reward.
- `_zd_setup`: setup menu state, seed/challenge/difficulty selection, and run
  start confirmation.
- `_zd_contracts`: voting, progress, success, and rewards.
- `_zd_upgrades`: run upgrades.
- `_zd_mutations`: Tank mutation.
- `_zd_hud`: runtime HUD and setup panel rendering.
- `_zd_players`: connection and spawn lifecycle.
