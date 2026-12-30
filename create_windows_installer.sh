#!/bin/bash

echo "Creating Windows Installer Package..."

# Create dist folder
mkdir -p dist

# Copy all Windows files
echo "Copying Windows files..."
cp -r win_daemon dist/
cp -r shared dist/
cp -r docs dist/
cp config.json dist/
cp install_windows.bat dist/
cp run_windows.bat dist/
cp README_WINDOWS.md dist/
cp WINDOWS_SETUP_GUIDE.md dist/
cp COMPLETE_SETUP_INSTRUCTIONS.md dist/

# Create README for installer
cat > dist/README.txt << 'INNEREOF'
============================================
Valorant Stealth Cheat - Windows Installer
============================================

TO INSTALL:
1. Double-click: install_windows.bat
2. Wait for "Installation Complete!"

TO RUN:
1. Double-click: run_windows.bat
2. Open Valorant and press Home/Pos1 key

============================================
INNEREOF

echo "✅ Installer package created!"
echo "Files in dist/:"
ls -la dist/
