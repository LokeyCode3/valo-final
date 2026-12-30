@echo off
setlocal enabledelayedexpansion

echo ============================================
echo Valorant Stealth Cheat - Windows Installer
echo ============================================
echo.

REM Check if MinHook.dll exists
if not exist "MinHook.dll" (
    echo Downloading MinHook.dll...
    powershell -Command "Invoke-WebRequest -Uri 'https://github.com/TsudaKageyu/MinHook/releases/download/v2.0.2/MinHook.dll' -OutFile 'MinHook.dll'"
    echo ✅ MinHook.dll downloaded
)

REM Check if MinHook.lib exists
if not exist "MinHook.lib" (
    echo Downloading MinHook.lib...
    powershell -Command "Invoke-WebRequest -Uri 'https://github.com/TsudaKageyu/MinHook/releases/download/v2.0.2/MinHook.lib' -OutFile 'MinHook.lib'"
    echo ✅ MinHook.lib downloaded
)

echo.
echo ============================================
echo Building Valorant Stealth Daemon...
echo ============================================
echo.

REM Build the daemon
cd win_daemon
make build
cd ..

if exist "win_daemon\build\ValorantDaemon.exe" (
    echo.
    echo ============================================
    echo ✅ Installation Complete!
    echo ============================================
    echo.
    echo The daemon is now at: win_daemon\build\ValorantDaemon.exe
    echo.
    echo TO USE THE CHEAT:
    echo.
    echo   1. Open Valorant (VALORANT.exe)
    echo   2. Press Home or Pos1 key in-game
    echo   3. Cheat overlay will appear
    echo.
    echo TO LAUNCH AUTOMATICALLY:
    echo   Double-click: run_windows.bat
    echo.
    echo ============================================
) else (
    echo.
    echo ⚠️  Build failed!
    echo.
    echo Make sure you have Visual Studio Build Tools installed:
    echo   https://visualstudio.microsoft.com/downloads/
    echo.
    echo Or install MinGW-w64:
    echo   https://www.mingw-w64.org/
    echo.
)

echo.
pause
