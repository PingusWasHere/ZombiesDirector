# Performance

| Thread | Interval | Expected load | Cleanup |
|---|---:|---:|---|
| Pressure | 1 s | 1 to 4 players | `game_ended` |
| HUD | 0.25 s per player | 1 to 4 players | disconnect or recreate |
| Setup input | 0.05 s during setup only | 1 to 4 players | setup complete or disconnect |
| Existing player scan | 1 s | 1 to 4 players | `game_ended` |
| Upgrade reward monitor | 0.25 s per upgraded player | 1 to 4 players | disconnect or restart |
| Mutation scan | 2 s | active zombies, stops at first candidate | `game_ended` |
| Vote input | 0.05 s during vote only | 1 to 4 players | vote end or disconnect |

No full-entity scan runs every frame outside short input windows. Zombie scans
are limited to mutation checks and contract target snapshots.
