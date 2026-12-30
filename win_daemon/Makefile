# Valorant Stealth Cheat - Windows Daemon Build Script

CC = cl
CFLAGS = /O2 /W3 /DWIN32 /D_WIN32_WINNT=0x600 /DWINVER=0x600 /EHsc
LIBS = -lws2_32 -lbcrypt -lMinHook -luser32 -lgdi32

# Output
TARGET = ValorantDaemon.exe

.PHONY: all clean build install

all: build

build:
	@echo "Building Valorant Stealth Daemon for Windows..."
	@mkdir -p build
	@cl $(CFLAGS) /Fo"build/" src/*.c shared/*.c $(LIBS)
	@echo "Build complete. Run: build/ValorantDaemon.exe"

clean:
	@echo "Cleaning build artifacts..."
	@rm -rf build/

install: build
	@echo "Installing to C:\Program Files\ValorantStealth..."
	@copy /Y build\ValorantDaemon.exe "C:\Program Files\ValorantStealth\ValorantDaemon.exe"
	@echo "Installed to C:\Program Files\ValorantStealth\ValorantDaemon.exe"

run: build
	@echo "Running Valorant Stealth Daemon..."
	@start build\ValorantDaemon.exe

# Dependencies
deps:
	@echo "Installing dependencies..."
	@echo "Download MinHook from: https://github.com/TsudaKageyu/MinHook/releases"
	@echo "Extract MinHook.lib and MinHook.dll to build folder"

# Package
package: build
	@echo "Creating installer..."
	@mkdir -p dist
	@echo "Creating MSI installer..."
