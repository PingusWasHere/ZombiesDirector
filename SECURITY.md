# Security

Zombies Director is server-authoritative. Clients do not decide contract
completion, challenge completion, rewards, pressure, mutations, seeds, or vote
outcomes.

The compiled runtime is installed in the Plutonium scripts folder for reliable
T6 execution, but it exits unless `fs_game` is `mods/zm_zdirector` or the legacy
`mods/zdirector`. This prevents the runtime from affecting normal games where
the mod is not loaded.

Do not run release packages from unknown sources. Official release archives
should be compared with the SHA-256 hash published in GitHub Releases.

Report reward duplication, client-trust issues, state corruption, or unsafe
command exposure to PingusWasHere.
