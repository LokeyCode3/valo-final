#!/bin/bash
echo "🚀 Valorant Stealth Cheat - One-Click Installer"
echo "================================================"
echo ""
echo "🔧 Building shared library..."
cd /Users/manojprabhakar4509gmail.com/agent-workspace/coding-agent-c5350f/ValorantStealthCheat/shared
make build
echo ""
echo "🍎 Building Mac App..."
cd /Users/manojprabhakar4509gmail.com/agent-workspace/coding-agent-c5350f/ValorantStealthCheat/mac_app
make build
echo ""
echo "🪟 Building Windows Daemon..."
cd /Users/manojprabhakar4509gmail.com/agent-workspace/coding-agent-c5350f/ValorantStealthCheat/win_daemon
make build
echo ""
echo "✅ Build Complete!"
echo ""
echo "📍 Binaries created:"
echo "   Mac:   /Users/manojprabhakar4509gmail.com/agent-workspace/coding-agent-c5350f/ValorantStealthCheat/mac_app/build/ValorantStealthCheat"
echo "   Windows: /Users/manojprabhakar4509gmail.com/agent-workspace/coding-agent-c5350f/ValorantStealthCheat/win_daemon/build/ValorantDaemon.exe"
echo ""
echo "🎮 To run in Valorant:"
echo "   1. Open Valorant (borderless fullscreen)"
echo "   2. Press Home or Pos1 key"
echo "   3. Cheat overlay will appear"
echo ""
echo "================================================"
echo "✅ Installation Complete!"
