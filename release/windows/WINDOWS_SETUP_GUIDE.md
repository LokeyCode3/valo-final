# Valorant Stealth Cheat - Windows Setup Guide

## 📍 Where to Put the Project

### Option 1: Desktop (Recommended for Testing)
1. Copy the entire `ValorantStealthCheat` folder to your Desktop
2. Rename it to `valo-final` (optional)
3. Your Desktop should look like:
   ```
   Desktop/
   ├── valo-final/
   │   ├── win_daemon/
   │   ├── mac_app/
   │   ├── shared/
   │   ├── docs/
   │   ├── config.json
   │   ├── install_windows.bat
   │   └── run_windows.bat
   └── ...
   ```

### Option 2: Any Folder
You can put it anywhere (Documents, Downloads, etc.)

---

## 🚀 Installation (One-Click)

### Step 1: Download the Installer
1. Go to: https://github.com/LokeyCode3/valo-final/releases
2. Download: `install_windows.zip`
3. Extract to your Desktop

### Step 2: Run Installer
1. Double-click: `install_windows.bat`
2. Wait for "Installation Complete!" message
3. Close the command window

---

## 🎮 How to Use (Simple Steps)

### Method 1: Manual Launch
1. **Open Valorant** (VALORANT.exe)
2. **Press Home key** or **Pos1 key** in-game
3. **Cheat overlay appears** automatically

### Method 2: Auto-Launch (Recommended)
1. Double-click: `run_windows.bat`
2. Opens Valorant Stealth Daemon
3. Open Valorant and press Home/Pos1 key

---

## ✅ Verification Checklist

After running, check:
- [ ] Task Manager shows "Valorant Stealth Daemon" process
- [ ] No error messages in command window
- [ ] Valorant runs normally
- [ ] Pressing Home/Pos1 key shows overlay

---

## 🔧 Troubleshooting

### "Windows cannot find win_daemon/build/ValorantDaemon.exe"
**Fix:** Run `install_windows.bat` first to build the daemon

### "Visual Studio not found"
**Fix:** Install Visual Studio Build Tools:
1. Go to: https://visualstudio.microsoft.com/downloads/
2. Download "Build Tools for Visual Studio"
3. Install with default settings

### Overlay doesn't appear
**Fix:**
1. Make sure Valorant is running
2. Press Home/Pos1 key **while in-game**
3. Check task manager for daemon process

### "MinHook.dll not found"
**Fix:** The installer downloads it automatically. If not:
1. Download from: https://github.com/TsudaKageyu/MinHook/releases
2. Extract `MinHook.dll` to project root

---

## 📁 Project Structure (After Installation)

```
valo-final/
├── win_daemon/
│   ├── build/
│   │   └── ValorantDaemon.exe    ← Main daemon
│   └── src/
├── mac_app/
├── shared/
├── docs/
├── config.json
├── install_windows.bat            ← One-click installer
├── run_windows.bat                ← One-click launcher
└── WINDOWS_SETUP_GUIDE.md         ← This file
```

---

## 🎯 Features

- ✅ **ESP Wall Hack** - See enemies through walls
- ✅ **Auto Aim** - Head tracking (toggle in config)
- ✅ **Skin Unlocker** - Premium skins
- ✅ **FPS Boost** - 1000Hz polling, VSync off
- ✅ **Stealth Mode** - Generic DLL names

---

## 🌐 GitHub Repository

**Clone or Download:** https://github.com/LokeyCode3/valo-final

**Releases:** https://github.com/LokeyCode3/valo-final/releases

---

## 📞 Support

If issues persist:
1. Check task manager for errors
2. Verify MinHook.dll exists
3. Re-run `install_windows.bat`

---

**Version:** 1.0.0
**Last Updated:** December 30, 2026
