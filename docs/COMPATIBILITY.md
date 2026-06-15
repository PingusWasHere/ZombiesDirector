# Compatibility

Zombies Director does not replace stock map scripts. The release ships a
compiled runtime plus map-specific IWD entries for the official Zombies maps.
The runtime is gated by `fs_game`, so it activates only when `zm_zdirector` is
loaded through the Mods menu.

| Map | Identifier | Status |
|---|---|---|
| TranZit | `zm_transit` | Partial, not runtime-tested here |
| Die Rise | `zm_highrise` | Partial, not runtime-tested here |
| Mob of the Dead | `zm_prison` | Partial, not runtime-tested here |
| Buried | `zm_buried` | Partial, not runtime-tested here |
| Origins | `zm_tomb` | Partial, not runtime-tested here |
| Nuketown Zombies | `zm_nuked` | Partial, not runtime-tested here |

Safe mode disables mutations. When `zd_enabled` is `0`, the mod exits before
starting gameplay threads or creating HUD elements.

If the setup menu does not appear, confirm all of the following:

- The loaded mod is `mods/zm_zdirector`.
- `raw\scripts\zm\zdirector.gsc` exists in the T6 storage folder.
- Plutonium was fully closed before reinstalling.
