# Configuration

`config/zdirector_default.cfg` contains the core settings.

- `zd_enabled`: fully enables or disables the mod.
- `zd_force_enabled`: bypasses the `fs_game` gate for local debugging.
- `zd_seed`: readable seed; if empty, one is generated at match startup.
- `zd_vote_duration`: vote duration from 5 to 30 seconds.
- `zd_mutation_start_round`: first round eligible for Tank mutation.
- `zd_pressure_min` and `zd_pressure_max`: director bounds.
- `zd_safe_mode`: disables riskier features such as mutations.
- `zd_language`: English by default.

`weekly_challenge.cfg` includes `zd_random_challenge_enabled`, which controls
the random run challenge system.

## Runtime Gate

The compiled runtime is installed into the Plutonium scripts folder so T6 will
execute it reliably. To prevent it from affecting normal games, it exits unless
`fs_game` is `mods/zm_zdirector` or the legacy `mods/zdirector`.

Use `set zd_force_enabled 1` only for local debugging.

## Setup Menu Overrides

The in-game setup menu can override:

- Seed.
- Challenge.
- Difficulty.
- Contracts enabled/disabled.

Those choices are applied for the current run before the Director systems start.
