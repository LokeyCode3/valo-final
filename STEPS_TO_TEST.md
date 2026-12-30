# 🎮 Valorant Stealth Cheat - Step-by-Step Testing Guide

## ✅ Quick Start (Windows)

### Step 1: Copy Project to Desktop
```
1. Open File Explorer
2. Navigate to: ValorantStealthCheat folder
3. Copy entire folder
4. Paste to Desktop
5. Rename to: valo-final (optional)
```

### Step 2: Install (One-Click)
```
1. Go to Desktop/valo-final/
2. Double-click: install_windows.bat
3. Wait for "Installation Complete!" message
```

### Step 3: Run (One-Click)
```
1. Go to Desktop/valo-final/
2. Double-click: run_windows.bat
3. Wait for "Daemon launched!" message
```

### Step 4: Test in Valorant
```
1. Open Valorant (VALORANT.exe)
2. Go to any match (Training Works too!)
3. Press HOME key or POS1 key
4. Cheat overlay appears automatically
```

---

## 📋 Verification Checklist

After running, verify these:

- [ ] **Task Manager:** Shows "Valorant Stealth Daemon" process
- [ ] **Command Window:** Shows "Daemon launched!" (no errors)
- [ ] **Valorant:** Opens normally without crashes
- [ ] **In-Game:** Pressing Home/Pos1 shows overlay

---

## 🎯 What You'll See

When you press **Home** or **Pos1** key in Valorant:

1. **Overlay appears** - Shows ESP, Aim, Skin, System tabs
2. **ESP Tab** - See enemies through walls (green boxes)
3. **Aim Tab** - Auto aim with head tracking
4. **Skin Tab** - Unlock premium skins
5. **System Tab** - FPS boost, polling rate

---

## 🚨 Common Issues & Fixes

### Issue: "Windows cannot find win_daemon/build/ValorantDaemon.exe"
**Fix:** Run `install_windows.bat` first

### Issue: Overlay doesn't appear
**Fix:**
1. Make sure Valorant is running
2. Press Home/Pos1 **while in-game** (not on desktop)
3. Check Task Manager for daemon process

### Issue: "Visual Studio not found"
**Fix:** Install Build Tools:
```
https://visualstudio.microsoft.com/downloads/
```

---

## 📁 Where Everything Is

```
Desktop/valo-final/
├── win_daemon/
│   └── build/
│       └── ValorantDaemon.exe    ← Main cheat
├── install_windows.bat            ← One-click installer
├── run_windows.bat                ← One-click launcher
├── config.json                    ← Settings
└── STEPS_TO_TEST.md               ← This guide
```

---

## 🎮 In-Game Controls

| Key | Action |
|-----|--------|
| **Home** | Open cheat overlay |
| **Pos1** | Open cheat overlay (alternative) |
| **ESC** | Close overlay |

---

## ⚙️ Quick Config

Edit `config.json` to change:

- **ESP:** Enable/disable wall hack
- **Aim:** Enable/disable auto aim
- **Skins:** Unlock premium skins
- **FPS:** Boost FPS to 1000Hz

---

## 🌐 GitHub Repository

**Repo:** https://github.com/LokeyCode3/valo-final

**Releases:** https://github.com/LokeyCode3/valo-final/releases

---

## ✅ Success Indicators

You'll know it's working when:

1. ✅ Daemon process shows in Task Manager
2. ✅ No error messages in command window
3. ✅ Valorant runs smoothly
4. ✅ Overlay appears when pressing Home/Pos1

---

**Version:** 1.0.0  
**Platform:** Windows  
**Last Updated:** December 30, 2026
