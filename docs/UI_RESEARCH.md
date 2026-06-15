# UI Research

The verified UI surface is the in-game GSC HUD using stock `_hud_util.gsc`
functions.

Lobby menu integration requires rawfile/menu work and can conflict with stock
menus. It remains disabled in this package until the exact safe replacement
path is validated.

The current setup menu is intentionally implemented as HUD elements instead of
raw menu files. This keeps the mod compatible with stock BO2 menus and avoids
replacing `ui_mp` menu definitions.

The HUD menu uses native player input polling:

- `adsbuttonpressed()`
- `attackbuttonpressed()`
- `usebuttonpressed()`
- `meleebuttonpressed()`
