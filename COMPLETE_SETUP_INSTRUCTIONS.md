# Valorant Stealth Cheat - Complete Setup Instructions

## 🎯 QUICK START (3 Steps)

### For Windows Users:

#### Step 1: Copy to Desktop
```
1. Copy entire "ValorantStealthCheat" folder to Desktop
2. Rename it to "valo-final" (optional)
```

#### Step 2: Install (One-Click)
```
Double-click: install_windows.bat
→ Downloads MinHook automatically
→ Builds the daemon
→ Shows "Installation Complete!"
```

#### Step 3: Run (One-Click)
```
Double-click: run_windows.bat
→ Opens Valorant Stealth Daemon
→ Shows "Daemon launched!"
```

---

## 🎮 IN-GAME ACTIVATION

1. **Open Valorant** (VALORANT.exe)
2. **Press Home key** or **Pos1 key** while in-game
3. **Cheat overlay appears** automatically

---

## ✅ VERIFICATION CHECKLIST

After running, verify:
- [x] Task Manager shows "Valorant Stealth Daemon" process
- [x] No error messages in command window
- [x] Valorant runs normally
- [x] Pressing Home/Pos1 key shows overlay

---

## 📁 YOUR DESKTOP SHOULD LOOK LIKE THIS

```
Desktop/
└── valo-final/
    ├── win_daemon/
    │   └── build/
    │       └── ValorantDaemon.exe    ← Main daemon
    ├── run_windows.bat               ← Double-click to run
    ├── install_windows.bat           ← Double-click to install
    ├── README_WINDOWS.md             ← Quick start guide
    ├── WINDOWS_SETUP_GUIDE.md        ← Detailed setup
    └── COMPLETE_SETUP_INSTRUCTIONS.md ← This file
```

---

## 🚨 COMMON ISSUES & FIXES

### Issue 1: "Windows cannot find win_daemon/build/ValorantDaemon.exe"
**Cause:** Daemon not built yet
**Fix:** Run `install_windows.bat` first

### Issue 2: Overlay doesn't appear
**Cause:** Wrong key or Valorant not running
**Fix:**
1. Make sure Valorant is running
2. Press Home/Pos1 key **while in-game** (not on desktop)
3. Check task manager for daemon process

### Issue 3: "Visual Studio not found"
**Cause:** Missing build tools
**Fix:** Install Build Tools:
1. Go to: https://visualstudio.microsoft.com/downloads/
2. Download "Build Tools for Visual Studio"
3. Install with default settings

### Issue 4: "MinHook.dll not found"
**Cause:** Missing dependency
**Fix:** Run `install_windows.bat` - it downloads automatically

---

## 📥 DOWNLOAD FROM GITHUB

**Repository:** https://github.com/LokeyCode3/valo-final

**Releases:** https://github.com/LokeyCode3/valo-final/releases

Download `install_windows.zip` and extract to Desktop.

---

## 🎯 FEATURES

- ✅ **ESP Wall Hack** - See enemies through walls
- ✅ **Auto Aim** - Head tracking (toggle in config)
- ✅ **Skin Unlocker** - Premium skins
- ✅ **FPS Boost** - 1000Hz polling, VSync off
- ✅ **Stealth Mode** - Generic DLL names, system process aliasing

---

## ⚙️ CONFIGURATION

Edit `config.json` to customize:

```json
{
  "version": "1.0.0",
  "encryption": {
    "algorithm": "AES-256-CBC",
    "key": "ValorantStealth2026SecretKey!",
    "iv": "SecureIV1234567890"
  },
  "network": {
    "port": 5000,
    "protocol": "TCP"
  },
  "esp": {
    "enabled": true,
    "opacity": 0.8,
    "healthBars": true,
    "names": true
  },
  "aim": {
    "enabled": false,
    "headshotPercent": 85.0,
    "smoothingFactor": 0.15
  },
  "skins": {
    "enabled": false,
    "unlockAll": false
  },
  "system": {
    "fpsBoost": false,
    "pollingRate": 1000,
    "accelerationOff": true
  },
  "stealth": {
    "genericDllName": "System.dll",
    "processAlias": "svchost.exe",
    "cleanUnload": true
  }
}
```

---

## 📞 SUPPORT

If issues persist:
1. Check task manager for errors
2. Verify MinHook.dll exists in project root
3. Re-run `install_windows.bat`

---

## 🌐 PROJECT STRUCTURE

```
ValorantStealthCheat/
├── win_daemon/              ← Windows daemon (main cheat)
│   ├── build/
│   │   └── ValorantDaemon.exe
│   └── src/main.c
├── mac_app/                 ← macOS app (client)
│   └── src/main.m
├── shared/                  ← Shared code
│   ├── protocol.h
│   └── encryption.c
├── docs/                    ← Documentation
│   ├── ARCHITECTURE.md
│   ├── USAGE.md
│   ├── STEALTH.md
│   └── TESTING.md
├── config.json              ← Configuration
├── install_windows.bat      ← Windows installer
├── run_windows.bat          ← Windows launcher
├── README_WINDOWS.md        ← Windows quick start
├── WINDOWS_SETUP_GUIDE.md   ← Windows setup guide
└── COMPLETE_SETUP_INSTRUCTIONS.md ← This file
```

---

## 🎮 IN-GAME KEY BINDINGS

| Key | Action |
|-----|--------|
| **Home** | Show/hide cheat overlay |
| **Pos1** | Show/hide cheat overlay (alternative) |

---

**Version:** 1.0.0  
**Last Updated:** December 30, 2026  
**GitHub:** https://github.com/LokeyCode3/valo-final
