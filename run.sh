#!/bin/bash
# Valorant Stealth Cheat - One-Click Runner

echo "🚀 Valorant Stealth Cheat"
echo "================================================"
echo ""

# Check platform
if [ -f /Applications/Valve\ App.app/Contents/MacOS/Steam ]; then
    echo "🍎 Running on macOS..."
    open /Users/manojprabhakar4509gmail.com/agent-workspace/coding-agent-c5350f/ValorantStealthCheat/mac_app/build/ValorantStealthCheat.app
elif [ -f /mnt/c/Windows/System32 ]; then
    echo "🪟 Running on Windows..."
    start /wait /Users/manojprabhakar4509gmail.com/agent-workspace/coding-agent-c5350f/ValorantStealthCheat/win_daemon/build/ValorantDaemon.exe
else
    echo "⚠️  Platform not detected. Opening Mac app..."
    open /Users/manojprabhakar4509gmail.com/agent-workspace/coding-agent-c5350f/ValorantStealthCheat/mac_app/build/ValorantStealthCheat.app
fi

echo ""
echo "================================================"
echo "✅ Valorant Stealth Cheat launched!"
echo ""
echo "🎮 Press Home or Pos1 key in Valorant to show the cheat overlay"
