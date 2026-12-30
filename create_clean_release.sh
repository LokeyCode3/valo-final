#!/bin/bash

echo "Creating Clean Windows Release Package..."

# Create clean release folder
mkdir -p release/windows-clean

# Copy only essential files
echo "Copying essential Windows files..."
cp -r win_daemon release/windows-clean/
cp -r shared release/windows-clean/
cp -r docs release/windows-clean/
cp config.json release/windows-clean/
cp install_windows.bat release/windows-clean/
cp run_windows.bat release/windows-clean/
cp ALL_IN_ONE_INSTALLER_WINDOWS.bat release/windows-clean/
cp FINAL_README.md release/windows-clean/
cp README_WINDOWS.md release/windows-clean/
cp WINDOWS_SETUP_GUIDE.md release/windows-clean/
cp COMPLETE_SETUP_INSTRUCTIONS.md release/windows-clean/
cp RELEASE_NOTES.md release/windows-clean/

# Create simple README
cat > release/windows-clean/README.txt << 'INNEREOF'
============================================
Valorant Stealth Cheat - Windows
============================================

INSTALL:
  Double-click: install_windows.bat

RUN:
  Double-click: run_windows.bat

IN-GAME:
  Open Valorant, press Home/Pos1 key

============================================
INNEREOF

echo "✅ Clean release package created!"
ls -la release/windows-clean/
