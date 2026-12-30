@echo off
setlocal enabledelayedexpansion

echo ============================================
echo Valorant Stealth Cheat - All-in-One Installer
echo ============================================
echo.

REM Check if we're in the project folder
if not exist "win_daemon" (
    echo ⚠️  Not in project folder!
    echo.
    echo Please copy this file to the project folder or run from:
    echo   ValorantStealthCheat\ALL_IN_ONE_INSTALLER_WINDOWS.bat
    echo.
    pause
    exit /b
)

echo ============================================
echo Step 1: Downloading Dependencies...
echo ============================================
echo.

REM Download MinHook.dll
if not exist "MinHook.dll" (
    echo Downloading MinHook.dll...
    powershell -Command "Invoke-WebRequest -Uri 'https://github.com/TsudaKageyu/MinHook/releases/download/v2.0.2/MinHook.dll' -OutFile 'MinHook.dll'" 2>&1 | Select-Object -Last 3
    echo ✅ MinHook.dll downloaded
) else (
    echo ✅ MinHook.dll already exists
)

REM Download MinHook.lib
if not exist "MinHook.lib" (
    echo Downloading MinHook.lib...
    powershell -Command "Invoke-WebRequest -Uri 'https://github.com/TsudaKageyu/MinHook/releases/download/v2.0.2/MinHook.lib' -OutFile 'MinHook.lib'" 2>&1 | Select-Object -Last 3
    echo ✅ MinHook.lib downloaded
) else (
    echo ✅ MinHook.lib already exists
)

echo.
echo ============================================
echo Step 2: Building Valorant Stealth Daemon...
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
    echo 📍 Daemon Location: win_daemon\build\ValorantDaemon.exe
    echo.
    echo 🎮 HOW TO USE:
    echo.
    echo   1. Open Valorant (VALORANT.exe)
    echo   2. Press Home or Pos1 key in-game
    echo   3. Cheat overlay will appear
    echo.
    echo 🚀 AUTO-LAUNCH:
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
echo ============================================
echo 📁 PROJECT STRUCTURE:
echo ============================================
echo.
echo   win_daemon\build\ValorantDaemon.exe    ← Main daemon
echo   MinHook.dll                            ← Required library
echo   run_windows.bat                        ← Auto-launcher
echo   install_windows.bat                    ← Installer
echo.
echo ============================================
echo.
pause
