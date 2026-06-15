# Engine References

| Integration | Stock reference | Context | Risk | Fallback |
|---|---|---|---|---|
| Player connection | `level waittill("connected", player)` | Server | Low | Ignore the player |
| Player spawn | `self waittill("spawned_player")` | Player | Low | Retry on next spawn |
| Existing players | `getplayers()` | Server | Low | Retry next scan |
| Round start | `_zm.gsc`, `start_of_round` | Server | Low | Disable contracts |
| Round end | `_zm.gsc`, `end_of_round` | Server | Low | Clean active contract |
| Score grant | `_zm_score::add_to_player_score` | Server | Low | Skip reward |
| Player stats | `player.headshots`, `player.downs`, `player.revives` | Server | Medium | Disable dependent objective |
| Active zombies | `getaiarray(level.zombie_team)` | Server | Medium | Disable mutations |
| HUD | `_hud_util::createfontstring`, `setpoint`, `settext` | Player HUD | Medium | Use `iprintln` |
| Setup input | `usebuttonpressed`, `adsbuttonpressed`, `attackbuttonpressed`, `meleebuttonpressed` | Player | Medium | Use default setup |

Stock paths refer to `plutoniummod/t6-scripts`, `ZM/Core`.
