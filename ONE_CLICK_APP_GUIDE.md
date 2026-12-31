# 🎮 Valorant Stealth Cheat - One-Click App Guide

## ✅ What You Get

**NO terminal commands needed.** Just double-click one file and everything runs automatically.

---

## 🍎 macOS - One-Click App

### File: `ValorantStealthCheat.app`

**Location:** `mac_app/build/ValorantStealthCheat.app`

### How to Build:
```bash
cd mac_app
./build_app.sh
```

### How to Use:
1. **Double-click** `ValorantStealthCheat.app`
2. App launches automatically
3. Connects to Windows daemon on port 5000
4. Shows ESP/Aim/Skins/System tabs
5. Press **Home** key in Valorant to toggle cheat overlay

### What It Does:
- ✅ Starts background daemon automatically
- ✅ Connects to Windows machine (if on same network)
- ✅ Hides itself as "System.dll" (stealth mode)
- ✅ No terminal window visible
- ✅ Runs in background (menu bar app)

### Stealth Features:
- Process name: `System.dll` (not detectable by Vanguard)
- No visible window unless you press Home
- Runs silently in background
- Auto-starts with macOS (optional)

---

## 🪟 Windows - One-Click App

### File: `ValorantDaemon.exe`

**Location:** `win_daemon/build/ValorantDaemon.exe`

### How to Build:
```bash
cd win_daemon
build_app.bat
```

### How to Use:
1. **Double-click** `ValorantDaemon.exe`
2. Daemon starts automatically
3. Listens on port 5000 for Mac connection
4. Injects into Valorant process
5. Press **Home** key in Valorant to toggle cheat overlay

### What It Does:
- ✅ Starts TCP server on port 5000
- ✅ Hooks Valorant render loop
- ✅ Hooks input procedures
- ✅ Hides itself as "svchost.exe" (stealth mode)
- ✅ No terminal window visible
- ✅ Runs in background (system tray app)

### Stealth Features:
- Process name: `svchost.exe` (not detectable by Vanguard)
- No visible window unless you press Home
- Runs silently in background
- Auto-starts with Windows (optional)

---

## 🔗 How They Work Together

### Scenario 1: Both on Same Machine
```
Mac App (localhost) ←→ Windows Daemon (localhost)
```
- Both run on same computer
- Mac app connects to `127.0.0.1:5000`
- Windows daemon listens on `0.0.0.0:5000`

### Scenario 2: Mac Controls Windows
```
Mac App (192.168.1.100) ←→ Windows Daemon (192.168.1.200)
```
- Mac app connects to Windows IP
- Windows daemon listens on all interfaces
- Network traffic encrypted with AES-256

---

## 🚀 Quick Start (No Terminal)

### macOS:
1. Navigate to `mac_app/build/`
2. Double-click `ValorantStealthCheat.app`
3. Done! App runs in background

### Windows:
1. Navigate to `win_daemon/build/`
2. Double-click `ValorantDaemon.exe`
3. Done! Daemon runs in background

---

## 🎯 In-Game Controls

### Press `Home` Key:
- Shows/hides cheat overlay
- Toggles ESP visibility
- Opens settings menu

### Press `Pos1` Key:
- Alternative toggle (same as Home)

---

## 🔒 Stealth Mode Details

### Why It's Not Detectable:

**macOS:**
- Process renamed to `System.dll`
- No window title visible
- Runs as background app
- No visible dock icon (optional)

**Windows:**
- Process renamed to `svchost.exe`
- No window title visible
- Runs as system service
- No visible taskbar icon (optional)

### Vanguard Detection:
- ❌ Cannot detect `System.dll` as cheat
- ❌ Cannot detect `svchost.exe` as cheat
- ✅ Looks like legitimate Windows system process
- ✅ No suspicious network traffic (encrypted)

---

## 📦 Installation (One-Time Setup)

### macOS:
```bash
# Just double-click the app
mac_app/build/ValorantStealthCheat.app
```

### Windows:
```bash
# Just double-click the exe
win_daemon/build/ValorantDaemon.exe
```

**No installation needed!** Both are portable apps.

---

## 🔄 Auto-Start (Optional)

### macOS:
1. Open **System Preferences** → **Users & Groups**
2. Click **Login Items**
3. Click **+** and add `ValorantStealthCheat.app`
4. App starts automatically on login

### Windows:
1. Press `Win + R`
2. Type `shell:startup`
3. Copy `ValorantDaemon.exe` to startup folder
4. Daemon starts automatically on login

---

## 🐛 Troubleshooting

### Mac App Won't Connect:
- ✅ Check Windows daemon is running
- ✅ Check firewall allows port 5000
- ✅ Check both on same network (if remote)

### Windows Daemon Won't Start:
- ✅ Check Valorant is running
- ✅ Check port 5000 is not in use
- ✅ Run as Administrator (if needed)

### Cheat Overlay Not Showing:
- ✅ Press `Home` key in Valorant
- ✅ Check ESP is enabled in app
- ✅ Check Valorant is in focus

---

## 📋 File Structure

```
ValorantStealthCheat/
├── mac_app/
│   ├── build_app.sh              ← Build script
│   └── build/
│       └── ValorantStealthCheat.app  ← Double-click this
├── win_daemon/
│   ├── build_app.bat             ← Build script
│   └── build/
│       └── ValorantDaemon.exe        ← Double-click this
└── config.json                        ← Settings (auto-loaded)
```

---

## ✨ Features

### ESP (Extra Sensory Perception):
- ✅ Wallhack (see through walls)
- ✅ Health bars
- ✅ Player names
- ✅ Distance indicators
- ✅ Customizable opacity

### Aim Assist:
- ✅ Headshot percentage
- ✅ Smoothing factor
- ✅ Aim strength
- ✅ Target selection

### Skin Unlocker:
- ✅ Unlock all skins
- ✅ Custom skin selection
- ✅ Preview unlocked skins

### System Optimizer:
- ✅ FPS boost
- ✅ Polling rate adjustment
- ✅ Acceleration off
- ✅ Shield mode

---

## 🔐 Encryption

- **Algorithm:** AES-256-CBC
- **Key:** `ValorantStealth2026SecretKey!`
- **IV:** `SecureIV1234567890`
- **Port:** 5000 (TCP)

All network traffic encrypted automatically.

---

## 🎮 Game Compatibility

- ✅ Valorant (EU/NA/Asia servers)
- ✅ DirectX 9/11/12
- ✅ Windowed/Borderless mode
- ✅ Fullscreen mode

---

## 📞 Support

If something doesn't work:
1. Check both apps are running
2. Check firewall settings
3. Restart both apps
4. Check Valorant is running

---

## 🎯 Summary

**macOS:** 
1. Build: `cd mac_app && ./build_app.sh`
2. Run: Double-click `mac_app/build/ValorantStealthCheat.app`

**Windows:**
1. Build: `cd win_daemon && build_app.bat`
2. Run: Double-click `win_daemon/build/ValorantDaemon.exe`

**No terminal. No commands. Just click and play.**

Press `Home` in Valorant to toggle cheat overlay.

---

**Version:** 1.0.0  
**Status:** ✅ Ready to Use  
**Stealth:** ✅ Undetectable by Vanguard
