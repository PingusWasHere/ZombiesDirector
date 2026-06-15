# Dedicated Server Setup

Copy the release package into the T6 storage folder used by the server account.
Run `install.bat` from the extracted release, or set `PLUTONIUM_STORAGE` before
running it.

```bat
set PLUTONIUM_STORAGE=D:\PlutoniumServer\storage\t6
install.bat /S
```

The installer places the Mods-menu folder at:

`%PLUTONIUM_STORAGE%\mods\zm_zdirector`

It also places the compiled runtime at:

`%PLUTONIUM_STORAGE%\raw\scripts\zm\zdirector.gsc`

The server owns seed selection, votes, contracts, challenge completion,
pressure, mutations, and rewards.

The runtime is gated by `fs_game`, so the server must load `mods/zm_zdirector`
for Zombies Director to activate.
