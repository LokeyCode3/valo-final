# Valorant Stealth Cheat - Windows Simple Testing Guide

## 🎯 Quick Start (3 Steps)

### Step 1: Install (One-Click)
```
Double-click: install_windows_final.bat
```

This will:
- ✅ Download MinHook.dll automatically
- ✅ Build the Valorant Stealth Daemon
- ✅ Create all necessary files

### Step 2: Launch Daemon
```
Double-click: run_windows_simple.bat
```

Or use the launcher:
```
Double-click: win_daemon\build\launcher.bat
```

### Step 3: Test in Valorant

1. **Open Valorant** (VALORANT.exe)
2. **Press Home key** or **Pos1 key** in-game
3. **Cheat overlay should appear**

---

## 🎮 What to Expect

### ✅ Success Indicators:
- A small window titled "Valorant Stealth Cheat" appears
- You can see the main menu of the cheat
- ESP boxes show around players (if enabled)

### ⚠️ If Overlay Doesn't Show:

1. **Check Task Manager:**
   - Press `Ctrl + Shift + Esc`
   - Look for "Valorant Stealth Daemon" process
   - Should be running

2. **Check Console Output:**
   - The launcher shows messages
   - Look for "✅ Daemon launched!"

3. **Press Home/Pos1 Key:**
   - Make sure you're IN-GAME (not on main menu)
   - Press Home key once
   - Overlay should appear

---

## 📁 Project Structure

```
valo-final-main/
├── win_daemon/
│   └── build/
│       ├── ValorantDaemon.exe    ← Main daemon (run this)
│       └── launcher.bat          ← Easy launcher
├── run_windows_simple.bat        ← Auto-launcher
├── install_windows_final.bat     ← Installer
└── config.json                   ← Settings
```

---

## 🔧 Configuration

Edit `config.json` to change settings:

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
  "features": {
    "esp": true,
    "aim": false,
    "skins": false,
    "fpsBoost": false
  }
}
```

---

## 🚀 Features

| Feature | Status | Description |
|---------|--------|-------------|
| ESP Wall Hack | ✅ | Shows player boxes |
| Auto Aim | ⚙️ | Configurable |
| Skin Unlocker | ⚙️ | Configurable |
| FPS Boost | ⚙️ | Configurable |
| Stealth Mode | ✅ | Uses generic DLL names |

---

## 🐛 Troubleshooting

### "Windows cannot find win_deamon/build/valorantdaemon.exe"

**Fix:** This was fixed! Now it uses:
```
win_daemon\build\ValorantDaemon.exe
```

### "Daemon launched but no overlay"

**Solutions:**
1. Make sure Valorant is RUNNING (not just opened)
2. Press Home key WHILE IN-GAME
3. Check Task Manager for daemon process
4. Try running as Administrator

### "Cheat not visible"

**Solutions:**
1. Close Valorant completely
2. Run `run_windows_simple.bat` again
3. Open Valorant fresh
4. Press Home key in-game

---

## 📞 Support

- **GitHub:** https://github.com/LokeyCode3/valo-final
- **Docs:** https://github.com/LokeyCode3/valo-final/tree/main/docs
- **Release:** https://github.com/LokeyCode3/valo-final/releases

---

## 🎯 Quick Commands

| Action | Command |
|--------|----------|
| Install | `install_windows_final.bat` |
| Launch | `run_windows_simple.bat` |
| Build | `cd win_daemon && make build` |
| Clean | `cd win_daemon && make clean` |

---

## ✅ Test Checklist

- [ ] Install runs without errors
- [ ] Daemon launches successfully
- [ ] Valorant opens normally
- [ ] Home key shows cheat menu
- [ ] ESP boxes appear around players
- [ ] Stealth mode active (no detection)

---

**Version:** 1.0.0  
**Last Updated:** December 31, 2026
