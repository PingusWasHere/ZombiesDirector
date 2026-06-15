@echo off
setlocal EnableExtensions
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0package_release.ps1" %*
exit /b %errorlevel%
