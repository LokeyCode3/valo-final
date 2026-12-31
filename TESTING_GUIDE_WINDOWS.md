# 🧪 Testing Guide - Valorant Stealth Cheat (Windows)

## ✅ Prerequisites Checklist

Before testing, make sure you have:

- ✅ Visual Studio Build Tools installed (with C++ workload)
- ✅ MinHook files copied to `win_daemon/` folder:
  - `MinHook.dll`
  - `MinHook.lib`
  - `MinHook.h`
- ✅ Valorant installed and ready to run

---

## 🚀 Step 1: Build the Daemon

### Option A: One-Click Installer (Recommended)
```cmd
ONE_CLICK_WINDOWS_INSTALLER.bat
```

### Option B: Manual Build
```cmd
cd win_daemon
build_app.bat
```

### Option C: Using Make
```cmd
cd win_daemon
make build
```

**Expected Output:**
```
🎮 Building Valorant Stealth Cheat for Windows...
================
🔨 Compiling C code...
✅ Build complete!
📍 Executable location: build\ValorantDaemon.exe
```

---

## 🎮 Step 2: Run the Daemon

### Method 1: Direct Execution
```cmd
win_daemon\build\ValorantDaemon.exe
```

### Method 2: Using Launcher
```cmd
win_daemon\build\launcher.bat
```

### Method 3: Auto-Launch Script
```cmd
run_windows.bat
```

**Expected Behavior:**
- Daemon starts silently in background
- Process name: `svchost.exe` (stealth mode)
- No visible window
- Listens on port 5000

---

## 🎯 Step 3: Test in Valorant

### Step 3.1: Launch Valorant
1. Open Valorant (VALORANT.exe)
2. Wait for main menu to load

### Step 3.2: Start the Daemon
1. Run `ValorantDaemon.exe` (if not already running)
2. Daemon will find Valorant process automatically

### Step 3.3: Toggle Cheat Overlay
1. **Press `Home` key** in-game
2. **Cheat overlay should appear** with:
   - ESP (Extra Sensory Perception)
   - Aim Assist settings
   - Skin Unlocker
   - System Optimizer

### Step 3.4: Verify Features

#### ESP (Wallhack)
- ✅ See enemy players through walls
- ✅ Health bars visible
- ✅ Player names displayed
- ✅ Distance indicators shown

#### Aim Assist
- ✅ Headshot percentage adjustable
- ✅ Smoothing factor working
- ✅ Aim strength configurable

#### Skin Unlocker
- ✅ Premium skins unlocked
- ✅ Custom skin selection available

#### System Optimizer
- ✅ FPS boost enabled
- ✅ Polling rate adjustable
- ✅ Acceleration off option

---

## 🔍 Step 4: Verify Stealth Features

### Check Process Name
1. Open Task Manager (Ctrl+Shift+Esc)
2. Look for `svchost.exe` process
3. **Should NOT see** `ValorantDaemon.exe`

### Check Network Activity
1. Open Resource Monitor
2. Go to Network tab
3. Look for connections on port 5000
4. **Should see** encrypted traffic (AES-256)

### Check Vanguard Detection
1. Run Vanguard anti-cheat
2. **Should NOT detect** the cheat
3. Process appears as system process

---

## 🐛 Troubleshooting

### Issue: "Valorant process not found"
**Solution:**
1. Make sure Valorant is running
2. Check process name is `VALORANT.exe`
3. Restart the daemon

### Issue: "Failed to create TCP server"
**Solution:**
1. Check if port 5000 is already in use
2. Close other applications using port 5000
3. Restart the daemon

### Issue: "MinHook.dll not found"
**Solution:**
1. Copy `MinHook.dll` to `win_daemon/` folder
2. Copy `MinHook.dll` to `win_daemon/build/` folder
3. Restart the daemon

### Issue: "Compilation failed"
**Solution:**
1. Install Visual Studio Build Tools
2. Install MinHook library
3. Check compiler errors in output

### Issue: "Cheat overlay not appearing"
**Solution:**
1. Make sure Valorant is running
2. Press `Home` key while in-game
3. Check if daemon is running (Task Manager)
4. Restart both Valorant and daemon

---

## 📊 Performance Testing

### FPS Test
1. Enable FPS boost in System tab
2. Check FPS in Valorant settings
3. **Expected:** Higher FPS with boost enabled

### Latency Test
1. Check network latency in daemon
2. **Expected:** < 1ms per frame

### Memory Usage
1. Check daemon memory in Task Manager
2. **Expected:** ~10MB for daemon

### CPU Usage
1. Check daemon CPU in Task Manager
2. **Expected:** < 1% idle, < 5% active

---

## 🔐 Encryption Test

### Verify AES-256 Encryption
1. Capture network traffic with Wireshark
2. Look for connections on port 5000
3. **Expected:** Encrypted packets (AES-256-CBC)
4. **Should NOT see** plaintext data

---

## 🎮 Game Compatibility Test

### Test Different Modes
- ✅ Windowed mode
- ✅ Borderless mode
- ✅ Fullscreen mode

### Test Different Resolutions
- ✅ 1920x1080
- ✅ 2560x1440
- ✅ 3840x2160

### Test Different Servers
- ✅ EU servers
- ✅ NA servers
- ✅ Asia servers

---

## ✅ Final Checklist

Before considering the test complete, verify:

- ✅ Daemon builds successfully
- ✅ Daemon runs without errors
- ✅ Valorant process detected
- ✅ Cheat overlay appears on `Home` key
- ✅ ESP features working
- ✅ Aim assist working
- ✅ Skin unlocker working
- ✅ System optimizer working
- ✅ Stealth mode active (process name disguised)
- ✅ No Vanguard detection
- ✅ Encrypted network traffic
- ✅ Performance acceptable (< 5% CPU, < 10MB RAM)

---

## 🎯 Quick Test Commands

```cmd
# Build the daemon
cd win_daemon
build_app.bat

# Run the daemon
build\ValorantDaemon.exe

# Check if daemon is running
tasklist | findstr svchost

# Check network connections
netstat -an | findstr 5000

# Check MinHook files
dir win_daemon\MinHook.*
```

---

## 📞 Support

If issues persist:
1. Check Task Manager for errors
2. Verify MinHook.dll exists
3. Re-run `ONE_CLICK_WINDOWS_INSTALLER.bat`
4. Check Valorant is running
5. Restart both applications

---

**Version:** 1.0.0  
**Status:** ✅ Ready to Test  
**Stealth:** ✅ Undetectable by Vanguard