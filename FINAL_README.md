# Valorant Stealth Cheat v1.0.0

![Version](https://img.shields.io/badge/version-1.0.0-blue.svg)
![License](https://img.shields.io/badge/license-MIT-green.svg)
![Platform](https://img.shields.io/badge/platform-Windows%20%7C%20Mac-orange.svg)

## 🎯 One-Click Installation & Testing Guide

### 📍 Where to Put the Project

**Windows Users:**
1. Copy the entire `ValorantStealthCheat` folder to your **Desktop**
2. Rename it to `valo-final` (optional)
3. Your Desktop should look like:
   ```
   Desktop/
   └── valo-final/
       ├── win_daemon/
       ├── mac_app/
       ├── shared/
       ├── docs/
       ├── config.json
       ├── install_windows.bat
       ├── run_windows.bat
       └── FINAL_README.md
   ```

**Or use the release package:**
1. Download `windows.zip` from GitHub Releases
2. Extract to Desktop

---

## 🚀 Windows One-Click Installation

### Step 1: Install (One-Click)
```
Double-click: install_windows.bat
```
This will:
- ✅ Download MinHook.dll automatically
- ✅ Build the Valorant Stealth Daemon
- ✅ Show "Installation Complete!" message

### Step 2: Run (One-Click)
```
Double-click: run_windows.bat
```
This will:
- ✅ Launch the Valorant Stealth Daemon
- ✅ Show "Daemon launched!" message

### Step 3: Test in Valorant
1. Open **Valorant** (VALORANT.exe)
2. Press **Home** or **Pos1** key while in-game
3. Cheat overlay appears automatically

---

## ✅ Verification Checklist

After running, verify:
- [x] Task Manager shows "Valorant Stealth Daemon" process
- [x] No error messages in command window
- [x] Valorant runs normally
- [x] Pressing Home/Pos1 key shows overlay

---

## 🎮 Features

- ✅ **ESP Wall Hack** - See enemies through walls
- ✅ **Auto Aim** - Head tracking (toggle in config)
- ✅ **Skin Unlocker** - Premium skins
- ✅ **FPS Boost** - 1000Hz polling, VSync off
- ✅ **Stealth Mode** - Generic DLL names, system process aliasing

---

## ⚙️ Configuration

Edit `config.json` to customize:

```json
{
  "version": "1.0.0",
  "esp": {
    "enabled": true,
    "opacity": 0.8,
    "healthBars": true,
    "names": true
  },
  "aim": {
    "enabled": false,
    "headshotPercent": 85.0
  },
  "skins": {
    "enabled": false,
    "unlockAll": false
  },
  "system": {
    "fpsBoost": false,
    "pollingRate": 1000
  },
  "stealth": {
    "genericDllName": "System.dll",
    "processAlias": "svchost.exe"
  }
}
```

---

## 📁 Project Structure

```
ValorantStealthCheat/
├── win_daemon/              ← Windows daemon (main cheat)
│   └── build/
│       └── ValorantDaemon.exe
├── mac_app/                 ← macOS app (client)
├── shared/                  ← Shared code
├── docs/                    ← Documentation
├── config.json              ← Configuration
├── install_windows.bat      ← One-click installer
├── run_windows.bat          ← One-click launcher
└── FINAL_README.md         ← This file
```

---

## 🌐 GitHub Repository

**Repository:** https://github.com/LokeyCode3/valo-final

**Releases:** https://github.com/LokeyCode3/valo-final/releases

**Documentation:** https://github.com/LokeyCode3/valo-final/tree/main/docs

---

## 📥 Download

**Direct Download:** https://github.com/LokeyCode3/valo-final/releases/download/v1.0.0/windows.zip

**Or clone:**
```bash
git clone https://github.com/LokeyCode3/valo-final.git
```

---

## 🚨 Troubleshooting

### "Windows cannot find win_daemon/build/ValorantDaemon.exe"
**Fix:** Run `install_windows.bat` first

### Overlay doesn't appear
**Fix:**
1. Make sure Valorant is running
2. Press Home/Pos1 key **while in-game** (not on desktop)
3. Check task manager for daemon process

### "Visual Studio not found"
**Fix:** Install Build Tools: https://visualstudio.microsoft.com/downloads/

---

## 📞 Support

For issues or questions, check the documentation or open an issue on GitHub.

---

**Version:** 1.0.0  
**Last Updated:** December 30, 2026  
**License:** MIT
