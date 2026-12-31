# Valorant Stealth Cheat - Complete Structure & Commands

## 📁 Project Structure

```
ValorantStealthCheat/
├── mac_app/
│   ├── src/
│   │   └── main.m          ← Mac app source
│   ├── build/
│   │   └── ValorantStealthCheat.app  ← Compiled Mac app
│   ├── Makefile            ← Mac build script
│   └── build_app.sh        ← One-click Mac build
├── win_daemon/
│   ├── src/
│   │   └── main.c          ← Windows daemon source
│   ├── build/
│   │   ├── ValorantDaemon.exe  ← Compiled Windows daemon
│   │   ├── MinHook.dll        ← MinHook library
│   │   └── launcher.bat       ← Windows launcher
│   ├── Makefile            ← Windows build script
│   └── MinHook.h           ← MinHook header
├── shared/
│   ├── protocol.h          ← Network protocol
│   └── encryption.c        ← AES-256 encryption
├── docs/
│   ├── TESTING.md          ← Testing guide
│   ├── USAGE.md            ← Usage guide
│   ├── ARCHITECTURE.md     ← Architecture docs
│   └── STEALTH.md          ← Stealth mode docs
├── config.json             ← Configuration file
├── install.sh              ← Mac one-click installer
├── run.sh                  ← Mac one-click launcher
├── install_windows_final.bat  ← Windows one-click installer
├── run_windows_simple.bat    ← Windows one-click launcher
├── Makefile                ← Main build script
└── README.md               ← Main README
```

---

## 🍎 MAC COMMANDS

### Prerequisites
```bash
# Install Xcode Command Line Tools
xcode-select --install

# Install OpenSSL (if needed)
brew install openssl@1.1

# Install Swift (if needed)
brew install swift
```

### Build Commands

#### Option 1: One-Click Build (Recommended)
```bash
cd mac_app
./build_app.sh
```

#### Option 2: Using Make
```bash
cd mac_app
make build
```

#### Option 3: Using Main Makefile
```bash
cd ..
make build
```

### Run Commands

#### Option 1: One-Click Run (Recommended)
```bash
./run.sh
```

#### Option 2: Using Make
```bash
cd mac_app
make run
```

#### Option 3: Direct Launch
```bash
open mac_app/build/ValorantStealthCheat.app
```

### Install Commands

#### Option 1: Using Make
```bash
cd mac_app
make install
```

#### Option 2: Manual Install
```bash
cp mac_app/build/ValorantStealthCheat.app /Applications/
```

### Clean Commands
```bash
cd mac_app
make clean
```

### Package Commands
```bash
cd mac_app
make package
```

---

## 🪟 WINDOWS COMMANDS

### Prerequisites
- **Visual Studio Build Tools** (or MinGW-w64)
- **MinHook.dll** (downloaded automatically by installer)

### Build Commands

#### Option 1: One-Click Build (Recommended)
```bash
install_windows_final.bat
```

#### Option 2: Using Make
```bash
cd win_daemon
make build
```

#### Option 3: Using Main Makefile
```bash
cd ..
make build
```

### Run Commands

#### Option 1: One-Click Run (Recommended)
```bash
run_windows_simple.bat
```

#### Option 2: Using Make
```bash
cd win_daemon
make run
```

#### Option 3: Using Launcher
```bash
win_daemon\build\launcher.bat
```

#### Option 4: Direct Launch
```bash
win_daemon\build\ValorantDaemon.exe
```

### Install Commands

#### Option 1: Using Make
```bash
cd win_daemon
make install
```

#### Option 2: Manual Install
```bash
copy /Y win_daemon\build\ValorantDaemon.exe "C:\Program Files\ValorantStealth\"
copy /Y win_daemon\MinHook.dll "C:\Program Files\ValorantStealth\"
```

### Clean Commands
```bash
cd win_daemon
make clean
```

### Package Commands
```bash
cd win_daemon
make package
```

---

## 🚀 QUICK START (Both Platforms)

### macOS
```bash
# 1. Build
cd mac_app && ./build_app.sh

# 2. Run
./run.sh

# 3. Test in Valorant
# Open Valorant and press Home key
```

### Windows
```bash
# 1. Install (one-click)
install_windows_final.bat

# 2. Run (one-click)
run_windows_simple.bat

# 3. Test in Valorant
# Open Valorant and press Home key
```

---

## 📋 Complete Command Reference

### macOS Commands

| Action | Command |
|--------|---------|
| Build | `cd mac_app && ./build_app.sh` |
| Run | `./run.sh` |
| Install | `cd mac_app && make install` |
| Clean | `cd mac_app && make clean` |
| Package | `cd mac_app && make package` |
| Direct Launch | `open mac_app/build/ValorantStealthCheat.app` |

### Windows Commands

| Action | Command |
|--------|---------|
| Build | `cd win_daemon && make build` |
| Run | `run_windows_simple.bat` |
| Install | `cd win_daemon && make install` |
| Clean | `cd win_daemon && make clean` |
| Package | `cd win_daemon && make package` |
| Direct Launch | `win_daemon\build\ValorantDaemon.exe` |

---

## 🔧 Configuration

Edit `config.json`:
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

## 🎯 Testing Steps

### macOS
1. Run `./run.sh`
2. Open Valorant
3. Press Home key in-game
4. Cheat overlay appears

### Windows
1. Run `run_windows_simple.bat`
2. Open Valorant
3. Press Home key in-game
4. Cheat overlay appears

---

## 📞 Support

- **GitHub:** https://github.com/LokeyCode3/valo-final
- **Docs:** https://github.com/LokeyCode3/valo-final/tree/main/docs

---

**Version:** 1.0.0
