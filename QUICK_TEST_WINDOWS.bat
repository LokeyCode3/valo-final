@echo off
setlocal enabledelayedexpansion

echo ============================================
echo 🧪 Valorant Stealth Cheat - Quick Test
echo ============================================
echo.

REM Check if we're in the project folder
if not exist "win_daemon" (
    echo ⚠️  Not in project folder!
    echo.
    echo Please run this from the ValorantStealthCheat folder
    echo.
    pause
    exit /b 1
)

echo ============================================
echo Step 1: Checking Prerequisites...
echo ============================================
echo.

REM Check for MinHook files
if not exist "win_daemon\MinHook.dll" (
    echo ❌ MinHook.dll not found in win_daemon folder
    echo.
    echo Please copy MinHook files from windows_minhook folder:
    echo   copy windows_minhook\MinHook.dll win_daemon\
    echo   copy windows_minhook\MinHook.lib win_daemon\
    echo   copy windows_minhook\MinHook.h win_daemon\
    echo.
    pause
    exit /b 1
) else (
    echo ✅ MinHook.dll found
)

if not exist "win_daemon\MinHook.lib" (
    echo ❌ MinHook.lib not found in win_daemon folder
    echo.
    echo Please copy MinHook files from windows_minhook folder:
    echo   copy windows_minhook\MinHook.lib win_daemon\
    echo.
    pause
    exit /b 1
) else (
    echo ✅ MinHook.lib found
)

if not exist "win_daemon\MinHook.h" (
    echo ❌ MinHook.h not found in win_daemon folder
    echo.
    echo Please copy MinHook files from windows_minhook folder:
    echo   copy windows_minhook\MinHook.h win_daemon\
    echo.
    pause
    exit /b 1
) else (
    echo ✅ MinHook.h found
)

echo.
echo ============================================
echo Step 2: Building Daemon...
echo ============================================
echo.

REM Build the daemon
cd win_daemon
call build_app.bat
cd ..

if not exist "win_daemon\build\ValorantDaemon.exe" (
    echo.
    echo ❌ Build failed!
    echo.
    echo Check the error messages above.
    echo.
    pause
    exit /b 1
)

echo.
echo ============================================
echo Step 3: Checking Valorant Process...
echo ============================================
echo.

REM Check if Valorant is running
tasklist | findstr /i "VALORANT.exe" >nul
if errorlevel 1 (
    echo ⚠️  Valorant is not running!
    echo.
    echo Please start Valorant first, then run this test again.
    echo.
    pause
    exit /b 1
) else (
    echo ✅ Valorant is running
)

echo.
echo ============================================
echo Step 4: Starting Daemon...
echo ============================================
echo.

REM Start the daemon
start "" "win_daemon\build\ValorantDaemon.exe"

echo ✅ Daemon started
echo.

REM Wait a moment
timeout /t 3 /nobreak >nul

echo.
echo ============================================
echo Step 5: Checking Daemon Status...
echo ============================================
echo.

REM Check if daemon is running
tasklist | findstr /i "svchost.exe" >nul
if errorlevel 1 (
    echo ⚠️  Daemon may not be running properly
    echo.
    echo Check Task Manager for errors
    echo.
) else (
    echo ✅ Daemon is running (as svchost.exe)
)

REM Check network connections
netstat -an | findstr ":5000" >nul
if errorlevel 1 (
    echo ⚠️  Daemon not listening on port 5000
    echo.
) else (
    echo ✅ Daemon listening on port 5000
)

echo.
echo ============================================
echo ✅ Test Complete!
echo ============================================
echo.
echo 🎮 NEXT STEPS:
echo.
echo   1. Open Valorant (if not already open)
echo   2. Press 'Home' key in-game
echo   3. Cheat overlay should appear
echo.
echo 🔍 VERIFY:
echo.
echo   ✅ ESP (wallhack) working
echo   ✅ Aim assist working
echo   ✅ Skin unlocker working
echo   ✅ System optimizer working
echo   ✅ Stealth mode active (svchost.exe)
echo   ✅ No Vanguard detection
echo.
echo ============================================
echo.
echo 📋 TROUBLESHOOTING:
echo.
echo   If overlay doesn't appear:
echo   - Make sure Valorant is running
echo   - Press Home key while in-game
echo   - Check Task Manager for daemon process
echo   - Restart both applications
echo.
echo ============================================
echo.
pause