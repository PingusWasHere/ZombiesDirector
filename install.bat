@echo off
setlocal EnableExtensions DisableDelayedExpansion
title Zombies Director Installer

set "BASE_ROOT=%~dp0"
set "PACKAGE_ROOT=%BASE_ROOT%"
set "MOD_FOLDER=zm_zdirector"
set "IWD_NAME=zm_zdirector.iwd"
set "RUNTIME_SOURCE=%BASE_ROOT%runtime\zdirector.gsc"
set "DEFAULT_STORAGE=%LOCALAPPDATA%\Plutonium\storage\t6"
set "TARGET_STORAGE="
set "SILENT=0"

if not exist "%PACKAGE_ROOT%mod.json" (
    if exist "%PACKAGE_ROOT%zm_zdirector\mod.json" (
        set "PACKAGE_ROOT=%PACKAGE_ROOT%zm_zdirector\"
    )
)
if not exist "%PACKAGE_ROOT%mod.json" (
    if exist "%PACKAGE_ROOT%zdirector\mod.json" (
        set "PACKAGE_ROOT=%PACKAGE_ROOT%zdirector\"
        set "MOD_FOLDER=zdirector"
        set "IWD_NAME=zdirector.iwd"
    )
)
if not exist "%PACKAGE_ROOT%mod.json" (
    if exist "%PACKAGE_ROOT%release\mods\zm_zdirector\mod.json" (
        set "PACKAGE_ROOT=%PACKAGE_ROOT%release\mods\zm_zdirector\"
    )
)
if not exist "%RUNTIME_SOURCE%" (
    if exist "%BASE_ROOT%release\ZombiesDirector\runtime\zdirector.gsc" set "RUNTIME_SOURCE=%BASE_ROOT%release\ZombiesDirector\runtime\zdirector.gsc"
)
if not exist "%RUNTIME_SOURCE%" (
    if exist "%BASE_ROOT%compiled\t6\zdirector.gsc" set "RUNTIME_SOURCE=%BASE_ROOT%compiled\t6\zdirector.gsc"
)
if not exist "%RUNTIME_SOURCE%" (
    if exist "%PACKAGE_ROOT%\scripts\zm\zdirector.gsc" set "RUNTIME_SOURCE=%PACKAGE_ROOT%\scripts\zm\zdirector.gsc"
)
if "%PACKAGE_ROOT:~-1%"=="\" set "PACKAGE_ROOT=%PACKAGE_ROOT:~0,-1%"

set "FIRST_ARG=%~1"
set "SECOND_ARG=%~2"
if /I "%FIRST_ARG%"=="/S" (
    set "SILENT=1"
) else if defined FIRST_ARG (
    set "TARGET_STORAGE=%FIRST_ARG%"
)
if /I "%SECOND_ARG%"=="/S" (
    set "SILENT=1"
) else if not defined TARGET_STORAGE if defined SECOND_ARG (
    set "TARGET_STORAGE=%SECOND_ARG%"
)
if not defined TARGET_STORAGE if defined PLUTONIUM_STORAGE set "TARGET_STORAGE=%PLUTONIUM_STORAGE%"
if not defined TARGET_STORAGE set "TARGET_STORAGE=%DEFAULT_STORAGE%"
if "%TARGET_STORAGE:~-1%"=="\" set "TARGET_STORAGE=%TARGET_STORAGE:~0,-1%"

if not exist "%PACKAGE_ROOT%\mod.json" (
    echo [ERROR] The package is incomplete.
    echo The file mod.json was not found.
    echo Run package_release.bat or extract the release ZIP first.
    echo.
    if "%SILENT%"=="0" pause
    exit /b 2
)

if not exist "%PACKAGE_ROOT%\%IWD_NAME%" (
    echo [ERROR] The package is incomplete.
    echo The file %IWD_NAME% was not found.
    echo.
    if "%SILENT%"=="0" pause
    exit /b 2
)

if not exist "%RUNTIME_SOURCE%" (
    echo [ERROR] The package is incomplete.
    echo The compiled runtime file runtime\zdirector.gsc was not found.
    echo.
    if "%SILENT%"=="0" pause
    exit /b 2
)

echo ==========================================
echo       ZOMBIES DIRECTOR - INSTALLER
echo       Created by PingusWasHere
echo ==========================================
echo.
echo Destination:
echo %TARGET_STORAGE%
echo.

if not exist "%TARGET_STORAGE%" (
    mkdir "%TARGET_STORAGE%" 2>nul
    if errorlevel 1 (
        echo [ERROR] Could not create the destination folder.
        echo Check the path or run:
        echo install.bat "D:\path\to\Plutonium\storage\t6"
        echo.
        if "%SILENT%"=="0" pause
        exit /b 3
    )
)

if not exist "%TARGET_STORAGE%\mods" mkdir "%TARGET_STORAGE%\mods"
call :RemoveModFolder "%TARGET_STORAGE%\mods\zm_zdirector"
if errorlevel 1 goto :FilesLocked
call :RemoveModFolder "%TARGET_STORAGE%\mods\zdirector"
if errorlevel 1 goto :FilesLocked
if exist "%TARGET_STORAGE%\raw\scripts\zm\zdirector.gsc" del /F /Q "%TARGET_STORAGE%\raw\scripts\zm\zdirector.gsc"
if exist "%TARGET_STORAGE%\scripts\zm\zdirector.gsc" del /F /Q "%TARGET_STORAGE%\scripts\zm\zdirector.gsc"
if exist "%TARGET_STORAGE%\scripts\zm\zdirector" rmdir /S /Q "%TARGET_STORAGE%\scripts\zm\zdirector"

call :CopyTree "%PACKAGE_ROOT%" "%TARGET_STORAGE%\mods\%MOD_FOLDER%"
if errorlevel 1 goto :InstallFailed

if not exist "%TARGET_STORAGE%\raw\scripts\zm" mkdir "%TARGET_STORAGE%\raw\scripts\zm"
copy /Y "%RUNTIME_SOURCE%" "%TARGET_STORAGE%\raw\scripts\zm\zdirector.gsc" >nul
if errorlevel 1 goto :InstallFailed

if not exist "%TARGET_STORAGE%\scripts\zm" mkdir "%TARGET_STORAGE%\scripts\zm"
copy /Y "%RUNTIME_SOURCE%" "%TARGET_STORAGE%\scripts\zm\zdirector.gsc" >nul
if errorlevel 1 goto :InstallFailed

> "%TARGET_STORAGE%\mods\%MOD_FOLDER%\installed.txt" (
    echo Zombies Director 1.0.0
    echo Creator: PingusWasHere
    echo Installed: %DATE% %TIME%
    echo Storage: %TARGET_STORAGE%
)

echo.
echo [OK] Zombies Director is installed.
echo Mod folder: %TARGET_STORAGE%\mods\%MOD_FOLDER%
echo Runtime: %TARGET_STORAGE%\raw\scripts\zm\zdirector.gsc
echo.
echo Start Plutonium T6, open the Mods menu, and load ^^1Zombies ^^3Director.
echo No Windows restart is required.
echo.
if "%SILENT%"=="0" call :LaunchPlutonium
if "%SILENT%"=="0" pause
exit /b 0

:LaunchPlutonium
set "PLUTONIUM_EXE="
if exist "%LOCALAPPDATA%\Plutonium\bin\plutonium-launcher-win32.exe" set "PLUTONIUM_EXE=%LOCALAPPDATA%\Plutonium\bin\plutonium-launcher-win32.exe"
if not defined PLUTONIUM_EXE if exist "%LOCALAPPDATA%\Plutonium\bin\plutonium-bootstrapper-win32.exe" set "PLUTONIUM_EXE=%LOCALAPPDATA%\Plutonium\bin\plutonium-bootstrapper-win32.exe"
if not defined PLUTONIUM_EXE if exist "%LOCALAPPDATA%\Plutonium\plutonium.exe" set "PLUTONIUM_EXE=%LOCALAPPDATA%\Plutonium\plutonium.exe"

if defined PLUTONIUM_EXE (
    echo Launching Plutonium...
    start "" "%PLUTONIUM_EXE%"
) else (
    echo [WARN] Plutonium launcher was not found automatically.
)
exit /b 0

:RemoveModFolder
set "MOD_TARGET=%~1"
if not exist "%MOD_TARGET%" exit /b 0
if exist "%MOD_TARGET%\*.iwd" (
    del /F /Q "%MOD_TARGET%\*.iwd" >nul 2>nul
    if exist "%MOD_TARGET%\*.iwd" exit /b 1
)
rmdir /S /Q "%MOD_TARGET%" >nul 2>nul
if exist "%MOD_TARGET%" exit /b 1
exit /b 0

:CopyTree
set "COPY_SOURCE=%~1"
set "COPY_TARGET=%~2"

if not exist "%COPY_SOURCE%" (
    echo [ERROR] Missing source folder: %COPY_SOURCE%
    exit /b 1
)

where robocopy >nul 2>nul
if not errorlevel 1 (
    robocopy "%COPY_SOURCE%" "%COPY_TARGET%" /E /COPY:DAT /DCOPY:DAT /R:2 /W:1 /NFL /NDL /NJH /NJS /NP >nul
    if errorlevel 8 exit /b 1
    exit /b 0
)

xcopy "%COPY_SOURCE%\*" "%COPY_TARGET%\" /E /I /Y /Q >nul
if errorlevel 1 exit /b 1
exit /b 0

:InstallFailed
echo.
echo [ERROR] Installation failed while copying files.
echo No original Plutonium file was deleted.
echo.
if "%SILENT%"=="0" pause
exit /b 4

:FilesLocked
echo.
echo [ERROR] Installation cannot replace the current mod files.
echo Close Plutonium/T6 completely, then run install.bat again.
echo.
if "%SILENT%"=="0" pause
exit /b 5
