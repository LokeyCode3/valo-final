@echo off
echo ============================================
echo Creating Windows Installer Package...
echo ============================================
echo.

REM Create dist folder
if not exist "dist" mkdir dist

REM Copy all Windows files
echo Copying Windows files...
xcopy /E /I /Y win_daemon "dist\win_daemon"
xcopy /E /I /Y shared "dist\shared"
xcopy /E /I /Y docs "dist\docs"
xcopy /Y config.json "dist\"
xcopy /Y install_windows.bat "dist\"
xcopy /Y run_windows.bat "dist\"
xcopy /Y README_WINDOWS.md "dist\"
xcopy /Y WINDOWS_SETUP_GUIDE.md "dist\"
xcopy /Y COMPLETE_SETUP_INSTRUCTIONS.md "dist\"

REM Create README for installer
echo Creating installer README...
(
echo ============================================
echo Valorant Stealth Cheat - Windows Installer
echo ============================================
echo.
echo TO INSTALL:
echo   1. Double-click: install_windows.bat
echo   2. Wait for "Installation Complete!"
echo.
echo TO RUN:
echo   1. Double-click: run_windows.bat
echo   2. Open Valorant and press Home/Pos1 key
echo.
echo ============================================
) > "dist\README.txt"

echo.
echo ✅ Installer package created!
echo.
echo Files in dist/:
dir /b dist\
echo.
echo To install: Copy "dist" folder to Desktop and run install_windows.bat
echo.
pause
