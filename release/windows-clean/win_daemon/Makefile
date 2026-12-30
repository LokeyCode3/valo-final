# Valorant Stealth Cheat - Windows Daemon Build Script

# Compiler settings
CC = cl
CFLAGS = /O2 /W3 /DWIN32 /D_WIN32_WINNT=0x600 /DWINVER=0x600 /EHsc /I"../shared"
LIBS = -lws2_32 -lbcrypt -luser32 -lgdi32

# MinHook library (download from https://github.com/TsudaKageyu/MinHook/releases)
# Extract MinHook.lib and MinHook.dll to build folder
MH_LIB = -lMinHook
MH_DLL = MinHook.dll

# Output
TARGET = ValorantDaemon.exe

.PHONY: all clean build install run deps package

all: build

build:
	@echo "Building Valorant Stealth Daemon for Windows..."
	@mkdir -p build
	@cl $(CFLAGS) /Fo"build/" src/main.c shared/encryption.c $(LIBS) $(MH_LIB)
	@copy "MinHook.dll" "build/" >nul 2>&1
	@echo "Build complete. Run: build\ValorantDaemon.exe"

clean:
	@echo "Cleaning build artifacts..."
	@if exist "build" rmdir /s /q build
	@echo "Clean complete."

install: build
	@echo "Installing to C:\Program Files\ValorantStealth..."
	@copy /Y "build\ValorantDaemon.exe" "C:\Program Files\ValorantStealth\ValorantDaemon.exe"
	@copy /Y "MinHook.dll" "C:\Program Files\ValorantStealth\" >nul 2>&1
	@echo "Installed to C:\Program Files\ValorantStealth\"

run: build
	@echo "Running Valorant Stealth Daemon..."
	@start "Valorant Stealth Daemon" "build\ValorantDaemon.exe"

deps:
	@echo "Installing MinHook dependencies..."
	@echo "Download MinHook from: https://github.com/TsudaKageyu/MinHook/releases/download/v2.0.2/MinHook.zip"
	@echo "Extract MinHook.lib and MinHook.dll to project root"
	@echo "Or use: pip install minhook"

package: build
	@echo "Creating installer package..."
	@mkdir -p dist
	@copy /Y "build\ValorantDaemon.exe" "dist\"
	@copy /Y "MinHook.dll" "dist\"
	@copy /Y "install_windows.bat" "dist\"
	@copy /Y "run_windows.bat" "dist\"
	@echo "Installer package created in dist/"

# Test build
test: build
	@echo "Running tests..."
	@echo "Check: build\ValorantDaemon.exe exists"
	@if exist "build\ValorantDaemon.exe" echo "Test passed: Daemon built successfully"
