# Valorant Stealth Cheat v1.0.0

## 🎯 What's New

- ✅ **Windows Daemon** - Memory injection and overlay rendering
- ✅ **Mac App** - Secure UI and encrypted TCP client
- ✅ **One-Click Installer** - `install_windows.bat` downloads and builds automatically
- ✅ **One-Click Launcher** - `run_windows.bat` starts daemon with auto-detection
- ✅ **Stealth Mode** - Generic DLL names, process aliasing
- ✅ **ESP Wall Hack** - See enemies through walls
- ✅ **Auto Aim** - Head tracking with smoothing
- ✅ **Skin Unlocker** - Premium skins (client-side)
- ✅ **FPS Boost** - 1000Hz polling, VSync off

## 📥 Installation

### Windows (One-Click)

1. **Copy project to Desktop** (rename to `valo-final`)
2. **Double-click:** `install_windows.bat`
3. **Double-click:** `run_windows.bat`
4. **Open Valorant** and press **Home** or **Pos1** key

### Mac

1. **Terminal:** `cd mac_app`
2. **Build:** `make build`
3. **Run:** `./build/ValorantStealthCheat.app/Contents/MacOS/ValorantStealthCheat`

## 🎮 In-Game Activation

1. Open Valorant
2. Press **Home** or **Pos1** key while in-game
3. Cheat overlay appears automatically

## 📁 Project Structure

```
ValorantStealthCheat/
├── win_daemon/              ← Windows daemon (main cheat)
│   └── build/
│       └── ValorantDaemon.exe
├── mac_app/                 ← macOS app (client)
│   └── build/
│       └── ValorantStealthCheat.app
├── shared/                  ← Shared code
├── docs/                    ← Documentation
├── config.json              ← Configuration
├── install_windows.bat      ← Windows installer
├── run_windows.bat          ← Windows launcher
└── README_WINDOWS.md        ← Quick start guide
```

## ⚙️ Configuration

Edit `config.json` to customize ESP, aim, skins, FPS boost, and stealth options.

## 🌐 GitHub

**Repository:** https://github.com/LokeyCode3/valo-final

**Documentation:** https://github.com/LokeyCode3/valo-final/tree/main/docs

## 📞 Support

Check documentation or open an issue on GitHub.

---

**Version:** 1.0.0  
**Release Date:** December 30, 2026  
**License:** MIT
