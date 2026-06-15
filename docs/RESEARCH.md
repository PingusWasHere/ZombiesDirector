# Research

## Plutonium T6 Loading

The official Plutonium documentation states that BO2/T6 Zombies scripts load
from `%LOCALAPPDATA%\Plutonium\storage\t6\scripts\zm`. On the tested client,
`console_zm.log` showed Plutonium executing scripts from
`%LOCALAPPDATA%\Plutonium\storage\t6\raw\scripts\zm`, so the installer writes
the compiled runtime to both locations.

Zombies Director therefore ships as a Plutonium T6 mod package selected through
the in-game Mods menu, plus a compiled runtime script that is gated by `fs_game`
and only activates when `mods/zm_zdirector` is loaded.

The in-game "Mods" button is also supported by current Plutonium T6 clients for
mod folders under `storage\t6\mods`. Community releases use this shape:

- `storage\t6\mods\<mod_folder>\mod.json`
- `storage\t6\mods\<mod_folder>\<mod_folder>.iwd`

The `.iwd` file is a ZIP archive containing game-relative paths such as
`scripts\zm\zm_transit\zdirector.gsc`.

Community guidance for T6 Mods-menu folders recommends a mode prefix such as
`zm_` for Zombies mods. The package now uses `zm_zdirector`.

## Runtime Script Shape

Plutonium custom scripts in `scripts\zm` need `main()` or `init()`. Subfolder
scripts are useful as included modules, but shipping separate compiled module
files can leave unresolved external calls at runtime. The release build merges
the project modules into one generated source file and compiles one runtime
payload: `zdirector.gsc`.

## UI

The setup UI uses in-game GSC HUD elements through stock `_hud_util.gsc`.
Lobby rawfile integration is intentionally not shipped until menu replacement
risk is fully mapped.

## Sources

- https://plutonium.pw/docs/modding/loading-mods/
- https://plutonium.pw/docs/modding/gsc/new-scripting-features/
- https://plutonium.pw/docs/modding/gsc/compiler-limitations/
- https://github.com/plutoniummod/t6-scripts
- https://github.com/xensik/gsc-tool
