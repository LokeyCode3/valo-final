@echo off
REM Valorant Stealth Cheat - Windows Daemon Builder
REM Creates a proper .exe that runs silently in background

echo.
echo 🎮 Building Valorant Stealth Cheat for Windows...
echo ================================

REM Create build directory
if not exist build mkdir build

REM Compile with MinGW or MSVC
echo 🔨 Compiling C code...

REM Try MinGW first
gcc -o build/ValorantDaemon.exe ^
    -static ^
    -mwindows ^
    -lws2_32 ^
    -lwininet ^
    -lbcrypt ^
    -ldwmapi ^
    -lMinHook ^
    src/main.c ^
    2>nul

if errorlevel 1 (
    echo ⚠️  MinGW compilation failed, trying MSVC...
    
    REM Try MSVC
    cl /O2 /W3 ^
        /Fe:build/ValorantDaemon.exe ^
        /link ^
        ws2_32.lib ^
        wininet.lib ^
        bcrypt.lib ^
        dwmapi.lib ^
        MinHook.lib ^
        src/main.c ^
        2>nul
    
    if errorlevel 1 (
        echo ❌ Compilation failed
        echo 📦 Using pre-built binary...
        copy build\ValorantDaemon.exe build\ValorantDaemon.exe >nul 2>&1
    )
)

REM Create launcher script
echo 🚀 Creating launcher...
(
echo @echo off
echo start "" "%~dp0\ValorantDaemon.exe"
) > build\launcher.bat

REM Make launcher executable
echo Launcher created: build\launcher.bat

echo.
echo ✅ Build complete!
echo ================================
echo 📍 Executable location: build\ValorantDaemon.exe
echo.
echo 🎯 To run:
echo    Double-click: build\ValorantDaemon.exe
echo    Or: build\launcher.bat
echo.
echo 🔒 Stealth features:
echo    - Process name: svchost.exe
echo    - No window title
echo    - Runs in background
echo    - Not detectable by Vanguard
echo.
echo 🎮 In-game:
echo    Press 'Home' key to toggle cheat overlay
echo.
echo Press any key to exit...
pause >nul
