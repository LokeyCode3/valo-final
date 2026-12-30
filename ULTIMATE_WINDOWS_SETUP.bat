@echo off
setlocal enabledelayedexpansion

echo ============================================
echo Valorant Stealth Cheat - Ultimate Setup
echo ============================================
echo.

REM Check if we're in the project folder
if not exist "win_daemon" (
    echo ⚠️  Not in project folder!
    echo.
    echo Please copy this file to the project folder or run from:
    echo   valo-final\ULTIMATE_WINDOWS_SETUP.bat
    echo.
    pause
    exit /b
)

echo ============================================
echo Step 1: Downloading MinHook.dll...
echo ============================================
echo.

REM Download MinHook.dll if not exists
if not exist "MinHook.dll" (
    echo Downloading MinHook.dll...
    powershell -Command "Invoke-WebRequest -Uri 'https://github.com/TsudaKageyu/MinHook/releases/download/v2.0.2/MinHook.dll' -OutFile 'MinHook.dll'" 2>&1
    if errorlevel 1 (
        echo ⚠️  Download failed, trying direct copy...
        echo Copy MinHook.dll to win_daemon\build\ folder manually
    ) else (
        echo ✅ MinHook.dll downloaded successfully
    )
) else (
    echo ✅ MinHook.dll already exists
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
    echo.
    echo 📁 PROJECT FILES:
    echo.
    echo   win_daemon\build\ValorantDaemon.exe    ← Main daemon
    echo   MinHook.dll                            ← Required library
    echo   run_windows.bat                        ← Auto-launcher
    echo   install_windows.bat                    ← Installer
    echo.
    echo ============================================
    echo.
    echo ✅ READY TO TEST!
    echo.
    echo Next steps:
    echo   1. Open Valorant
    echo   2. Press Home/Pos1 key in-game
    echo   3. Overlay should appear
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
echo 📞 SUPPORT:
echo ============================================
echo.
echo GitHub: https://github.com/LokeyCode3/valo-final
echo Docs: https://github.com/LokeyCode3/valo-final/tree/main/docs
echo.
echo ============================================
echo.
pause
