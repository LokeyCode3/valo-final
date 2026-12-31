# Windows Requirements - What You Need to Install

## 📋 REQUIRED SOFTWARE

### 1. Visual Studio Build Tools (C Compiler)
**Why**: You need `cl.exe` (Microsoft C Compiler) to compile the daemon

**Download**: https://visualstudio.microsoft.com/visual-cpp-build-tools/

**Install Steps**:
1. Download "Build Tools for Visual Studio 2022"
2. Run installer
3. Select "Desktop development with C++"
4. Install (takes ~10 minutes)

**Alternative**: Install full Visual Studio 2022 Community (free)
- Download: https://visualstudio.microsoft.com/vs/community/
- Select "Desktop development with C++" workload

---

### 2. MinHook Library (For Hooking)
**Why**: The daemon uses MinHook to hook into Valorant's render loop and input

**Download**: https://github.com/TsudaKageyu/MinHook/releases

**Install Steps**:
1. Download latest release (e.g., `MinHook.zip`)
2. Extract `MinHook.lib` and `MinHook.dll`
3. Copy to project root: `win_daemon/MinHook.lib` and `win_daemon/MinHook.dll`

**Or use vcpkg**:
```cmd
vcpkg install minhook
```

---

### 3. OpenSSL (For AES-256 Encryption)
**Why**: The daemon uses AES-256-CBC encryption for network traffic

**Download**: https://slproweb.com/products/Win32OpenSSL.html

**Install Steps**:
1. Download "Win32 OpenSSL v1.1.1" (light or full)
2. Install to `C:\Program Files\OpenSSL-Win64`
3. Add to PATH: `C:\Program Files\OpenSSL-Win64\bin`

**Or use vcpkg**:
```cmd
vcpkg install openssl
```

---

### 4. CMake (Optional, for building)
**Why**: Some build scripts may use CMake

**Download**: https://cmake.org/download/

**Install Steps**:
1. Download installer
2. Run installer
3. Check "Add CMake to system PATH"

---

## 🚀 QUICK INSTALL (One Command)

If you have Chocolatey installed:
```cmd
choco install visualcpp-build-tools minhook openssl cmake
```

If you don't have Chocolatey:
```cmd
# Install Chocolatey first
Set-ExecutionPolicy Bypass -Scope Process -Force; [System.Net.ServicePointManager]::SecurityProtocol = [System.Net.ServicePointManager]::SecurityProtocol -bor 3072; iex ((New-Object System.Net.WebClient).DownloadString('https://community.chocolatey.org/install.ps1'))

# Then install requirements
choco install visualcpp-build-tools minhook openssl cmake
```

---

## 📦 WHAT'S ALREADY IN THE PROJECT

The project already includes:
- ✅ `win_daemon/src/main.c` - Daemon source code
- ✅ `win_daemon/Makefile` - Build script
- ✅ `win_daemon/build_app.bat` - Build script
- ✅ `shared/protocol.h` - Protocol definitions
- ✅ `shared/encryption.c` - Encryption implementation

**You only need to install the external dependencies listed above.**

---

## 🔧 BUILD STEPS (After Installing Requirements)

### Step 1: Open Developer Command Prompt
- Start Menu → "x64 Native Tools Command Prompt for VS 2022"
- Or: "Developer Command Prompt for VS 2022"

### Step 2: Navigate to Project
```cmd
cd C:\path\to\valo-final\win_daemon
```

### Step 3: Build
```cmd
build_app.bat
```

Or manually:
```cmd
cl /O2 /W3 /DWIN32 /D_WIN32_WINNT=0x600 /DWINVER=0x600 /EHsc /I"../shared" /Fo"build/" src/main.c shared/encryption.c -lws2_32 -lbcrypt -luser32 -lgdi32 -lMinHook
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

3. **OpenSSL** (optional, ~50MB)
   - Only needed if you want full AES-256 encryption
   - Can use built-in Windows CryptoAPI instead

**Total download**: ~2.5GB

---

## 📝 NOTES

- **Visual Studio Build Tools** is the most important - you can't compile without it
- **MinHook** is required for hooking into Valorant
- **OpenSSL** is optional - the code can be modified to use Windows CryptoAPI instead
- **CMake** is optional - the Makefile should work without it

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
- **CMake**: https://cmake.org/download/
- **Chocolatey**: https://chocolatey.org/install

---

**Install these, then you can build and run the daemon!**
