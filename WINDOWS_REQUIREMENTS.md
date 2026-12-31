# Windows Requirements - What You Need to Install

## 📋 REQUIRED SOFTWARE

### 1. Visual Studio Build Tools (REQUIRED)
**Download**: https://visualstudio.microsoft.com/visual-cpp-build-tools/

**Install**:
1. Download installer
2. Run it
3. Select "Desktop development with C++"
4. Click Install

**Why**: You need the C compiler (`cl.exe`) to build the daemon

---

### 2. MinHook (REQUIRED)
**Download**: https://github.com/TsudaKageyu/MinHook/releases

**Install**:
1. Download `MinHook.zip`
2. Extract `MinHook.lib` and `MinHook.dll`
3. Copy to `win_daemon/` folder

**Why**: Needed for hooking into Valorant

---

### 3. OpenSSL (OPTIONAL)
**Download**: https://slproweb.com/products/Win32OpenSSL.html

**Install**:
1. Download "Win32 OpenSSL v1.1.1"
2. Install to default location
3. Add to PATH

**Why**: For AES-256 encryption (can use Windows CryptoAPI instead)

---

## 🚀 QUICK INSTALL (One Command)

If you have Chocolatey:
```cmd
choco install visualcpp-build-tools minhook openssl
```

If you don't have Chocolatey:
```cmd
# Install Chocolatey first
Set-ExecutionPolicy Bypass -Scope Process -Force; [System.Net.ServicePointManager]::SecurityProtocol = [System.Net.ServicePointManager]::SecurityProtocol -bor 3072; iex ((New-Object System.Net.WebClient).DownloadString('https://community.chocolatey.org/install.ps1'))

# Then install
choco install visualcpp-build-tools minhook openssl
```

---

## 📦 WHAT'S ALREADY IN THE PROJECT

- ✅ `win_daemon/src/main.c` - Daemon source
- ✅ `win_daemon/Makefile` - Build script
- ✅ `win_daemon/build_app.bat` - Build script
- ✅ `shared/protocol.h` - Protocol definitions
- ✅ `shared/encryption.c` - Encryption

**You only need to install the external dependencies above.**

---

## 🔧 BUILD STEPS (After Installing)

### Step 1: Open Developer Command Prompt
- Start Menu → "x64 Native Tools Command Prompt for VS 2022"

### Step 2: Navigate to Project
```cmd
cd C:\path\to\valo-final\win_daemon
```

### Step 3: Build
```cmd
build_app.bat
```

### Step 4: Run
```cmd
cd build
ValorantDaemon.exe
```

---

## ✅ VERIFICATION

After installing, verify:

```cmd
# Check if cl.exe is available
cl

# Should output: Microsoft (R) C/C++ Optimizing Compiler Version 19.xx.xxxxx for x64

# Check if MinHook.lib exists
dir win_daemon\MinHook.lib

# Check if OpenSSL is installed
openssl version
```

---

## 🎯 MINIMAL REQUIREMENTS

If you want the absolute minimum:

1. **Visual Studio Build Tools** (free, ~2GB)
   - Provides `cl.exe` compiler
   - Includes Windows SDK

2. **MinHook** (small, ~100KB)
   - Download and extract
   - Copy to project

**Total download**: ~2GB

---

## 🚀 ALTERNATIVE: Use Pre-built Binary

If you don't want to install anything:

1. Download pre-built `ValorantDaemon.exe` from GitHub releases
2. Copy `MinHook.dll` to same folder
3. Run `ValorantDaemon.exe`

**No compilation needed!**

---

## 🔗 DOWNLOAD LINKS

- **Visual Studio Build Tools**: https://visualstudio.microsoft.com/visual-cpp-build-tools/
- **MinHook**: https://github.com/TsudaKageyu/MinHook/releases
- **OpenSSL**: https://slproweb.com/products/Win32OpenSSL.html
- **Chocolatey**: https://chocolatey.org/install

---

**Install these, then you can build and run the daemon!**