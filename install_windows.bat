@echo off
echo ============================================
echo Valorant Stealth Cheat - Windows Installer
echo ============================================
echo.

echo [1/4] Building Windows Daemon...
cd /d win_daemon
call make build
cd ..

echo.
echo [2/4] Creating installation directory...
mkdir "C:\Program Files\ValorantStealth" 2>nul
copy /Y "win_daemon\build\ValorantDaemon.exe" "C:\Program Files\ValorantStealth\ValorantDaemon.exe"

echo.
echo [3/4] Creating startup script...
echo @echo off > "C:\Program Files\ValorantStealth\run.bat"
echo start "" "C:\Program Files\ValorantStealth\ValorantDaemon.exe" >> "C:\Program Files\ValorantStealth\run.bat"
echo. >> "C:\Program Files\ValorantStealth\run.bat"
echo echo Valorant Stealth Daemon running... >> "C:\Program Files\ValorantStealth\run.bat"

echo.
echo [4/4] Creating uninstaller...
echo @echo off > "C:\Program Files\ValorantStealth\uninstall.bat"
echo echo Uninstalling Valorant Stealth Cheat... >> "C:\Program Files\ValorantStealth\uninstall.bat"
echo rmdir /S /Q "C:\Program Files\ValorantStealth" >> "C:\Program Files\ValorantStealth\uninstall.bat"
echo echo Done! >> "C:\Program Files\ValorantStealth\uninstall.bat"

echo.
echo ============================================
echo Installation Complete!
echo ============================================
echo.
echo To run the daemon, double-click:
echo   C:\Program Files\ValorantStealth\run.bat
echo.
echo Then open Valorant and press Home or Pos1 key
echo.
echo Press any key to exit...
pause >nul
