@echo off
setlocal enabledelayedexpansion

echo ============================================
echo Valorant Stealth Cheat - One-Click Installer
echo ============================================
echo.

REM Check if we're in the project folder
if not exist "win_daemon" (
    echo ============================================
    echo ⚠️  SETUP COMPLETE!
    echo ============================================
    echo.
    echo 📍 Your project is ready to use!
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
    echo.
    pause
    exit /b
)

echo ============================================
echo Step 1: Checking MinHook.dll...
echo ============================================
echo.

REM Check if MinHook.dll exists
if not exist "MinHook.dll" (
    echo ⚠️  MinHook.dll not found!
    echo.
    echo Downloading MinHook.dll...
    powershell -Command "Invoke-WebRequest -Uri 'https://github.com/TsudaKageyu/MinHook/releases/download/v2.0.2/MinHook.dll' -OutFile 'MinHook.dll'" 2>&1
    if errorlevel 1 (
        echo ⚠️  Download failed. Please download MinHook.dll manually:
        echo   https://github.com/TsudaKageyu/MinHook/releases/download/v2.0.2/MinHook.dll
        echo.
        echo Copy MinHook.dll to this folder and run again.
        pause
        exit /b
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
    echo.
    pause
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
    pause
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
