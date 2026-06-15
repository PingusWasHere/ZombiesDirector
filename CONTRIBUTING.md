# Contributing

All project structure, code identifiers, documentation, UI strings, build
messages, and player-facing text must be written in English.

Keep the source modular under `source\scripts\zm\zdirector`, but do not ship
those modules as separate runtime scripts. The build must generate a single
compiled `zdirector.gsc` payload for Plutonium T6.

The public release package must not include source files. Ship only the compiled
runtime, the `zm_zdirector` Mods-menu folder, and the installer.

Every non-obvious engine integration must be backed by official Plutonium
documentation or stock T6 script references.
