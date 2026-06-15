# Installation

## Player Install

1. Extract the release ZIP.
2. Run `install.bat`.
3. The installer copies the mod to
   `%LOCALAPPDATA%\Plutonium\storage\t6\mods`.
4. The installer copies the compiled runtime to
   `%LOCALAPPDATA%\Plutonium\storage\t6\raw\scripts\zm`.
5. Plutonium launches automatically.
6. Open the in-game `Mods` menu and load `^1Zombies ^3Director`.

Manual install:

1. Extract the release ZIP.
2. Move only the extracted `zm_zdirector` folder to
   `%LOCALAPPDATA%\Plutonium\storage\t6\mods`.
3. Copy `runtime\zdirector.gsc` to
   `%LOCALAPPDATA%\Plutonium\storage\t6\raw\scripts\zm`.
4. Start Plutonium T6.
5. Open the in-game `Mods` menu and load `^1Zombies ^3Director`.

Python is not required. Administrator rights are not required for the standard
Plutonium storage folder.

Custom storage path:

```bat
install.bat "D:\Plutonium\storage\t6"
```

Silent install:

```bat
install.bat /S
install.bat "D:\Plutonium\storage\t6" /S
```

## Build Package

1. Install GSC Tool and set `GSC_TOOL_PATH`, or place it at
   `.tools\gsc-tool\gsc-tool.exe`.
2. Run `build.bat -BuildType Release`.
3. Run `package_release.bat`.

The packaged ZIP contains only `install.bat`, the compiled `runtime`, and the
compiled `zm_zdirector` mod folder. It does not include repository source files.

## In-Game Setup Menu

At spawn, the setup panel uses these controls:

- `ADS`: move up.
- `FIRE`: move down.
- `USE`: change the selected option.
- `MELEE`: confirm `Start Run`.

The Director contracts and challenge systems wait until `Start Run` is
confirmed.
