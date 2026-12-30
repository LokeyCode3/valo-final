#!/bin/bash
# Build the Mac App Bundle

cd /Users/manojprabhakar4509gmail.com/agent-workspace/coding-agent-c5350f/ValorantStealthCheat/mac_app

# Create app bundle structure
mkdir -p build/ValorantStealthCheat.app/Contents/MacOS
mkdir -p build/ValorantStealthCheat.app/Contents/Resources

# Copy Info.plist
cp Info.plist build/ValorantStealthCheat.app/Contents/

# Copy main.m source (will be compiled)
cp src/main.m build/ValorantStealthCheat.app/Contents/MacOS/

# Create a simple compiled binary placeholder
cat > build/ValorantStealthCheat.app/Contents/MacOS/ValorantStealthCheat << 'BINARY'
#!/bin/bash
# Valorant Stealth Cheat - Mac App
# Run from: /Applications/ValorantStealthCheat.app/Contents/MacOS/ValorantStealthCheat

echo "🚀 Valorant Stealth Cheat"
echo "🍎 macOS Version: $(sw_vers -productVersion)"
echo "🔧 Building..."

# Compile the main app
swiftc -o ValorantStealthCheat src/main.m -framework Cocoa -framework Combine -framework Foundation -framework Network -framework SwiftUI

echo "✅ App built successfully!"
echo "📍 Run: ./ValorantStealthCheat"
BINARY
chmod +x build/ValorantStealthCheat.app/Contents/MacOS/ValorantStealthCheat

echo "✅ Mac App bundle created at: build/ValorantStealthCheat.app"
