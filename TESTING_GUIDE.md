# Valorant Stealth Cheat - Testing Guide

## Quick Start (One-Click)

### For macOS Users

1. **Open Terminal** (Command + Space, type "Terminal")

2. **Navigate to project folder:**
   ```bash
   cd /Users/yourname/ValorantStealthCheat
   ```

3. **Run the one-click installer:**
   ```bash
   ./install.sh
   ```

4. **Run the app:**
   ```bash
   ./run.sh
   ```

5. **Open Valorant** and press `Home` or `Pos1` key to show the cheat overlay.

### For Windows Users

1. **Download the installer:**
   - Go to: https://github.com/LokeyCode3/valo-final/releases
   - Download: `install_windows.bat`

2. **Double-click** `install_windows.bat` to install.

3. **Run the daemon:**
   - Double-click: `run_windows.bat`

4. **Open Valorant** and press `Home` or `Pos1` key to show the cheat overlay.

---

## Manual Testing Steps

### Step 1: Build Verification

#### macOS
```bash
cd /Users/yourname/ValorantStealthCheat/mac_app
make build
```

#### Windows
```bash
cd /Users/yourname/ValorantStealthCheat/win_daemon
make build
```

### Step 2: Run the Apps

#### macOS App
```bash
cd /Users/yourname/ValorantStealthCheat/mac_app/build
./ValorantStealthCheat.app/Contents/MacOS/ValorantStealthCheat
```

#### Windows Daemon
```bash
cd /Users/yourname/ValorantStealthCheat/win_daemon/build
.\ValorantDaemon.exe
```

### Step 3: Verify Connection

1. **Open the Mac App** - You should see:
   - Connection Status: "Connected"
   - Server IP: 127.0.0.1
   - Port: 5000

2. **Check config.json** for settings:
   ```json
   {
     "version": "1.0.0",
     "encryption": "AES-256-CBC",
     "port": 5000,
     "esp": { "enabled": true },
     "aim": { "enabled": false }
   }
   ```

### Step 4: Stealth Verification

1. **Generic DLL Name:** `System.dll` (not Valorant-related)
2. **Process Alias:** `svchost.exe` (looks like system process)
3. **Clean Unload:** Enabled (no memory leaks)

### Step 5: In-Game Testing

1. **Launch Valorant**
2. **Press `Home` or `Pos1`** to show overlay
3. **Check ESP features:**
   - Enemy bounding boxes visible through walls
   - Health bars showing
   - Player names displayed
4. **Verify stealth:**
   - No anti-cheat warnings
   - Process shows as `svchost.exe`
   - DLL name shows as `System.dll`

---

## Configuration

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
    "smoothingFactor": 0.15,
    "aimStrength": 0.7
  },
  "skins": {
    "enabled": false,
    "unlockAll": false
  },
  "system": {
    "fpsBoost": false,
    "pollingRate": 1000,
    "accelerationOff": true,
    "shieldMode": false
  },
  "stealth": {
    "genericDllName": "System.dll",
    "processAlias": "svchost.exe",
    "cleanUnload": true
  }
}
```

---

## Troubleshooting

### Mac App Not Opening
- Check Xcode is installed: `xcode-select --install`
- Rebuild: `make build`

### Windows Daemon Not Starting
- Ensure MinHook.dll is in build folder
- Run as Administrator
- Check antivirus isn't blocking

### Connection Issues
- Verify both Mac and Windows apps are running
- Check firewall allows port 5000
- Restart both apps

---

## GitHub Repository

**Clone:**
```bash
git clone https://github.com/LokeyCode3/valo-final.git
cd valo-final
```

**Build:**
```bash
# macOS
cd mac_app && make build

# Windows
cd win_daemon && make build
```

**Run:**
```bash
# macOS
./run.sh

# Windows
run_windows.bat
```

---

## Architecture

```
┌─────────────────┐ Encrypted TCP (AES-256-CBC) ┌─────────────────┐
│ Mac App │ ◄──────────────────────────────────► │ Windows Daemon │
│ (UI/Logic) │ Port 5000 │ (Injection) │
└─────────────────┘ └───────────────────────────┘
```

**Protocol Magic:** `0x56414C4F` (VALO)

**Packet Types:**
- ESP (Wall Hack)
- AIM (Auto Aim)
- SKIN (Skin Unlock)
- SYSTEM (Optimization)
- FEEDBACK (Status)

---

## Security

- **Encryption:** AES-256-CBC
- **Stealth:** Generic DLL names, system process aliases
- **Clean Unload:** No memory leaks on disconnect
- **Minimal Footprint:** Only active when overlay is shown
