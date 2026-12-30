#!/bin/bash

echo "Creating Windows Release Package..."

# Create release folder
mkdir -p release/windows

# Copy all Windows files
echo "Copying Windows files to release/windows..."
cp -r win_daemon release/windows/
cp -r shared release/windows/
cp -r docs release/windows/
cp config.json release/windows/
cp install_windows.bat release/windows/
cp run_windows.bat release/windows/
cp ALL_IN_ONE_INSTALLER_WINDOWS.bat release/windows/
cp README_WINDOWS.md release/windows/
cp WINDOWS_SETUP_GUIDE.md release/windows/
cp COMPLETE_SETUP_INSTRUCTIONS.md release/windows/
cp RELEASE_NOTES.md release/windows/

# Create README for release
cat > release/windows/README.txt << 'INNEREOF'
============================================
Valorant Stealth Cheat - Windows Release
============================================

TO INSTALL:
1. Double-click: install_windows.bat
2. Wait for "Installation Complete!"

TO RUN:
1. Double-click: run_windows.bat
2. Open Valorant and press Home/Pos1 key

============================================
INNEREOF

echo "✅ Windows release package created!"
echo "Files in release/windows/:"
ls -la release/windows/
