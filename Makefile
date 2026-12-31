# Valorant Stealth Cheat - Main Build Script

.PHONY: all clean build install package

all: build

build:
	@echo "Building Valorant Stealth Cheat..."
	@echo "=========================================="
	@echo ""
	@echo "Platform: $(shell uname -s)"
	@echo "Architecture: $(shell uname -m)"
	@echo ""
	@echo "Building Mac App..."
	@cd mac_app && make build
	@echo ""
	@echo "Building Windows Daemon..."
	@if [ "$(shell uname -s)" = "Darwin" ]; then \
		echo "Skipping Windows daemon build on macOS (requires Windows/MSVC)"; \
	else \
		cd win_daemon && make build; \
	fi
	@echo ""
	@echo "=========================================="
	@echo "Build complete!"

clean:
	@echo "Cleaning all build artifacts..."
	@cd mac_app && make clean
	@cd win_daemon && make clean
	@rm -rf build/

install: build
	@echo "Installing to default locations..."
	@echo "Mac: /Applications/ValorantStealthCheat.app"
	@echo "Windows: C:\Program Files\ValorantStealth\"

package: build
	@echo "Creating distribution packages..."
	@mkdir -p dist
	@echo "Mac DMG: dist/ValorantStealthCheat-Mac.dmg"
	@echo "Windows Installer: dist/ValorantStealthCheat-Windows.msi"

help:
	@echo "Usage: make [target]"
	@echo ""
	@echo "Targets:"
	@echo "  all     - Build everything (default)"
	@echo "  clean   - Remove build artifacts"
	@echo "  install - Install to default locations"
	@echo "  package - Create distribution packages"
	@echo "  help    - Show this help"
