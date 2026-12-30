@echo off
echo ============================================
echo Valorant Stealth Cheat - Windows Installer
echo ============================================
echo.

REM Check if running from Desktop
if exist "install_windows.bat" (
    echo Installing from current location...
) else (
    echo Installing from project root...
)

REM Create build directory if it doesn't exist
if not exist "win_daemon\build" (
    echo Building Windows Daemon...
    cd win_daemon
    make build
    cd ..
)

REM Copy daemon to project root for easy access
if not exist "build" (
    mkdir build
)

REM Copy the daemon executable
if exist "win_daemon\build\ValorantDaemon.exe" (
    copy "win_daemon\build\ValorantDaemon.exe" "build\ValorantDaemon.exe" >nul
    echo.
    echo ============================================
    echo Installation Complete!
    echo ============================================
    echo.
    echo The daemon is now at: build\ValorantDaemon.exe
    echo.
    echo To run the cheat:
    echo   1. Open Valorant (VALORANT.exe)
    echo   2. Press Home or Pos1 key in-game
    echo   3. The cheat overlay will appear
    echo.
    echo To launch automatically:
    echo   Double-click: run_windows.bat
    echo.
    echo ============================================
) else (
    echo.
    echo Error: Daemon build not found!
    echo Run: cd win_daemon && make build
    echo.
)

pause