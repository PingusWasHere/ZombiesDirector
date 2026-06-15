# Test Plan

1. Launch with `zd_enabled 0` and confirm no HUD is created.
2. Load `zm_zdirector` through the Mods menu and confirm the setup panel appears.
3. Navigate the setup panel with ADS, FIRE, USE, and MELEE.
4. Start a run and confirm the setup panel hides.
5. Launch two matches with the same seed and confirm deterministic tie results.
6. Test USE, FIRE, and ADS contract votes in solo and co-op.
7. Complete and fail each of the three contracts.
8. Complete each challenge.
9. Confirm challenge rewards are granted once.
10. Confirm contract rewards with and without Team Economy.
11. Reach the configured mutation round and kill a Tank.
12. Disconnect during setup, vote, and an active contract.
13. Run `map_restart` and confirm there is only one initialization.

These scenarios require a local Plutonium T6 runtime.
