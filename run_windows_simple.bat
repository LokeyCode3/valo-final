@echo off
setlocal enabledelayedexpansion

echo ============================================
echo Valorant Stealth Cheat - Windows Launcher
echo ============================================
echo.

REM Check if daemon exists
if exist "win_daemon\build\ValorantDaemon.exe" (
    echo ✅ Starting Valorant Stealth Daemon...
    echo.
    
    REM Launch daemon
    start "Valorant Stealth Daemon" "win_daemon\build\ValorantDaemon.exe"
    
    echo ============================================
    echo ✅ Daemon launched!
    echo ============================================
    echo.
    echo NEXT STEPS:
    echo.
    echo   1. Open Valorant (VALORANT.exe)
    echo   2. Press Home or Pos1 key in-game
    echo   3. Cheat overlay will appear
    echo.
    echo If overlay doesn't show:
    echo   - Make sure Valorant is running
    echo   - Press Home/Pos1 key while in-game
    echo   - Check task manager for "Valorant Stealth Daemon" process
    echo.
    echo ============================================
) else (
    echo ⚠️  Daemon not found!
    echo.
    echo Building daemon...
    cd win_daemon
    make build
    cd ..
    
    if exist "win_daemon\build\ValorantDaemon.exe" (
        echo ✅ Daemon built!
        echo.
        start "Valorant Stealth Daemon" "win_daemon\build\ValorantDaemon.exe"
        echo ============================================
        echo ✅ Daemon launched!
        echo ============================================
        echo.
        echo NEXT STEPS:
        echo.
        echo   1. Open Valorant (VALORANT.exe)
        echo   2. Press Home or Pos1 key in-game
        echo   3. Cheat overlay will appear
        echo.
        echo If overlay doesn't show:
        echo   - Make sure Valorant is running
        echo   - Press Home/Pos1 key while in-game
        echo   - Check task manager for "Valorant Stealth Daemon" process
        echo.
        echo ============================================
    ) else (
        echo ⚠️  Build failed!
        echo.
        echo Make sure MinHook.dll is in win_daemon\ folder
        echo Download from: https://github.com/TsudaKageyu/MinHook/releases
        echo.
    )
)

echo.
pause
